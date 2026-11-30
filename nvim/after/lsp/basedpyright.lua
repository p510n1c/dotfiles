---@type vim.lsp.Config
return {
	before_init = function(_, config)
		local venv = os.getenv("VIRTUAL_ENV")
		if venv then
			config.settings = config.settings or {}
			config.settings.python = config.settings.python or {}
			config.settings.python.pythonPath = venv .. "/bin/python"
		end
	end,
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "standard",
				diagnosticMode = "openFilesOnly",
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
				diagnosticSeverityOverrides = {
					reportUnusedImport = "information",
					reportUnusedVariable = "information",
				},
			},
		},
	},
	on_attach = function(client, bufnr)
		if client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
		end
	end,
}
