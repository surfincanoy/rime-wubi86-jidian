-- Shift 键处理：
--   - 单独按 Shift（按下后没有组合其他键）：切换中英文（仅无输入时）
--   - Shift + 其他键（组合键）：视为普通修饰键，不切换
--   - 有输入时按 Shift：不响应（不上屏、不切英文），上屏编码请用 Enter
-- 依赖 default.custom.yaml 中 ascii_composer.switch_key 的 Shift_L/Shift_R: noop
local shift_toggle = {}

local SHIFT_L = 0xffe1
local SHIFT_R = 0xffe2

function shift_toggle.init(env)
    env.shift_pending = false  -- Shift 已按下，尚未判定是单独按还是组合键
end

function shift_toggle.func(key, env)
    local keycode = key.keycode
    local context = env.engine.context

    if key:release() then
        -- Shift 释放：若按下后没有组合其他键，视为"单独按 Shift"
        if (keycode == SHIFT_L or keycode == SHIFT_R) and env.shift_pending then
            env.shift_pending = false
            -- 组合键若被前面的处理器（如 word_creator）吞掉，这里收不到它，
            -- 用标记避免误判为"单独按 Shift"
            local consumed = _G.rime_shift_consumed
            _G.rime_shift_consumed = nil
            if not consumed and not context:is_composing() then
                context:set_option("ascii_mode", not context:get_option("ascii_mode"))
            end
        end
        return 2
    end

    -- Shift 按下：先记下，等后续事件判定是否组合了其他键
    if keycode == SHIFT_L or keycode == SHIFT_R then
        env.shift_pending = true
        return 2
    end

    -- 其他任意键按下：说明是 Shift + 字符 的组合，取消待定
    env.shift_pending = false
    return 2
end

return shift_toggle
