(require storylisps.village.dsl [defentity])
(defentity :person :lee-bell
  (named "Lee Bell")
  (within :birchfield)
  (value :age 11)
  (value :group :child)
  (value :pronouns :they)
  (value :role :student)
  (link :home :birchfield-21-birch-walk)
  (link :parent :iona-bell :danny-bell)
  (link :sibling :oona-bell)
  (link :housemate :iona-bell :danny-bell :oona-bell)
  (link :owns :lee-bell-toy-boat :lee-bell-pocket-tin :lee-bell-notebook :lee-bell-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :plum :cotton :cord :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :bob :green :beige :small :short :steady :bright :poised :quick
    :knit :navy :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
