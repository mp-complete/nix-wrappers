(local keymap (require :lib.keymap))

;; simple nav
(do
  (keymap.map :<c-h> :<c-w>h)
  (keymap.map :<c-j> :<c-w>j)
  (keymap.map :<c-k> :<c-w>k)
  (keymap.map :<c-l> :<c-w>l))

(keymap.add :<leader>e {:group :editor})
(keymap.add :<leader>w {:proxy :<c-w> :group :window})
(keymap.add :<leader>f {:group :file})
(keymap.add :<leader>s {:group :search})
(keymap.add :<leader>u {:group :ui})
(keymap.add :<leader>c {:group :code})
(keymap.add :<leader>d {:group :debug})
(keymap.add :<leader>g {:group :git})
(keymap.add :<leader>gh {:group :hunks})
(keymap.add :<leader>x {:group :diagnostics})

(keymap.add :<leader>b {:group :buffer
                        :expand #(let [wke (require :which-key.extras)]
                                   (wke.expand.buf))})

(keymap.add "]" {:group "next"})
(keymap.add "[" {:group "prev"})
