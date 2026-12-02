(require storylisps.village.dsl [defentity])
(defentity :person :mo-aster
  (named "Mo Aster")
  (within :kingfisher)
  (value :age 5)
  (value :group :child)
  (value :pronouns :they)
  (value :role :pupil)
  (link :home :kingfisher-23-leat-road)
  (link :parent :liv-aster)
  (link :housemate :liv-aster)
  (link :owns :mo-aster-chalk-box :mo-aster-rain-hat :mo-aster-satchel :mo-aster-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :tan :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :tan :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :tan :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :tan :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :tan :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :tan :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :tan :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :bob :hazel :brown :small :short :steady :warm :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
