-- lua/plugins/lsp-configs/lemminx.lua
-- XML Language Server (Eclipse LemMinx) via Mason: lemminx
-- Used for AndroidManifest.xml and layout XML

return {
	cmd = { "lemminx" },
	filetypes = { "xml" },
	root_markers = {
		"AndroidManifest.xml",
		"build.gradle",
		"build.gradle.kts",
		"settings.gradle",
		"settings.gradle.kts",
		".git",
	},
	single_file_support = true,
	settings = {},
}
