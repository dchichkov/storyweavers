(require storylisps.village.dsl [defentity])
(defentity :object :birchfield-wiggle-hay-bowl
  (named "Wiggle's hay bowl")
  (within :birchfield)
  (value :portable True)
  (value :use :feed)
  (value :state :ready)
  (value :slot :feeding-mat)
  (link :owner :mae-cole)
  (link :kept-at :birchfield-23-kite-rise)
  (link :used-with :birchfield-wiggle)
  (permit :take :mae-cole)
  (permit :lend :mae-cole)
  (permit :shift :mae-cole)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :bowl :medium :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
