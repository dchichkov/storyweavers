(require storylisps.village.dsl [defentity])
(defentity :person :kim-ross
  (named "Kim Ross")
  (within :northmere)
  (value :age 61)
  (value :group :working)
  (value :pronouns :they)
  (value :role :turner)
  (link :home :northmere-29-northmere-lane)
  (link :neighbor :aled-pond :gita-sen)
  (link :visits :basin-edge-locker)
  (link :pets :northmere-roar)
  (link :owns :kim-ross-caliper :kim-ross-notebook :kim-ross-satchel :kim-ross-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :knit :red :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :knit :red :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :knit :red :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :knit :red :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :knit :red :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :crop :blue :tan :stocky :tall :steady :warm :shy :quick
    :knit :red :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep))
