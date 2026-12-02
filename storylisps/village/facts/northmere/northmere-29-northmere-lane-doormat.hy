(require storylisps.village.dsl [defentity])
(defentity :object :northmere-29-northmere-lane-doormat
  (named "29 Northmere Lane doormat")
  (within :northmere)
  (value :portable False)
  (value :use :wipe)
  (value :state :ready)
  (value :slot :floor)
  (link :owner :northmere-29-northmere-lane)
  (link :kept-at :northmere-29-northmere-lane)
  (permit :take )
  (permit :lend )
  (permit :shift )
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :mat :medium :light :coir :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
