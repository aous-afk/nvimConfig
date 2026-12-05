vim.cmd([[
hi @lsp.type.variable.cs guifg=LightBlue
hi @lsp.type.extensionMethodName.cs guifg=LightYellow
]])

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		dependencies = {
			"LiadOz/nvim-dap-repl-highlights",
			"nvim-treesitter/nvim-treesitter-textobjects",
		},
		config = function()
			require("nvim-dap-repl-highlights").setup()

			-- map dap-repl filetype -> dap_repl parser name
			vim.treesitter.language.register("dap_repl", "dap-repl")

			-- main branch: setup() only takes install_dir; parsers are installed explicitly.
			-- install() is async and skips parsers that are already installed.
			require("nvim-treesitter").install({
				"c",
				"lua",
				"vim",
				"vimdoc",
				"query",
				"markdown",
				"markdown_inline",
				"typescript",
				"javascript",
				"c_sharp",
				"superhtml",
				"css",
				"json",
				"yaml",
				"dap_repl",
			})

			-- highlight + indent: main branch does not enable these itself
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					local buf = args.buf
					local ft = vim.bo[buf].filetype

					local max_filesize = 100 * 1024 -- 100 KB
					local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
					if ok and stats and stats.size > max_filesize then
						return
					end

					if ft == "help" or ft == "vimdoc" then
						return
					end

					-- treesitter indent: only if a parser started, and not for C# (indents badly)
					local no_indent = { "cs" }
					if pcall(vim.treesitter.start) and not vim.list_contains(no_indent, ft) then
						vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})

			require("nvim-treesitter-textobjects").setup()

			local sel = require("nvim-treesitter-textobjects.select")

			local maps = {
				{ "af", "@function.outer",  "Select outer function" },
				{ "if", "@function.inner",  "Select inner function" },
				{ "ac", "@class.outer",     "Select outer class" },
				{ "ic", "@class.inner",     "Select inner class" },
				{ "aa", "@parameter.outer", "Select outer parameter" },
				{ "ia", "@parameter.inner", "Select inner parameter" },
			}

			for _, map in ipairs(maps) do
				vim.keymap.set({ "x", "o" }, map[1], function()
					sel.select_textobject(map[2], "textobjects")
				end, { desc = map[3] })
			end
		end,
	},
}
