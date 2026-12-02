(require storylisps.village.dsl [defentity])
(defentity :person :rin-dan
  (named "Rin Dan")
  (within :maplefold)
  (value :age 5)
  (value :group :child)
  (value :pronouns :they)
  (value :role :pupil)
  (link :home :maplefold-23-red-sill)
  (link :parent :moss-dan)
  (link :sibling :ami-dan)
  (link :housemate :moss-dan :ami-dan)
  (link :owns :rin-dan-jump-rope :rin-dan-water-bottle :rin-dan-pocket-tin :rin-dan-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :tan :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :tan :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :tan :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :tan :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :tan :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :tan :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :gray :beige :small :short :easy :low :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
