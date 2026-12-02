(require storylisps.village.dsl [defentity])
(defentity :person :jules-penn
  (named "Jules Penn")
  (within :alderbank)
  (value :age 42)
  (value :group :working)
  (value :pronouns :he)
  (value :role :mechanic)
  (link :home :alderbank-23-brook-turn)
  (link :child :rafi-penn)
  (link :housemate :rafi-penn)
  (link :neighbor :mara-venn :ada-firth)
  (link :visits :brook-cycle-shed :alder-boat-store)
  (link :pets :alderbank-dot)
  (link :owns :jules-penn-pedal-spanner :jules-penn-cloth-bag :jules-penn-pencil :jules-penn-pocket-tin)
  (link :works-at :brook-cycle-shed)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :turn :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :gray :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :gray :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :right :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :gray :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :turn :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :gray :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :gray :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :gray :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :turn :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :right :firm :mid :turn :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :turn :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :turn :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :turn :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :right :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :turn :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :turn :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :right :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :turn :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :hazel :brown :stocky :short :steady :soft :shy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :turn :working :flex :sight :dark :long :deep))
