(require storylisps.village.dsl [defentity])
(defentity :person :nila-kaur
  (named "Nila Kaur")
  (within :coppermead)
  (value :age 14)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :coppermead-21-copper-way)
  (link :parent :ravi-kaur)
  (link :grandparent :selma-kaur)
  (link :sibling :mira-kaur)
  (link :housemate :selma-kaur :ravi-kaur :mira-kaur)
  (link :owns :nila-kaur-puzzle-book :nila-kaur-pencil :nila-kaur-gloves :nila-kaur-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :crop :gray :tan :lean :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
