(require storylisps.village.dsl [defentity])
(defentity :object :dock-leaf-food-store-donation-scale-check-weight
  (named "Donation Scale check weight")
  (within :northmere)
  (value :portable True)
  (value :use :weigh)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :dock-leaf-food-store)
  (link :kept-at :dock-leaf-food-store-donation-scale)
  (permit :take :orla-finn)
  (permit :lend :orla-finn)
  (permit :shift :orla-finn)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :cylinder :medium :light :steel :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :weigh :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
