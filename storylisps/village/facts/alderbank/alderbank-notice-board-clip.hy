(require storylisps.village.dsl [defentity])
(defentity :object :alderbank-notice-board-clip
  (named "Notice Board Spare Clip")
  (within :alderbank)
  (value :portable True)
  (value :use :clip)
  (value :state :ready)
  (link :owner :alderbank-hall)
  (link :kept-at :alderbank-notice-board)
  (permit :take )
  (permit :lend )
  (permit :shift )
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :dim :no :none)
  (at :spring :morning
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :clear :no :none)
  (at :spring :noon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :bright :no :none)
  (at :spring :afternoon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :warm :no :none)
  (at :spring :dusk
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dim :no :none)
  (at :spring :night
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dark :no :none)
  (at :summer :dawn
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :low :dim :yes :none)
  (at :winter :morning
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :low :clear :yes :none)
  (at :winter :noon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :mid :bright :yes :none)
  (at :winter :afternoon
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :mid :warm :yes :none)
  (at :winter :dusk
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :none :dim :yes :none)
  (at :winter :night
    :clip :small :light :wood :gray :plain :plain :brown :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :clip :hand :low :yes :none :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :none :dark :yes :none))
