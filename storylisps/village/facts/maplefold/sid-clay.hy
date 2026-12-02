(require storylisps.village.dsl [defentity])
(defentity :person :sid-clay
  (named "Sid Clay")
  (within :maplefold)
  (value :age 15)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :maplefold-25-acorn-row)
  (link :housemate :lise-clay)
  (link :owns :sid-clay-chalk-box :sid-clay-pencil :sid-clay-pocket-tin :sid-clay-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :blue :fair :lean :tall :easy :quiet :open :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
