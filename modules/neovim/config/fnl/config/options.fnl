(set vim.g.mapleader " ")
(set vim.g.maplocalleader ",")

(set vim.opt.number true)
(set vim.opt.relativenumber true)

(set vim.opt.wrap false)

;; indent
(do
  (set vim.opt.expandtab true)
  (set vim.opt.shiftwidth 2)
  (set vim.opt.tabstop 2)
  (set vim.opt.smartindent true))

(set vim.opt.ignorecase true)

;; Clipboard
(set vim.opt.clipboard "")

;; Split directions
(do
  (set vim.opt.splitbelow true)
  (set vim.opt.splitright true))

;; fold
(set vim.opt.foldlevelstart 10)
