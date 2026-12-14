-- Navigate tmux panes and open project terminals without leaving Neovim.

local pane = vim.env.TMUX_PANE
local tmux = {
  active = vim.env.TMUX ~= nil and vim.env.TMUX ~= "" and pane ~= nil and pane ~= "" and vim.fn.executable("tmux") == 1,
}
local directions = { left = "-L", down = "-D", up = "-U", right = "-R" }

local function run(arguments)
  if not tmux.active then
    return
  end
  local command = { "tmux" }
  vim.list_extend(command, arguments)
  local result = vim.system(command, { text = true, timeout = 2000 }):wait()
  if result.code ~= 0 then
    local message = vim.trim(result.stderr or "")
    vim.notify("tmux: " .. (message ~= "" and message or "pane command failed"), vim.log.levels.WARN)
  end
end

function tmux.focus(direction)
  run({ "select-pane", "-t", pane, directions[direction] })
end

function tmux.terminal(direction)
  run({ "split-window", "-t", pane, direction == "right" and "-h" or "-v", "-c", vim.fn.getcwd() })
end

return tmux
