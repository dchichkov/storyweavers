(require storylisps.village.dsl [defentity])
(defentity :object :haw-garden-hut-outside-log-log-wedge
  (named "Outside Log log wedge")
  (within :gorsewell)
  (value :portable True)
  (value :use :brace)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :haw-garden-hut)
  (link :kept-at :haw-garden-hut-outside-log)
  (permit :take )
  (permit :lend :jemal-kade)
  (permit :shift :jemal-kade)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :wedge :small :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :brace :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
