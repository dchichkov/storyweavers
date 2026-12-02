(require storylisps.village.dsl [defentity])
(defentity :person :luka-pond
  (named "Luka Pond")
  (within :northmere)
  (value :age 8)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :northmere-27-basin-edge)
  (link :parent :aled-pond)
  (link :grandparent :irma-pond)
  (link :housemate :aled-pond :irma-pond)
  (link :owns :luka-pond-tally-beads :luka-pond-pencil :luka-pond-pocket-tin :luka-pond-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :green :fair :small :short :easy :bright :shy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
