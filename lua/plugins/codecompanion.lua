return {
  "olimorris/codecompanion.nvim",
  init = function()
    require("utils.codecompanion-notification").init()
    require("utils.codecompanion-spinner"):init()
  end,
  opts = {
    display = {
      diff = {
        enabled = true,
        layout = "vertical", -- vertical|horizontal split for default provider
        provider = "mini_diff", -- default|mini_diff
      },
      markdown = {
        renderer = "render-markdown", -- use render-markdown.nvim for markdown rendering
      },
      chat = {
        intro_message = "Welcome back My Master ✨! Press ? for options",
        window = {
          width = 0.3,
        },
      },
    },
    -- adapters = {
    --   copilot = function()
    --     return require("codecompanion.adapters").extend("copilot", {
    --       schema = {
    --         model = {
    --           --default = "claude-sonnet-4",
    --           default = "gpt-4.1",
    --         },
    --       },
    --     })
    --   end,
    -- },
    strategies = {
      chat = {
        adapter = "copilot",
        model = "gpt-4.1",
        keymaps = {
          send = {
            callback = function(chat)
              vim.cmd("stopinsert")
              chat:submit()
              chat:add_buf_message({ role = "llm", content = "" })
            end,
            index = 1,
            description = "Send",
          },
        },
      },
      inline = {
        adapter = "copilot",
        model = "gpt-4.1",
      },
      agent = {
        adapter = "copilot",
        model = "gpt-4.1",
      },
    },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
}
