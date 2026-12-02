(require storylisps.village.dsl [defentity])
(defentity :object :alder-boat-store-kit-inventory-board
  (named "Alder Boat Store inventory board")
  (within :alderbank)
  (value :portable True)
  (value :use :list)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :alder-boat-store)
  (link :kept-at :alder-boat-store)
  (permit :take :jules-penn)
  (permit :lend :jules-penn)
  (permit :shift :jules-penn)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :board :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :list :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
