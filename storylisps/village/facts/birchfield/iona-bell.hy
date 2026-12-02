(require storylisps.village.dsl [defentity])
(defentity :person :iona-bell
  (named "Iona Bell")
  (within :birchfield)
  (value :age 36)
  (value :group :working)
  (value :pronouns :she)
  (value :role :nurse)
  (link :home :birchfield-21-birch-walk)
  (link :child :lee-bell :oona-bell)
  (link :housemate :danny-bell :lee-bell :oona-bell)
  (link :neighbor :mae-cole :edna-marsh)
  (link :visits :birchfield-reading-room)
  (link :pets :birchfield-pip :birchfield-basil)
  (link :owns :iona-bell-watch :iona-bell-cloth-bag :iona-bell-satchel :iona-bell-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :time :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :left :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :time :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :left :firm :mid :time :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :time :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :time :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :time :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :left :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :time :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :time :kin :work :inside :calm :near :high :ask
    :left :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :time :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :time :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :time :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :time :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :time :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :bob :brown :beige :slight :tall :easy :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :time :working :flex :sight :dark :long :deep))
