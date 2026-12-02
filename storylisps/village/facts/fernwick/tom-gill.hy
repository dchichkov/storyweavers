(require storylisps.village.dsl [defentity])
(defentity :person :tom-gill
  (named "Tom Gill")
  (within :fernwick)
  (value :age 12)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :fernwick-25-school-brae)
  (link :parent :mara-gill)
  (link :housemate :mara-gill)
  (link :owns :tom-gill-chalk-box :tom-gill-gloves :tom-gill-pencil :tom-gill-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :gray :tan :broad :short :easy :soft :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
