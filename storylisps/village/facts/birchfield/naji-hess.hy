(require storylisps.village.dsl [defentity])
(defentity :person :naji-hess
  (named "Naji Hess")
  (within :birchfield)
  (value :age 15)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :birchfield-25-lime-fold)
  (link :parent :anwar-hess)
  (link :housemate :anwar-hess)
  (link :owns :naji-hess-chalk-box :naji-hess-water-bottle :naji-hess-notebook :naji-hess-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :braid :hazel :brown :lean :short :steady :low :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
