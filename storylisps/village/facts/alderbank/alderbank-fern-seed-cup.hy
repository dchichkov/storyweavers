(require storylisps.village.dsl [defentity])
(defentity :object :alderbank-fern-seed-cup
  (named "Fern's seed cup")
  (within :alderbank)
  (value :portable True)
  (value :use :feed)
  (value :state :ready)
  (value :slot :feeding-mat)
  (link :owner :morgan-dill)
  (link :kept-at :alderbank-27-alder-close)
  (link :used-with :alderbank-fern)
  (permit :take :morgan-dill)
  (permit :lend :morgan-dill)
  (permit :shift :morgan-dill)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :cup :small :light :clay :gray :plain :plain :red :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
