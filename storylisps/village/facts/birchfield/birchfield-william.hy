(require storylisps.village.dsl [defentity])
(defentity :pet :birchfield-william
  (named "William")
  (within :birchfield)
  (value :species :cat)
  (value :age 3)
  (value :pronouns :it)
  (link :owner :mae-cole)
  (link :home :birchfield-23-kite-rise)
  (link :equipment :birchfield-william-brush)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :low :box :mild :low :low)
  (at :spring :dawn
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :food :low)
  (at :spring :morning
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :food :low)
  (at :spring :noon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :low :low)
  (at :spring :afternoon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :low :low)
  (at :spring :dusk
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :food :low)
  (at :spring :night
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :brush :high :box :cool :low :low)
  (at :summer :dawn
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :food :low)
  (at :summer :morning
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :food :low)
  (at :summer :noon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :low :low)
  (at :summer :afternoon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :low :low)
  (at :summer :dusk
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :food :low)
  (at :summer :night
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :water :mid :box :warm :low :low)
  (at :autumn :dawn
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :food :low)
  (at :autumn :morning
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :food :low)
  (at :autumn :noon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :low :low)
  (at :autumn :afternoon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :low :low)
  (at :autumn :dusk
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :food :low)
  (at :autumn :night
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :wipe :high :box :cool :low :low)
  (at :winter :dawn
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :food :low)
  (at :winter :morning
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :food :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :food :low)
  (at :winter :noon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :low :low)
  (at :winter :afternoon
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :rest :none :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :low :low)
  (at :winter :dusk
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :slow :kin :light :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :food :low)
  (at :winter :night
    :cat :short :tan :brown :brown :long :point :small :light :tan
    :prowl :keen :keen :keen :purr :calm :still :rest :deep :kibble
    :water :clay :none :none :call :pounce :stalk :string :kin :known
    :home :inside :ask :bolt :dry :low :box :cold :low :low))
