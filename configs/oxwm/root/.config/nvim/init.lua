-- ========================================================================== --
--  Pure Crimson & Charcoal — Fast Minimal Neovim Config (AMD E1-6010 / HDD)  --
-- ========================================================================== --

-- Leader key (Space)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core Options (Fast & Clean)
local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.scrolloff = 6
opt.sidescrolloff = 6
opt.wrap = false
opt.mouse = "a"
opt.clipboard = "unnamedplus" -- Sync with X11 clipboard (xclip)
opt.undofile = true           -- Persistent undo across sessions
opt.swapfile = false          -- Avoid extra HDD writes
opt.backup = false
opt.updatetime = 300
opt.timeoutlen = 400

-- Indentation (4 spaces default)
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Splits
opt.splitright = true
opt.splitbelow = true

-- ========================================================================== --
--  Built-in Pure Crimson & Charcoal Colorscheme (Zero External Theme Overhead) --
-- ========================================================================== --
local function set_crimson_theme()
    vim.cmd("hi clear")
    if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
    vim.g.colors_name = "pure-crimson"

    local c = {
        bg        = "#0f0b0d",
        surface   = "#1f1216",
        overlay   = "#2e161d",
        muted     = "#7a5c64",
        text      = "#f2e6e9",
        crimson   = "#dc143c",
        scarlet   = "#ff3b5c",
        coral     = "#ff758f",
        champagne = "#f5d0a9",
        green     = "#6ca15a",
        cyan      = "#9ccfd8",
    }

    local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

    -- UI
    hl("Normal",       { fg = c.text, bg = c.bg })
    hl("NormalFloat",  { fg = c.text, bg = c.surface })
    hl("FloatBorder",  { fg = c.scarlet, bg = c.surface })
    hl("CursorLine",   { bg = c.surface })
    hl("CursorLineNr", { fg = c.scarlet, bold = true })
    hl("LineNr",       { fg = c.muted })
    hl("SignColumn",   { bg = c.bg })
    hl("WinSeparator", { fg = c.overlay, bg = c.bg })
    hl("Visual",       { bg = c.overlay })
    hl("Search",       { fg = c.bg, bg = c.champagne, bold = true })
    hl("IncSearch",    { fg = c.bg, bg = c.scarlet, bold = true })
    hl("Pmenu",        { fg = c.text, bg = c.surface })
    hl("PmenuSel",     { fg = c.scarlet, bg = c.overlay, bold = true })
    hl("StatusLine",   { fg = c.text, bg = c.surface })
    hl("StatusLineNC", { fg = c.muted, bg = c.bg })
    hl("MatchParen",   { fg = c.scarlet, bg = c.overlay, bold = true })

    -- Syntax (Matches your bat Pure-Crimson.tmTheme)
    hl("Comment",      { fg = c.muted, italic = true })
    hl("Keyword",      { fg = c.scarlet, bold = true })
    hl("Statement",    { fg = c.scarlet, bold = true })
    hl("Conditional",  { fg = c.scarlet, bold = true })
    hl("Repeat",       { fg = c.scarlet, bold = true })
    hl("Function",     { fg = c.coral })
    hl("String",       { fg = c.champagne })
    hl("Number",       { fg = c.green })
    hl("Boolean",      { fg = c.green, bold = true })
    hl("Constant",     { fg = c.green })
    hl("Type",         { fg = c.cyan })
    hl("Identifier",   { fg = c.text })
    hl("Operator",     { fg = c.crimson })
    hl("Delimiter",    { fg = c.crimson })
    hl("Special",      { fg = c.coral })
    hl("Error",        { fg = c.text, bg = c.crimson, bold = true })
    hl("WarningMsg",   { fg = c.champagne })

    -- Diagnostics & Git
    hl("DiagnosticError", { fg = c.crimson })
    hl("DiagnosticWarn",  { fg = c.champagne })
    hl("DiagnosticInfo",  { fg = c.cyan })
    hl("DiagnosticHint",  { fg = c.muted })
    hl("DiffAdd",         { fg = c.green, bg = c.surface })
    hl("DiffChange",      { fg = c.champagne, bg = c.surface })
    hl("DiffDelete",      { fg = c.crimson, bg = c.surface })
end

set_crimson_theme()

-- ========================================================================== --
--  Essential Keymaps                                                         --
-- ========================================================================== --
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })

-- Move selected lines up/down in Visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep cursor centered on page jumps & search
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- ========================================================================== --
--  Minimal Pure Crimson "THOR" Start Screen (Zero Plugin Overhead)           --
-- ========================================================================== --
opt.shortmess:append("I") -- Disable default Neovim intro message

vim.api.nvim_set_hl(0, "DashHeader",  { fg = "#ff3b5c", bold = true })
vim.api.nvim_set_hl(0, "DashKey",     { fg = "#f5d0a9", bold = true })
vim.api.nvim_set_hl(0, "DashDesc",    { fg = "#f2e6e9" })
vim.api.nvim_set_hl(0, "DashFooter",  { fg = "#7a5c64", italic = true })

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        -- Only show dashboard when opening `nvim` with no file arguments
        if vim.fn.argc() > 0 or vim.api.nvim_buf_get_name(0) ~= "" then
            return
        end

        local buf = vim.api.nvim_get_current_buf()
        vim.bo[buf].buftype = "nofile"
        vim.bo[buf].bufhidden = "wipe"
        vim.bo[buf].swapfile = false
        vim.bo[buf].modifiable = true
        vim.wo.number = false
        vim.wo.relativenumber = false
        vim.wo.cursorline = false
        vim.wo.signcolumn = "no"

        local banner = {
            "████████╗██╗  ██╗ ██████╗ ██████╗ ",
            "╚══██╔══╝██║  ██║██╔═══██╗██╔══██╗",
            "   ██║   ███████║██║   ██║██████╔╝",
            "   ██║   ██╔══██║██║   ██║██╔══██╗",
            "   ██║   ██║  ██║╚██████╔╝██║  ██║",
            "   ╚═╝   ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝",
        }

        local menu = {
            "",
            "[f]  Find File",
            "[g]  Live Grep",
            "[e]  File Explorer",
            "[n]  New File",
            "[c]  Edit Config",
            "[q]  Quit",
            "",
            "arch linux • oxwm • pure crimson",
        }

        -- Center lines horizontally & vertically
        local win_h = vim.api.nvim_win_get_height(0)
        local win_w = vim.api.nvim_win_get_width(0)
        local total_lines = #banner + #menu
        local top_pad = math.max(1, math.floor((win_h - total_lines) / 2))

        local lines = {}
        for _ = 1, top_pad do table.insert(lines, "") end

        local function center(str)
            local pad = math.max(0, math.floor((win_w - vim.fn.strdisplaywidth(str)) / 2))
            return string.rep(" ", pad) .. str
        end

        for _, l in ipairs(banner) do table.insert(lines, center(l)) end
        for _, l in ipairs(menu)   do table.insert(lines, center(l)) end

        vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

        -- Apply Pure Crimson & Charcoal highlights
        for i = 1, #banner do
            vim.api.nvim_buf_add_highlight(buf, -1, "DashHeader", top_pad + i - 1, 0, -1)
        end
        for i = 2, 7 do
            local row = top_pad + #banner + i - 1
            local line = lines[row + 1]
            local s, e = line:find("%[.%]")
            if s then
                vim.api.nvim_buf_add_highlight(buf, -1, "DashKey", row, s - 1, e)
                vim.api.nvim_buf_add_highlight(buf, -1, "DashDesc", row, e, -1)
            end
        end
        vim.api.nvim_buf_add_highlight(buf, -1, "DashFooter", top_pad + #banner + #menu - 1, 0, -1)

        vim.bo[buf].modifiable = false

        -- Single-key shortcuts on the home screen
        local kopts = { buffer = buf, silent = true }
        vim.keymap.set("n", "f", "<cmd>Telescope find_files<CR>", kopts)
        vim.keymap.set("n", "g", "<cmd>Telescope live_grep<CR>", kopts)
        vim.keymap.set("n", "e", "<cmd>Oil<CR>", kopts)
        vim.keymap.set("n", "n", "<cmd>enew<CR>", kopts)
        vim.keymap.set("n", "c", "<cmd>e $MYVIMRC<CR>", kopts)
        vim.keymap.set("n", "q", "<cmd>q<CR>", kopts)
    end,
})

-- ========================================================================== --
--  Bootstrap lazy.nvim (Minimal Plugin Manager)                              --
-- ========================================================================== --
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- 1. Oil.nvim: Edit your filesystem like a normal Vim buffer (fast & minimal)
    {
        "stevearc/oil.nvim",
        keys = {
            { "-", "<cmd>Oil<CR>", desc = "Open parent directory" },
            { "<leader>e", "<cmd>Oil<CR>", desc = "File explorer" },
        },
        opts = {
            view_options = { show_hidden = true },
            keymaps = { ["q"] = "actions.close" },
        },
    },

    -- 2. Telescope: Fuzzy finder for files, live grep, and buffers
    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
            { "<leader>fg", "<cmd>Telescope live_grep<CR>",  desc = "Search text (grep)" },
            { "<leader>fb", "<cmd>Telescope buffers<CR>",    desc = "Open buffers" },
            { "<leader>fh", "<cmd>Telescope help_tags<CR>",  desc = "Help tags" },
        },
        opts = {
            defaults = {
                prompt_prefix = " > ",
                selection_caret = "▶ ",
                borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
            },
        },
    },

    -- 3. Autopairs: Auto-close brackets and quotes
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },

    -- 4. Gitsigns: Subtle Git diff markers in the gutter
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            signs = {
                add          = { text = "│" },
                change       = { text = "│" },
                delete       = { text = "_" },
                topdelete    = { text = "‾" },
                changedelete = { text = "~" },
            },
        },
    },

    -- 5. Mini.statusline: Featherweight status bar (zero bloat)
    {
        "echasnovski/mini.statusline",
        event = "VeryLazy",
        opts = { use_icons = true },
    },
}, {
    ui = { border = "single" },
    performance = {
        rtp = {
            disabled_plugins = {
                "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin", "netrwPlugin",
            },
        },
    },
})

