(require storylisps.village.dsl [defentity])
(defentity :person :suri-noel
  (named "Suri Noel")
  (within :primrose)
  (value :age 3)
  (value :group :child)
  (value :pronouns :she)
  (value :role :preschooler)
  (link :home :primrose-21-primrose-road)
  (link :parent :sacha-noel)
  (link :sibling :arno-noel)
  (link :housemate :sacha-noel :arno-noel)
  (link :owns :suri-noel-jump-rope :suri-noel-water-bottle :suri-noel-cloth-bag :suri-noel-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :curls :hazel :beige :small :short :careful :bright :easy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
