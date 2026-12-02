(require storylisps.village.dsl [defentity])
(defentity :person :mara-venn
  (named "Mara Venn")
  (within :alderbank)
  (value :age 34)
  (value :group :working)
  (value :pronouns :she)
  (value :role :baker)
  (link :home :alderbank-21-miller-row)
  (link :child :elin-venn)
  (link :housemate :elin-venn)
  (link :neighbor :salim-dari :jules-penn)
  (link :pets :alderbank-pebble)
  (link :owns :mara-venn-dough-card :mara-venn-key-ring :mara-venn-pocket-tin :mara-venn-gloves)
  (link :works-at :mill-bakehouse)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :scrape :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :brown :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :red :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :waves :green :tan :broad :tall :steady :soft :poised :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep))
