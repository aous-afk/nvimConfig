return {
	{
		"kndndrj/nvim-dbee",
		dependencies = {
			"MunifTanjim/nui.nvim",
		},
		build = function()
			-- Install tries to automatically detect the install method.
			-- if it fails, try calling it with one of these parameters:
			--    "curl", "wget", "bitsadmin", "go"
			require("dbee").install()
		end,
		config = function()
			-- connections come from $DBEE_CONNECTIONS (set per machine in ~/.zshrc.local)
			-- and from connections added in the UI (persistence.json); none hardcoded here
			require("dbee").setup{
				sources = {
					require("dbee.sources").EnvSource:new("DBEE_CONNECTIONS"),
					require("dbee.sources").FileSource:new(vim.fn.stdpath("cache") .. "/dbee/persistence.json"),
				},
				--[[optional config]]
			}
		end,
	}
}
