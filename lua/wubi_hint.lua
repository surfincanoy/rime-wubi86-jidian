-- 五笔码提示
-- 给混输方案的候选（无论来自五笔码表还是拼音反查）追加五笔编码注释。
-- 优先用反查码表里登记的整词码；词库没有整词条目时，按五笔词组规则推导组合码。
-- 标记含义：* 用户词典自造词；△ 词库外组合（如整句输入临时拼出的词）。

local M = {}
local DEFAULT_DICTIONARY = 'wubi86_jidian'

-- 从一个字的反查结果里挑出完整码（反查返回形如 "k kh khk"）
local function full_code(codes)
    if not codes or #codes == 0 then return nil end
    local best
    for token in codes:gmatch('%S+') do
        if not best or #token > #best then best = token end
    end
    return best
end

-- 把候选文字拆成 UTF-8 字符列表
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

-- 按五笔 86 词组规则，从各单字完整码推导词组码
--   2 字：字1前二根 + 字2前二根      时间 -> jfuj
--   3 字：字1首根 + 字2首根 + 字3前二根  崇武门 -> mguy
--   4 字：各字首根
--   多字：前三字首根 + 末字首根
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

function M.init(env)
    local config = env.engine.schema.config
    local dictionary = config:get_string(env.name_space .. '/dictionary') or DEFAULT_DICTIONARY
    env.hint_db = ReverseLookup(dictionary)
end

function M.fini(env)
    env.hint_db = nil
end

function M.tags_match(seg, _env)
    return seg.tags['abc'] == true
end

function M.func(input, env)
    local db = env.hint_db
    if not db then
        for cand in input:iter() do yield(cand) end
        return
    end

    for cand in input:iter() do
        local genuine = cand:get_genuine()
        local text = genuine.text
        local codes = {}
        local is_composed = false

        -- 先查码表里登记的整词码（如 时间 -> jfuj）
        local phrase_code = full_code(db:lookup(text))
        -- user_table/user_phrase 只是说明候选来自用户词典；如果系统词库本来就有这条，
        -- 那只是调频记录，不是自造词，不标记。
        local is_user_word = (genuine.type == 'user_table' or genuine.type == 'user_phrase')
                             and not phrase_code
        if phrase_code then
            table.insert(codes, phrase_code)
        else
            local chars = chars_of(text)
            local per_char = {}
            for _, char in ipairs(chars) do
                local code = full_code(db:lookup(char))
                if code then table.insert(per_char, code) end
            end
            if #per_char == #chars and #per_char > 1 then
                -- 词库没有整词条目，按词组规则推导组合码（如整句输入产生的临时组合）
                table.insert(codes, derive_phrase_code(per_char))
                is_composed = true
            else
                -- 单字，或含有查不到编码的字符：回退为逐字全码
                codes = per_char
            end
        end

        local parts = {}
        if is_user_word then
            table.insert(parts, '*')          -- 用户词典里的自造词
        elseif is_composed then
            table.insert(parts, '△')          -- 词库外按词组规则组合出来的候选
        end
        if #codes > 0 then
            table.insert(parts, '(' .. table.concat(codes, ' ') .. ')')
        end
        -- 直接覆盖，避免过滤器被重复调用时注释叠加
        if #parts > 0 then genuine.comment = table.concat(parts) end
        yield(cand)
    end
end

return M
