(require storylisps.village.dsl [defentity])
(defentity :object :violet-watchmaker-tiny-spring-tray-sorting-scoop
  (named "Tiny Spring Tray sorting scoop")
  (within :primrose)
  (value :portable True)
  (value :use :sort)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :violet-watchmaker)
  (link :kept-at :violet-watchmaker-tiny-spring-tray)
  (permit :take :dian-webb)
  (permit :lend :dian-webb)
  (permit :shift :dian-webb)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :scoop :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :sort :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
