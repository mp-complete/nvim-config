(local opts {:mappings {:add :gsa
                        :delete :gsd
                        :find :gsf
                        :find_left :gsF
                        :highlight :gsh
                        :replace :gsr
                        :update_n_lines :gsn}})

(fn after []
  (let [surround (require :mini.surround)]
    (surround.setup opts)))

{:name :mini.surround : after}
