(require storylisps.village.dsl [defentity])
(defentity :person :arno-noel
  (named "Arno Noel")
  (within :primrose)
  (value :age 10)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :primrose-21-primrose-road)
  (link :parent :sacha-noel)
  (link :sibling :suri-noel)
  (link :housemate :sacha-noel :suri-noel)
  (link :owns :arno-noel-toy-boat :arno-noel-pocket-tin :arno-noel-gloves :arno-noel-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :red :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :brown :fair :small :short :steady :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
