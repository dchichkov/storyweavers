(require storylisps.village.dsl [defentity])
(defentity :pet :fernwick-wool
  (named "Wool")
  (within :fernwick)
  (value :species :guinea)
  (value :age 1)
  (value :pronouns :it)
  (link :owner :beth-knox)
  (link :home :fernwick-27-bracken-hill)
  (link :equipment :fernwick-wool-hay-bowl)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :low :hutch :mild :low :low)
  (at :spring :dawn
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :morning
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :noon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :spring :afternoon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :spring :dusk
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :night
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :summer :dawn
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :morning
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :noon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :summer :afternoon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :summer :dusk
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :night
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :autumn :dawn
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :morning
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :noon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :autumn :afternoon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :autumn :dusk
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :night
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :winter :dawn
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :morning
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :noon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low)
  (at :winter :afternoon
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low)
  (at :winter :dusk
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :night
    :guinea :short :black :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :calm :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low))
