(require storylisps.village.dsl [defentity])
(defentity :person :mei-vale
  (named "Mei Vale")
  (within :alderbank)
  (value :age 13)
  (value :group :child)
  (value :pronouns :she)
  (link :home :four-wren-lane)
  (link :parent :nora-vale)
  (link :grandparent :ida-vale)
  (link :sibling :kit-vale)
  (link :owns :seed-tin :mei-vale-puzzle-book :mei-vale-notebook :mei-vale-rain-hat)
  (link :visits :bed-three)
  (link :housemate :nora-vale :kit-vale :ida-vale)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :sorting :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :none :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :sorting :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :sorting :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :none :none :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :sorting :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :sorting :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :canvas :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :canvas :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :sorting :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :canvas :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :sorting :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :canvas :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :sorting :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :canvas :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :canvas :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :sorting :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :sorting :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :sorting :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :sorting :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :sorting :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :red :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :red :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :sorting :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :red :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :sorting :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :red :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :sorting :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :red :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :sorting :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :braid :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :red :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :sorting :child :flex :sight :dark :long :deep))
