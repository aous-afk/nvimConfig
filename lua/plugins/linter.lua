return {
	"mfussenegger/nvim-lint",
	dependencies = {
	},

	event = {
		"BufReadPre",
		"BufNewFile",
	},
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			typescript = { "eslint_d" },
			dockerfile = { "hadolint" },
			sh = { "shellcheck" },
			c = { "clangtidy" },
			yaml = { "yamllint" },
			["yaml.ansible"] = { "ansible_lint" }, -- Only for Ansible files
			-- yaml = {"ansible-lint"}
			cpp = { "clangtidy" },
		}
		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
		lint.linters.ansible_lint.cwd = function()
			return vim.fn.getcwd() -- or vim.fs.root(0, ".git") to always use project root regardless of nvim's cwd
		end
		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = lint_augroup,
			callback = function()
				lint.try_lint()
			end,
		})

		vim.keymap.set("n", "<leader>ll", function()
			lint.try_lint()
		end, { desc = "Trigger linting for current file" })
	end,
}
