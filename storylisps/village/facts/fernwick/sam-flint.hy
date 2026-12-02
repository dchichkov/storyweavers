(require storylisps.village.dsl [defentity])
(defentity :person :sam-flint
  (named "Sam Flint")
  (within :fernwick)
  (value :age 28)
  (value :group :working)
  (value :pronouns :they)
  (value :role :mechanic)
  (link :home :fernwick-23-cress-lane)
  (link :child :lake-flint)
  (link :housemate :lake-flint)
  (link :neighbor :hal-amin :mara-gill)
  (link :visits :cress-steps-library)
  (link :pets :fernwick-cress :fernwick-toot)
  (link :owns :sam-flint-pedal-spanner :sam-flint-rain-hat :sam-flint-cloth-bag :sam-flint-notebook)
  (link :works-at :fernwick-bike-shed)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :turn :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :left :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :turn :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :turn :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :left :firm :mid :turn :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :turn :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :turn :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :turn :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :left :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :turn :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :turn :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :turn :kin :work :inside :calm :near :high :ask
    :left :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :turn :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :turn :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :turn :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :turn :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :turn :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :crop :blue :fair :stocky :medium :brisk :warm :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :turn :working :flex :sight :dark :long :deep))
