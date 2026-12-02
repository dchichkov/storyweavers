(require storylisps.village.dsl [defentity])
(defentity :person :lou-hart
  (named "Lou Hart")
  (within :gorsewell)
  (value :age 31)
  (value :group :working)
  (value :pronouns :they)
  (value :role :cleaner)
  (link :home :gorsewell-21-gorse-way)
  (link :child :kit-hart)
  (link :housemate :kit-hart)
  (link :neighbor :usha-patel :enid-pike)
  (link :visits :gorse-pump-house)
  (link :pets :gorsewell-pecan :gorsewell-pompom)
  (link :owns :lou-hart-pocket-ruler :lou-hart-satchel :lou-hart-pocket-tin :lou-hart-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :gray :brown :broad :short :easy :warm :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep))
