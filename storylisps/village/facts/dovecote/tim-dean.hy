(require storylisps.village.dsl [defentity])
(defentity :person :tim-dean
  (named "Tim Dean")
  (within :dovecote)
  (value :age 12)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :dovecote-27-stone-arch)
  (link :parent :billy-dean)
  (link :housemate :billy-dean)
  (link :owns :tim-dean-tally-beads :tim-dean-cloth-bag :tim-dean-rain-hat :tim-dean-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :navy :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :braid :blue :brown :lean :short :easy :quiet :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
