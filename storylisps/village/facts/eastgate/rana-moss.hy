(require storylisps.village.dsl [defentity])
(defentity :person :rana-moss
  (named "Rana Moss")
  (within :eastgate)
  (value :age 3)
  (value :group :child)
  (value :pronouns :she)
  (value :role :preschooler)
  (link :home :eastgate-21-east-avenue)
  (link :parent :reem-moss)
  (link :sibling :faris-moss)
  (link :housemate :reem-moss :faris-moss)
  (link :owns :rana-moss-plant-labels :rana-moss-rain-hat :rana-moss-pocket-tin :rana-moss-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :gray :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :gray :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :gray :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :gray :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :gray :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :gray :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :nap :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :wash :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :curls :blue :fair :small :short :careful :soft :easy :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
