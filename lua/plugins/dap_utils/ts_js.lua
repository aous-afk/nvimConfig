local M = {}

local skip = { "<node_internals>/**", "**/node_modules/**" }

local ts_js_configs = {
	-- Simple: launch current file with node
	{
		type = "pwa-node",
		request = "launch",
		name = "Launch file (node)",
		program = "${file}",
		cwd = "${workspaceFolder}",
		skipFiles = skip,
	},

	-- TS via ts-node (CJS)
	{
		type = "pwa-node",
		request = "launch",
		name = "TS: Launch file (ts-node CJS)",
		cwd = "${workspaceFolder}",
		runtimeExecutable = "node",
		runtimeArgs = { "-r", "ts-node/register/transpile-only" },
		args = { "${file}" },
		sourceMaps = true,
		resolveSourceMapLocations = { "**", "!**/node_modules/**" },
		skipFiles = skip,
	},

	-- Attach to already running node --inspect
	{
		type = "pwa-node",
		request = "attach",
		name = "Attach to process",
		processId = require("dap.utils").pick_process,
		cwd = "${workspaceFolder}",
		skipFiles = skip,
	},
}

local angular_configs = {
	{
		type = "pwa-chrome",
		request = "launch",
		name = "Angular: Brave (launch)",
		-- url = "http://localhost:4200",
		webRoot = "${workspaceFolder}",
		-- IMPORTANT: make sure this matches your actual binary
		runtimeExecutable = "brave",  -- or "brave" ONLY if `which brave` works
		sourceMaps = true,
		resolveSourceMapLocations = {
			"src/**/*.ts",
			"src/**/*.js",
			"!**/node_modules/**",
		},
	},
	{
		type = "pwa-chrome",
		request = "attach",
		name = "Angular: Brave (attach 9222)",
		port = 9222,
		webRoot = "${workspaceFolder}",
		url = "http://localhost:4200",
		sourceMaps = true,
		resolveSourceMapLocations = {
			"src/**/*.ts",
			"src/**/*.js",
			"!**/node_modules/**",
		},
	},
	{
		type = "chrome",
		request = "launch",
		name = "Launch Chrome against localhost",
		runtimeExecutable = "google-chrome-stable",
		url = "http://localhost:4200",
		webRoot= "${workspaceFolder}/",
		breakOnLoad = true,
		sourceMaps = true,
		--       sourceMapPathOverrides = {
		--   "*" = "${webRoot}/*"
		-- }
	}
}

function M.setup_adapter(dap)
  -- js-debug-adapter from Mason: server adapter
  local function make_adapter()
    return {
      type = "server",
      host = "::1",           -- js-debug usually binds on IPv6 loopback
      port = "${port}",
      executable = {
        command = "js-debug-adapter",  -- Mason shim
        args = { "${port}" },
      },
    }
  end
  local function make_chrom_adapter()
    return {
      type = "server",
      host = "::1",           -- js-debug usually binds on IPv6 loopback
      port = "${port}",
      executable = {
        command = "chrome-debug-adapter",  -- Mason shim
        args = { " --remote-debugging-port=9222 --user-data-dir=/tmp/brave-angular-debug http://localhost:4200 ${port}" },
      },
    }
  end

  -- dap.adapters["pwa-node"]   = make_adapter()
  dap.adapters["pwa-chrome"] = make_adapter()
  dap.adapters["chrome"] = make_chrom_adapter()

dap.configurations.typescript = vim.list_extend(ts_js_configs, angular_configs)
  dap.configurations.javascript = vim.list_extend(ts_js_configs, angular_configs)

end

return M
