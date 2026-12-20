[(require :plugins.coding.blink)
 (require :plugins.coding.conform)
 (require :plugins.coding.lisp)
 (require :plugins.coding.treesitter)
 (require :plugins.coding.surround)
 (require :plugins.coding.comment)
 ;; TODO: Need to make pairs not pair `'` for lisp files
 {:name :mini.pairs
  :after (fn []
           (let [pairs (require :mini.pairs)] (pairs.setup {})))}
 {:name :mini.ai
  :after (fn []
           (let [ai (require :mini.ai)] (ai.setup {})))}
 {:name :ts-comments.nvim
  :after (fn []
           (let [ts-comment (require :ts-comments)] (ts-comment.setup {})))}]
