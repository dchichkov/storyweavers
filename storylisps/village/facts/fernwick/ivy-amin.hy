(require storylisps.village.dsl [defentity])
(defentity :person :ivy-amin
  (named "Ivy Amin")
  (within :fernwick)
  (value :age 4)
  (value :group :child)
  (value :pronouns :she)
  (value :role :preschooler)
  (link :home :fernwick-21-fern-road)
  (link :parent :hal-amin)
  (link :sibling :lena-amin)
  (link :housemate :hal-amin :lena-amin)
  (link :owns :ivy-amin-chalk-box :ivy-amin-rain-hat :ivy-amin-cloth-bag :ivy-amin-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :curls :brown :brown :small :short :careful :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
