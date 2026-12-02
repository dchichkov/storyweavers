(require storylisps.village.dsl [defentity])
(defentity :object :bed-three-marker
  (named "Garden Bed Three marker")
  (within :alderbank)
  (value :portable True)
  (value :use :mark)
  (value :state :ready)
  (link :owner :alderbank-garden-shed)
  (link :kept-at :bed-three)
  (permit :take )
  (permit :lend :salim-dari)
  (permit :shift :salim-dari)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :dim :no :none)
  (at :spring :morning
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :clear :no :none)
  (at :spring :noon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :bright :no :none)
  (at :spring :afternoon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :warm :no :none)
  (at :spring :dusk
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dim :no :none)
  (at :spring :night
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dark :no :none)
  (at :summer :dawn
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :mid :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :low :dim :yes :none)
  (at :winter :morning
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :low :clear :yes :none)
  (at :winter :noon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :mid :bright :yes :none)
  (at :winter :afternoon
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :mid :warm :yes :none)
  (at :winter :dusk
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :none :dim :yes :none)
  (at :winter :night
    :tag :small :light :wood :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :frost :cold :none :dark :yes :none))
