return {
	-- `main` requires Neovim 0.12+ (nightly); `master` is the frozen branch
	-- that supports 0.11 and the classic configs.setup() options below.
	"nvim-treesitter/nvim-treesitter",
	branch = "master",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local lang = require("cruxade.lang")
		require("nvim-treesitter.configs").setup({
			ensure_installed = lang.treesitter,
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
}
