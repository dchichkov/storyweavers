(require storylisps.village.dsl [defentity])
(defentity :pet :primrose-holly
  (named "Holly")
  (within :primrose)
  (value :species :canary)
  (value :age 3)
  (value :pronouns :it)
  (link :owner :farah-bakr)
  (link :home :primrose-23-low-meadow)
  (link :equipment :primrose-holly-seed-cup)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :brush :low :perch :mild :low :low)
  (at :spring :dawn
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :spring :morning
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :food :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :spring :noon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :spring :afternoon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :spring :dusk
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :spring :night
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :still :rest :deep :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :summer :dawn
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :food :low)
  (at :summer :morning
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :food :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :food :low)
  (at :summer :noon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :low :low)
  (at :summer :afternoon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :low :low)
  (at :summer :dusk
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :food :low)
  (at :summer :night
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :still :rest :deep :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :water :low :perch :warm :low :low)
  (at :autumn :dawn
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :autumn :morning
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :food :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :autumn :noon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :autumn :afternoon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :autumn :dusk
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :food :low)
  (at :autumn :night
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :still :rest :deep :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cool :low :low)
  (at :winter :dawn
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :food :low)
  (at :winter :morning
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :food :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :food :low)
  (at :winter :noon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :low :low)
  (at :winter :afternoon
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :rest :none :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :low :low)
  (at :winter :dusk
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :slow :kin :light :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :food :low)
  (at :winter :night
    :canary :feather :white :brown :brown :long :hidden :small :light :tan
    :hop :keen :keen :keen :sing :bold :still :rest :deep :seed
    :water :clay :none :none :call :none :flutter :perch :kin :known
    :home :inside :ask :startle :clean :low :perch :cold :low :low))
