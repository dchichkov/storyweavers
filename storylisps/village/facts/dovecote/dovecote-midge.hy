(require storylisps.village.dsl [defentity])
(defentity :pet :dovecote-midge
  (named "Midge")
  (within :dovecote)
  (value :species :guinea)
  (value :age 2)
  (value :pronouns :it)
  (link :owner :em-daw)
  (link :home :dovecote-23-church-spinney)
  (link :equipment :dovecote-midge-hay-bowl)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :low :hutch :mild :low :low)
  (at :spring :dawn
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :morning
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :noon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :spring :afternoon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :spring :dusk
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :night
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :summer :dawn
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :morning
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :noon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :summer :afternoon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :summer :dusk
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :night
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :autumn :dawn
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :morning
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :noon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :autumn :afternoon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :autumn :dusk
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :night
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :winter :dawn
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :morning
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :food :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :noon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low)
  (at :winter :afternoon
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :rest :none :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low)
  (at :winter :dusk
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :slow :kin :light :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :night
    :guinea :short :gray :black :brown :long :round :small :light :tan
    :scurry :keen :keen :keen :squeak :bold :still :rest :deep :hay
    :water :clay :none :none :rustle :none :hide :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low))
