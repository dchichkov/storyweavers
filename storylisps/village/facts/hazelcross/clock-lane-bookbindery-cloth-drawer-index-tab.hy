(require storylisps.village.dsl [defentity])
(defentity :object :clock-lane-bookbindery-cloth-drawer-index-tab
  (named "Cloth Drawer index tab")
  (within :hazelcross)
  (value :portable True)
  (value :use :index)
  (value :state :ready)
  (value :slot :shelf)
  (link :owner :clock-lane-bookbindery)
  (link :kept-at :clock-lane-bookbindery-cloth-drawer)
  (permit :take :lena-vega)
  (permit :lend :lena-vega)
  (permit :shift :lena-vega)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :dim :yes :none)
  (at :summer :morning
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :low :clear :yes :none)
  (at :summer :noon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :bright :yes :none)
  (at :summer :afternoon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :mid :warm :yes :none)
  (at :summer :dusk
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dim :yes :none)
  (at :summer :night
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :warm :none :dark :yes :none)
  (at :autumn :dawn
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :dim :yes :none)
  (at :winter :morning
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :low :clear :yes :none)
  (at :winter :noon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :bright :yes :none)
  (at :winter :afternoon
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :mid :warm :yes :none)
  (at :winter :dusk
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dim :yes :none)
  (at :winter :night
    :tab :medium :light :card :gray :plain :plain :tan :matte :firm
    :round :oval :none :none :none :one :whole :ready :low :seam
    :index :hand :high :yes :ask :wipe :none :low :shelf :clear
    :partial :low :low :wood :none :cool :none :dark :yes :none))
