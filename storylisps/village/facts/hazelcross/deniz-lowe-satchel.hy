(require storylisps.village.dsl [defentity])
(defentity :object :deniz-lowe-satchel
  (named "Deniz's satchel")
  (within :hazelcross)
  (value :portable True)
  (value :use :carry)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :deniz-lowe)
  (link :kept-at :hazelcross-27-cross-piece)
  (permit :take :deniz-lowe)
  (permit :lend :deniz-lowe)
  (permit :shift :deniz-lowe)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :bag :small :light :cloth :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :carry :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
