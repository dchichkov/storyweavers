(require storylisps.village.dsl [defentity])
(defentity :object :morgan-dill-square
  (named "Morgan's square")
  (within :alderbank)
  (value :portable True)
  (value :use :mark)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :morgan-dill)
  (link :kept-at :alderbank-27-alder-close)
  (permit :take :morgan-dill)
  (permit :lend :morgan-dill)
  (permit :shift :morgan-dill)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :angle :medium :light :steel :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
