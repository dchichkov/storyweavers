(require storylisps.village.dsl [defentity])
(defentity :pet :gorsewell-dove
  (named "Dove")
  (within :gorsewell)
  (value :species :finch)
  (value :age 6)
  (value :pronouns :it)
  (link :owner :jemal-kade)
  (link :home :gorsewell-29-gorse-way)
  (link :equipment :gorsewell-dove-seed-scoop)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :brush :low :perch :mild :low :low)
  (at :spring :dawn
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :spring :morning
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :food :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :spring :noon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :spring :afternoon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :spring :dusk
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :spring :night
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :still :rest :deep :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :summer :dawn
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :food :low)
  (at :summer :morning
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :food :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :food :low)
  (at :summer :noon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :low :low)
  (at :summer :afternoon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :low :low)
  (at :summer :dusk
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :food :low)
  (at :summer :night
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :still :rest :deep :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :low :low)
  (at :autumn :dawn
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :autumn :morning
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :food :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :autumn :noon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :autumn :afternoon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :autumn :dusk
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :autumn :night
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :still :rest :deep :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :winter :dawn
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :food :low)
  (at :winter :morning
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :food :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :food :low)
  (at :winter :noon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :low :low)
  (at :winter :afternoon
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :rest :none :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :low :low)
  (at :winter :dusk
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :slow :kin :light :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :food :low)
  (at :winter :night
    :finch :feather :gray :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :chirp :shy :still :rest :deep :seed
    :water :tin :none :none :rattle :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :low :low))
