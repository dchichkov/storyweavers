(require storylisps.village.dsl [defentity])
(defentity :person :enzo-lane
  (named "Enzo Lane")
  (within :eastgate)
  (value :age 48)
  (value :group :working)
  (value :pronouns :he)
  (value :role :engineer)
  (link :home :eastgate-23-market-walk)
  (link :child :ciro-lane)
  (link :housemate :ciro-lane)
  (link :neighbor :reem-moss :lia-kent)
  (link :visits :market-repair-shed)
  (link :pets :eastgate-clack :eastgate-wolf)
  (link :owns :enzo-lane-pocket-ruler :enzo-lane-water-bottle :enzo-lane-key-ring :enzo-lane-pocket-tin)
  (link :works-at :market-repair-shed)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :red :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :red :cotton :denim :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :red :cotton :denim :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :red :cotton :denim :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :red :cotton :denim :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :red :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :waves :brown :brown :slight :short :steady :bright :shy :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep))
