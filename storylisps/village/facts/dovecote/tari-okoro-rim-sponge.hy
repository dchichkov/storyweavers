(require storylisps.village.dsl [defentity])
(defentity :object :tari-okoro-rim-sponge
  (named "Tari's rim sponge")
  (within :dovecote)
  (value :portable True)
  (value :use :wipe)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :tari-okoro)
  (link :kept-at :dovecote-29-dove-street)
  (permit :take :tari-okoro)
  (permit :lend :tari-okoro)
  (permit :shift :tari-okoro)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :pad :small :light :sponge :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
