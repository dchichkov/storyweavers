(require storylisps.village.dsl [defentity])
(defentity :object :cress-steps-library-kit-return-stamp
  (named "Cress Steps Library return stamp")
  (within :fernwick)
  (value :portable True)
  (value :use :stamp)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :cress-steps-library)
  (link :kept-at :cress-steps-library)
  (permit :take )
  (permit :lend :sam-flint)
  (permit :shift :sam-flint)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :block :small :light :wood :gray :plain :plain :blue :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :stamp :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
