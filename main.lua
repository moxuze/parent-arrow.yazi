--- @sync entry
local function entry(st, job)
  local max_loop
  if type(job.args.max_loop) == "number" and job.args.max_loop > 0 then
    max_loop = job.args.max_loop
  else
    max_loop = 1024
  end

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

  local loop = 0
  local cursor = current + minor
  while loop < max_loop and cursor ~= current do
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
    loop = loop + 1
  end
end

return { entry = entry }
