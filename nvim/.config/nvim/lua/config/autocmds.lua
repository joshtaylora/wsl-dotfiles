-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Obsidian-style behaviour, only in notes inside a configured workspace
vim.api.nvim_create_autocmd("User", {
  pattern = "ObsidianNoteEnter",
  callback = function(ev)
    local api = require("obsidian.api")
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    map("<CR>", api.smart_action, "Follow link / toggle checkbox / fold")
    map("]o", function() require("obsidian.actions").nav_link("next") end, "Next link")
    map("[o", function() require("obsidian.actions").nav_link("prev") end, "Previous link")
    vim.opt_local.conceallevel = 2
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = false -- matches spellcheck=false in your vault
    vim.b[ev.buf].autoformat = false -- don't reformat vault notes on save (Obsidian Linter owns that); :LazyFormat still works
  end,
})
