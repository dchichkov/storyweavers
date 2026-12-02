(require storylisps.village.dsl [defentity])
(defentity :person :ada-firth
  (named "Ada Firth")
  (within :alderbank)
  (value :age 28)
  (value :group :working)
  (value :pronouns :she)
  (value :role :gardener)
  (link :home :alderbank-25-wren-lane)
  (link :neighbor :jules-penn :morgan-dill)
  (link :visits :wren-weigh-house)
  (link :pets :alderbank-clove)
  (link :owns :ada-firth-sowing-dibber :ada-firth-cloth-bag :ada-firth-rain-hat :ada-firth-key-ring)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :plant :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :brown :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :brown :cotton :cord :boots :down :none :none :tote :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :brown :cotton :cord :boots :down :none :none :tote :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :brown :cotton :cord :boots :down :none :none :tote :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :brown :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :brown :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :red :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :red :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :red :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :red :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :red :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :red :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :crop :blue :beige :broad :short :steady :bright :easy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :long :deep))
