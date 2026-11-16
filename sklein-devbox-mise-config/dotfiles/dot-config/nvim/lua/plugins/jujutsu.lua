return {
  {
    -- Signs in the gutter, with a movable diffbase. Only started in jj repos:
    -- gitsigns keeps handling pure git repos.
    "algmyr/vcsigns.nvim",
    dependencies = {
      "algmyr/vclib.nvim",
      "lewis6991/async.nvim",
    },
    opts = {
      auto_enable = false,
      -- @ contains the working copy in jj, so diff against @- to see changes.
      target_commit = 1,
    },
    config = function(_, opts)
      require("vcsigns").setup(opts)

      -- Walk up from the buffer path looking for a jj repo root.
      local function jj_root(bufnr)
        local name = vim.api.nvim_buf_get_name(bufnr)
        if name == "" then
          return nil
        end
        local dir = vim.fn.fnamemodify(name, ":p:h")
        while dir ~= "/" do
          if vim.fn.isdirectory(dir .. "/.jj") == 1 then
            return dir
          end
          dir = vim.fn.fnamemodify(dir, ":h")
        end
        return nil
      end

      vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
        group = vim.api.nvim_create_augroup("VCSignsJjOnly", { clear = true }),
        callback = function(args)
          if vim.bo[args.buf].buftype ~= "" then
            return
          end
          if not jj_root(args.buf) then
            return
          end
          require("vcsigns.actions").start({ bufnr = args.buf })
        end,
      })
    end,
  },
  {
    "nicolasgb/jj.nvim",
    version = "*",
    dependencies = {
      "esmuellert/codediff.nvim",
    },
    config = function()
      require("jj").setup({
        diff = {
            backend = "codediff"
        }
      })
    end,
  }
}
