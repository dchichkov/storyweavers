(require storylisps.village.dsl [defentity])
(defentity :person :ren-tan
  (named "Ren Tan")
  (within :coppermead)
  (value :age 28)
  (value :group :working)
  (value :pronouns :he)
  (value :role :courier)
  (link :home :coppermead-29-copper-way)
  (link :neighbor :mika-north :ula-dunn)
  (link :visits :bell-play-shed)
  (link :pets :coppermead-cedar)
  (link :owns :ren-tan-parcel-strap :ren-tan-pencil :ren-tan-gloves :ren-tan-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :secure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :none :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :none :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :none :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :waves :green :fair :slight :tall :easy :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :long :deep))
