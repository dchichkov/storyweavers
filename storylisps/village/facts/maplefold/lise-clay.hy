(require storylisps.village.dsl [defentity])
(defentity :person :lise-clay
  (named "Lise Clay")
  (within :maplefold)
  (value :age 28)
  (value :group :working)
  (value :pronouns :she)
  (value :role :turner)
  (link :home :maplefold-25-acorn-row)
  (link :housemate :sid-clay)
  (link :neighbor :moss-dan :sami-park)
  (link :visits :elm-turn-shelter)
  (link :pets :maplefold-ginger :maplefold-spool)
  (link :owns :lise-clay-caliper :lise-clay-rain-hat :lise-clay-notebook :lise-clay-gloves)
  (link :works-at :acorn-woodshop)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :bob :blue :beige :stocky :short :steady :low :easy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep))
