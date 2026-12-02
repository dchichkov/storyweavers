(require storylisps.village.dsl [defentity])
(defentity :person :joan-fox
  (named "Joan Fox")
  (within :fernwick)
  (value :age 70)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :fernwick-31-cress-lane)
  (link :neighbor :ava-watt :hal-amin)
  (link :owns :joan-fox-needle-case :joan-fox-pocket-tin :joan-fox-gloves :joan-fox-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :silver :waves :gray :brown :stocky :medium :brisk :warm :shy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
