local plug = { "mfussenegger/nvim-dap" }

function plug.config()
  local dap = require("dap")
  local map = require("helpers.keys").dap_map

  -- LÖVE / Lua
  local lua_dbg = vim.fn.stdpath("data"):gsub("/nvim$", "") .. "/dap/local-lua-debugger-vscode"
  dap.adapters["local-lua"] = {
    type = "executable",
    command = "node",
    args = { lua_dbg .. "/extension/debugAdapter.js" },
    enrich_config = function(config, on_config)
      local final = vim.deepcopy(config)
      final.extensionPath = final.extensionPath or lua_dbg
      on_config(final)
    end,
  }
  dap.configurations.lua = {
    {
      name = "Debug LÖVE game",
      type = "local-lua",
      request = "launch",
      cwd = function()
        return vim.fs.root(0, "main.lua") or vim.fn.getcwd()
      end,
      program = { command = "love" },
      args = { "." },
      scriptRoots = { "." },
    },
  }

  map("n", "<leader>bb", dap.toggle_breakpoint, "Debug: toggle breakpoint")
  map("n", "<leader>bc", dap.continue, "Debug: start / continue")
  map("n", "<leader>bo", dap.step_over, "Debug: step over")
  map("n", "<leader>bi", dap.step_into, "Debug: step into")
  map("n", "<leader>bu", dap.step_out, "Debug: step out")
  map("n", "<leader>bq", dap.terminate, "Debug: stop")
end

-- function plug.config()
-- local dap = require("dap")

-- Windows
-- dap.adapters.coreclr = {
-- 	type = "executable",
-- 	command = os.getenv("USERPROFILE") .. "/scoop/apps/netcoredbg/current/netcoredbg.exe",
-- 	args = { "--interpreter=vscode" },
-- }
-- dap.configurations.cs = {
-- 	{
-- 		type = "coreclr",
-- 		name = "launch - netcoredbg",
-- 		request = "launch",
-- 		program = function()
-- 			return vim.fn.input("Path to dll", vim.fn.getcwd() .. "/bin/Debug/", "file")
-- 		end,
-- 	},
-- }
-- end

return plug
