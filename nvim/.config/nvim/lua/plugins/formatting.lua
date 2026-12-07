-- LazyVim's lang.markdown extra already sets conform's markdown chain
-- (prettier -> markdownlint-cli2 -> markdown-toc) and vim.g.autoformat = true.
-- prettier was missing, so the first step of the chain was silently skipped.
return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "prettier" } },
  },

  -- JSON formatting via LazyVim's conform.nvim (format on save / <leader>cf).
  -- jq is already installed system-wide; prettier is the fallback if jq is missing.
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        json = { "jq", "prettier", stop_after_first = true },
        jsonc = { "prettier_expand" },
        -- snacks.nvim sets ft=bigfile for huge or minified (very long line) files, which hides the
        -- real filetype from conform. Pick the formatter from the file's extension instead.
        bigfile = function(bufnr)
          local name = vim.api.nvim_buf_get_name(bufnr)
          if name:match("%.jsonc$") then
            return { "prettier_expand" }
          elseif name:match("%.json$") then
            return { "jq" }
          end
          return {}
        end,
      },
      formatters = {
        -- jq always expands objects/arrays onto multiple lines.
        jq = { prepend_args = { "--indent", "2" } },
        -- prettier keeps one-line objects collapsed when they fit; a tiny print width forces expansion.
        prettier_expand = { inherit = "prettier", prepend_args = { "--print-width", "1", "--trailing-comma", "none" } },
      },
    },
  },

  -- Minified single-line JSON has very long lines, which snacks flags as a "bigfile" (default
  -- threshold: average line length > 1000). Raise it so such files keep their filetype and features.
  -- Files over 1.5MB are still treated as big.
  {
    "folke/snacks.nvim",
    opts = { bigfile = { line_length = 100000 } },
  },
}
