(local opts {:integrations {:grep_in_directory :snacks.picker}})

{:name :yazi.nvim
 :after (fn []
          (let [yazi (require :yazi)
                km (require :lib.keymap)]
            (yazi.setup opts)
            (km.map :<leader>- :<cmd>Yazi<cr>)))}
