(require storylisps.village.dsl [defentity])
(defentity :person :kit-vale
  (named "Kit Vale")
  (within :alderbank)
  (value :age 9)
  (value :group :child)
  (value :pronouns :he)
  (link :home :four-wren-lane)
  (link :parent :nora-vale)
  (link :grandparent :ida-vale)
  (link :sibling :mei-vale)
  (link :housemate :nora-vale :ida-vale :mei-vale)
  (link :owns :kit-vale-tally-beads :kit-vale-notebook :kit-vale-gloves :kit-vale-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :reading :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :yellow :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :yellow :cotton :denim :boots :down :none :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :reading :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :yellow :cotton :denim :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :reading :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :yellow :cotton :denim :boots :down :none :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :reading :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :yellow :cotton :denim :boots :down :none :none :none :none
    :easy :up :read :kin :route :out :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :long :deep)
  (at :spring :night
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :yellow :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :reading :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :reading :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :reading :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :reading :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :read :kin :route :out :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :short :deep)
  (at :summer :night
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :reading :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :knit :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :knit :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :reading :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :knit :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :reading :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :knit :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :reading :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :knit :none :none :none
    :easy :up :read :kin :route :out :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :bare :green :cotton :denim :boots :down :knit :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :reading :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :blue :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :blue :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :reading :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :blue :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :reading :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :blue :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :reading :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :blue :none :none
    :easy :up :read :kin :route :out :calm :near :low :ask
    :right :firm :mid :reading :child :flex :sight :dim :long :deep)
  (at :winter :night
    :dark :short :brown :tan :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :wool :blue :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :reading :child :flex :sight :dark :long :deep))
