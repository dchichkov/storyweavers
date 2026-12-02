(require storylisps.village.dsl [defentity])
(defentity :person :ula-dunn
  (named "Ula Dunn")
  (within :coppermead)
  (value :age 63)
  (value :group :working)
  (value :pronouns :she)
  (value :role :baker)
  (link :home :coppermead-31-bell-green)
  (link :neighbor :ren-tan :selma-kaur)
  (link :visits :copper-notice-room)
  (link :pets :coppermead-moss)
  (link :owns :ula-dunn-dough-card :ula-dunn-satchel :ula-dunn-pencil :ula-dunn-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :scrape :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :gray :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :gray :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :gray :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :gray :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :gray :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :gray :cotton :cord :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :crop :gray :tan :stocky :tall :easy :low :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep))
