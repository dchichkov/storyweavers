(require storylisps.village.dsl [defentity])
(defentity :person :salma-saab
  (named "Salma Saab")
  (within :kingfisher)
  (value :age 42)
  (value :group :working)
  (value :pronouns :she)
  (value :role :cook)
  (link :home :kingfisher-21-kingfisher-way)
  (link :child :fia-saab :rami-saab)
  (link :housemate :beni-saab :fia-saab :rami-saab)
  (link :visits :kingfisher-bird-hide)
  (link :owns :salma-saab-measuring-cup :salma-saab-water-bottle :salma-saab-satchel :salma-saab-key-ring)
  (link :works-at :dock-tea-stall)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :gray :brown :slight :medium :careful :quiet :poised :quick
    :knit :red :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :measure :working :flex :sight :dark :long :deep))
