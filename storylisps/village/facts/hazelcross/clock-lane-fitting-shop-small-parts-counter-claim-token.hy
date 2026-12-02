(require storylisps.village.dsl [defentity])
(defentity :object :clock-lane-fitting-shop-small-parts-counter-claim-token
  (named "Small Parts Counter claim token")
  (within :hazelcross)
  (value :portable True)
  (value :use :claim)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :clock-lane-fitting-shop)
  (link :kept-at :clock-lane-fitting-shop-small-parts-counter)
  (permit :take )
  (permit :lend :rosa-dale)
  (permit :shift :rosa-dale)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :disc :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :claim :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
