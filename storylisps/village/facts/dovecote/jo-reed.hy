(require storylisps.village.dsl [defentity])
(defentity :person :jo-reed
  (named "Jo Reed")
  (within :dovecote)
  (value :age 17)
  (value :group :child)
  (value :pronouns :they)
  (value :role :student)
  (link :home :dovecote-21-dove-street)
  (link :parent :nell-reed :hamid-reed)
  (link :housemate :nell-reed :hamid-reed)
  (link :owns :jo-reed-tally-beads :jo-reed-gloves :jo-reed-pencil :jo-reed-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :brown :fair :lean :tall :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
