(require storylisps.village.dsl [defentity])
(defentity :person :zo-webb
  (named "Zo Webb")
  (within :primrose)
  (value :age 9)
  (value :group :child)
  (value :pronouns :they)
  (value :role :pupil)
  (link :home :primrose-25-violet-row)
  (link :parent :dian-webb)
  (link :grandparent :ella-webb)
  (link :housemate :dian-webb :ella-webb)
  (link :owns :zo-webb-tally-beads :zo-webb-notebook :zo-webb-gloves :zo-webb-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :olive :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :wool :cotton :twill :boots :down :red :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :wool :cotton :twill :boots :down :red :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :wool :cotton :twill :boots :down :red :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :wool :cotton :twill :boots :down :red :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :wool :cotton :twill :boots :down :red :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :bare :wool :cotton :twill :boots :down :red :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :waves :gray :brown :small :short :steady :warm :open :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
