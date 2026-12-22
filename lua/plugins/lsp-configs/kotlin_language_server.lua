-- lua/plugins/lsp-configs/kotlin_language_server.lua
-- Community fwcd/kotlin-language-server (fallback for kotlin_lsp)
-- Installed via Mason: kotlin-language-server

return {
	cmd = { "kotlin-language-server" },
	filetypes = { "kotlin" },
	root_markers = {
		"settings.gradle",
		"settings.gradle.kts",
		"build.gradle",
		"build.gradle.kts",
		"pom.xml",
		"workspace.json",
		".git",
	},
	single_file_support = false,
	settings = {
		kotlin = {
			compiler = {
				jvm = {
					target = "17",
				},
			},
			trace = {
				server = "off",
			},
			linting = {
				debounceTime = 250,
			},
			completion = {
				snippets = {
					enabled = true,
				},
			},
		},
	},
	init_options = {
		storagePath = vim.fn.stdpath("cache") .. "/kotlin-language-server",
	},
}
