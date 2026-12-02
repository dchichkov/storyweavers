(require storylisps.village.dsl [defentity])
(defentity :person :jay-north
  (named "Jay North")
  (within :coppermead)
  (value :age 11)
  (value :group :child)
  (value :pronouns :they)
  (value :role :student)
  (link :home :coppermead-27-nettle-end)
  (link :parent :mika-north)
  (link :housemate :mika-north)
  (link :owns :jay-north-plant-labels :jay-north-satchel :jay-north-cloth-bag :jay-north-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :crop :blue :beige :small :short :steady :warm :open :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
