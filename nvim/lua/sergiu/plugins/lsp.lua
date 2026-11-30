require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"tree-sitter-cli",
		"lua-language-server",
		"prettier",
		"prettierd",
		"shellcheck",
		"shfmt",
		"stylua",
		"codelldb",
		"tflint",
		"debugpy",
		"ruff",
		"black",
		"isort",
	},
	auto_update = false,
	run_on_start = true,
})

local capabilities = {
	workspace = {
		fileOperations = {
			didRename = true,
			willRename = true,
		},
	},
}
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(capabilities),
})

vim.lsp.enable({
	"oxlint",
	"lua_ls",
	"rust_analyzer",
	-- "terraformls",
	"basedpyright",
	-- "marksman",
	-- "jsonls",
	-- "yamlls",
})
