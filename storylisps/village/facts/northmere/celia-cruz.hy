(require storylisps.village.dsl [defentity])
(defentity :person :celia-cruz
  (named "Celia Cruz")
  (within :northmere)
  (value :age 41)
  (value :group :working)
  (value :pronouns :she)
  (value :role :driver)
  (link :home :northmere-21-northmere-lane)
  (link :child :bea-cruz)
  (link :housemate :pavel-cruz :bea-cruz)
  (link :visits :basin-sports-hut)
  (link :owns :celia-cruz-route-pad :celia-cruz-satchel :celia-cruz-pencil :celia-cruz-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :record :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :braid :hazel :beige :lean :medium :steady :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep))
