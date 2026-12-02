(require storylisps.village.dsl [defentity])
(defentity :object :bramble-lead
  (named "Bramble's Lead")
  (within :alderbank)
  (value :portable True)
  (value :clip :brass)
  (value :state :unclipped)
  (link :owner :nora-vale)
  (link :kept-at :four-wren-lane)
  (link :used-with :bramble)
  (permit :lend :nora-vale)
  (permit :attach :nora-vale :kit-vale)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :summer :morning
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :summer :noon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :summer :afternoon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :summer :dusk
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :summer :night
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :autumn :dawn
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :winter :morning
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :winter :noon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :winter :afternoon
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :winter :dusk
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :winter :night
    :strap :small :light :nylon :brass :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :seam :seam
    :walk :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none))
