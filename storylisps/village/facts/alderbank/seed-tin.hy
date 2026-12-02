(require storylisps.village.dsl [defentity])
(defentity :object :seed-tin
  (named "Mei's Seed Tin")
  (within :alderbank)
  (value :portable True)
  (value :slot :dry-ledge)
  (value :contents :radish)
  (value :count 12)
  (link :owner :mei-vale)
  (link :kept-at :bed-three)
  (permit :open :mei-vale)
  (permit :shift :mei-vale :mina-dari)
  (axes
    :form :size :mass :base :trim :face :back :hue :shine :grip
    :edge :shape :mark :icon :tag :count :part :state :wear :join
    :use :fit :reach :move :loan :care :case :risk :store :view
    :cover :dust :damp :scent :water :heat :glare :light :dry :sound)
  (at :baseline :any
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :soft :yes :none)
  (at :spring :dawn
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :spring :morning
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :spring :noon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :spring :afternoon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :spring :dusk
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :spring :night
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :summer :dawn
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :low :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :summer :morning
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :low :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :summer :noon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :low :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :summer :afternoon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :low :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :summer :dusk
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :low :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :summer :night
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :low :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :autumn :dawn
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :autumn :morning
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :autumn :noon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :autumn :afternoon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :autumn :dusk
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :autumn :night
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :full :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none)
  (at :winter :dawn
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :dim :yes :none)
  (at :winter :morning
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :low :clear :yes :none)
  (at :winter :noon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :bright :yes :none)
  (at :winter :afternoon
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :mid :warm :yes :none)
  (at :winter :dusk
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dim :yes :none)
  (at :winter :night
    :box :small :light :tin :gray :plain :plain :green :matte :firm
    :round :round :paint :none :none :one :whole :shut :low :seam
    :sow :hand :low :yes :ask :wipe :none :low :side :clear
    :partial :low :low :wood :none :mild :none :dark :yes :none))
