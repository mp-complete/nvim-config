(local au (require :lib.autocommands))

(fn start-ts [buf]
  (when (pcall vim.treesitter.start buf)
    (do
      (set (. vim.bo buf :indentexpr)
           "v:lua.require'nvim-treesitter'.indentexpr()")
      (tset (. vim.wo 0 0) :foldexpr "v:lua.vim.treesitter.foldexpr()")
      (tset (. vim.wo 0 0) :foldmethod :expr))))

(fn after []
  (let [ts (require :nvim-treesitter)]
    (ts.setup {}))
  ;; Enable treesitter highlighting and indentation for future filetypes
  (au.on! [:FileType] {:callback (fn [args] (start-ts args.buf))}))

[{:name :nvim-treesitter :lazy false : after}
 {:name :nvim-treesitter-context
  :after (fn []
           (let [tsc (require :treesitter-context)]
             (tsc.setup {:enable true})))}]
