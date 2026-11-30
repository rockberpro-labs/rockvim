local function base_branch()
  for _, b in ipairs({ "main", "master" }) do
    vim.fn.system({ "git", "rev-parse", "--verify", "--quiet", b })
    if vim.v.shell_error == 0 then return b end
  end
end

return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewFileHistory" },
  opts = {
    file_panel = {
      listing_style = "list",
      win_config = { width = 30 },
    },
    view = {
      default = { layout = "diff2_horizontal" },
    },
  },
  keys = {
    {
      "<leader>gd",
      function()
        local b = base_branch()
        if not b then
          return vim.notify("No main or master branch found", vim.log.levels.WARN)
        end
        -- merge-base vs working tree: includes uncommitted changes, ignores commits master gained since branching
        local base = vim.trim(vim.fn.system({ "git", "merge-base", b, "HEAD" }))
        if vim.v.shell_error ~= 0 then base = b end
        vim.cmd("DiffviewOpen " .. base)
      end,
      desc = "Diff against main/master",
    },
    { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
    { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close diffview" },
  },
}
