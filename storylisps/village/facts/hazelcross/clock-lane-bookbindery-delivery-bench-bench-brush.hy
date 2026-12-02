(require storylisps.village.dsl [defentity])
(defentity :object :clock-lane-bookbindery-delivery-bench-bench-brush
  (named "Delivery Bench bench brush")
  (within :hazelcross)
  (value :portable True)
  (value :use :sweep)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :clock-lane-bookbindery)
  (link :kept-at :clock-lane-bookbindery-delivery-bench)
  (permit :take :lena-vega)
  (permit :lend :lena-vega)
  (permit :shift :lena-vega)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :brush :small :light :wood :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sweep :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
