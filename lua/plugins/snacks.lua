return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		picker = {
			enabled = true,
			sources = {
				explorer = {
					layout = { position = "left", width = 35 },
					hidden = true,
					ignored = true,
				},
				files = { hidden = true, ignored = true },
				grep = { hidden = true, ignored = true },
			},
		},
		explorer = { enabled = true },
		lazygit = { enabled = true },
		terminal = { enabled = true },
		indent = { enabled = true },
		bufdelete = { enabled = true },
		dashboard = require("plugins.snacks-configs.dashboard"),
		bigfile = require("plugins.snacks-configs.bigfile"),
		image = require("plugins.snacks-configs.image"),
		input = require("plugins.snacks-configs.input"),
		notifier = require("plugins.snacks-configs.notifier"),
		scope = require("plugins.snacks-configs.scope"),
		scroll = require("plugins.snacks-configs.scroll"),
		statuscolumn = require("plugins.snacks-configs.statuscolumn"),
		words = require("plugins.snacks-configs.words"),
	},
	config = function(_, opts)
		require("snacks").setup(opts)

		-- اجعل البحث (fd) لا يستثني .git
		local files = require("snacks.picker.source.files")
		local orig_get_cmd = files.get_cmd
		files.get_cmd = function(cmd)
			local c, args = orig_get_cmd(cmd)
			if args then
				for i = #args - 1, 1, -1 do
					if args[i] == "-E" and args[i + 1] == ".git" then
						table.remove(args, i + 1)
						table.remove(args, i)
					end
				end
			end
			return c, args
		end

		-- Override picker highlights for better contrast.
		-- These must be set at runtime since theme engines (base46)
		-- don't intercept highlights defined after colorscheme loads.
		local hl = vim.api.nvim_set_hl
		hl(0, "SnacksPickerNormal",   { link = "Normal" })
		hl(0, "SnacksPickerMatch",    { link = "Type" })
		hl(0, "SnacksPickerMatchRoot",{ link = "Type" })
		hl(0, "SnacksPickerPrompt",   { link = "Type" })
		hl(0, "SnacksPickerDir",      { link = "SpecialKey" })
		hl(0, "SnacksPickerList",     { link = "Normal" })
		hl(0, "SnacksPickerListCursorLine", { link = "CursorLine" })
	end,
}
