(require storylisps.village.dsl [defentity])
(defentity :person :nora-vale
  (named "Nora Vale")
  (within :alderbank)
  (value :age 38)
  (value :group :working)
  (value :pronouns :she)
  (value :work :bookkeeper)
  (link :home :four-wren-lane)
  (link :child :kit-vale :mei-vale)
  (link :parent :ida-vale)
  (link :pets :bramble :alderbank-juniper :alderbank-soot)
  (link :owns :bramble-lead :nora-vale-pocket-ruler :nora-vale-gloves :nora-vale-key-ring :nora-vale-rain-hat)
  (link :housemate :kit-vale :ida-vale :mei-vale)
  (link :neighbor :salim-dari :morgan-dill)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :blue :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :blue :cotton :denim :boots :down :none :none :none :none
    :easy :up :work :kin :home :inside :calm :near :high :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :blue :cotton :denim :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :blue :cotton :denim :boots :down :none :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :blue :cotton :denim :boots :down :none :none :none :none
    :easy :up :walk :kin :route :out :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :long :deep)
  (at :spring :night
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :blue :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :accounts :parent :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :work :kin :home :inside :calm :near :high :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :walk :kin :route :out :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :short :deep)
  (at :summer :night
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :accounts :parent :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :work :kin :home :inside :calm :near :high :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :walk :kin :route :out :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :accounts :parent :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :work :kin :home :inside :calm :near :high :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :task :kin :home :inside :calm :work :steady :ask
    :right :firm :mid :accounts :parent :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :walk :kin :route :out :calm :near :low :ask
    :right :firm :mid :accounts :parent :flex :sight :dim :long :deep)
  (at :winter :night
    :black :short :brown :tan :slim :medium :steady :low :easy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :accounts :parent :flex :sight :dark :long :deep))
