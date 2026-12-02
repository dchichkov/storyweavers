(require storylisps.village.dsl [defentity])
(defentity :pet :bramble
  (named "Bramble")
  (within :alderbank)
  (value :age 6)
  (value :species :dog)
  (link :home :four-wren-lane)
  (link :owner :nora-vale)
  (link :equipment :bramble-lead)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :low :mat :mild :low :low)
  (at :spring :dawn
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :food :low)
  (at :spring :morning
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :walk :low)
  (at :spring :noon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :low :low)
  (at :spring :afternoon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :play :low)
  (at :spring :dusk
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :food :low)
  (at :spring :night
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :low :low)
  (at :summer :dawn
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :food :low)
  (at :summer :morning
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :walk :low)
  (at :summer :noon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :low :low)
  (at :summer :afternoon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :play :low)
  (at :summer :dusk
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :food :low)
  (at :summer :night
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :low :low)
  (at :autumn :dawn
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :food :low)
  (at :autumn :morning
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :walk :low)
  (at :autumn :noon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :low :low)
  (at :autumn :afternoon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :play :low)
  (at :autumn :dusk
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :food :low)
  (at :autumn :night
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :low :low)
  (at :winter :dawn
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :food :low)
  (at :winter :morning
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :walk :low)
  (at :winter :noon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :low :low)
  (at :winter :afternoon
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :play :low)
  (at :winter :dusk
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :food :low)
  (at :winter :night
    :dog :short :black :tan :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :dry
    :water :steel :red :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :low :low))
