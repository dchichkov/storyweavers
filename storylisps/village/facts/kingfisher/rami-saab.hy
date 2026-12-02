(require storylisps.village.dsl [defentity])
(defentity :person :rami-saab
  (named "Rami Saab")
  (within :kingfisher)
  (value :age 16)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :kingfisher-21-kingfisher-way)
  (link :parent :beni-saab :salma-saab)
  (link :sibling :fia-saab)
  (link :housemate :beni-saab :salma-saab :fia-saab)
  (link :owns :rami-saab-jump-rope :rami-saab-satchel :rami-saab-cloth-bag :rami-saab-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :olive :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :olive :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :olive :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :olive :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :olive :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :olive :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :crop :green :tan :broad :tall :brisk :soft :open :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
