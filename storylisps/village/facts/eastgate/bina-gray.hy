(require storylisps.village.dsl [defentity])
(defentity :person :bina-gray
  (named "Bina Gray")
  (within :eastgate)
  (value :age 29)
  (value :group :working)
  (value :pronouns :she)
  (value :role :painter)
  (link :home :eastgate-27-gravel-cross)
  (link :child :nia-gray)
  (link :housemate :meg-gray :nia-gray)
  (link :neighbor :lia-kent :jem-nash)
  (link :visits :gravel-bus-shelter)
  (link :pets :eastgate-sprig)
  (link :owns :bina-gray-paint-comb :bina-gray-rain-hat :bina-gray-pencil :bina-gray-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :clean :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :gray :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :knit :red :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :knit :red :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :knit :red :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :knit :red :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :knit :red :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :curls :gray :brown :broad :medium :steady :quiet :easy :quick
    :knit :red :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :long :deep))
