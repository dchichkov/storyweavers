(require storylisps.village.dsl [defentity])
(defentity :person :anwar-hess
  (named "Anwar Hess")
  (within :birchfield)
  (value :age 45)
  (value :group :working)
  (value :pronouns :he)
  (value :role :grocer)
  (link :home :birchfield-25-lime-fold)
  (link :child :naji-hess)
  (link :housemate :naji-hess)
  (link :neighbor :mae-cole :noel-kim)
  (link :visits :lime-fold-shelter)
  (link :pets :birchfield-mottle :birchfield-lily)
  (link :owns :anwar-hess-pocket-ruler :anwar-hess-notebook :anwar-hess-gloves :anwar-hess-pocket-tin)
  (link :works-at :littlefield-store)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :crop :brown :brown :slight :short :steady :soft :easy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
