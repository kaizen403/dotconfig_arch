return {
	-- Create annotations with one keybind, and jump your cursor in the inserted annotation
	{
		"danymat/neogen",
		keys = {
			{
				"<leader>cc",
				function()
					-- Added ({}) to ensure we're passing a valid table argument
					require("neogen").generate({})
				end,
				desc = "Neogen Comment",
			},
		},
		opts = { snippet_engine = "luasnip" },
	},

	-- Incremental rename
	{
		"smjonas/inc-rename.nvim",
		cmd = "IncRename",
		config = true,
	},

	-- Refactoring tool
	{
		"ThePrimeagen/refactoring.nvim",
		keys = {
			{
				"<leader>r",
				function()
					-- Added ({}) to ensure we're passing a valid table argument
					require("refactoring").select_refactor({})
				end,
				mode = "v",
				noremap = true,
				silent = true,
				expr = false,
			},
		},
		opts = {},
	},

	-- Go forward/backward with square brackets
	{
		"echasnovski/mini.bracketed",
		event = "BufReadPost",
		config = function()
			local bracketed = require("mini.bracketed")
			bracketed.setup({
				file = { suffix = "" },
				window = { suffix = "" },
				quickfix = { suffix = "" },
				yank = { suffix = "" },
				treesitter = { suffix = "n" },
			})
		end,
	},

	-- Copilot and copilot-cmp
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		config = function()
			require("copilot").setup({
				suggestion = { enabled = true },
				panel = { enabled = true },
			})
		end,
	},

	-- Copilot Chat
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		branch = "canary",
		dependencies = {
			{ "zbirenbaum/copilot.lua" },
			{ "nvim-lua/plenary.nvim" },
		},
		event = "VeryLazy",
		keys = {
			{ "<leader>ac", "<cmd>CopilotChatToggle<cr>", desc = "Toggle Copilot Chat" },
			{ "<leader>ae", "<cmd>CopilotChatExplain<cr>", desc = "Explain Code", mode = { "n", "v" } },
			{ "<leader>at", "<cmd>CopilotChatTests<cr>", desc = "Generate Tests", mode = { "n", "v" } },
			{ "<leader>af", "<cmd>CopilotChatFix<cr>", desc = "Fix Code", mode = { "n", "v" } },
			{ "<leader>ao", "<cmd>CopilotChatOptimize<cr>", desc = "Optimize Code", mode = { "n", "v" } },
			{ "<leader>ad", "<cmd>CopilotChatDocs<cr>", desc = "Generate Docs", mode = { "n", "v" } },
			{ "<leader>ar", "<cmd>CopilotChatReview<cr>", desc = "Review Code", mode = { "n", "v" } },
			{
				"<leader>aa",
				function()
					local input = vim.fn.input("Ask Copilot: ")
					if input ~= "" then
						require("CopilotChat").ask(input)
					end
				end,
				desc = "Ask Copilot",
				mode = { "n", "v" },
			},
			{
				"<leader>am",
				function()
					local models = { "gpt-4", "gpt-3.5-turbo", "claude-3.5-sonnet" }
					vim.ui.select(models, {
						prompt = "Select Model:",
					}, function(choice)
						if choice then
							require("CopilotChat").setup({ model = choice })
							vim.notify("Model changed to: " .. choice)
						end
					end)
				end,
				desc = "Change Copilot Model",
			},
		},
		config = function()
			require("CopilotChat").setup({
				debug = false,
				show_help = true,
				auto_insert_mode = true,
				question_header = "## User ",
				answer_header = "## Copilot ",
				model = "claude-opus-4.5",
				context = nil,
				selection = function(source)
					local select = require("CopilotChat.select")
					return select.visual(source) or select.buffer(source)
				end,
				prompts = {
					Explain = {
						prompt = "/COPILOT_EXPLAIN Write an explanation for the selected code as paragraphs of text.",
					},
					Review = {
						prompt = "/COPILOT_REVIEW Review the selected code.",
						callback = function(response, source)
							local ns = vim.api.nvim_create_namespace("copilot_review")
							local diagnostics = {}
							for line in response:gmatch("[^\r\n]+") do
								if line:find("^line=") then
									local start_line = nil
									local end_line = nil
									local message = nil
									start_line = line:match("^line=(%d+)")
									end_line = line:match("%-(%d+)")
									message = line:match(": (.*)$")
									if start_line and message then
										table.insert(diagnostics, {
											lnum = tonumber(start_line) - 1,
											end_lnum = tonumber(end_line) - 1,
											col = 0,
											message = message,
											severity = vim.diagnostic.severity.WARN,
											source = "Copilot Review",
										})
									end
								end
							end
							vim.diagnostic.set(ns, source.bufnr, diagnostics)
						end,
					},
					Fix = {
						prompt = "/COPILOT_GENERATE There is a problem in this code. Rewrite the code to show it with the bug fixed.",
					},
					Optimize = {
						prompt = "/COPILOT_GENERATE Optimize the selected code to improve performance and readability.",
					},
					Docs = {
						prompt = "/COPILOT_GENERATE Add documentation comments for the selected code.",
					},
					Tests = {
						prompt = "/COPILOT_GENERATE Generate tests for the selected code.",
					},
				},
				window = {
					layout = "vertical",
					width = 0.4,
					height = 1,
					relative = "editor",
					border = "rounded",
					title = "Copilot Chat",
				},
				mappings = {
					complete = {
						detail = "Use @<Tab> or /<Tab> for options.",
						insert = "<C-Space>",
					},
					close = {
						normal = "q",
						insert = "<C-c>",
					},
					reset = {
						normal = "<C-l>",
						insert = "<C-l>",
					},
					submit_prompt = {
						normal = "<CR>",
						insert = "<C-s>",
					},
					accept_diff = {
						normal = "<C-y>",
						insert = "<C-y>",
					},
					yank_diff = {
						normal = "gy",
					},
					show_diff = {
						normal = "gd",
					},
					show_system_prompt = {
						normal = "gp",
					},
					show_user_selection = {
						normal = "gs",
					},
				},
			})
		end,
	},

	-- Better increase/decrease
	{
		"monaqa/dial.nvim",
    -- stylua: ignore
    keys = {
      { "<C-a>", function() return require("dial.map").inc_normal() end, expr = true, desc = "Increment" },
      { "<C-x>", function() return require("dial.map").dec_normal() end, expr = true, desc = "Decrement" },
    },
		config = function()
			local augend = require("dial.augend")
			require("dial.config").augends:register_group({
				default = {
					augend.integer.alias.decimal,
					augend.integer.alias.hex,
					augend.date.alias["%Y/%m/%d"],
					augend.constant.alias.bool,
					augend.semver.alias.semver,
					augend.constant.new({ elements = { "let", "const" } }),
				},
			})
		end,
	},

	{
		"simrat39/symbols-outline.nvim",
		keys = { { "<leader>cs", "<cmd>SymbolsOutline<cr>", desc = "Symbols Outline" } },
		cmd = "SymbolsOutline",
		opts = {
			position = "right",
		},
	},
}
