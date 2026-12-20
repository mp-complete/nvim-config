(local opts
       {:window {:mapping_options {:nowait true :noremap true}
                 :mappings {:<space> {1 :toggle_node :nowait true}}}
        :buffers {:follow_current_file {:enabled true :leave_dirs_open false}}
        :sources [:filesystem :buffers :git_status :document_symbols]})

{:name :neo-tree.nvim
 :lazy false
 :after (fn []
          (let [neotree (require :neo-tree)
                keymap (require :lib.keymap)]
            (neotree.setup opts)
            (keymap.map :<leader>ee "<cmd>Neotree toggle reveal<cr>"
                        {:desc :Files})
            (keymap.map :<leader>eb "<cmd>Neotree buffers<cr>" {:desc :Buffers})
            (keymap.map :<leader>eg "<cmd>Neotree git_status<cr>" {:desc :Git})
            (keymap.map :<leader>es "<cmd>Neotree document_symbols<cr>"
                        {:desc "Document Symbols"})))}
