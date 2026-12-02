(require storylisps.village.dsl [defentity])
(defentity :person :ami-dan
  (named "Ami Dan")
  (within :maplefold)
  (value :age 2)
  (value :group :child)
  (value :pronouns :she)
  (value :role :preschooler)
  (link :home :maplefold-23-red-sill)
  (link :parent :moss-dan)
  (link :sibling :rin-dan)
  (link :housemate :moss-dan :rin-dan)
  (link :owns :ami-dan-toy-boat :ami-dan-gloves :ami-dan-pencil :ami-dan-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :braid :blue :fair :small :short :easy :quiet :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
