(require storylisps.village.dsl [defentity])
(defentity :person :tari-okoro
  (named "Tari Okoro")
  (within :dovecote)
  (value :age 24)
  (value :group :working)
  (value :pronouns :she)
  (value :role :potter)
  (link :home :dovecote-29-dove-street)
  (link :neighbor :billy-dean :emmett-reed)
  (link :visits :spinney-seed-house)
  (link :pets :dovecote-seed)
  (link :owns :tari-okoro-rim-sponge :tari-okoro-satchel :tari-okoro-pencil :tari-okoro-key-ring)
  (link :works-at :pear-tree-kiln)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :wipe :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :near :high :ask
    :right :firm :mid :wipe :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :wipe :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :wipe :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :wipe :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :near :high :ask
    :right :firm :mid :wipe :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :wipe :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :wipe :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :wipe :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :near :high :ask
    :right :firm :mid :wipe :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :wipe :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :wipe :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :wipe :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :wipe :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :wipe :kin :work :inside :calm :near :high :ask
    :right :firm :mid :wipe :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :wipe :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :wipe :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :wipe :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :wipe :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :wipe :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :braid :gray :tan :stocky :medium :brisk :soft :poised :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :wipe :working :flex :sight :dark :long :deep))
