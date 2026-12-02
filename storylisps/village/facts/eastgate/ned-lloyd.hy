(require storylisps.village.dsl [defentity])
(defentity :person :ned-lloyd
  (named "Ned Lloyd")
  (within :eastgate)
  (value :age 82)
  (value :group :elder)
  (value :pronouns :he)
  (value :role :retiree)
  (link :home :eastgate-31-market-walk)
  (link :neighbor :jem-nash :reem-moss)
  (link :owns :ned-lloyd-needle-case :ned-lloyd-key-ring :ned-lloyd-pencil :ned-lloyd-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :gray :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :gray :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :gray :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :gray :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :gray :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :gray :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :satchel :wire
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :satchel :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :satchel :wire
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :white :crop :gray :fair :broad :short :brisk :low :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
