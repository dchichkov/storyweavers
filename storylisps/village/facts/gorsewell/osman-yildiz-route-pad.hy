(require storylisps.village.dsl [defentity])
(defentity :object :osman-yildiz-route-pad
  (named "Osman's route pad")
  (within :gorsewell)
  (value :portable True)
  (value :use :record)
  (value :state :ready)
  (value :slot :desk)
  (link :owner :osman-yildiz)
  (link :kept-at :gorsewell-25-haw-lane)
  (permit :take :osman-yildiz)
  (permit :lend :osman-yildiz)
  (permit :shift :osman-yildiz)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :book :small :light :paper :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
