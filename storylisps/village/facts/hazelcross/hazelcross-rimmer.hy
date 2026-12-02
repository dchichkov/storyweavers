(require storylisps.village.dsl [defentity])
(defentity :pet :hazelcross-rimmer
  (named "Rimmer")
  (within :hazelcross)
  (value :species :fish)
  (value :age 3)
  (value :pronouns :it)
  (link :owner :rosa-dale)
  (link :home :hazelcross-31-clock-lane)
  (link :equipment :hazelcross-rimmer-food-spoon)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :brush :low :weed :mild :low :low)
  (at :spring :dawn
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :spring :morning
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :spring :noon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :spring :afternoon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :spring :dusk
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :spring :night
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :summer :dawn
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :summer :morning
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :summer :noon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :summer :afternoon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :summer :dusk
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :summer :night
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :autumn :dawn
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :autumn :morning
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :autumn :noon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :autumn :afternoon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :autumn :dusk
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :autumn :night
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :winter :dawn
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :winter :morning
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :winter :noon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :winter :afternoon
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :winter :dusk
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :winter :night
    :fish :scale :black :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :bold :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low))
