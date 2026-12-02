(require storylisps.village.dsl [defentity])
(defentity :person :bryn-lake
  (named "Bryn Lake")
  (within :northmere)
  (value :age 30)
  (value :group :working)
  (value :pronouns :they)
  (value :role :host)
  (link :home :northmere-23-mirror-turn)
  (link :child :nell-lake)
  (link :housemate :nell-lake)
  (link :neighbor :pavel-cruz :orla-finn)
  (link :visits :mirror-embroidery-shop)
  (link :pets :northmere-frost :northmere-knot)
  (link :owns :bryn-lake-pocket-ruler :bryn-lake-gloves :bryn-lake-notebook :bryn-lake-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :waves :hazel :fair :slight :medium :easy :warm :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
