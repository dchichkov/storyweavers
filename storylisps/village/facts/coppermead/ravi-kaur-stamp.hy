(require storylisps.village.dsl [defentity])
(defentity :object :ravi-kaur-stamp
  (named "Ravi's stamp")
  (within :coppermead)
  (value :portable True)
  (value :use :mark)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :ravi-kaur)
  (link :kept-at :coppermead-21-copper-way)
  (permit :take :ravi-kaur)
  (permit :lend :ravi-kaur)
  (permit :shift :ravi-kaur)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :block :medium :light :wood :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :mark :hand :mid :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
