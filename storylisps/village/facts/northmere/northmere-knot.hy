(require storylisps.village.dsl [defentity])
(defentity :pet :northmere-knot
  (named "Knot")
  (within :northmere)
  (value :species :cat)
  (value :age 2)
  (value :pronouns :it)
  (link :owner :bryn-lake)
  (link :home :northmere-23-mirror-turn)
  (link :equipment :northmere-knot-brush)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :low :box :mild :low :low)
  (at :spring :dawn
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :food :low)
  (at :spring :morning
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :food :low)
  (at :spring :noon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :low :low)
  (at :spring :afternoon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :low :low)
  (at :spring :dusk
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :food :low)
  (at :spring :night
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :low :low)
  (at :summer :dawn
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :food :low)
  (at :summer :morning
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :food :low)
  (at :summer :noon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :low :low)
  (at :summer :afternoon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :low :low)
  (at :summer :dusk
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :food :low)
  (at :summer :night
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :low :low)
  (at :autumn :dawn
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :food :low)
  (at :autumn :morning
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :food :low)
  (at :autumn :noon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :low :low)
  (at :autumn :afternoon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :low :low)
  (at :autumn :dusk
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :food :low)
  (at :autumn :night
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :low :low)
  (at :winter :dawn
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :food :low)
  (at :winter :morning
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :food :low)
  (at :winter :noon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :low :low)
  (at :winter :afternoon
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :low :low)
  (at :winter :dusk
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :food :low)
  (at :winter :night
    :cat :short :black :black :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :alert :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :low :low))
