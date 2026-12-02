(require storylisps.village.dsl [defentity])
(defentity :person :noel-kim
  (named "Noel Kim")
  (within :birchfield)
  (value :age 29)
  (value :group :working)
  (value :pronouns :he)
  (value :role :driver)
  (link :home :birchfield-27-orchard-bank)
  (link :child :ari-kim)
  (link :housemate :ari-kim)
  (link :neighbor :anwar-hess :tess-lark)
  (link :visits :littlefield-store)
  (link :pets :birchfield-peep)
  (link :owns :noel-kim-route-pad :noel-kim-cloth-bag :noel-kim-water-bottle :noel-kim-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :record :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :left :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :left :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :record :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :record :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :left :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :left :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :bob :gray :beige :slight :medium :steady :quiet :open :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :record :working :flex :sight :dark :long :deep))
