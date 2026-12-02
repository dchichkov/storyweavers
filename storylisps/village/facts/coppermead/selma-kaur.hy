(require storylisps.village.dsl [defentity])
(defentity :person :selma-kaur
  (named "Selma Kaur")
  (within :coppermead)
  (value :age 67)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :coppermead-21-copper-way)
  (link :grandchild :mira-kaur :nila-kaur)
  (link :child :ravi-kaur)
  (link :housemate :ravi-kaur :mira-kaur :nila-kaur)
  (link :neighbor :june-cope :ula-dunn)
  (link :owns :selma-kaur-needle-case :selma-kaur-cloth-bag :selma-kaur-rain-hat :selma-kaur-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :olive :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :olive :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :olive :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :olive :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :olive :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :olive :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :gray :brown :lean :short :careful :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
