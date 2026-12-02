(require storylisps.village.dsl [defentity])
(defentity :person :zora-fay
  (named "Zora Fay")
  (within :kingfisher)
  (value :age 31)
  (value :group :working)
  (value :pronouns :she)
  (value :role :driver)
  (link :home :kingfisher-27-dock-end)
  (link :child :eli-fay)
  (link :housemate :eli-fay)
  (link :neighbor :vik-crow :niall-price)
  (link :visits :leat-road-lifeguard-shed)
  (link :pets :kingfisher-click)
  (link :owns :zora-fay-route-pad :zora-fay-water-bottle :zora-fay-pocket-tin :zora-fay-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :record :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :braid :green :beige :stocky :short :brisk :soft :easy :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep))
