(require storylisps.village.dsl [defentity])
(defentity :pet :dovecote-rill
  (named "Rill")
  (within :dovecote)
  (value :species :fish)
  (value :age 6)
  (value :pronouns :it)
  (link :owner :billy-dean)
  (link :home :dovecote-27-stone-arch)
  (link :equipment :dovecote-rill-food-spoon)
  (axes
    :species :coat :front :back :eyes :tail :ears :size :weight :feet
    :gait :sight :hearing :scent :voice :mood :pace :focus :sleep :food
    :drink :bowl :lead :collar :cue :trick :play :toy :company :handler
    :place :zone :access :risk :care :shed :rest :temp :need :noise)
  (at :baseline :any
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :brush :low :weed :mild :low :low)
  (at :spring :dawn
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :spring :morning
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :spring :noon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :spring :afternoon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :spring :dusk
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :spring :night
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :summer :dawn
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :summer :morning
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :summer :noon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :summer :afternoon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :summer :dusk
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :summer :night
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :autumn :dawn
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :autumn :morning
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :autumn :noon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :autumn :afternoon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :autumn :dusk
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :autumn :night
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :winter :dawn
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :winter :morning
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :surface :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :winter :noon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :winter :afternoon
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :rest :none :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low)
  (at :winter :dusk
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :slow :kin :light :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :food :low)
  (at :winter :night
    :fish :scale :gray :tan :brown :long :none :small :light :none
    :swim :keen :keen :keen :none :calm :still :rest :deep :flake
    :water :none :none :none :surface :none :swim :none :kin :known
    :tank :inside :ask :stress :water :none :weed :steady :low :low))
