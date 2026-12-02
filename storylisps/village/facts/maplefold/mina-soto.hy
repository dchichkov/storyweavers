(require storylisps.village.dsl [defentity])
(defentity :person :mina-soto
  (named "Mina Soto")
  (within :maplefold)
  (value :age 43)
  (value :group :working)
  (value :pronouns :she)
  (value :role :cook)
  (link :home :maplefold-21-maple-drive)
  (link :child :ray-soto)
  (link :housemate :tom-soto :ray-soto)
  (link :visits :acorn-woodshop)
  (link :owns :mina-soto-measuring-cup :mina-soto-pocket-tin :mina-soto-gloves :mina-soto-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :light :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :olive :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :olive :cotton :denim :boots :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :olive :cotton :denim :boots :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :olive :cotton :denim :boots :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :olive :cotton :denim :boots :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :olive :cotton :denim :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :navy :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :navy :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :navy :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :navy :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :navy :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :navy :none :linen :denim :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :braid :brown :beige :broad :short :easy :quiet :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep))
