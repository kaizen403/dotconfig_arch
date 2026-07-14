return {
  {
    "nvim-mini/mini.icons",
    opts = function(_, opts)
      opts.default = opts.default or {}
      opts.default.directory = { glyph = "" }
      opts.default.file = { glyph = "" }

      -- Override ALL built-in directory icons to classic folder glyph.
      -- Only glyph is set so each directory keeps its original highlight color.
      local classic = { glyph = "" }
      -- stylua: ignore
      opts.directory = vim.tbl_deep_extend("force", opts.directory or {}, {
        [".cache"]       = classic, [".config"]      = classic, [".git"]         = classic,
        [".github"]      = classic, [".local"]       = classic, [".vim"]         = classic,
        AppData          = classic, Applications     = classic, Desktop          = classic,
        Documents        = classic, Downloads        = classic, Favorites        = classic,
        Library          = classic, Music            = classic, Network          = classic,
        Pictures         = classic, ProgramData      = classic, Public           = classic,
        System           = classic, Templates        = classic, Trash            = classic,
        Users            = classic, Videos           = classic, Volumes          = classic,
        autoload         = classic, bin              = classic, build            = classic,
        boot             = classic, colors           = classic, compiler         = classic,
        dev              = classic, doc              = classic, docs             = classic,
        etc              = classic, ftdetect         = classic, ftplugin         = classic,
        home             = classic, indent           = classic, keymap           = classic,
        lang             = classic, lib              = classic, lsp              = classic,
        lua              = classic, media            = classic, mnt              = classic,
        ["mini.nvim"]    = classic, node_modules     = classic, nvim             = classic,
        opt              = classic, pack             = classic, parser           = classic,
        plugin           = classic, proc             = classic, queries          = classic,
        rplugin          = classic, root             = classic, sbin             = classic,
        spell            = classic, src              = classic, srv              = classic,
        snippets         = classic, syntax           = classic, tmp              = classic,
        test             = classic, tests            = classic, tutor            = classic,
        usr              = classic, var              = classic,
      })
    end,
  },

  -- Smooth scrolling
  {
    "karb94/neoscroll.nvim",
    event = "VeryLazy",
    opts = {
      mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "<C-y>", "<C-e>", "zt", "zz", "zb" },
      hide_cursor = true,
      stop_eof = true,
      respect_scrolloff = false,
      cursor_scrolls_alone = true,
      easing = "quadratic",
      pre_hook = nil,
      post_hook = nil,
      performance_mode = false,
    },
  },

  -- Inline diagnostics with pretty formatting
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    config = function()
      vim.diagnostic.config({ virtual_text = false })
      require("tiny-inline-diagnostic").setup({
        preset = "modern",
      })
    end,
  },

  -- Beautiful markdown rendering
  {
    "OXY2DEV/markview.nvim",
    lazy = false,
    submodules = false,
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
  },

  -- Dim inactive code sections
  {
    "folke/twilight.nvim",
    cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
    opts = {
      dimming = { alpha = 0.25 },
      context = 10,
      treesitter = true,
    },
  },
}
