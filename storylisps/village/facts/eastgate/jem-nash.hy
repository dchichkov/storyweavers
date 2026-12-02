(require storylisps.village.dsl [defentity])
(defentity :person :jem-nash
  (named "Jem Nash")
  (within :eastgate)
  (value :age 51)
  (value :group :working)
  (value :pronouns :they)
  (value :role :grocer)
  (link :home :eastgate-29-east-avenue)
  (link :neighbor :bina-gray :ned-lloyd)
  (link :visits :market-box-office)
  (link :pets :eastgate-titch)
  (link :owns :jem-nash-pocket-ruler :jem-nash-key-ring :jem-nash-cloth-bag :jem-nash-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :crop :blue :brown :broad :short :easy :low :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
