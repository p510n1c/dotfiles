local dap = require("dap")
local dapui = require("dapui")
local dap_python = require("dap-python")

-- 2. Configurarea (echivalentul funcției `config` din lazy.nvim)
local dap = require("dap")
local dapui = require("dapui")
local dap_python = require("dap-python")

-- Setup DAP UI with default configuration
dapui.setup()

-- Setup Python debugger
dap_python.setup("python") -- Uses system python or venv

-- Python configurations
dap.configurations.python = {
	{
		type = "python",
		request = "launch",
		name = "Launch file",
		program = "${file}",
		pythonPath = function()
			local venv = os.getenv("VIRTUAL_ENV")
			if venv then
				return venv .. "/bin/python"
			else
				return "/usr/bin/python3"
			end
		end,
	},
	{
		type = "python",
		request = "launch",
		name = "Launch file with arguments",
		program = "${file}",
		args = function()
			local args_string = vim.fn.input("Arguments: ")
			return vim.split(args_string, " +")
		end,
		pythonPath = function()
			local venv = os.getenv("VIRTUAL_ENV")
			if venv then
				return venv .. "/bin/python"
			else
				return "/usr/bin/python3"
			end
		end,
	},
	{
		type = "python",
		request = "launch",
		name = "Debug pytest",
		module = "pytest",
		args = { "${file}", "-v" },
	},
}

table.insert(dap.configurations.python, {
	type = "python",
	request = "attach",
	name = "Attach: FastAPI (debugpy :5678)",
	connect = {
		host = "127.0.0.1",
		port = 5678,
	},
	justMyCode = true,
	pathMappings = {
		{
			localRoot = vim.fn.getcwd(),
			remoteRoot = ".", -- Completează cu restul configurației tale de aici în jos
		},
	},
})
