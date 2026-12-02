(require storylisps.village.dsl [defentity])
(defentity :object :lime-fold-shelter-timetable-glass-wipe
  (named "Timetable Glass wipe")
  (within :birchfield)
  (value :portable True)
  (value :use :wipe)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :lime-fold-shelter)
  (link :kept-at :lime-fold-shelter-timetable-glass)
  (permit :take )
  (permit :lend :anwar-hess)
  (permit :shift :anwar-hess)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :cloth :small :light :linen :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :wipe :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
