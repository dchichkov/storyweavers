(require storylisps.village.dsl [defentity])
(defentity :pet :alderbank-dot
  (named "Dot")
  (within :alderbank)
  (value :species :hen)
  (value :age 3)
  (value :pronouns :it)
  (link :owner :jules-penn)
  (link :home :alderbank-23-brook-turn)
  (link :equipment :alderbank-dot-feed-scoop)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :brush :low :roost :mild :low :low)
  (at :spring :dawn
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :food :low)
  (at :spring :morning
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :food :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :food :low)
  (at :spring :noon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :low :low)
  (at :spring :afternoon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :low :low)
  (at :spring :dusk
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :food :low)
  (at :spring :night
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :still :rest :deep :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :low :low)
  (at :summer :dawn
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :water :low :roost :warm :food :low)
  (at :summer :morning
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :food :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :water :low :roost :warm :food :low)
  (at :summer :noon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :water :low :roost :warm :low :low)
  (at :summer :afternoon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :water :low :roost :warm :low :low)
  (at :summer :dusk
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :water :low :roost :warm :food :low)
  (at :summer :night
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :still :rest :deep :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :water :low :roost :warm :low :low)
  (at :autumn :dawn
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :food :low)
  (at :autumn :morning
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :food :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :food :low)
  (at :autumn :noon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :low :low)
  (at :autumn :afternoon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :low :low)
  (at :autumn :dusk
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :food :low)
  (at :autumn :night
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :still :rest :deep :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cool :low :low)
  (at :winter :dawn
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cold :food :low)
  (at :winter :morning
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :food :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cold :food :low)
  (at :winter :noon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cold :low :low)
  (at :winter :afternoon
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :rest :none :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cold :low :low)
  (at :winter :dusk
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :slow :kin :light :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cold :food :low)
  (at :winter :night
    :hen :feather :white :brown :brown :long :hidden :small :light :tan
    :step :keen :keen :keen :cluck :alert :still :rest :deep :grain
    :water :tin :none :none :rattle :none :scratch :none :kin :known
    :home :inside :ask :scatter :clean :low :roost :cold :low :low))
