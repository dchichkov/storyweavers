(require storylisps.village.dsl [defentity])
(defentity :person :oona-bell
  (named "Oona Bell")
  (within :birchfield)
  (value :age 6)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :birchfield-21-birch-walk)
  (link :parent :iona-bell :danny-bell)
  (link :sibling :lee-bell)
  (link :housemate :iona-bell :danny-bell :lee-bell)
  (link :owns :oona-bell-chalk-box :oona-bell-rain-hat :oona-bell-cloth-bag :oona-bell-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :crop :brown :beige :small :short :easy :soft :open :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
