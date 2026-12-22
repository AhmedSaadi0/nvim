-- lua/plugins/lsp-configs/kotlin_lsp.lua
-- Official JetBrains Kotlin LSP (https://github.com/Kotlin/kotlin-lsp)
-- Requires manual install: brew install JetBrains/utils/kotlin-lsp
-- or download zip from releases, unpack, ln -s kotlin-lsp.sh ~/.local/bin/kotlin-lsp
-- Needs JAVA_HOME=jdk21 (wrap with makeWrapper or env)
-- Uses --stdio mode for Neovim (see scripts/neovim.md in kotlin-lsp repo)

return {
	cmd = { "kotlin-lsp", "--stdio" },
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
	settings = {},
}
