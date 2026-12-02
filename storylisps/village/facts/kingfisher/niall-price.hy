(require storylisps.village.dsl [defentity])
(defentity :person :niall-price
  (named "Niall Price")
  (within :kingfisher)
  (value :age 62)
  (value :group :working)
  (value :pronouns :he)
  (value :role :librarian)
  (link :home :kingfisher-29-kingfisher-way)
  (link :neighbor :zora-fay :sue-hale)
  (link :visits :kingfisher-museum-store)
  (link :pets :kingfisher-panko)
  (link :owns :niall-price-date-stamp :niall-price-rain-hat :niall-price-satchel :niall-price-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :stamp :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :left :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :stamp :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :stamp :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :left :firm :mid :stamp :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :stamp :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :stamp :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :stamp :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :left :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :stamp :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :stamp :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :left :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :stamp :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :hazel :brown :lean :tall :easy :quiet :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :stamp :working :flex :sight :dark :long :deep))
