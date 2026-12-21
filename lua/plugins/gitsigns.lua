return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(keys, action, desc)
          vim.keymap.set("n", keys, action, {
            buffer = bufnr,
            desc = "Git: " .. desc,
          })
        end
  
        map("]c", function()
          if vim.wo.diff then
            return "]c"
          end
          vim.schedule(function() gs.nav_hunk("next") end)
          return "<Ignore>"
        end, "next hunk")
  
        map("[c", function()
          if vim.wo.diff then
            return "[c"
          end
          vim.schedule(function() gs.nav_hunk("prev") end)
          return "<Ignore>"
        end, "previous hunk")
  
        map("<leader>hs", gs.stage_hunk, "stage hunk")
        map("<leader>hr", gs.reset_hunk, "reset hunk")
        map("<leader>hp", gs.preview_hunk, "preview hunk")
        map("<leader>hb", gs.blame_line, "blame line")
        map("<leader>hd", gs.diffthis, "diff buffer")
      end,
    },
  },
}
