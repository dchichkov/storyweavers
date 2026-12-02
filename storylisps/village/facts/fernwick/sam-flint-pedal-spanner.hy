(require storylisps.village.dsl [defentity])
(defentity :object :sam-flint-pedal-spanner
  (named "Sam's pedal spanner")
  (within :fernwick)
  (value :portable True)
  (value :use :turn)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :sam-flint)
  (link :kept-at :fernwick-23-cress-lane)
  (permit :take :sam-flint)
  (permit :lend :sam-flint)
  (permit :shift :sam-flint)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :rod :medium :light :steel :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :turn :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
