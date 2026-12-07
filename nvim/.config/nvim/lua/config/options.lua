-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- WSL2 Clipboard Sync
vim.g.clipboard = {
  name = "WslClipboard",
  copy = {
    ["+"] = { "clip.exe" },
    ["*"] = { "clip.exe" },
  },
  paste = {
    ["+"] = {
      "/mnt/c/Windows/System32/WindowsPowerShell/v1.0///powershell.exe",
      "-c",
      '[Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
    },
    ["*"] = {
      "/mnt/c/Windows/System32/WindowsPowerShell/v1.0///powershell.exe",
      "-c",
      '[Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
    },
  },
  cache_enabled = false,
}

-- Glyphs, emojis & ligatures
-- Ligatures and Nerd Font glyphs are rendered by the terminal font, not Neovim.
-- In Windows Terminal set the profile font to a Nerd Font (e.g. "FiraCode Nerd Font").
vim.opt.termguicolors = true -- 24-bit color so icon highlights render correctly
vim.opt.ambiwidth = "single" -- treat ambiguous-width chars (many icons) as 1 cell
vim.opt.emoji = true -- treat emoji as double-width (default, set explicitly)
vim.opt.fillchars:append({ eob = " " }) -- hide ~ at end of buffer
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", extends = "…", precedes = "…" }
vim.g.have_nerd_font = true
