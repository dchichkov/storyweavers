(require storylisps.village.dsl [defentity])
(defentity :object :safa-ames-plant-labels
  (named "Safa's plant labels")
  (within :coppermead)
  (value :portable True)
  (value :use :name)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :safa-ames)
  (link :kept-at :coppermead-25-pond-walk)
  (permit :take :safa-ames)
  (permit :lend :safa-ames)
  (permit :shift :safa-ames)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :set :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :name :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
