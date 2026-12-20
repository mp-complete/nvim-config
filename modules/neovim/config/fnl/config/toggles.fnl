(local snacks (require :snacks))

(fn simple-toggle [opt lhs desc]
  (-> (snacks.toggle.option opt) (: :map lhs {: desc})))

(simple-toggle :number :<leader>uL "Line Numbers")
(simple-toggle :relativenumber :<leader>ur "Relative Number")
