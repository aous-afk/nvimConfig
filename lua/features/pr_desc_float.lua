local M = {}

local state = { win = nil, buf = nil }

local function close()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_close(state.win, true)
  end
  state.win, state.buf = nil, nil
end

function M.run(cmd, opts)
  opts = opts or {}
  cmd = cmd or { "bash", "-lc", "bb pull-request.clj" } -- default command, can be overridden by caller

  -- reuse: if already open, just focus it
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_set_current_win(state.win)
    return
  end

  state.buf = vim.api.nvim_create_buf(false, true)

  local width = math.floor(vim.o.columns * 0.80)
  local height = math.floor(vim.o.lines * 0.70)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  state.win = vim.api.nvim_open_win(state.buf, true, {
    relative = "editor",
    style = "minimal",
    border = opts.border or "rounded",
    width = width,
    height = height,
    row = row,
    col = col,
  })

  vim.bo[state.buf].bufhidden = "wipe"
  vim.bo[state.buf].filetype = "terminal"

  -- close keys
  vim.keymap.set("n", "q", close, { buffer = state.buf, nowait = true })
  vim.keymap.set("n", "<Esc>", close, { buffer = state.buf, nowait = true })

vim.fn.jobstart(cmd, vim.tbl_extend("force", opts or {}, {
  term = true,
}))

  vim.cmd("startinsert")
end

return M
