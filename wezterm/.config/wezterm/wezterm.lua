-- WezTerm config (Windows host, opens straight into WSL Ubuntu).
-- Windows finds this file via the WEZTERM_CONFIG_FILE user env var:
--   \\wsl.localhost\Ubuntu\home\josh\dotfiles\wezterm\.config\wezterm\wezterm.lua
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- ---- WSL ----
-- Built-in WSL domain: no wsl.exe/ConPTY in between.
config.wsl_domains = {
  {
    name = 'WSL:Ubuntu',
    distribution = 'Ubuntu',
    username = 'josh',
    default_cwd = '/home/josh',
  },
}
config.default_domain = 'WSL:Ubuntu'

-- ---- Look (carried over from the Windows Terminal Ubuntu profile) ----
config.font = wezterm.font_with_fallback {
  'FiraCode Nerd Font',
  'JetBrainsMono Nerd Font Mono',
}
config.harfbuzz_features = { 'calt=1', 'liga=1' }
config.font_size = 11
-- Windows Terminal's built-in Dimidium (not in WezTerm's stable scheme list).
config.color_schemes = {
  ['Dimidium'] = {
    foreground = '#BAB7B6',
    background = '#141414',
    cursor_bg = '#37E57B',
    cursor_border = '#37E57B',
    cursor_fg = '#141414',
    selection_bg = '#8DB8E5',
    selection_fg = '#141414',
    ansi = { '#000000', '#CF494C', '#60B442', '#DB9C11', '#0575D8', '#AF5ED2', '#1DB6BB', '#BAB7B6' },
    brights = { '#817E7E', '#FF643B', '#37E57B', '#FCCD1A', '#688DFD', '#ED6FE9', '#32E0FB', '#DEE3E4' },
  },
}
config.color_scheme = 'Dimidium'
config.default_cursor_style = 'SteadyUnderline'
config.window_background_opacity = 0.95
config.win32_system_backdrop = 'Acrylic'
config.window_padding = { left = 4, right = 4, top = 2, bottom = 2 }

-- tmux owns tabs/splits, so keep WezTerm's chrome out of the way.
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.window_close_confirmation = 'NeverPrompt'
config.audible_bell = 'Disabled'

-- ---- Keys ----
-- Don't let WezTerm swallow keys tmux (C-a prefix) and Neovim need.
config.keys = {
  -- Alt+Enter is fullscreen by default; give it back to the shell/nvim.
  { key = 'Enter', mods = 'ALT', action = act.DisableDefaultAssignment },
  -- Ctrl+C copies when text is selected, otherwise sends SIGINT (like WT).
  {
    key = 'c',
    mods = 'CTRL',
    action = wezterm.action_callback(function(window, pane)
      local sel = window:get_selection_text_for_pane(pane)
      if sel and sel ~= '' then
        window:perform_action(act.CopyTo 'Clipboard', pane)
        window:perform_action(act.ClearSelection, pane)
      else
        window:perform_action(act.SendKey { key = 'c', mods = 'CTRL' }, pane)
      end
    end),
  },
  { key = 'v', mods = 'CTRL|SHIFT', action = act.PasteFrom 'Clipboard' },
  { key = 'f', mods = 'CTRL|SHIFT', action = act.Search 'CurrentSelectionOrEmptyString' },
}

return config
