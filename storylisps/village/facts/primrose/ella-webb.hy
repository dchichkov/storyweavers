(require storylisps.village.dsl [defentity])
(defentity :person :ella-webb
  (named "Ella Webb")
  (within :primrose)
  (value :age 72)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :primrose-25-violet-row)
  (link :grandchild :zo-webb)
  (link :child :dian-webb)
  (link :housemate :dian-webb :zo-webb)
  (link :owns :ella-webb-needle-case :ella-webb-rain-hat :ella-webb-gloves :ella-webb-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :plum :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :plum :cotton :twill :boots :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :plum :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :plum :cotton :twill :boots :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :plum :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :plum :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :white :braid :brown :brown :lean :tall :brisk :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :long :deep))
