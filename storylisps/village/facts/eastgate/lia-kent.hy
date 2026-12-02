(require storylisps.village.dsl [defentity])
(defentity :person :lia-kent
  (named "Lia Kent")
  (within :eastgate)
  (value :age 42)
  (value :group :working)
  (value :pronouns :she)
  (value :role :nurse)
  (link :home :eastgate-25-milk-row)
  (link :child :mel-kent)
  (link :housemate :mel-kent)
  (link :neighbor :enzo-lane :bina-gray)
  (link :visits :milk-row-dairy)
  (link :pets :eastgate-cob :eastgate-flake)
  (link :owns :lia-kent-watch :lia-kent-pocket-tin :lia-kent-key-ring :lia-kent-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :time :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :gray :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :gray :none :pouch :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :gray :none :pouch :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :gray :none :pouch :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :gray :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :bare :wool :cotton :denim :boots :down :gray :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :braid :blue :fair :stocky :short :easy :soft :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :time :working :flex :sight :dark :long :deep))
