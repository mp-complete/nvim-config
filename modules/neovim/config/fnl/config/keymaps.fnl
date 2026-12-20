(local nvim (require :lib.nvim))
(local keymap (require :lib.keymap))

;; simple nav
(do
  (keymap.map :<c-h> :<c-w>h)
  (keymap.map :<c-j> :<c-w>j)
  (keymap.map :<c-k> :<c-w>k)
  (keymap.map :<c-l> :<c-w>l))

(keymap.add :<leader>e {:group :Editor})
(keymap.add :<leader>w {:proxy :<c-w> :group :Window})
(keymap.add :<leader>f {:group :File})
(keymap.add :<leader>s {:group :Search})
(keymap.add :<leader>u {:group :UI})
