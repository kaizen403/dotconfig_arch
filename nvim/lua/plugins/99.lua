-- ThePrimeagen's 99 - AI Agent for Neovim
-- Requires: OpenCode installed and configured
return {
	{
		"saghen/blink.cmp",
		optional = true,
		dependencies = {
			{ "saghen/blink.compat", version = "*", lazy = true, opts = { impersonate_nvim_cmp = true } },
		},
		opts = function(_, opts)
			opts.sources = opts.sources or {}
			opts.sources.default = opts.sources.default or { "lsp", "path", "snippets", "buffer" }
			if not vim.tbl_contains(opts.sources.default, "99") then
				table.insert(opts.sources.default, "99")
			end

			opts.sources.providers = opts.sources.providers or {}
			opts.sources.providers["99"] = {
				name = "99",
				module = "blink.compat.source",
			}
		end,
	},
	{
		"ThePrimeagen/99",
		event = "VeryLazy", -- Load after cmp is ready
		dependencies = {
			"saghen/blink.compat",
		},
		config = function()
			local _99 = require("99")

			-- Get project name for debug logs
			local cwd = vim.uv.cwd()
			local basename = vim.fs.basename(cwd)

			_99.setup({
				-- Debug logging (optional - comment out if not needed)
				logger = {
					level = _99.DEBUG,
					path = "/tmp/" .. basename .. ".99.debug",
					print_on_error = true,
				},

				-- Skill/rule completion with nvim-cmp
				completion = {
					-- custom_rules = { "~/.config/nvim/99-rules/" }, -- Add custom rules here
					source = "blink",
				},

				-- Auto-include AGENT.md files from parent directories
				md_files = {
					"AGENT.md",
					"AGENTS.md",
				},
			})

			-- Keybindings under <leader>9 prefix
			-- Fill in function body (cursor inside function)
			vim.keymap.set("n", "<leader>9f", function()
				_99.fill_in_function()
			end, { desc = "99: Fill in function" })

			-- Visual selection - send to AI for modification
			vim.keymap.set("v", "<leader>9v", function()
				_99.visual()
			end, { desc = "99: Visual AI edit" })

			-- Stop all pending AI requests
			vim.keymap.set("n", "<leader>9s", function()
				_99.stop_all_requests()
			end, { desc = "99: Stop all requests" })

			-- View logs for debugging
			vim.keymap.set("n", "<leader>9l", function()
				_99.view_logs()
			end, { desc = "99: View logs" })

			-- Navigate through request logs
			vim.keymap.set("n", "<leader>9[", function()
				_99.prev_request_logs()
			end, { desc = "99: Previous logs" })

			vim.keymap.set("n", "<leader>9]", function()
				_99.next_request_logs()
			end, { desc = "99: Next logs" })
		end,
	},
}
