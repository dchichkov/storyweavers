(require storylisps.village.dsl [defentity])
(defentity :building :primrose-29-primrose-road
  (named "29 Primrose Road")
  (within :primrose)
  (value :number 29)
  (value :address "29 Primrose Road")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :primrose-road)
  (link :residents :abel-nunn)
  (link :objects :primrose-dust-brush :primrose-29-primrose-road-doormat :abel-nunn-pocket-ruler :abel-nunn-cloth-bag :abel-nunn-gloves :abel-nunn-key-ring)
  (link :pets :primrose-dust)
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
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :wood :slate :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
