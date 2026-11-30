if vim.loader then
	vim.loader.enable()
end

_G.Sergiu = require("sergiu.utils")

require("sergiu.config.options")
require("sergiu.config.keymaps")
require("sergiu.config.autocmds")
require("sergiu.config.commands")
require("sergiu.config.workrounds")
require("sergiu.plugins")
