(require storylisps.village.dsl [defentity])
(defentity :person :june-cope
  (named "June Cope")
  (within :coppermead)
  (value :age 46)
  (value :group :working)
  (value :pronouns :she)
  (value :role :electrician)
  (link :home :coppermead-23-bell-green)
  (link :child :lew-cope)
  (link :housemate :lew-cope)
  (link :neighbor :selma-kaur :zaki-ames)
  (link :visits :pond-watch-hut)
  (link :pets :coppermead-oat :coppermead-skip)
  (link :owns :june-cope-pocket-ruler :june-cope-pocket-tin :june-cope-rain-hat :june-cope-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :bare :wool :cotton :denim :boots :down :olive :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :curls :brown :fair :broad :short :easy :quiet :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep))
