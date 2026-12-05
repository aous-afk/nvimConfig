return {
	{
		"scottmckendry/cyberdream.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("cyberdream").setup({
				variant = "default",
				transparent = false,
				saturation = 1,
				italic_comments = false,
				hide_fillchars = false,
				borderless_pickers = false,
				terminal_colors = true,
				cache = false,
				colors = {
					bg = "#161515",
					green = "#00ff00",
					dark = {
						magenta = "#ff00ff",
						fg = "#eeeeee",
					},
					light = {
						red = "#ff5c57",
						cyan = "#5ef1ff",
					},
				},
				extensions = {
					telescope = true,
					cmp = true,
					gitsigns = true,
					whichkey = true,
					treesitter = true,
				},
			})
		end
	},
	{
		"echasnovski/mini.icons",
		lazy = true,
		opts = {
			file = {
				[".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" },
				["devcontainer.json"] = { glyph = "", hl = "MiniIconsAzure" },
			},
			filetype = {
				dotenv = { glyph = "", hl = "MiniIconsYellow" },
			},
		},
		init = function()
			package.preload["nvim-web-devicons"] = function()
				require("mini.icons").mock_nvim_web_devicons()
				return package.loaded["nvim-web-devicons"]
			end
		end,
	},
	{
		"aous-afk/chronos.nvim",
		lazy = false, -- load at startup
		opts = {
			-- default_project = "Work",
			-- bartib_bin = "bartib",
			-- task_bin = "task",

			-- Optional: seed additional projects (merged into project cache)
			projects = nil, -- { "backend", "frontend", "Home.Kitchen" }

			-- Optional: keymap installer (opt-in)
			-- If nil, Chronos does not install any keymaps.
			-- keymaps = nil,
			-- or
			keymaps = {
				enabled = true,
				-- prefix = "m",
				-- overrides = {
				-- 	ts = { "n", "ms", function() require("chronos.actions").time_start_prompt() end, "Start time tracking" },
				-- },
				-- disable = { "pr" },
			},

		}

	},
	{
		"iamkarasik/sonarqube.nvim",
		config = function()
			require("sonarqube").setup({
				scss = {
					enabled = true
				}
			})
		end
	},
	{
		"mr-u0b0dy/crazy-coverage.nvim",
		config = function()
			require("crazy-coverage").setup({
				coverage_dirs = {
					"build/coverage",
					".coverage",
					"coverage",
					".",
				},
				project_markers = {
					".git",
					"*.sln",
					"*.csproj",
					"CMakeLists.txt",
					"Makefile",
				},
				-- summary = {
				-- 	max_files = 100,
				-- 	max_height = 60,
				-- }
				summary = {
					max_files = 200,
					max_height = 200,
					max_width = 200,
					show_files = true,
				}
				-- summary = {
				-- 	-- height = 40, -- increase this
				-- 	max_files = 100,
				-- }
			})
		end,
	},
{
  "hat0uma/csvview.nvim",
  ---@module "csvview"

  ---@type CsvView.Options
  opts = {
    parser = { comments = { "#", "//" } },
    keymaps = {

      -- Text objects for selecting fields
      textobject_field_inner = { "if", mode = { "o", "x" } },
      textobject_field_outer = { "af", mode = { "o", "x" } },
      -- Excel-like navigation:
      -- Use <Tab> and <S-Tab> to move horizontally between fields.

      -- Use <Enter> and <S-Enter> to move vertically between rows and place the cursor at the end of the field.
      -- Note: In terminals, you may need to enable CSI-u mode to use <S-Tab> and <S-Enter>.

      jump_next_field_end = { "<Tab>", mode = { "n", "v" } },

      jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
      jump_next_row = { "<Enter>", mode = { "n", "v" } },
      jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
    },
  },
  cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
},
{
"mfussenegger/nvim-ansible"
}
}
