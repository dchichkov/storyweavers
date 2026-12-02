(require storylisps.village.dsl [defentity])
(defentity :person :pavel-cruz
  (named "Pavel Cruz")
  (within :northmere)
  (value :age 39)
  (value :group :working)
  (value :pronouns :he)
  (value :role :gardener)
  (link :home :northmere-21-northmere-lane)
  (link :child :bea-cruz)
  (link :housemate :celia-cruz :bea-cruz)
  (link :neighbor :bryn-lake :gita-sen)
  (link :visits :northmere-greenhouse)
  (link :pets :northmere-shale :northmere-ebb)
  (link :owns :pavel-cruz-sowing-dibber :pavel-cruz-water-bottle :pavel-cruz-gloves :pavel-cruz-notebook)
  (link :works-at :northmere-greenhouse)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :plant :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :curls :brown :beige :broad :tall :steady :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :long :deep))
