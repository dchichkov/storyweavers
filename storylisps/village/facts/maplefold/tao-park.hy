(require storylisps.village.dsl [defentity])
(defentity :person :tao-park
  (named "Tao Park")
  (within :maplefold)
  (value :age 13)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :maplefold-27-elm-turn)
  (link :parent :sami-park)
  (link :housemate :sami-park)
  (link :owns :tao-park-plant-labels :tao-park-cloth-bag :tao-park-water-bottle :tao-park-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :navy :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :navy :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :navy :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :navy :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :navy :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :navy :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :crop :hazel :beige :stocky :short :easy :bright :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
