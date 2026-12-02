(require storylisps.village.dsl [defentity])
(defentity :object :kit-vale-tally-beads
  (named "Kit's tally beads")
  (within :alderbank)
  (value :portable True)
  (value :use :count)
  (value :state :ready)
  (value :count 4)
  (value :unit :item)
  (value :slot :hook)
  (link :owner :kit-vale)
  (link :kept-at :four-wren-lane)
  (permit :take :kit-vale)
  (permit :lend :kit-vale)
  (permit :shift :kit-vale)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :string :medium :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
