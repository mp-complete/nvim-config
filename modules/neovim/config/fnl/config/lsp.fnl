(let [capabilities (vim.lsp.protocol.make_client_capabilities)]
  (vim.lsp.config "*" {: capabilities}))

(local servers {:fennel-ls {} :nixd {}})

(icollect [i v (pairs servers)]
  (do
    (vim.lsp.config i v)
    (vim.lsp.enable i)))
