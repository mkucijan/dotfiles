return {
  { -- previous (main/modern) colorscheme; vscode Dark+
  "Mofiqul/vscode.nvim", lazy = false, priority = 1000,
    config = function()
      require("vscode").setup({ style = "dark" })
      vim.cmd.colorscheme("vscode")
    end },
  { "nvim-lualine/lualine.nvim", event = "VeryLazy", opts = { options = { theme = "auto", icons_enabled = vim.env.TERMUX_VERSION == nil } } },
  { "christoomey/vim-tmux-navigator", lazy = false },
  { "tpope/vim-fugitive", cmd = { "G", "Git", "Gdiffsplit" } },
  { "lewis6991/gitsigns.nvim", event = "BufReadPre", opts = {} },
  { url = "https://codeberg.org/andyg/leap.nvim", keys = { { "s", "<Plug>(leap)", mode = { "n", "x", "o" } } } },
  { "stevearc/oil.nvim", lazy = false, opts = {}, keys = { { "-", "<cmd>Oil<cr>" } } },
  { "ibhagwan/fzf-lua", cmd = "FzfLua", keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>" }, { "<leader>g", "<cmd>FzfLua live_grep<cr>" },
      { "<leader>b", "<cmd>FzfLua buffers<cr>" }, { "<leader>fc", "<cmd>FzfLua helptags<cr>" },
      { "<leader>fw", "<cmd>FzfLua grep_cword<cr>" } }, opts = {} },
  { "folke/trouble.nvim", cmd = "Trouble", opts = {}, keys = {
      { "<leader>mm", "<cmd>Trouble diagnostics toggle<cr>" }, { "gR", "<cmd>Trouble lsp_references toggle<cr>" } } },
  { "j-hui/fidget.nvim", event = "LspAttach", opts = {} },
  { "akinsho/toggleterm.nvim", version = "*", keys = { { "<c-t>", "<cmd>ToggleTerm<cr>", mode = { "n", "i", "t" } } }, opts = {} },
  { "saghen/blink.cmp", version = "1.*", event = "InsertEnter", opts = { keymap = { preset = "default" }, fuzzy = { implementation = "prefer_rust" } } },
  { "stevearc/conform.nvim", event = "BufWritePre", opts = {
      formatters_by_ft = { rust = { "rustfmt" }, python = { "ruff_format" }, lua = { "stylua" }, c = { "clang-format" }, cpp = { "clang-format" } },
      format_on_save = { timeout_ms = 1000, lsp_format = "fallback" } } },
  -- default server configs (cmd, filetypes) for vim.lsp.enable in config/lsp.lua
  { "neovim/nvim-lspconfig", lazy = false },
  -- main branch: no ensure_installed; install the parser list, then :TSUpdate keeps it current
  { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate",
    cond = vim.fn.executable("tree-sitter") == 1 or vim.fn.executable("cc") == 1,
    config = function()
      -- main branch leaves highlighting to Neovim: start it wherever a parser exists
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev) pcall(vim.treesitter.start, ev.buf) end,
      })
      local parsers = {
        "lua", "vim", "vimdoc", "query", "bash", "python", "javascript", "typescript", "tsx",
        "json", "yaml", "toml", "markdown", "markdown_inline", "go", "rust", "c", "cpp",
        "dockerfile", "regex", "gitcommit", "diff",
      }
      -- headless (chezmoi script, CI checks): install synchronously and fail loudly on error
      vim.api.nvim_create_user_command("TSInstallParsersSync", function()
        local ok, res = require("nvim-treesitter").install(parsers):pwait(600000)
        if not ok or res == false then vim.cmd("cq 1") end
      end, {})
      -- interactive: install missing parsers in the background; headless runs stay silent
      -- (parsers are installed by run_onchange_after_25-nvim-plugins.sh)
      if #vim.api.nvim_list_uis() > 0 then
        require("nvim-treesitter").install(parsers)
      end
    end },
}
