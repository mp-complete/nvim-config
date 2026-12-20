(local opts {})

(fn after []
  (let [mini-comment (require :mini.comment)]
    (mini-comment.setup opts)))

{:name :mini.comment : after}
