(require storylisps.village.dsl [defentity])
(defentity :person :osman-yildiz
  (named "Osman Yildiz")
  (within :gorsewell)
  (value :age 52)
  (value :group :working)
  (value :pronouns :he)
  (value :role :driver)
  (link :home :gorsewell-25-haw-lane)
  (link :child :sena-yildiz)
  (link :housemate :sena-yildiz)
  (link :neighbor :usha-patel :eva-piper)
  (link :visits :whitepath-parcel-shed)
  (link :pets :gorsewell-pru :gorsewell-wag)
  (link :owns :osman-yildiz-route-pad :osman-yildiz-pocket-tin :osman-yildiz-cloth-bag :osman-yildiz-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :record :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :crop :green :brown :stocky :medium :easy :quiet :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep))
