(require storylisps.village.dsl [defentity])
(defentity :person :beth-knox
  (named "Beth Knox")
  (within :fernwick)
  (value :age 39)
  (value :group :working)
  (value :pronouns :she)
  (value :role :designer)
  (link :home :fernwick-27-bracken-hill)
  (link :child :ewan-knox)
  (link :housemate :miles-knox :ewan-knox)
  (link :neighbor :mara-gill :ava-watt)
  (link :visits :fernwick-bike-shed)
  (link :pets :fernwick-wool)
  (link :owns :beth-knox-pocket-ruler :beth-knox-pencil :beth-knox-notebook :beth-knox-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :bob :gray :fair :slight :medium :careful :warm :shy :quick
    :knit :plum :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
