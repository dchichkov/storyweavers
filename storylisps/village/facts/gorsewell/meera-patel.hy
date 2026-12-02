(require storylisps.village.dsl [defentity])
(defentity :person :meera-patel
  (named "Meera Patel")
  (within :gorsewell)
  (value :age 15)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :gorsewell-23-well-steps)
  (link :parent :usha-patel :dev-patel)
  (link :sibling :kiran-patel)
  (link :housemate :usha-patel :dev-patel :kiran-patel)
  (link :owns :meera-patel-chalk-box :meera-patel-notebook :meera-patel-pencil :meera-patel-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :gray :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :gray :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :gray :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :gray :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :gray :cotton :twill :boots :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :gray :cotton :twill :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :curls :hazel :tan :stocky :tall :easy :warm :poised :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
