(require storylisps.village.dsl [defentity])
(defentity :person :salim-dari
  (named "Salim Dari")
  (within :alderbank)
  (value :age 44)
  (value :group :working)
  (value :pronouns :he)
  (value :work :carpenter)
  (link :home :six-alder-close)
  (link :child :mina-dari)
  (link :owns :shed-trowel :salim-dari-square :salim-dari-water-bottle :salim-dari-pocket-tin)
  (link :visits :alderbank-garden-shed :mill-bakehouse)
  (link :housemate :mina-dari)
  (link :neighbor :nora-vale :mara-venn)
  (link :pets :alderbank-patch)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :repair :parent :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :oilskin :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :oilskin :cotton :denim :boots :down :none :none :none :none
    :easy :up :repair :kin :shed :inside :calm :near :high :ask
    :right :firm :mid :repair :parent :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :oilskin :cotton :denim :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :repair :parent :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :oilskin :cotton :denim :boots :down :none :none :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :repair :parent :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :oilskin :cotton :denim :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :long :deep)
  (at :spring :night
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :oilskin :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :repair :parent :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :repair :kin :shed :inside :calm :near :high :ask
    :right :firm :mid :repair :parent :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :repair :parent :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :repair :parent :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :short :deep)
  (at :summer :night
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :cap :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :repair :parent :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :repair :kin :shed :inside :calm :near :high :ask
    :right :firm :mid :repair :parent :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :repair :parent :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :repair :parent :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :knit :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :repair :parent :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :green :down :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :green :down :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :repair :kin :shed :inside :calm :near :high :ask
    :right :firm :mid :repair :parent :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :green :down :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :repair :parent :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :green :down :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :garden :kin :garden :out :calm :work :steady :ask
    :right :firm :mid :repair :parent :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :green :down :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :repair :parent :flex :sight :dim :long :deep)
  (at :winter :night
    :black :crop :brown :brown :broad :medium :steady :warm :easy :quick
    :green :down :cotton :denim :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :repair :parent :flex :sight :dark :long :deep))
