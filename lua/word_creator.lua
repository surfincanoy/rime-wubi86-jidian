-- 手工造词（Ctrl+Enter 开始 / 提交，Esc 取消）
-- 按 Ctrl+Enter 进入造词模式，之后正常逐字上屏；再按 Ctrl+Enter 把攒下的文字
-- 按五笔 86 词组规则编码写入用户词库。造词期间按 Esc 取消，不写入。
-- Ctrl+Shift+Enter：有候选时直接上屏当前候选并造词；无候选时把最后一次上屏的整段文本补记为词条。
-- 编码规则与 wubi_hint.lua 保持一致。

local M = {}
local DEFAULT_DICTIONARY = 'wubi86_jidian'

-- 从反查结果里挑出完整码（反查返回形如 "k kh khk"）
local function full_code(codes)
    if not codes or #codes == 0 then return nil end
    local best
    for token in codes:gmatch('%S+') do
        if not best or #token > #best then best = token end
    end
    return best
end

-- 拆成 UTF-8 字符列表
local function chars_of(text)
    local list = {}
    local i = 1
    while i <= #text do
        local next_i = utf8.offset(text, 2, i) or (#text + 1)
        table.insert(list, text:sub(i, next_i - 1))
        i = next_i
    end
    return list
end

-- 五笔 86 词组码推导（与 wubi_hint.lua 相同）
--   2 字：字1前二根 + 字2前二根        时间 -> jfuj
--   3 字：字1首根 + 字2首根 + 字3前二根  崇武门 -> mguy
--   4 字及以上：前三字首根 + 末字首根
local function derive_phrase_code(codes)
    local n = #codes
    if n == 2 then
        return codes[1]:sub(1, 2) .. codes[2]:sub(1, 2)
    elseif n == 3 then
        return codes[1]:sub(1, 1) .. codes[2]:sub(1, 1) .. codes[3]:sub(1, 2)
    elseif n >= 4 then
        return codes[1]:sub(1, 1) .. codes[2]:sub(1, 1) .. codes[3]:sub(1, 1)
               .. codes[n]:sub(1, 1)
    end
    return codes[1]
end

-- 按文字算五笔码：先查整词码，查不到再按词组规则从单字全码推导
local function code_for_text(text, db)
    local phrase_code = full_code(db:lookup(text))
    if phrase_code then return phrase_code end

    local chars = chars_of(text)
    local per_char = {}
    for _, char in ipairs(chars) do
        local code = full_code(db:lookup(char))
        if code then table.insert(per_char, code) end
    end
    if #per_char == #chars and #per_char > 1 then
        return derive_phrase_code(per_char)
    end
    return nil
end

-- 用户词库文件路径（tabledb：user.txt）
local function user_file_path()
    local api = rime_api
    if api and api.get_user_data_dir then
        return api:get_user_data_dir() .. '/user.txt'
    end
    if rime_get_api then
        local ok, c_api = pcall(rime_get_api)
        if ok and c_api and c_api.get_user_data_dir then
            return c_api:get_user_data_dir() .. '/user.txt'
        end
    end
    return nil
end

-- 查静态词库里是否已有该词条（按算出的编码查，比对文字）
local function has_entry(text, code, mem)
    if not mem:dict_lookup(code, false, 50) then return false end
    for entry in mem:iter_dict() do
        if entry.text == text then return true end
    end
    return false
end

-- 查用户词库（用户词典）里是否已有该词条。
-- 必须查用户词典：update_userdict 写的是用户词典，dict_lookup 查的是静态词典，
-- 两者不互通；只查静态词典会导致重复造词时频次递增。
local function has_user_entry(text, code, mem)
    if mem.user_lookup then
        mem:user_lookup(code, false)
        for entry in mem:iter_user() do
            if entry.text == text then return true end
        end
    end
    return false
end

-- 直接读 user.txt 查重（用户词典内存加载可能滞后于文件写入）
local function has_file_entry(text, code)
    local path = user_file_path()
    if not path then return false end
    local f = io.open(path, 'r')
    if not f then return false end
    for line in f:lines() do
        if line:find(text .. '\t' .. code .. '\t', 1, true) then
            f:close()
            return true
        end
    end
    f:close()
    return false
end

-- 立即把词条落盘：tabledb 格式为「词<TAB>编码<TAB>频次」。
-- update_userdict 只写内存，ibus 常驻时不会写文件；这里直接追加，
-- 保证造完词马上能在 user.txt 里看到。下次 SaveToFile 会用内存 db
-- 重写文件，而内存 db 已含该词，所以不会丢。
local function append_to_user_file(text, code)
    local path = user_file_path()
    if not path then
        log.info('[word_creator] 无法获取用户目录，跳过落盘')
        return
    end
    local f = io.open(path, 'a')
    if not f then
        log.info('[word_creator] 无法打开用户词库 ' .. path)
        return
    end
    f:write(text .. '\t' .. code .. '\t1\n')
    f:close()
end

function M.init(env)
    local config = env.engine.schema.config
    local dictionary = config:get_string(env.name_space .. '/dictionary') or DEFAULT_DICTIONARY
    env.lookup_db = ReverseLookup(dictionary)
    env.mem = Memory(env.engine, env.engine.schema)
    env.active = false
    env.word_list = {}
    env.last_commit = ''

    env.commit_notifier = env.engine.context.commit_notifier:connect(
        function(ctx)
            local text = ctx:get_commit_text()
            if not text or #text == 0 then return end
            -- 无论是否处于造词模式，都记住最后一次上屏的文本，供 Ctrl+Shift+Enter 补记
            env.last_commit = text
            if env.active then
                table.insert(env.word_list, text)
            end
        end
    )
end

function M.fini(env)
    if env.commit_notifier then env.commit_notifier:disconnect() end
    env.lookup_db = nil
    env.mem = nil
end

local function reset(env)
    env.active = false
    env.word_list = {}
end

-- 把一段文本按五笔 86 词组规则写入用户词库（手工造词与事后补记共用）
local function commit_word(env, text)
    if #text == 0 or not env.lookup_db then return end

    local code = code_for_text(text, env.lookup_db)
    if not code then
        log.info('[word_creator] 无法为「' .. text .. '」推算五笔码，跳过')
        return
    end
    if has_entry(text, code, env.mem)
       or has_user_entry(text, code, env.mem)
       or has_file_entry(text, code) then
        log.info('[word_creator]「' .. text .. '」已存在，跳过')
        return
    end

    local e = DictEntry()
    e.text = text
    e.custom_code = code .. ' '
    if env.mem.start_session then env.mem:start_session() end
    env.mem:update_userdict(e, 1, '')
    if env.mem.finish_session then env.mem:finish_session() end
    append_to_user_file(text, code)
    log.info('[word_creator] 已造词「' .. text .. '」-> ' .. code .. '（已落盘）')
end

local function submit(env)
    local text = table.concat(env.word_list)
    reset(env)
    commit_word(env, text)
end

function M.func(key, env)
    if key:release() then return 2 end
    local repr = key:repr()

    if repr == 'Control+Return' then
        if env.active then
            submit(env)
        else
            env.active = true
            env.word_list = {}
        end
        return 1
    end

    -- Ctrl+Shift+Enter：有候选时把当前高亮的候选直接上屏并造词（一步完成）；
    -- 没有候选时，把最后一次上屏的整段文本补记为词条。
    if repr:find('Return', 1, true) and repr:find('Control', 1, true)
       and repr:find('Shift', 1, true) then
        -- 本组合含 Shift，但不应触发 shift_toggle 的中英文切换：
        -- 本处理器在前面吞掉了按键，shift_toggle 看不到这次组合，需显式告知
        _G.rime_shift_consumed = true
        local context = env.engine.context
        local cand = context:get_selected_candidate()
        if cand then
            local text = cand.text
            context:confirm_current_selection()   -- 上屏当前候选
            commit_word(env, text)                -- 再把同一段文字入库
        else
            commit_word(env, env.last_commit or '')
        end
        env.last_commit = ''
        return 1
    end

    if repr == 'Escape' and env.active then
        reset(env)
        return 1
    end

    return 2
end

return M
