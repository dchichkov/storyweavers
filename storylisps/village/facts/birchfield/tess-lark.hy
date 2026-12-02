(require storylisps.village.dsl [defentity])
(defentity :person :tess-lark
  (named "Tess Lark")
  (within :birchfield)
  (value :age 52)
  (value :group :working)
  (value :pronouns :she)
  (value :role :tailor)
  (link :home :birchfield-29-birch-walk)
  (link :neighbor :noel-kim :edna-marsh)
  (link :visits :birch-tool-loan)
  (link :pets :birchfield-glint)
  (link :owns :tess-lark-tape-measure :tess-lark-rain-hat :tess-lark-cloth-bag :tess-lark-key-ring)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :gray :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :wool :cotton :denim :boots :down :plum :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :wool :cotton :denim :boots :down :plum :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :wool :cotton :denim :boots :down :plum :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :wool :cotton :denim :boots :down :plum :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :wool :cotton :denim :boots :down :plum :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :bare :wool :cotton :denim :boots :down :plum :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :curls :brown :brown :broad :short :steady :low :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep))
