return {
  -- Make it rain!
  {
    "eandrju/cellular-automaton.nvim",
    cmd = "CellularAutomaton",
    keys = {
      { "<leader>fml", "<cmd>CellularAutomaton make_it_rain<CR>", desc = "Make It Rain" },
    },
  },

  -- Pet cat on screen 🐈
  {
    "tamton-aquib/duck.nvim",
    keys = {
      { "<leader>dc", function() require("duck").hatch("🐈", 10) end, desc = "Hatch Cat" },
      { "<leader>dk", function() require("duck").cook() end, desc = "Cook Cat" },
      { "<leader>da", function() require("duck").cook_all() end, desc = "Cook All Cats" },
    },
  },
}
