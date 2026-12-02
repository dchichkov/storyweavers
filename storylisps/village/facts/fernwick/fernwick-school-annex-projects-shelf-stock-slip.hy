(require storylisps.village.dsl [defentity])
(defentity :object :fernwick-school-annex-projects-shelf-stock-slip
  (named "Projects Shelf stock slip")
  (within :fernwick)
  (value :portable True)
  (value :use :count)
  (value :state :ready)
  (value :count 4)
  (value :unit :item)
  (value :slot :shelf)
  (link :owner :fernwick-school-annex)
  (link :kept-at :fernwick-school-annex-projects-shelf)
  (permit :take :hal-amin)
  (permit :lend :hal-amin)
  (permit :shift :hal-amin)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :slip :small :light :paper :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :count :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
