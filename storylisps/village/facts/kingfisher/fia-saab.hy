(require storylisps.village.dsl [defentity])
(defentity :person :fia-saab
  (named "Fia Saab")
  (within :kingfisher)
  (value :age 10)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :kingfisher-21-kingfisher-way)
  (link :parent :beni-saab :salma-saab)
  (link :sibling :rami-saab)
  (link :housemate :beni-saab :salma-saab :rami-saab)
  (link :owns :fia-saab-toy-boat :fia-saab-notebook :fia-saab-pencil :fia-saab-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :gray :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :gray :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :gray :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :gray :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :gray :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :gray :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :crop :hazel :fair :small :short :careful :warm :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
