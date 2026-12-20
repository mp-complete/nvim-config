(local au (require :lib.autocommands))

(local opts {:picker {:enabled true}
             :indent {:enabled true}
             :input {:enabled true}
             :toggle {:enabled true}
             :scope {:enabled true :treesitter {:enabled true}}
             :bufdelete {:enabled true}})

(fn after []
  (let [snacks (require :snacks)
        keymap (require :lib.keymap)]
    (snacks.setup opts)
    ;; files
    (do
      (keymap.add :<leader><space> snacks.picker.smart
                  {:hidden true :desc "Smart Find"})
      (keymap.add "<leader>," snacks.picker.buffers
                  {:hidden true :desc :Buffers})
      (keymap.add :<leader>/ snacks.picker.grep {:hidden true :desc :Grep})
      (keymap.map :<leader>ff snacks.picker.files {:desc "Find Files"})
      (keymap.add :<leader>fr snacks.picker.recent {:desc "Recent Files"}))
    ;; search
    (do
      (keymap.add :<leader>sk snacks.picker.keymaps {:desc :Keymaps})
      (keymap.add "<leader>s\"" snacks.picker.registers {:desc :Registers})
      (keymap.add :<leader>sj snacks.picker.jumps {:desc :Jumps}))
    (keymap.add :<leader>uc snacks.picker.colorschemes {:desc :Colorschemes})
    (keymap.add :<leader>sh snacks.picker.help {:desc :Help})
    (au.on! :LspAttach
            {:callback (fn [ev]
                         (let [opts {:buffer ev.buf :silent true}]
                           (keymap.map :gd snacks.picker.lsp_definitions opts)
                           (keymap.map :grr snacks.picker.lsp_references opts)))})))

{1 :snacks.nvim :auto_enable true :lazy false : after}
