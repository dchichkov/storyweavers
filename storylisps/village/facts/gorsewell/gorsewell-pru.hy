(require storylisps.village.dsl [defentity])
(defentity :pet :gorsewell-pru
  (named "Pru")
  (within :gorsewell)
  (value :species :dog)
  (value :age 2)
  (value :pronouns :it)
  (link :owner :osman-yildiz)
  (link :home :gorsewell-25-haw-lane)
  (link :equipment :gorsewell-pru-lead)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :low :mat :mild :low :low)
  (at :spring :dawn
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :food :low)
  (at :spring :morning
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :walk :low)
  (at :spring :noon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :low :low)
  (at :spring :afternoon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :play :low)
  (at :spring :dusk
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :food :low)
  (at :spring :night
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :brush :high :mat :cool :low :low)
  (at :summer :dawn
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :food :low)
  (at :summer :morning
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :walk :low)
  (at :summer :noon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :low :low)
  (at :summer :afternoon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :play :low)
  (at :summer :dusk
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :food :low)
  (at :summer :night
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :water :mid :mat :warm :low :low)
  (at :autumn :dawn
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :food :low)
  (at :autumn :morning
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :walk :low)
  (at :autumn :noon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :low :low)
  (at :autumn :afternoon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :play :low)
  (at :autumn :dusk
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :food :low)
  (at :autumn :night
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :wipe :high :mat :cool :low :low)
  (at :winter :dawn
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :food :low)
  (at :winter :morning
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :yard :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :walk :low)
  (at :winter :noon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :shade :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :low :low)
  (at :winter :afternoon
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :fast :toy :none :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :play :low)
  (at :winter :dusk
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :slow :kin :light :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :food :low)
  (at :winter :night
    :dog :short :white :gray :brown :long :flop :small :light :tan
    :trot :keen :keen :keen :bark :calm :still :rest :deep :kibble
    :water :steel :cream :blue :sit :wait :chase :ball :kin :known
    :home :inside :ask :bolt :dry :low :mat :cold :low :low))
