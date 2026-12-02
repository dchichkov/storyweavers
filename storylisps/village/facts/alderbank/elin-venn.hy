(require storylisps.village.dsl [defentity])
(defentity :person :elin-venn
  (named "Elin Venn")
  (within :alderbank)
  (value :age 16)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :alderbank-21-miller-row)
  (link :parent :mara-venn)
  (link :housemate :mara-venn)
  (link :owns :elin-venn-jump-rope :elin-venn-cloth-bag :elin-venn-satchel :elin-venn-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :wool :cotton :twill :boots :down :plum :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :wool :cotton :twill :boots :down :plum :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :wool :cotton :twill :boots :down :plum :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :wool :cotton :twill :boots :down :plum :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :wool :cotton :twill :boots :down :plum :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :bare :wool :cotton :twill :boots :down :plum :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :blue :brown :slight :tall :easy :bright :open :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
