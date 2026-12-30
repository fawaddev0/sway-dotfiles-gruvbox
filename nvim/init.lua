vim.g.mapleader = " "
vim.g.maplocalleader = " "
local o = vim.opt
o.termguicolors = true
o.background = "dark"
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 6
o.wrap = false
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = true
o.smartindent = true
o.ignorecase = true
o.smartcase = true
o.splitbelow = true
o.splitright = true
o.undofile = true
o.mouse = "a"
o.clipboard = "unnamedplus"
o.completeopt = { "menu", "menuone", "noselect" }
o.laststatus = 3
o.showmode = false
o.statusline = "%#ModeBadge# %{mode()} %* %f %m%r%=%y  %l:%c  %p%% "
vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")
vim.cmd.colorscheme("gruvbox-hard")

local function bind(keys, action, label)
  vim.keymap.set("n", keys, action, { silent = true, desc = label })
end
bind("<leader>w", "<cmd>write<CR>", "Save")
bind("<leader>q", "<cmd>quit<CR>", "Quit")
bind("<leader>e", "<cmd>Explore<CR>", "Browse files")
bind("<leader>f", ":find ", "Find file")
bind("<leader>h", "<cmd>nohlsearch<CR>", "Clear search")
bind("<S-l>", "<cmd>bnext<CR>", "Next buffer")
bind("<S-h>", "<cmd>bprevious<CR>", "Previous buffer")
o.path:append("**")
o.wildignore:append({ "*/node_modules/*", "*/.git/*", "*/target/*" })
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "json", "javascript", "typescript", "html", "css", "yaml" },
  callback = function()
    vim.bo.shiftwidth, vim.bo.tabstop = 2, 2
  end,
})
