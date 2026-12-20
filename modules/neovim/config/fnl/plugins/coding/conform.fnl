(fn after []
  (let [conform (require :conform)
        km (require :lib.keymap)]
    (conform.setup {:formatters_by_ft {:fennel [:fnlfmt] :nix [:nixfmt]}
                    :format_on_save (fn [bufnr]
                                      (when (not (or vim.g.disable_autoformat
                                                     (. vim.b bufnr
                                                        :disable_autoformat)))
                                        {:timeout_ms 500 :lsp_format :fallback}))})
    (km.map :<leader>cf #(conform.format {:async true :lsp_format :fallback})
            {:desc "Format buffer"})))

{:name :conform.nvim :event [:BufReadPost :BufWritePre] : after}
