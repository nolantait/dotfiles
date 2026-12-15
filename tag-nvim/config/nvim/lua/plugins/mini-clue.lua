-- DOCS: Keybind helper, pops up a window with all possible keybinds for a motion

return {
  {
    -- Show keymaps on partial completion at the bottom of the screen
    "nvim-mini/mini.clue",
    event = { "CursorHold", "CursorHoldI" },
    version = "*",
    opts = {
      triggers = {
        -- Leader triggers
        { mode = "n", keys = "<Leader>" },
        { mode = "x", keys = "<Leader>" },

        -- Built-in completion
        { mode = "i", keys = "<C-x>" },

        -- `g` key
        { mode = "n", keys = "g" },
        { mode = "x", keys = "g" },

        -- Marks
        { mode = "n", keys = "'" },
        { mode = "n", keys = "`" },
        { mode = "x", keys = "'" },
        { mode = "x", keys = "`" },

        -- Registers
        { mode = "n", keys = '"' },
        { mode = "x", keys = '"' },
        { mode = "i", keys = "<C-r>" },
        { mode = "c", keys = "<C-r>" },

        -- Window commands
        { mode = "n", keys = "<C-w>" },

        -- `z` key
        { mode = "n", keys = "z" },
        { mode = "x", keys = "z" },

        -- mini.surround keys
        { mode = "n", keys = "s" },

        -- Avante keys
        { mode = "n", keys = "<Leader>a" },
      },
      window = {
        -- Floating window config
        config = {
          height = 100,
          width = 50,
        },

        -- Delay before showing clue window
        delay = 750,

        -- Keys to scroll inside the clue window
        scroll_down = "<C-j>",
        scroll_up = "<C-k>",
      },
    },
    config = function(_, opts)
      local miniclue = require("mini.clue")

      opts.clues = {
        miniclue.gen_clues.builtin_completion(),
        miniclue.gen_clues.g(),
        miniclue.gen_clues.marks(),
        miniclue.gen_clues.registers(),
        miniclue.gen_clues.windows(),
        miniclue.gen_clues.z(),

        -- Core leader mappings
        { mode = "n", keys = "<Leader>w", desc = "Save file" },
        { mode = "n", keys = "<Leader><Leader>", desc = "Switch to last file" },
        { mode = "n", keys = "<Leader>=", desc = "Increase window width" },
        { mode = "n", keys = "<Leader>-", desc = "Decrease window width" },
        { mode = "n", keys = "<Leader>q", desc = "Close buffer" },
        { mode = "n", keys = "<Leader>Q", desc = "Close other buffers" },
        { mode = "n", keys = "<Leader>e", desc = "Toggle NeoTree" },
        { mode = "n", keys = "<Leader>f", desc = "Format buffer" },

        -- Aider
        { mode = { "n", "x" }, keys = "<Leader>a", desc = "+Aider" },
        { mode = "n", keys = "<Leader>a/", desc = "Toggle Aider" },
        { mode = { "n", "x" }, keys = "<Leader>as", desc = "Send to Aider" },
        { mode = "n", keys = "<Leader>ac", desc = "Aider commands" },
        { mode = "n", keys = "<Leader>ab", desc = "Send buffer to Aider" },
        { mode = "n", keys = "<Leader>ai", desc = "Add file to Aider" },
        { mode = "n", keys = "<Leader>ad", desc = "Drop file from Aider" },
        { mode = "n", keys = "<Leader>ar", desc = "Add file read-only" },
        { mode = "n", keys = "<Leader>aR", desc = "Reset Aider session" },

        -- Harpoon
        { mode = "n", keys = "<Leader>h", desc = "+Harpoon" },
        { mode = "n", keys = "<Leader>ha", desc = "Add file" },
        { mode = "n", keys = "<Leader>hr", desc = "Remove file" },
        { mode = "n", keys = "<Leader>hh", desc = "Toggle menu" },
        { mode = "n", keys = "<Leader>hm", desc = "Search marks" },
        { mode = "n", keys = "<Leader>h1", desc = "Select file 1" },
        { mode = "n", keys = "<Leader>h2", desc = "Select file 2" },
        { mode = "n", keys = "<Leader>h3", desc = "Select file 3" },
        { mode = "n", keys = "<Leader>h4", desc = "Select file 4" },

        -- Rust
        { mode = "n", keys = "<Leader>o", desc = "+Rust" },
        { mode = "n", keys = "<Leader>od", desc = "Open docs" },
        { mode = "n", keys = "<Leader>or", desc = "Related diagnostics" },
        { mode = "n", keys = "<Leader>oe", desc = "Explain error" },

        -- Overlook
        { mode = "n", keys = "<Leader>p", desc = "+Peek" },
        { mode = "n", keys = "<Leader>pq", desc = "Close all popups" },
        { mode = "n", keys = "<Leader>pc", desc = "Peek cursor" },
        { mode = "n", keys = "<Leader>pu", desc = "Restore popup" },
        { mode = "n", keys = "<Leader>pU", desc = "Restore all popups" },

        -- Refactor / LSP
        { mode = "n", keys = "<Leader>r", desc = "+Refactor" },
        { mode = "n", keys = "<Leader>rf", desc = "Find and replace in file" },
        { mode = "n", keys = "<Leader>ra", desc = "Find and replace in all files" },
        { mode = "n", keys = "<Leader>rn", desc = "Rename symbol" },
        { mode = { "n", "x" }, keys = "<Leader>ca", desc = "Code action" },
        { mode = "n", keys = "<Leader>ih", desc = "Toggle inlay hints" },

        -- Telescope
        { mode = "n", keys = "<Leader>s", desc = "+Search" },
        { mode = "n", keys = "<Leader>sf", desc = "Find files" },
        { mode = "n", keys = "<Leader>sg", desc = "Live grep" },
        { mode = "n", keys = "<Leader>sm", desc = "Man pages" },
        { mode = "n", keys = "<Leader>sH", desc = "Highlights" },
        { mode = "n", keys = "<Leader>sh", desc = "Help tags" },
        { mode = "n", keys = "<Leader>sv", desc = "Vim options" },
        { mode = "n", keys = "<Leader>sk", desc = "Keymaps" },
        { mode = "n", keys = "<Leader>sc", desc = "Commands" },
        { mode = "n", keys = "<Leader>sa", desc = "Autocommands" },
        { mode = "n", keys = "<Leader>sd", desc = "Diagnostics" },
        { mode = "n", keys = "<Leader>sr", desc = "Resume last search" },

        -- Tests
        { mode = { "n", "x" }, keys = "<Leader>t", desc = "Test file" },
        { mode = { "n", "x" }, keys = "<Leader>ts", desc = "Test single" },
        { mode = { "n", "x" }, keys = "<Leader>A", desc = "Test suite (only failures)" },

        -- TypeScript
        { mode = "n", keys = "<Leader>F", desc = "Add missing imports" },
        { mode = "n", keys = "<Leader>di", desc = "Remove unused imports" },
        { mode = "n", keys = "<Leader>rt", desc = "Rename current file" },

        -- Snacks
        { mode = { "n", "x" }, keys = "<Leader>u", desc = "+Notifications" },
        { mode = { "n", "x" }, keys = "<Leader>un", desc = "Dismiss notifications" },
        { mode = { "n", "x" }, keys = "<Leader>uh", desc = "Notification history" },
        { mode = { "n", "x" }, keys = "<Leader>zm", desc = "Toggle zen mode" },

        -- mini.surround
        { mode = "n", keys = "sa", desc = "Add surrounding" },
        { mode = "n", keys = "sd", desc = "Delete surrounding" },
        { mode = "n", keys = "sf", desc = "Find surrounding (right)" },
        { mode = "n", keys = "sF", desc = "Find surrounding (left)" },
        { mode = "n", keys = "sh", desc = "Highlight surrounding" },
        { mode = "n", keys = "sr", desc = "Replace surrounding" },
        { mode = "n", keys = "sn", desc = "Update surrounding search lines" },
      }

      miniclue.setup(opts)
    end,
  },
}
