local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Helper: run command in Snacks terminal or fallback to :term
local function term(cmd, desc)
	return function()
		-- Prefer Snacks.terminal if available
		local ok, snacks = pcall(require, "snacks")
		if ok and snacks.terminal then
			snacks.terminal.open(cmd, { win = { position = "bottom", height = 0.35 } })
		else
			vim.cmd("split | terminal " .. cmd)
		end
	end
end

-- Helper: find gradlew in git root or cwd
local function gradlew()
	local git_root = vim.fn.finddir(".git", ".;")
	local root = git_root ~= "" and vim.fn.fnamemodify(git_root, ":h") or vim.fn.getcwd()
	local gw = root .. "/gradlew"
	if vim.fn.executable(gw) == 1 then
		return gw
	end
	-- fallback to system gradle or ./gradlew in cwd
	if vim.fn.executable("./gradlew") == 1 then
		return "./gradlew"
	end
	return "gradle"
end

-- Gradle tasks
map("n", "<leader>agb", term(gradlew() .. " assembleDebug", "Gradle Build Debug"), vim.tbl_extend("force", opts, { desc = "Gradle: assembleDebug" }))
map("n", "<leader>agB", term(gradlew() .. " assembleRelease", "Gradle Build Release"), vim.tbl_extend("force", opts, { desc = "Gradle: assembleRelease" }))
map("n", "<leader>agc", term(gradlew() .. " clean", "Gradle Clean"), vim.tbl_extend("force", opts, { desc = "Gradle: clean" }))
map("n", "<leader>agt", term(gradlew() .. " test", "Gradle Test"), vim.tbl_extend("force", opts, { desc = "Gradle: test" }))
map("n", "<leader>agl", term(gradlew() .. " lint", "Gradle Lint"), vim.tbl_extend("force", opts, { desc = "Gradle: lint" }))
map("n", "<leader>agT", function()
	-- Pick gradle task via Snacks picker if available
	local pick_ok, snacks = pcall(require, "snacks")
	if pick_ok and snacks.picker then
		vim.ui.input({ prompt = "Gradle task: " }, function(input)
			if input and input ~= "" then
				term(gradlew() .. " " .. input, "Gradle " .. input)()
			end
		end)
	else
		term(gradlew() .. " tasks", "Gradle Tasks")()
	end
end, vim.tbl_extend("force", opts, { desc = "Gradle: run task..." }))

-- ADB integration
map("n", "<leader>adi", term("adb install -r app/build/outputs/apk/debug/app-debug.apk", "ADB Install"), vim.tbl_extend("force", opts, { desc = "ADB: install debug APK" }))
map("n", "<leader>adr", term("adb reverse tcp:8081 tcp:8081 && adb reverse tcp:5037 tcp:5037", "ADB Reverse"), vim.tbl_extend("force", opts, { desc = "ADB: reverse ports" }))
map("n", "<leader>adl", term("adb logcat --pid=$(adb shell pidof -s com.example 2>/dev/null || echo '') | rg -i --color=always 'kotlin|compose|AndroidRuntime|System.err' || adb logcat", "ADB Logcat"), vim.tbl_extend("force", opts, { desc = "ADB: logcat (filtered)" }))
map("n", "<leader>adL", term("adb logcat -c && adb logcat", "ADB Logcat Clear"), vim.tbl_extend("force", opts, { desc = "ADB: logcat clear + follow" }))
map("n", "<leader>add", term("adb devices -l", "ADB Devices"), vim.tbl_extend("force", opts, { desc = "ADB: devices" }))
map("n", "<leader>ads", function()
	vim.ui.input({ prompt = "ADB shell cmd: " }, function(input)
		if input and input ~= "" then
			term("adb shell " .. input, "ADB Shell")()
		end
	end)
end, vim.tbl_extend("force", opts, { desc = "ADB: shell..." }))
map("n", "<leader>adu", term("adb uninstall $(adb shell pm list packages | rg -o 'com\\.example\\.[^:]*' | head -1)", "ADB Uninstall"), vim.tbl_extend("force", opts, { desc = "ADB: uninstall app" }))

-- Compose / Kotlin helpers
map("n", "<leader>akf", function()
	vim.cmd("ConformInfo")
	require("conform").format({ async = true, lsp_fallback = true })
end, vim.tbl_extend("force", opts, { desc = "Kotlin: format (ktlint)" }))

map("n", "<leader>akl", term("ktlint --format \"**/*.kt\" \"**/*.kts\" 2>&1 | head -n 100", "ktlint format"), vim.tbl_extend("force", opts, { desc = "Kotlin: ktlint --format" }))
