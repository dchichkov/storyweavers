(require storylisps.village.dsl [defentity])
(defentity :person :sue-hale
  (named "Sue Hale")
  (within :kingfisher)
  (value :age 74)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :kingfisher-31-leat-road)
  (link :neighbor :niall-price :beni-saab)
  (link :owns :sue-hale-needle-case :sue-hale-rain-hat :sue-hale-pocket-tin :sue-hale-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :silver :curls :hazel :tan :lean :short :brisk :soft :open :quick
    :knit :red :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
