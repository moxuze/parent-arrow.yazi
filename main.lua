--- @sync entry
local function entry(_, job)
  local parent = cx.active.parent
  if not parent then return end

  local current = parent.cursor + 1
  local length = #parent.files
  local step = tonumber(job.args[1])

  local minor = 0
  if step > 0 then
    minor = 1
  elseif step < 0 then
    minor = -1
  end

  local cursor = current + minor
  while cursor ~= current do
    if cursor >= length + 1 then
      cursor = 1
    elseif cursor <= 0 then
      cursor = length
    else
      local target = parent.files[cursor]
      if target and target.cha.is_dir then
        step = step - minor
        if step == 0 then
          ya.emit("cd", { target.url })
          return
        end
      end
      cursor = cursor + minor
    end
  end
end

return { entry = entry }
