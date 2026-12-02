(require storylisps.village.dsl [defentity])
(defentity :object :alder-boat-store-slip-gate-gate-pin
  (named "Slip Gate gate pin")
  (within :alderbank)
  (value :portable True)
  (value :use :secure)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :alder-boat-store)
  (link :kept-at :alder-boat-store-slip-gate)
  (permit :take )
  (permit :lend :jules-penn)
  (permit :shift :jules-penn)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :dim :no :none)
  (at :spring :morning
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :clear :no :none)
  (at :spring :noon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :bright :no :none)
  (at :spring :afternoon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :warm :no :none)
  (at :spring :dusk
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dim :no :none)
  (at :spring :night
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dark :no :none)
  (at :summer :dawn
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :low :dim :yes :none)
  (at :winter :morning
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :low :clear :yes :none)
  (at :winter :noon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :mid :bright :yes :none)
  (at :winter :afternoon
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :mid :warm :yes :none)
  (at :winter :dusk
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :none :dim :yes :none)
  (at :winter :night
    :pin :small :light :steel :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :secure :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :none :dark :yes :none))
