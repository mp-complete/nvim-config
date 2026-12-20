(local M {})

(fn M.add [lhs rhs ?opts]
  (let [wk (require :which-key)
        opts (or ?opts rhs)]
    (tset opts 1 lhs)
    (when ?opts (tset opts 2 rhs))
    (wk.add opts)))

(fn M.map [lhs rhs ?opts]
  (let [opts (or ?opts {})
        mode (or (. opts :mode) :n)]
    (set opts.mode nil)
    (vim.keymap.set mode lhs rhs opts)))

(fn M.show [keys]
  (let [which-key (require :which-key)]
    (which-key.show {: keys :loop true})))

M
