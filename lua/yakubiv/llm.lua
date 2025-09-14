local plugins = require "yakubiv.plugins"

plugins.copilot.setup {
	copilot_enabled = false,
}

plugins.codecompanion.setup {
	strategies = {
		chat = {
			adapter = "copilot",

			roles = {
				llm = function(adapter)
					return adapter.formatted_name
				end,
				user = "Viktor Yakubiv",
			},

			opts = {
				completion_provider = "cmp",
			},
		},

		inline = {
			adapter = "copilot",
		},

		cmd = {
			adapter = "copilot",
		},
	},
}

plugins.render_markdown:extend {
	ft = { "markdown", "codecompanion" },
	opts = {
		file_types = { "markdown", "codecompanion" },
	},
}

-- Enable Copilot only for work
vim.api.nvim_create_autocmd("BufEnter", {
	pattern = "*",
	callback = function()
		local filepath = vim.api.nvim_buf_get_name(0)
		local status = filepath:find "/archipelo/" ~= nil
		vim.b.copilot_enabled = status
	end,
})
