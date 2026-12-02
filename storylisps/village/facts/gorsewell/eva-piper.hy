(require storylisps.village.dsl [defentity])
(defentity :person :eva-piper
  (named "Eva Piper")
  (within :gorsewell)
  (value :age 27)
  (value :group :working)
  (value :pronouns :she)
  (value :role :weaver)
  (link :home :gorsewell-27-whitepath)
  (link :child :ott-piper)
  (link :housemate :ott-piper)
  (link :neighbor :osman-yildiz :jemal-kade)
  (link :visits :gorsewell-laundry)
  (link :pets :gorsewell-jelly)
  (link :owns :eva-piper-thread-shuttle :eva-piper-pencil :eva-piper-water-bottle :eva-piper-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :weave :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :right :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :weave :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :weave :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :blue :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :blue :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :right :firm :mid :weave :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :blue :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :weave :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :blue :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :weave :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :blue :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :blue :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :weave :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :right :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :weave :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :weave :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :right :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :weave :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :bob :brown :tan :broad :medium :steady :low :shy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :weave :working :flex :sight :dark :long :deep))
