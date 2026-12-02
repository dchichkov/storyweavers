(require storylisps.village.dsl [defentity])
(defentity :object :lise-clay-caliper
  (named "Lise's caliper")
  (within :maplefold)
  (value :portable True)
  (value :use :measure)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :lise-clay)
  (link :kept-at :maplefold-25-acorn-row)
  (permit :take :lise-clay)
  (permit :lend :lise-clay)
  (permit :shift :lise-clay)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :pair :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
