(local snacks (require :snacks))

(fn simple-toggle [opt lhs desc]
  (-> (snacks.toggle.option opt) (: :map lhs {: desc})))

(simple-toggle :number :<leader>uL "Line Numbers")
(simple-toggle :relativenumber :<leader>ur "Relative Number")

(-> {:name "TS Context"
     :get (fn [] vim.g.ts_context_enabled)
     :set (fn [state]
            (set vim.g.ts_context_enabled state)
            (vim.cmd (.. "TSContext "
                         (if vim.g.ts_context_enabled "enable" "disable"))))}
    (snacks.toggle.new)
    (: :map :<leader>cC {:desc "Treesitter Context"}))

(-> (snacks.toggle.diagnostics)
    (: :map :<leader>xt {:desc "Diagnostics"}))

(-> (snacks.toggle.treesitter)
    (: :map :<leader>cT {:desc "Treesitter"}))

(-> {:name "Autoformat On Save"
     :get (fn [] (not vim.g.disable_autoformat))
     :set (fn [state] (set vim.g.disable_autoformat (not state)))}
    (snacks.toggle.new)
    (: :map :<leader>cF {:desc "Autoformat on Save"}))
