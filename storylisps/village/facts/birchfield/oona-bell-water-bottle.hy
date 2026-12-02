(require storylisps.village.dsl [defentity])
(defentity :object :oona-bell-water-bottle
  (named "Oona's water bottle")
  (within :birchfield)
  (value :portable True)
  (value :use :drink)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :oona-bell)
  (link :kept-at :birchfield-21-birch-walk)
  (permit :take :oona-bell)
  (permit :lend :oona-bell)
  (permit :shift :oona-bell)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :bottle :small :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :drink :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
