(require storylisps.village.dsl [defentity])
(defentity :person :nell-reed
  (named "Nell Reed")
  (within :dovecote)
  (value :age 41)
  (value :group :working)
  (value :pronouns :she)
  (value :role :florist)
  (link :home :dovecote-21-dove-street)
  (link :child :jo-reed)
  (link :housemate :hamid-reed :jo-reed)
  (link :neighbor :em-daw :emmett-reed)
  (link :visits :dove-parish-hall)
  (link :pets :dovecote-flick :dovecote-calico)
  (link :owns :nell-reed-stem-gauge :nell-reed-pocket-tin :nell-reed-satchel :nell-reed-notebook)
  (link :works-at :stone-arch-florist)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :red :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :red :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :red :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :red :none :satchel :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :red :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :red :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :green :fair :broad :short :steady :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep))
