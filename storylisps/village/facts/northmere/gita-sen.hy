(require storylisps.village.dsl [defentity])
(defentity :person :gita-sen
  (named "Gita Sen")
  (within :northmere)
  (value :age 70)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :northmere-31-mirror-turn)
  (link :neighbor :kim-ross :pavel-cruz)
  (link :owns :gita-sen-needle-case :gita-sen-gloves :gita-sen-cloth-bag :gita-sen-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :gray :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :silver :waves :hazel :tan :slight :tall :easy :warm :easy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
