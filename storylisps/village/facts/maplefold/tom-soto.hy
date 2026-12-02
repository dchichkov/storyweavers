(require storylisps.village.dsl [defentity])
(defentity :person :tom-soto
  (named "Tom Soto")
  (within :maplefold)
  (value :age 41)
  (value :group :working)
  (value :pronouns :he)
  (value :role :tailor)
  (link :home :maplefold-21-maple-drive)
  (link :child :ray-soto)
  (link :housemate :mina-soto :ray-soto)
  (link :neighbor :moss-dan :ron-ford)
  (link :visits :maplefold-menswear)
  (link :pets :maplefold-twill :maplefold-nip)
  (link :owns :tom-soto-tape-measure :tom-soto-gloves :tom-soto-rain-hat :tom-soto-pocket-tin)
  (link :works-at :maplefold-menswear)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :brown :tan :lean :medium :steady :bright :shy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep))
