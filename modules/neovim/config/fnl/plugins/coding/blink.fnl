(local opts {:sources {:default [:lsp :path :buffer]}})

(fn after []
  (let [blink (require :blink.cmp)]
    (blink.setup opts)))

{:name :blink.cmp : after}
