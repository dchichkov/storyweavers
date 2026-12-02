(require storylisps.village.dsl [defentity])
(defentity :person :nell-lake
  (named "Nell Lake")
  (within :northmere)
  (value :age 4)
  (value :group :child)
  (value :pronouns :she)
  (value :role :preschooler)
  (link :home :northmere-23-mirror-turn)
  (link :parent :bryn-lake)
  (link :housemate :bryn-lake)
  (link :owns :nell-lake-toy-boat :nell-lake-pocket-tin :nell-lake-cloth-bag :nell-lake-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :light :cotton :twill :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :bob :green :fair :small :short :easy :low :open :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
