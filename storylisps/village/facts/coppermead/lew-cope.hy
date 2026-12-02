(require storylisps.village.dsl [defentity])
(defentity :person :lew-cope
  (named "Lew Cope")
  (within :coppermead)
  (value :age 16)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :coppermead-23-bell-green)
  (link :parent :june-cope)
  (link :housemate :june-cope)
  (link :owns :lew-cope-chalk-box :lew-cope-cloth-bag :lew-cope-rain-hat :lew-cope-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :green :fair :broad :short :brisk :soft :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
