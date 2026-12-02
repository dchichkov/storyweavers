(require storylisps.village.dsl [defentity])
(defentity :object :primrose-cake-shop-kit-order-paddle
  (named "Primrose Cake Shop order paddle")
  (within :primrose)
  (value :portable True)
  (value :use :serve)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :primrose-cake-shop)
  (link :kept-at :primrose-cake-shop)
  (permit :take )
  (permit :lend :sacha-noel)
  (permit :shift :sacha-noel)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :paddle :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :serve :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
