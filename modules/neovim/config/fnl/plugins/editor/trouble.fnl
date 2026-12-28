(local opts {})

{:name :trouble.nvim
 :after (fn []
          (let [trouble (require :trouble)
                km (require :lib.keymap)]
            (trouble.setup opts)
            (km.add :<leader>xx "<cmd>Trouble diagnostics toggle<cr>"
                    {:desc "Trouble (diag)"})
            (km.add :<leader>cs "<cmd>Trouble lsp_document_symbols toggle <cr>"
                    {:desc "Document Symbols (Trouble)"})))}
