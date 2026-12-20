(local M {})

(fn M.fold-inc [n]
  (set vim.wo.foldlevel (+ n vim.wo.foldlevel)))

M
