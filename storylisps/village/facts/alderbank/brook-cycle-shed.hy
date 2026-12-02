(require storylisps.village.dsl [defentity])
(defentity :building :brook-cycle-shed
  (named "Brook Cycle Shed")
  (within :alderbank)
  (value :number 42)
  (value :address "42 Brook Turn")
  (value :use :workshop)
  (value :access :staff)
  (link :street :brook-turn)
  (link :stewards :jules-penn)
  (link :places :brook-cycle-shed-air-stand :brook-cycle-shed-parts-counter :brook-cycle-shed-wheel-rack :brook-cycle-shed-bench-bay)
  (link :objects :brook-cycle-shed-air-stand-location-marker :brook-cycle-shed-parts-counter-claim-token :brook-cycle-shed-wheel-rack-rack-peg :brook-cycle-shed-bench-bay-bench-brush :brook-cycle-shed-kit-bench-key)
  (link :workers :jules-penn)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :jules-penn)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
