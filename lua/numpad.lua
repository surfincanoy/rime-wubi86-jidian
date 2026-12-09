-- 小键盘数字：在「R+数字」金额大写模式下直接把 KP_x 推进输入流
-- 其他场景返回 kNoop，仍交给 key_binder / 正常按键流程处理
local M = {}

local kp = {
  KP_0 = "0", KP_1 = "1", KP_2 = "2", KP_3 = "3", KP_4 = "4",
  KP_5 = "5", KP_6 = "6", KP_7 = "7", KP_8 = "8", KP_9 = "9",
  KP_Decimal = ".",
}

function M.func(key, env)
  if key:release() then return 2 end  -- 只处理按下
  local ch = kp[key:repr()]
  if not ch then return 2 end
  local ctx = env.engine.context
  if not ctx:is_composing() then return 2 end
  -- 仅接管金额大写识别态：R、R12、R123.45
  if ctx.input:match("^R%d*%.?%d*$") then
    ctx:push_input(ch)
    return 1  -- kAccepted
  end
  return 2    -- kNoop，交给后续处理器
end

return M
