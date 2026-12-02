(require storylisps.village.dsl [defentity])
(defentity :person :mina-dari
  (named "Mina Dari")
  (within :alderbank)
  (value :age 7)
  (value :group :child)
  (value :pronouns :she)
  (link :home :six-alder-close)
  (link :parent :salim-dari)
  (link :visits :bed-three)
  (link :housemate :salim-dari)
  (link :owns :mina-dari-jump-rope :mina-dari-notebook :mina-dari-gloves :mina-dari-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :drawing :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :pink :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :pink :cotton :denim :boots :down :none :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :drawing :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :pink :cotton :denim :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :drawing :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :pink :cotton :denim :boots :down :none :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :drawing :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :pink :cotton :denim :boots :down :none :none :none :none
    :easy :up :draw :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :pink :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :drawing :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :yellow :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :yellow :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :drawing :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :yellow :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :drawing :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :yellow :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :drawing :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :yellow :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :draw :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :yellow :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :drawing :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :drawing :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :drawing :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :drawing :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :draw :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :drawing :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :green :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :green :wool :none :none
    :easy :up :school :kin :school :inside :calm :near :high :ask
    :right :firm :mid :drawing :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :green :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :drawing :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :green :wool :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :drawing :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :green :wool :none :none
    :easy :up :draw :kin :home :inside :calm :near :low :ask
    :right :firm :mid :drawing :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :bob :brown :brown :small :short :steady :quiet :easy :quick
    :knit :down :cotton :denim :boots :down :green :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :drawing :child :flex :sight :dark :long :deep))
