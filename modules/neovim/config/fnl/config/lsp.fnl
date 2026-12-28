(local blink (require :blink.cmp))

(let [capabilities (blink.get_lsp_capabilities {} true)]
  (vim.lsp.config "*" {: capabilities}))

(local servers {:fennel-ls {}
                :nixd {}
                :ts_ls {:on_attach #(let [km (require :lib.keymap)]
                                      (km.map :<leader>ci
                                              (fn []
                                                (vim.lsp.buf.code_action {:context {:only [:source.addMissingImports.ts
                                                                                           :source.addMissingImports]}
                                                                          :apply true}))
                                              {:desc "Add Missing Imports"
                                               :buffer $2})
                                      (km.map :<leader>cr
                                              (fn []
                                                (vim.lsp.buf.code_action {:context {:only [:source.organizeImports]}
                                                                          :apply true}))
                                              {:desc "Organize Imports"
                                               :buffer $2}))}})

(icollect [i v (pairs servers)]
  (do
    (vim.lsp.config i v)
    (vim.lsp.enable i)))
