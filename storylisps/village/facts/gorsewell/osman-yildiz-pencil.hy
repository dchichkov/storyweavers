(require storylisps.village.dsl [defentity])
(defentity :object :osman-yildiz-pencil
  (named "Osman's pencil")
  (within :gorsewell)
  (value :portable True)
  (value :use :write)
  (value :state :ready)
  (value :slot :desk)
  (link :owner :osman-yildiz)
  (link :kept-at :gorsewell-25-haw-lane)
  (permit :take :osman-yildiz)
  (permit :lend :osman-yildiz)
  (permit :shift :osman-yildiz)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :rod :medium :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
