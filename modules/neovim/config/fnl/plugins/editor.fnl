[{:name :flash.nvim
  :after (fn []
           (let [flash (require :flash)
                 km (require :lib.keymap)]
             (flash.setup {:modes {:search {:enabled true}
                                   :char {:jump_labels true}}})
             (km.map :s #(flash.jump) {:mode [:n :x :o]})
             (km.map :S #(flash.treesitter) {:mode [:n :x :o]})
             (km.map :r #(flash.remote) {:mode :o})
             (km.map :R #(flash.treesitter_search) {:mode [:o :x]})
             (km.map :<c-s> #(flash.toggle))
             (km.map :<c-space>
                     #(flash.treesitter {:actions {:<c-space> :next
                                                   :<BS> :prev}})
                     {:mode [:n :x :o]})))}
 {:name :dial.nvim}]
