(require storylisps.village.dsl [defentity])
(defentity :object :alderbank-event-card
  (named "Hall Event Card")
  (within :alderbank)
  (value :portable True)
  (value :slot :open-end)
  (value :event :mending)
  (value :day :saturday)
  (value :hour 14)
  (value :minute 0)
  (link :owner :alderbank-hall)
  (link :kept-at :alderbank-notice-board)
  (link :tended-by :ida-vale)
  (permit :shift :ida-vale)
  (permit :take )
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wet :side :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :fade :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :summer :morning
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :fade :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :summer :noon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :fade :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :summer :afternoon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :fade :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :summer :dusk
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :fade :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :summer :night
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :fade :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :autumn :dawn
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wind :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wind :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wind :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wind :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wind :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :wind :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :curl :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :winter :morning
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :curl :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :winter :noon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :curl :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :winter :afternoon
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :curl :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :winter :dusk
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :curl :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :winter :night
    :flat :small :light :paper :gray :plain :plain :white :matte :firm
    :round :oval :ink :none :none :one :whole :ready :low :seam
    :notice :hand :low :yes :ask :wipe :clip :curl :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none))
