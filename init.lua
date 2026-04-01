vim.g.mapleader = ' '
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })
vim.keymap.set('n', '<leader>pv' , vim.cmd.Ex)

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.ignorecase = true
vim.opt.winborder = 'rounded'

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.api.nvim_set_keymap("i", "jj", "<Esc>", { noremap = false })
vim.api.nvim_set_keymap("i", "jk", "<Esc>", { noremap = false })

-- Center screen when scrolling
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center' })
-- Center screen when searching
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search result and center' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search result and center' })


-- Show diagnostic under cursor in floating window
vim.keymap.set('n', '<leader>g', vim.diagnostic.open_float, { desc = 'Show diagnostic' })
-- Toggle diagnostic display (show/hide line diagnostics)
vim.keymap.set('n', '<leader>gt', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = 'Toggle diagnostics' })

vim.pack.add ({
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/mason-org/mason.nvim' },
	{ src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
	{ src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
	{ src = 'https://github.com/ellisonleao/gruvbox.nvim'},
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
	--telescope & harpoon 
	{ src = 'https://github.com/nvim-telescope/telescope.nvim' },
	{ src = 'https://github.com/nvim-lua/plenary.nvim' },
	{ src = 'https://github.com/theprimeagen/harpoon' },
	{ src = 'https://github.com/ThePrimeagen/vim-be-good' },
})

require('nvim-treesitter').install {
    "bash",
    "yaml",
    "java",
    "python",
    "ruby",
    "html", "css",
    "scss",
    "javascript",
    "typescript",
    "json",
    "lua",
  }

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "python", "javascript", "rust", "html", "css" },
  callback = function()
    vim.treesitter.start()
  end,
})

require("gruvbox").setup({
    terminal_colors = true,
    undercurl = true,
    bold = false,
    italic = {
        strings = true,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
    },
    strikethrough = true,
    invert_selection = false,
    invert_signs = false,
    invert_tabline = false,
    invert_intend_guides = false,
    inverse = true,
		transparent_mode = true,
    contrast = "hard", -- "soft", "medium" or "hard"
})
vim.cmd("colorscheme gruvbox")
require('mason').setup()
require('mason-lspconfig').setup()
require('mason-tool-installer').setup({
	ensure_installed = {
		"lua_ls",
	  "pyright",
		"stylua",
		"ruff",
    "basedpyright",
    "css-lsp",
    "emmet-language-server",
    "html-lsp",
    "jdtls",
    "lua-language-server",
    "prettier",
    "pyright",
    "ruff",
    "stylua",
    "vtsls",
	}
})

vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT',
			},
			diagnostics = {
				globals = {
					'vim',
					'require'
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})


--fzf and harpoon

require('telescope').setup({
	dependencies = {
		'nvim-lua/plenary.nvim',
		{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	},
  defaults = {
  },
  extensions = {
    fzf = {
      fuzzy = true,
      override_generic_sorter = true,
      override_file_sorter = true,
      case_mode = "smart_case",
    }
  }
})
-- Basic keymaps
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })



vim.keymap.set("n", "<leader>a", ':lua require("harpoon.ui").toggle_quick_menu()<CR>')
vim.keymap.set("n", "<leader>e", ':lua require("harpoon.mark").add_file()<CR>')
--
vim.keymap.set("n", "<leader>1", ':lua require("harpoon.ui").nav_file(1)<CR>')
vim.keymap.set("n", "<leader>2", ':lua require("harpoon.ui").nav_file(2)<CR>')
vim.keymap.set("n", "<leader>3", ':lua require("harpoon.ui").nav_file(3)<CR>')
vim.keymap.set("n", "<leader>4", ':lua require("harpoon.ui").nav_file(4)<CR>')
vim.keymap.set("n", "<leader>5", ':lua require("harpoon.ui").nav_file(5)<CR>')

vim.keymap.set("n", "<C-j>", ':lua require("harpoon.ui").nav_next()<CR>')
vim.keymap.set("n", "<C-k>", ':lua require("harpoon.ui").nav_prev()<CR>')


--blink(autoComplete)
vim.pack.add({
	{ src = "https://github.com/Saghen/blink.cmp", version = "v1.10.1" },
})
require("blink.cmp").setup({
	keymap = { preset = 'default' },
	appearance = {
		nerd_font_variant = 'mono'
	},
	completion = { documentation = { auto_show = true } },
	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	},
	menu = {
		border = "rounded",  -- Adds rounded border to completion menu
		draw = { gap = 2 },  -- Adds spacing between menu items
	},
	fuzzy = { implementation = "prefer_rust" }
})
-- Set after your theme and blink.cmp are loaded
vim.api.nvim_set_hl(0, 'BlinkCmpMenuSelection', { bg = '#3c3836' })   -- Gruvbox dark gray for selection
vim.api.nvim_set_hl(0, 'BlinkCmpLabelMatch', { fg = '#fabd2f', bold = true }) -- Gruvbox yellow for matching text
