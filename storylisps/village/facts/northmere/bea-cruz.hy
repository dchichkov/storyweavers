(require storylisps.village.dsl [defentity])
(defentity :person :bea-cruz
  (named "Bea Cruz")
  (within :northmere)
  (value :age 11)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :northmere-21-northmere-lane)
  (link :parent :pavel-cruz :celia-cruz)
  (link :housemate :pavel-cruz :celia-cruz)
  (link :owns :bea-cruz-plant-labels :bea-cruz-satchel :bea-cruz-gloves :bea-cruz-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :braid :gray :beige :small :short :easy :low :poised :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
