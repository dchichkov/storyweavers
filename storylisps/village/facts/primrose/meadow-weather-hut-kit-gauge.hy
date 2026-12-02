(require storylisps.village.dsl [defentity])
(defentity :object :meadow-weather-hut-kit-gauge
  (named "Meadow Weather Hut gauge")
  (within :primrose)
  (value :portable True)
  (value :use :measure)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :meadow-weather-hut)
  (link :kept-at :meadow-weather-hut)
  (permit :take :will-day)
  (permit :lend :will-day)
  (permit :shift :will-day)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :dial :medium :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
