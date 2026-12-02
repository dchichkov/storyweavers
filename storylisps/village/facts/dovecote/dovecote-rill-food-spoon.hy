(require storylisps.village.dsl [defentity])
(defentity :object :dovecote-rill-food-spoon
  (named "Rill's food spoon")
  (within :dovecote)
  (value :portable True)
  (value :use :feed)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :billy-dean)
  (link :kept-at :dovecote-27-stone-arch)
  (link :used-with :dovecote-rill)
  (permit :take :billy-dean)
  (permit :lend :billy-dean)
  (permit :shift :billy-dean)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :spoon :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :feed :hand :mid :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
