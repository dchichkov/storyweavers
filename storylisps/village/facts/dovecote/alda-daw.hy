(require storylisps.village.dsl [defentity])
(defentity :person :alda-daw
  (named "Alda Daw")
  (within :dovecote)
  (value :age 1)
  (value :group :child)
  (value :pronouns :she)
  (value :role :infant)
  (link :home :dovecote-23-church-spinney)
  (link :parent :em-daw)
  (link :sibling :ivo-daw)
  (link :housemate :em-daw :ivo-daw)
  (link :owns :alda-daw-tally-beads :alda-daw-satchel :alda-daw-rain-hat :alda-daw-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :navy :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :navy :none :none :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :navy :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :navy :none :none :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :navy :none :none :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :navy :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :waves :hazel :brown :small :short :brisk :low :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
