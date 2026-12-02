(require storylisps.village.dsl [defentity])
(defentity :person :santi-vega
  (named "Santi Vega")
  (within :hazelcross)
  (value :age 3)
  (value :group :child)
  (value :pronouns :he)
  (value :role :preschooler)
  (link :home :hazelcross-21-hazel-crescent)
  (link :parent :lena-vega)
  (link :grandparent :inez-vega)
  (link :housemate :inez-vega :lena-vega)
  (link :owns :santi-vega-tally-beads :santi-vega-satchel :santi-vega-pencil :santi-vega-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :red :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :red :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :red :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :red :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :red :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :red :cotton :denim :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :waves :gray :fair :small :short :easy :bright :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
