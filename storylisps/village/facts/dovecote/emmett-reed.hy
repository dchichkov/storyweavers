(require storylisps.village.dsl [defentity])
(defentity :person :emmett-reed
  (named "Emmett Reed")
  (within :dovecote)
  (value :age 76)
  (value :group :elder)
  (value :pronouns :he)
  (value :role :retiree)
  (link :home :dovecote-31-church-spinney)
  (link :neighbor :tari-okoro :nell-reed)
  (link :owns :emmett-reed-needle-case :emmett-reed-notebook :emmett-reed-pocket-tin :emmett-reed-key-ring)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :silver :bob :gray :fair :lean :medium :brisk :warm :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
