(require storylisps.village.dsl [defentity])
(defentity :person :ray-soto
  (named "Ray Soto")
  (within :maplefold)
  (value :age 9)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :maplefold-21-maple-drive)
  (link :parent :tom-soto :mina-soto)
  (link :housemate :tom-soto :mina-soto)
  (link :owns :ray-soto-chalk-box :ray-soto-notebook :ray-soto-pencil :ray-soto-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :gray :tan :small :short :careful :low :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
