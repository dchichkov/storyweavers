(require storylisps.village.dsl [defentity])
(defentity :person :kiran-patel
  (named "Kiran Patel")
  (within :gorsewell)
  (value :age 10)
  (value :group :child)
  (value :pronouns :they)
  (value :role :pupil)
  (link :home :gorsewell-23-well-steps)
  (link :parent :usha-patel :dev-patel)
  (link :sibling :meera-patel)
  (link :housemate :usha-patel :dev-patel :meera-patel)
  (link :owns :kiran-patel-toy-boat :kiran-patel-notebook :kiran-patel-cloth-bag :kiran-patel-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :gray :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :gray :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :gray :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :gray :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :gray :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :gray :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :hazel :fair :small :short :easy :warm :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
