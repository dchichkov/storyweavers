(require storylisps.village.dsl [defentity])
(defentity :object :clock-lane-bookbindery-kit-bench-key
  (named "Clock Lane Bookbindery bench key")
  (within :hazelcross)
  (value :portable True)
  (value :use :adjust)
  (value :state :ready)
  (value :slot :hook)
  (link :owner :clock-lane-bookbindery)
  (link :kept-at :clock-lane-bookbindery)
  (permit :take :lena-vega)
  (permit :lend :lena-vega)
  (permit :shift :lena-vega)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :key :medium :light :steel :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :adjust :hand :low :yes :ask :wipe :none :low :hook :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
