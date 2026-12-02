(require storylisps.village.dsl [defentity])
(defentity :person :tara-crow
  (named "Tara Crow")
  (within :kingfisher)
  (value :age 12)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :kingfisher-25-willow-run)
  (link :parent :vik-crow)
  (link :housemate :vik-crow)
  (link :owns :tara-crow-toy-boat :tara-crow-satchel :tara-crow-water-bottle :tara-crow-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :blue :none :linen :denim :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :blue :none :linen :denim :shoes :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :blue :none :linen :denim :shoes :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :blue :none :linen :denim :shoes :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :blue :none :linen :denim :shoes :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :blue :none :linen :denim :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :brown :brown :lean :tall :easy :soft :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
