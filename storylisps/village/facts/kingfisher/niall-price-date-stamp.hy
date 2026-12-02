(require storylisps.village.dsl [defentity])
(defentity :object :niall-price-date-stamp
  (named "Niall's date stamp")
  (within :kingfisher)
  (value :portable True)
  (value :use :stamp)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :niall-price)
  (link :kept-at :kingfisher-29-kingfisher-way)
  (permit :take :niall-price)
  (permit :lend :niall-price)
  (permit :shift :niall-price)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :block :medium :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
