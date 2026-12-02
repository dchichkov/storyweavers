(require storylisps.village.dsl [defentity])
(defentity :person :vik-crow
  (named "Vik Crow")
  (within :kingfisher)
  (value :age 44)
  (value :group :working)
  (value :pronouns :he)
  (value :role :clerk)
  (link :home :kingfisher-25-willow-run)
  (link :child :tara-crow)
  (link :housemate :tara-crow)
  (link :neighbor :liv-aster :zora-fay)
  (link :visits :dock-tea-stall)
  (link :pets :kingfisher-float :kingfisher-pike)
  (link :owns :vik-crow-receipt-folder :vik-crow-notebook :vik-crow-pocket-tin :vik-crow-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :file :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :blue :brown :slight :medium :steady :low :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :long :deep))
