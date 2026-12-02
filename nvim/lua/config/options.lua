-- make line numbers default
vim.o.number = true

-- enable relative numbers
vim.o.relativenumber = true

-- enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = 'a'

-- don't show the mode, since it's already in the status line
vim.o.showmode = false

-- sync clipboard between os and neovim.
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- enable break indent
vim.o.breakindent = true

-- save undo history
vim.o.undofile = true

-- disable swap
vim.o.swapfile = false

-- case-insensitive searching unless \c or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- keep signcolumn on by default
vim.o.signcolumn = 'yes'

-- decrease update time
vim.o.updatetime = 250

-- decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- sets how neovim will display certain whitespace characters in the editor.
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- show which line your cursor is on
vim.o.cursorline = true

-- minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
vim.o.confirm = true

-- replace tabs with spaces
vim.o.expandtab = true

-- default indentation
vim.o.shiftwidth = 2
vim.o.autoindent = true
vim.o.smartindent = true
vim.o.tabstop = 2

vim.o.conceallevel = 2

-- on Windows, use PowerShell for :!, :terminal and toggleterm instead of cmd.exe (see :h shell-powershell)
if vim.fn.has 'win32' == 1 then
  -- the Microsoft Store pwsh is an app alias that executable() can't see, so also look for it directly
  local store_pwsh = vim.fs.joinpath(vim.env.LOCALAPPDATA or '', 'Microsoft', 'WindowsApps', 'pwsh.exe')
  local has_pwsh = vim.fn.executable 'pwsh' == 1 or vim.uv.fs_lstat(store_pwsh) ~= nil
  vim.o.shell = has_pwsh and 'pwsh' or 'powershell'
  -- -NoProfile only affects :! commands; :terminal/toggleterm still load the profile (oh-my-posh)
  vim.o.shellcmdflag =
    "-NoLogo -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues['Out-File:Encoding']='utf8';Remove-Alias -Force -ErrorAction SilentlyContinue tee;"
  vim.o.shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
  vim.o.shellpipe = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
  vim.o.shellquote = ''
  vim.o.shellxquote = ''

  -- treesitter builds parsers with a C compiler. Without Visual Studio there are no
  -- Windows C headers, so plain clang fails; zig ships its own libc headers.
  if not vim.env.CC and vim.fn.executable 'zig' == 1 then
    vim.env.CC = 'zig cc'
  end
end
