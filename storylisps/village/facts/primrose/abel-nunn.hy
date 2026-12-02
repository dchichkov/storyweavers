(require storylisps.village.dsl [defentity])
(defentity :person :abel-nunn
  (named "Abel Nunn")
  (within :primrose)
  (value :age 59)
  (value :group :working)
  (value :pronouns :he)
  (value :role :watchmaker)
  (link :home :primrose-29-primrose-road)
  (link :neighbor :tari-day :blythe-pope)
  (link :visits :primrose-potting-house)
  (link :pets :primrose-dust)
  (link :owns :abel-nunn-pocket-ruler :abel-nunn-cloth-bag :abel-nunn-gloves :abel-nunn-key-ring)
  (link :works-at :violet-watchmaker)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :hazel :fair :stocky :tall :easy :quiet :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
