-- DOCS: Customization for vim-matchup

return {
  {
    "andymass/vim-matchup",
    event = "VeryLazy",
    init = function()
      local g = vim.g

      -- Do not use builtin matchit.vim and matchparen.vim since the use of vim-matchup
      g.loaded_matchit = 1
      g.loaded_matchparen = 1

      -- Disable match-up's slow Vimscript matchparen highlighter. It scans up
      -- to `matchup_matchparen_stopline` lines and blocks for up to
      -- `matchup_matchparen_timeout` on every cursor move / text change. In
      -- Ruby files with nested keyword pairs this frequently hits the 300ms
      -- timeout, causing noticeable input lag. `%` motion and text objects are
      -- still provided by the rest of the plugin.
      g.matchup_matchparen_enabled = 0

      g.matchup_matchparen_deferred = 1
      g.matchup_matchparen_deferred_show_delay = 100
      g.matchup_matchparen_hi_surround_always = 0
      g.matchup_override_vimtex = 1
      g.matchup_delim_start_plaintext = 0
      g.matchup_transmute_enabled = 0
      g.matchup_delim_stopline = 500
      g.matchup_matchparen_stopline = 100
      g.matchup_matchparen_timeout = 40
      g.matchup_matchparen_insert_timeout = 10
    end,
  },
}
