return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  -- also load when you run :Obsidian from a non-markdown buffer
  cmd = "Obsidian",
  keys = {
    { "<leader>on", "<cmd>Obsidian new<cr>", desc = "New note" },
    { "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Open note (quick switch)" },
    { "<leader>os", "<cmd>Obsidian search<cr>", desc = "Search vault" },
    { "<leader>ot", "<cmd>Obsidian today<cr>", desc = "Today's daily note" },
    { "<leader>oy", "<cmd>Obsidian yesterday<cr>", desc = "Yesterday's note" },
    { "<leader>od", "<cmd>Obsidian dailies<cr>", desc = "Browse daily notes" },
    { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Backlinks" },
    { "<leader>ol", "<cmd>Obsidian links<cr>", desc = "Links in note" },
    { "<leader>oT", "<cmd>Obsidian tags<cr>", desc = "Tags" },
    { "<leader>oc", "<cmd>Obsidian toc<cr>", desc = "Table of contents" },
    { "<leader>op", "<cmd>Obsidian template<cr>", desc = "Insert template" },
    { "<leader>oi", "<cmd>Obsidian paste_img<cr>", desc = "Paste image" },
    { "<leader>or", "<cmd>Obsidian rename<cr>", desc = "Rename note + fix links" },
    { "<leader>ow", "<cmd>Obsidian workspace<cr>", desc = "Switch vault" },
  },
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false, -- legacy :ObsidianXxx commands are removed in 4.0.0
    workspaces = {
      { name = "pkm", path = "~/Obsidian/PKM-Desktop" },
      -- { name = "dev", path = "~/Obsidian/DevVault" },
    },
    picker = { name = "snacks.picker" }, -- LazyVim's default picker

    -- Mirror .obsidian/ settings of PKM-Desktop
    daily_notes = {
      folder = "periodic_notes/daily",
      date_format = "YYYY-MM-DD",
      template = "NoteTemplates/DailyNoteTemplate.md", -- relative to templates.folder
      default_tags = {},
      workdays_only = false, -- plugin default is true; Obsidian doesn't skip weekends
    },
    templates = { folder = "Templates" },
    attachments = { folder = "03-Resources/attachments" },

    new_notes_location = "current_dir",

    -- Obsidian names files after the title, not a zettel id
    note_id_func = function(title)
      if title and title ~= "" then
        return (title:gsub('[\\/:*?"<>|#%^%[%]]', ""))
      end
      return tostring(os.time())
    end,

    -- Vault has its own schema (type/status/created/updated); don't let the plugin rewrite it
    frontmatter = { enabled = false },

    -- render-markdown.nvim already does the visual rendering
    ui = { enable = false },
    completion = { min_chars = 2 },
  },
}
