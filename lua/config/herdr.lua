-- Integration for the Herdr terminal multiplexer (ported from the previous config)

local executable = vim.env.HERDR_BIN_PATH or "herdr"
local pane = vim.env.HERDR_PANE_ID
local herdr = {
  active = vim.env.HERDR_ENV == "1" and pane ~= nil and pane ~= "" and vim.fn.executable(executable) == 1,
}

local function run(action, direction, options)
  local command = { executable, "pane", action, "--pane", pane, "--direction", direction }
  vim.list_extend(command, options or {})
  vim.system(command, { text = true, timeout = 2000 }, function(result)
    if result.code ~= 0 then
      local message = vim.trim(result.stderr or "")
      vim.schedule(function()
        vim.notify("Herdr: " .. (message ~= "" and message or "pane command failed"), vim.log.levels.WARN)
      end)
    end
  end)
end

function herdr.focus(direction)
  if herdr.active then
    run("focus", direction)
  end
end

function herdr.terminal(direction)
  run("split", direction, { "--cwd", vim.fn.getcwd(), "--focus" })
end

return herdr
