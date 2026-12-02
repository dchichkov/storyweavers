(require storylisps.village.dsl [defentity])
(defentity :object :gravel-bus-shelter-route-board-notice-card
  (named "Route Board notice card")
  (within :eastgate)
  (value :portable True)
  (value :use :read)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :gravel-bus-shelter)
  (link :kept-at :gravel-bus-shelter-route-board)
  (permit :take )
  (permit :lend :bina-gray)
  (permit :shift :bina-gray)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :card :small :light :card :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :read :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
