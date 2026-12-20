[(require :plugins.interface.edgy)
 (require :plugins.interface.lualine)
 (require :plugins.interface.neotree)
 (require :plugins.interface.noice)
 (require :plugins.interface.snacks)
 {:name :which-key.nvim
  :after (fn []
           (let [wk (require :which-key)]
             (wk.setup {:preset :helix})))}
 {:name :nvim-window-picker
  :after (fn []
           (let [window-picker (require :window-picker)]
             (window-picker.setup {:hint :floating-big-letter})))}]
