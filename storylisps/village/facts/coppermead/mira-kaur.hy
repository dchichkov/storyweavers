(require storylisps.village.dsl [defentity])
(defentity :person :mira-kaur
  (named "Mira Kaur")
  (within :coppermead)
  (value :age 8)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :coppermead-21-copper-way)
  (link :parent :ravi-kaur)
  (link :grandparent :selma-kaur)
  (link :sibling :nila-kaur)
  (link :housemate :selma-kaur :ravi-kaur :nila-kaur)
  (link :owns :mira-kaur-chalk-box :mira-kaur-water-bottle :mira-kaur-gloves :mira-kaur-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :bob :gray :fair :small :short :steady :warm :poised :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
