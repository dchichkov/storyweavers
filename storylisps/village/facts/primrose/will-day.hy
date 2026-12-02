(require storylisps.village.dsl [defentity])
(defentity :person :will-day
  (named "Will Day")
  (within :primrose)
  (value :age 40)
  (value :group :working)
  (value :pronouns :he)
  (value :role :painter)
  (link :home :primrose-27-rose-bend)
  (link :housemate :tari-day)
  (link :visits :meadow-weather-hut)
  (link :owns :will-day-paint-comb :will-day-cloth-bag :will-day-key-ring :will-day-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :clean :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :left :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :clean :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :olive :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :olive :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :left :firm :mid :clean :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :olive :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :clean :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :olive :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :clean :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :olive :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :olive :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :clean :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :wool :cotton :denim :boots :down :blue :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :wool :cotton :denim :boots :down :blue :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :left :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :wool :cotton :denim :boots :down :blue :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :wool :cotton :denim :boots :down :blue :none :pouch :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :wool :cotton :denim :boots :down :blue :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :bare :wool :cotton :denim :boots :down :blue :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :clean :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :left :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :waves :brown :tan :stocky :medium :brisk :bright :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :clean :working :flex :sight :dark :long :deep))
