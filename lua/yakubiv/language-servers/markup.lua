local lsp = require "yakubiv.language-servers"

lsp.ensure_installed {
	"html",
	"ltex_plus",
	"emmet_ls",
}

lsp.html.setup {
	autoCreateQuotes = false,
	-- completion.attributeDefaultValue = "doublequotes",
	format = {
		wrapLineLength = 80,
	},
}

lsp.ltex_plus.setup {
	-- LTeX LS nests its settings under an object
	ltex = {
		language = "en-GB",
	},
}

lsp.ltex_plus:extend {
	flags = { debounce_text_changes = 2000 },
}
