(require storylisps.village.dsl [defentity])
(defentity :object :ula-dunn-dough-card
  (named "Ula's dough card")
  (within :coppermead)
  (value :portable True)
  (value :use :scrape)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :ula-dunn)
  (link :kept-at :coppermead-31-bell-green)
  (permit :take :ula-dunn)
  (permit :lend :ula-dunn)
  (permit :shift :ula-dunn)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :card :medium :light :wood :gray :plain :plain :gray :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :scrape :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
