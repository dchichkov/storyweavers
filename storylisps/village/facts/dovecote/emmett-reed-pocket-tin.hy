(require storylisps.village.dsl [defentity])
(defentity :object :emmett-reed-pocket-tin
  (named "Emmett's pocket tin")
  (within :dovecote)
  (value :portable True)
  (value :use :keep)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :emmett-reed)
  (link :kept-at :dovecote-31-church-spinney)
  (permit :take :emmett-reed)
  (permit :lend :emmett-reed)
  (permit :shift :emmett-reed)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :box :small :light :tin :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :keep :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
