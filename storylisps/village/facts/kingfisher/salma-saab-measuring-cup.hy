(require storylisps.village.dsl [defentity])
(defentity :object :salma-saab-measuring-cup
  (named "Salma's measuring cup")
  (within :kingfisher)
  (value :portable True)
  (value :use :measure)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :salma-saab)
  (link :kept-at :kingfisher-21-kingfisher-way)
  (permit :take :salma-saab)
  (permit :lend :salma-saab)
  (permit :shift :salma-saab)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :cup :medium :light :steel :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :measure :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
