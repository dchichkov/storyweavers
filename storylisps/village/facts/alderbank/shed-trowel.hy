(require storylisps.village.dsl [defentity])
(defentity :object :shed-trowel
  (named "Salim's Trowel")
  (within :alderbank)
  (value :portable True)
  (value :slot :rack)
  (value :state :ready)
  (link :owner :salim-dari)
  (link :kept-at :tool-window)
  (permit :lend :salim-dari)
  (permit :take :salim-dari)
  (permit :borrow :mei-vale)
  (permit :return :salim-dari :mei-vale)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :high :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :high :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :high :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :high :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :high :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :high :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :summer :morning
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :summer :noon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :summer :afternoon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :summer :dusk
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :summer :night
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :autumn :dawn
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :winter :morning
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :winter :noon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :winter :afternoon
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :winter :dusk
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :winter :night
    :scoop :small :light :steel :gray :plain :plain :silver :matte :wood
    :round :oval :none :none :none :one :whole :clean :low :seam
    :dig :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none))
