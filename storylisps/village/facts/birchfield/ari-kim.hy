(require storylisps.village.dsl [defentity])
(defentity :person :ari-kim
  (named "Ari Kim")
  (within :birchfield)
  (value :age 3)
  (value :group :child)
  (value :pronouns :they)
  (value :role :preschooler)
  (link :home :birchfield-27-orchard-bank)
  (link :parent :noel-kim)
  (link :housemate :noel-kim)
  (link :owns :ari-kim-tally-beads :ari-kim-rain-hat :ari-kim-notebook :ari-kim-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :green :fair :small :short :careful :low :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
