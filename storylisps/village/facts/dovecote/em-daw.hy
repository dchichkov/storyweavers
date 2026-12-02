(require storylisps.village.dsl [defentity])
(defentity :person :em-daw
  (named "Em Daw")
  (within :dovecote)
  (value :age 37)
  (value :group :working)
  (value :pronouns :they)
  (value :role :nurse)
  (link :home :dovecote-23-church-spinney)
  (link :child :ivo-daw :alda-daw)
  (link :housemate :ivo-daw :alda-daw)
  (link :neighbor :nell-reed :anna-yu)
  (link :visits :stone-arch-florist)
  (link :pets :dovecote-rook :dovecote-midge)
  (link :owns :em-daw-watch :em-daw-gloves :em-daw-notebook :em-daw-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :time :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :brown :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :brown :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :brown :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :brown :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :brown :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :brown :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :green :brown :stocky :short :steady :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :long :deep))
