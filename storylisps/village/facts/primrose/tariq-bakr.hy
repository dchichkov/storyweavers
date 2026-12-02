(require storylisps.village.dsl [defentity])
(defentity :person :tariq-bakr
  (named "Tariq Bakr")
  (within :primrose)
  (value :age 15)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :primrose-23-low-meadow)
  (link :parent :farah-bakr)
  (link :housemate :farah-bakr)
  (link :owns :tariq-bakr-puzzle-book :tariq-bakr-cloth-bag :tariq-bakr-pencil :tariq-bakr-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :navy :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :navy :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :navy :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :navy :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :navy :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :navy :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :curls :hazel :brown :lean :tall :brisk :low :poised :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
