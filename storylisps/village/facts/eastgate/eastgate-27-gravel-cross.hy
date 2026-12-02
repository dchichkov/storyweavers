(require storylisps.village.dsl [defentity])
(defentity :building :eastgate-27-gravel-cross
  (named "27 Gravel Cross")
  (within :eastgate)
  (value :number 27)
  (value :address "27 Gravel Cross")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :gravel-cross)
  (link :residents :bina-gray :meg-gray :nia-gray)
  (link :objects :eastgate-sprig-hay-basket :eastgate-27-gravel-cross-doormat :bina-gray-paint-comb :bina-gray-rain-hat :bina-gray-pencil :bina-gray-gloves :meg-gray-stem-gauge :meg-gray-notebook :meg-gray-pencil :meg-gray-key-ring :nia-gray-toy-boat :nia-gray-satchel :nia-gray-pocket-tin :nia-gray-rain-hat)
  (link :pets :eastgate-sprig)
  (slot :floor :access :family :cover :full :height :low)
  (slot :hook :access :family :cover :full :height :mid)
  (slot :desk :access :family :cover :full :height :mid)
  (slot :shelf :access :family :cover :full :height :mid)
  (slot :feeding-mat :access :family :cover :full :height :low)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
