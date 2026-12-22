-- lua/plugins/lsp-configs/gradle_ls.lua
-- Gradle Language Server (vscode-gradle) via Mason: gradle-language-server

return {
	cmd = { "gradle-language-server" },
	filetypes = { "groovy" },
	root_markers = {
		"settings.gradle",
		"settings.gradle.kts",
		"build.gradle",
		"build.gradle.kts",
		".git",
	},
	single_file_support = false,
	settings = {},
}
