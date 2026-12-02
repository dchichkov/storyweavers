(require storylisps.village.dsl [defentity])
(defentity :person :tari-day
  (named "Tari Day")
  (within :primrose)
  (value :age 38)
  (value :group :working)
  (value :pronouns :he)
  (value :role :baker)
  (link :home :primrose-27-rose-bend)
  (link :housemate :will-day)
  (link :neighbor :dian-webb :abel-nunn)
  (link :visits :rose-bend-milk-kiosk)
  (link :pets :primrose-bun)
  (link :owns :tari-day-dough-card :tari-day-cloth-bag :tari-day-pencil :tari-day-satchel)
  (link :works-at :primrose-cake-shop)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :scrape :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :red :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :braid :gray :tan :broad :tall :easy :bright :easy :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep))
