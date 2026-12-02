(require storylisps.village.dsl [defentity])
(defentity :object :mira-kaur-pencil
  (named "Mira's pencil")
  (within :coppermead)
  (value :portable True)
  (value :use :write)
  (value :state :ready)
  (value :slot :desk)
  (link :owner :mira-kaur)
  (link :kept-at :coppermead-21-copper-way)
  (permit :take :mira-kaur)
  (permit :lend :mira-kaur)
  (permit :shift :mira-kaur)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :rod :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :write :hand :mid :yes :ask :wipe :none :low :desk :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
