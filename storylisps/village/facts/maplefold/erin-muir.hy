(require storylisps.village.dsl [defentity])
(defentity :person :erin-muir
  (named "Erin Muir")
  (within :maplefold)
  (value :age 36)
  (value :group :working)
  (value :pronouns :she)
  (value :role :teacher)
  (link :home :maplefold-29-maple-drive)
  (link :neighbor :sami-park :ron-ford)
  (link :visits :little-acorn-gallery)
  (link :pets :maplefold-cobweb)
  (link :owns :erin-muir-stamp :erin-muir-satchel :erin-muir-gloves :erin-muir-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :mark :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :plum :cotton :cord :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :red :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :red :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :red :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :red :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :red :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :red :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :braid :green :tan :broad :short :easy :warm :easy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep))
