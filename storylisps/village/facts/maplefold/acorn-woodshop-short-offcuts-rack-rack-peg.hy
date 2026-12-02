(require storylisps.village.dsl [defentity])
(defentity :object :acorn-woodshop-short-offcuts-rack-rack-peg
  (named "Short Offcuts Rack rack peg")
  (within :maplefold)
  (value :portable True)
  (value :use :hang)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :acorn-woodshop)
  (link :kept-at :acorn-woodshop-short-offcuts-rack)
  (permit :take :mina-soto)
  (permit :lend :mina-soto)
  (permit :shift :mina-soto)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :peg :small :light :wood :gray :plain :plain :green :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :hang :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
