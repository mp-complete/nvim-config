[{:name :nvim-paredit
  :after (fn []
           (let [paredit (require :nvim-paredit)]
             (paredit.setup {})))}
 {:name :conjure
  ; :ft [:clojure :fennel]
  }]
