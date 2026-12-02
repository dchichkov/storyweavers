(require storylisps.village.dsl [defentity])
(defentity :person :ava-watt
  (named "Ava Watt")
  (within :fernwick)
  (value :age 22)
  (value :group :working)
  (value :pronouns :she)
  (value :role :courier)
  (link :home :fernwick-29-fern-road)
  (link :neighbor :beth-knox :joan-fox)
  (link :visits :school-brae-kiosk)
  (link :pets :fernwick-swish)
  (link :owns :ava-watt-parcel-strap :ava-watt-cloth-bag :ava-watt-pencil :ava-watt-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :secure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :navy :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :navy :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :navy :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :navy :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :navy :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :navy :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :pouch :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :pouch :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :pouch :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :secure :kin :work :out :calm :near :high :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :secure :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :secure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :secure :kin :work :out :calm :work :steady :ask
    :left :firm :mid :secure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :secure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :crop :green :beige :broad :tall :brisk :soft :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :secure :working :flex :sight :dark :long :deep))
