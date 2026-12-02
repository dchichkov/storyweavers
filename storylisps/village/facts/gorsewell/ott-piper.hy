(require storylisps.village.dsl [defentity])
(defentity :person :ott-piper
  (named "Ott Piper")
  (within :gorsewell)
  (value :age 5)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :gorsewell-27-whitepath)
  (link :parent :eva-piper)
  (link :housemate :eva-piper)
  (link :owns :ott-piper-puzzle-book :ott-piper-water-bottle :ott-piper-cloth-bag :ott-piper-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :curls :hazel :tan :small :short :brisk :soft :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
