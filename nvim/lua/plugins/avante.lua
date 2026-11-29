return {
  "yetone/avante.nvim",
  -- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
  -- ⚠️ must add this setting! ! !
  build = vim.fn.has("win32") ~= 0
      and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
      or "make",
  event = "VeryLazy",
  version = false, -- Never set this value to "*"! Never!
  ---@module 'avante'
  ---@type avante.Config
  opts = {
    -- add any opts here
    -- this file can contain specific instructions for your project
    instructions_file = "avante.md",
    -- for example
    -- Use Claude Code's existing login and token management.
    provider = "claude-code",
    providers = {
      claude = {
        endpoint = "https://api.anthropic.com",
        auth_type = "max",
        model = "claude-sonnet-4-5-20250929",
        timeout = 30000,
          extra_request_body = {
            temperature = 0.75,
            max_tokens = 64000,
          },
      }
    },
      acp_providers = {
        ["gemini-cli"] = {
          command = "gemini",
          args = { "--experimental-acp" },
          env = {
            NODE_NO_WARNINGS = "1",
            GEMINI_API_KEY = os.getenv("GEMINI_API_KEY"),
          },
        },
        ["claude-code"] = {
          command = "npx",
          args = { "--yes", "@agentclientprotocol/claude-agent-acp@0.113.0" },
          env = {
            NODE_NO_WARNINGS = "1",
            -- Avante's ACP launcher only forwards explicitly listed variables.
            HOME = os.getenv("HOME"),
            USER = os.getenv("USER"),
            CLAUDE_CODE_EXECUTABLE = vim.fn.exepath("claude"),
            ACP_PERMISSION_MODE = "default",
          },
        },
        ["goose"] = {
          command = "goose",
          args = { "acp" },
        },
        ["codex"] = {
          command = "codex-acp",
          env = {
            NODE_NO_WARNINGS = "1",
          },
        },
      },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    --- The below dependencies are optional,
    "nvim-mini/mini.pick", -- for file_selector provider mini.pick
    "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
    "hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
    "ibhagwan/fzf-lua", -- for file_selector provider fzf
    "stevearc/dressing.nvim", -- for input provider dressing
    "folke/snacks.nvim", -- for input provider snacks
    "nvim-tree/nvim-web-devicons", -- or echasnovski/mini.icons
    --- "zbirenbaum/copilot.lua", -- for providers='copilot'
    {
      -- support for image pasting
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        -- recommended settings
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = {
            insert_mode = true,
          },
          -- required for Windows users
          use_absolute_path = true,
        },
      },
      config = function(_, opts)
        require("img-clip").setup(opts)

        -- Workaround for HakonHarnes/img-clip.nvim: pasting a URL containing
        -- percent-encoded characters (e.g. %20) crashes with "invalid capture
        -- index", because the URL is used unescaped as a gsub replacement in
        -- markup.get_template. Escape % for non-file-path input (URLs); the
        -- file-path branch already escapes it internally.
        local markup = require("img-clip.markup")
        local get_template = markup.get_template
        markup.get_template = function(input, is_file_path)
          if input and not is_file_path then
            input = input:gsub("%%", "%%%%")
          end
          return get_template(input, is_file_path)
        end
      end,
    },
    {
      -- Make sure to set this up properly if you have lazy=true
      'MeanderingProgrammer/render-markdown.nvim',
      opts = {
        file_types = { "markdown", "Avante" },
      },
      ft = { "markdown", "Avante" },
    },
  },
}
