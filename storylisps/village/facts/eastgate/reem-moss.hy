(require storylisps.village.dsl [defentity])
(defentity :person :reem-moss
  (named "Reem Moss")
  (within :eastgate)
  (value :age 32)
  (value :group :working)
  (value :pronouns :she)
  (value :role :clerk)
  (link :home :eastgate-21-east-avenue)
  (link :child :faris-moss :rana-moss)
  (link :housemate :faris-moss :rana-moss)
  (link :neighbor :enzo-lane :ned-lloyd)
  (link :visits :eastgate-parcel-room)
  (link :pets :eastgate-minx :eastgate-frog)
  (link :owns :reem-moss-receipt-folder :reem-moss-key-ring :reem-moss-gloves :reem-moss-pocket-tin)
  (link :works-at :eastgate-parcel-room)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :file :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :plum :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :plum :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :plum :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :plum :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :plum :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :plum :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :crop :gray :tan :stocky :short :brisk :soft :open :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :file :working :flex :sight :dark :long :deep))
