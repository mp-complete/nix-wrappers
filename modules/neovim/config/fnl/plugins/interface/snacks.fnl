(local au (require :lib.autocommands))

(local opts {:picker {:enabled true
                      :win {:input {:keys {:<c-w>i :layout_ivy
                                           :<c-w>c :layout_default
                                           :s :flash
                                           :<a-s> {1 :flash :mode [:n :i]}}}
                            :list {:keys {:<c-w>i :layout_ivy}}}
                      :actions {:layout_ivy {:action :layout :layout :ivy}
                                :layout_default {:action :layout
                                                 :layout :default}
                                :flash (fn [picker]
                                         (let [flash (require :flash)]
                                           (flash.jump {:pattern :^
                                                        :label {:after [0 0]}
                                                        :search {:mode :search
                                                                 :exclude {1 (fn [win]
                                                                               (not= (. vim.bo
                                                                                        (vim.api.nvim_win_get_buf win)
                                                                                        :filetype)
                                                                                     :snacks_picker_list))}}
                                                        :action (fn [m]
                                                                  (let [idx (picker.list:row2idx (. m.pos
                                                                                                    1))]
                                                                    (picker.list:_move idx
                                                                                       true
                                                                                       true)))})))}}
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
      (keymap.add :<leader><space>
                  #(snacks.picker.smart {:layout {:preset :ivy}})
                  {:hidden true :desc "Smart Find"})
      (keymap.add "<leader>,"
                  #(snacks.picker.buffers {:layout {:preset :ivy_split}})
                  {:hidden true :desc :Buffers})
      (keymap.map :<leader>ff #(snacks.picker.files {}) {:desc "Find Files"})
      (keymap.add :<leader>fr #(snacks.picker.recent {}) {:desc "Recent Files"}))
    ;; buffers
    (keymap.add :<leader>bb #(snacks.picker.buffers) {:desc "Find Buffers"})
    ;; search
    (do
      (keymap.add :<leader>sk #(snacks.picker.keymaps) {:desc :Keymaps})
      (keymap.add "<leader>s\"" #(snacks.picker.registers) {:desc :Registers})
      (keymap.add :<leader>sj #(snacks.picker.jumps) {:desc :Jumps})
      (keymap.add :<leader>sl #(snacks.picker.lines) {:desc :Lines})
      (keymap.add :<leader>sm #(snacks.picker.marks) {:desc :Marks})
      (keymap.add :<leader>/ #(snacks.picker.grep) {:hidden true :desc :Grep})
      (keymap.add :<leader>sg #(snacks.picker.grep) {:desc "Live Grep"})
      (keymap.add :<leader>sG #(snacks.picker.grep {:live false}) {:desc :Grep})
      (keymap.add :<leader>sw #(snacks.picker.grep-word)
                  {:mode [:n :x] :desc "Grep selection or word"})
      (keymap.add :<leader>sR #(snacks.picker.resume) {:desc "Resume Search"})
      (keymap.add :<leader>sh #(snacks.picker.search-history)
                  {:desc "Search History"})
      (keymap.add :<leader>sz #(snacks.picker.undo) {:desc "Undo Tree"})
      (keymap.add :<leader>sh #(snacks.picker.help) {:desc :Help}))
    (keymap.add :<leader>uc #(snacks.picker.colorschemes) {:desc :Colorschemes})
    (au.on! :LspAttach
            {:callback (fn [ev]
                         (let [bufmap (fn [lhs rhs opts?]
                                        (let [opts (or opts? {})]
                                          (set opts.buffer ev.buf)
                                          (keymap.map lhs rhs opts)))]
                           (bufmap :gd #(snacks.picker.lsp_definitions)
                                   {:desc "Find Definitions"})
                           (bufmap :grr #(snacks.picker.lsp_references)
                                   {:desc "Find References"})
                           ;; lsp symbols
                           (bufmap :grs #(snacks.picker.lsp_symbols)
                                   {:desc "Search Lsp Symbols"})))})
    (keymap.add "<leader>;"
                #(snacks.picker.commands {:layout {:preset :vscode}
                                          :preview :none
                                          :confirm :cmd})
                {:desc :Commands})))

{1 :snacks.nvim :auto_enable true :lazy false : after}
