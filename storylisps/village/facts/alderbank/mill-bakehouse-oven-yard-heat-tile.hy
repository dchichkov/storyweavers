(require storylisps.village.dsl [defentity])
(defentity :object :mill-bakehouse-oven-yard-heat-tile
  (named "Oven Yard heat tile")
  (within :alderbank)
  (value :portable True)
  (value :use :test)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :mill-bakehouse)
  (link :kept-at :mill-bakehouse-oven-yard)
  (permit :take :salim-dari)
  (permit :lend :salim-dari)
  (permit :shift :salim-dari)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :dim :no :none)
  (at :spring :morning
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :clear :no :none)
  (at :spring :noon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :bright :no :none)
  (at :spring :afternoon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :warm :no :none)
  (at :spring :dusk
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dim :no :none)
  (at :spring :night
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dark :no :none)
  (at :summer :dawn
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :mid :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :mid :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :low :dim :yes :none)
  (at :winter :morning
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :low :clear :yes :none)
  (at :winter :noon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :mid :bright :yes :none)
  (at :winter :afternoon
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :mid :warm :yes :none)
  (at :winter :dusk
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :none :dim :yes :none)
  (at :winter :night
    :tile :medium :light :clay :gray :plain :plain :cream :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :test :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :frost :cold :none :dark :yes :none))
