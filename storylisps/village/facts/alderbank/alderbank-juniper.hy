(require storylisps.village.dsl [defentity])
(defentity :pet :alderbank-juniper
  (named "Juniper")
  (within :alderbank)
  (value :species :rabbit)
  (value :age 5)
  (value :pronouns :it)
  (link :owner :nora-vale)
  (link :home :four-wren-lane)
  (link :equipment :alderbank-juniper-hay-basket)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :low :hutch :mild :low :low)
  (at :spring :dawn
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :morning
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :food :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :noon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :spring :afternoon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :spring :dusk
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :food :low)
  (at :spring :night
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :still :rest :deep :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :brush :high :hutch :cool :low :low)
  (at :summer :dawn
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :morning
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :food :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :noon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :summer :afternoon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :summer :dusk
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :food :low)
  (at :summer :night
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :still :rest :deep :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :water :mid :hutch :warm :low :low)
  (at :autumn :dawn
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :morning
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :food :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :noon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :autumn :afternoon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :autumn :dusk
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :food :low)
  (at :autumn :night
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :still :rest :deep :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :wipe :high :hutch :cool :low :low)
  (at :winter :dawn
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :morning
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :food :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :noon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low)
  (at :winter :afternoon
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :rest :none :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low)
  (at :winter :dusk
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :slow :kin :light :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :food :low)
  (at :winter :night
    :rabbit :short :gray :black :brown :long :long :small :light :tan
    :hop :keen :keen :keen :thump :alert :still :rest :deep :hay
    :water :clay :none :none :tap :none :dash :tunnel :kin :known
    :home :inside :ask :hide :dry :low :hutch :cold :low :low))
