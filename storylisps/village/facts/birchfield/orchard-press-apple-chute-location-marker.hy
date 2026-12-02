(require storylisps.village.dsl [defentity])
(defentity :object :orchard-press-apple-chute-location-marker
  (named "Apple Chute location marker")
  (within :birchfield)
  (value :portable True)
  (value :use :mark)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :orchard-press)
  (link :kept-at :orchard-press-apple-chute)
  (permit :take :mae-cole)
  (permit :lend :mae-cole)
  (permit :shift :mae-cole)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :tag :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
