(require storylisps.village.dsl [defentity])
(defentity :object :bryn-lake-notebook
  (named "Bryn's notebook")
  (within :northmere)
  (value :portable True)
  (value :use :record)
  (value :state :ready)
  (value :slot :desk)
  (link :owner :bryn-lake)
  (link :kept-at :northmere-23-mirror-turn)
  (permit :take :bryn-lake)
  (permit :lend :bryn-lake)
  (permit :shift :bryn-lake)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :book :medium :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :record :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
