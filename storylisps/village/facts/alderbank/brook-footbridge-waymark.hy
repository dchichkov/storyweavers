(require storylisps.village.dsl [defentity])
(defentity :object :brook-footbridge-waymark
  (named "Brook Footbridge waymark")
  (within :alderbank)
  (value :portable False)
  (value :use :guide)
  (value :state :ready)
  (value :slot :floor)
  (link :owner :brook-turn)
  (link :kept-at :brook-footbridge)
  (permit :take )
  (permit :lend )
  (permit :shift )
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :low :dim :no :none)
  (at :spring :morning
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :low :clear :no :none)
  (at :spring :noon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :mid :bright :no :none)
  (at :spring :afternoon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :mid :warm :no :none)
  (at :spring :dusk
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :none :dim :no :none)
  (at :spring :night
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :none :dark :no :none)
  (at :summer :dawn
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :mid :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :mid :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :mid :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :mid :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :mid :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :mid :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :frost :cold :low :dim :yes :none)
  (at :winter :morning
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :frost :cold :low :clear :yes :none)
  (at :winter :noon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :frost :cold :mid :bright :yes :none)
  (at :winter :afternoon
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :frost :cold :mid :warm :yes :none)
  (at :winter :dusk
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :frost :cold :none :dim :yes :none)
  (at :winter :night
    :post :medium :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :guide :hand :low :no :none :wipe :none :low :floor :clear
    :partial :low :low :wood :frost :cold :none :dark :yes :none))
