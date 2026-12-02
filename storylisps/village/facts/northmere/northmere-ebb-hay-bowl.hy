(require storylisps.village.dsl [defentity])
(defentity :object :northmere-ebb-hay-bowl
  (named "Ebb's hay bowl")
  (within :northmere)
  (value :portable True)
  (value :use :feed)
  (value :state :ready)
  (value :slot :feeding-mat)
  (link :owner :pavel-cruz)
  (link :kept-at :northmere-21-northmere-lane)
  (link :used-with :northmere-ebb)
  (permit :take :pavel-cruz)
  (permit :lend :pavel-cruz)
  (permit :shift :pavel-cruz)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :bowl :small :light :clay :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :low :yes :ask :wipe :none :low :mat :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
