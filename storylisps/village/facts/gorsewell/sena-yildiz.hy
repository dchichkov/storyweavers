(require storylisps.village.dsl [defentity])
(defentity :person :sena-yildiz
  (named "Sena Yildiz")
  (within :gorsewell)
  (value :age 16)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :gorsewell-25-haw-lane)
  (link :parent :osman-yildiz)
  (link :housemate :osman-yildiz)
  (link :owns :sena-yildiz-jump-rope :sena-yildiz-pencil :sena-yildiz-pocket-tin :sena-yildiz-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :braid :hazel :tan :lean :tall :steady :quiet :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
