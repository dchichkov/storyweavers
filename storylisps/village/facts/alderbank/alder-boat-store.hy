(require storylisps.village.dsl [defentity])
(defentity :building :alder-boat-store
  (named "Alder Boat Store")
  (within :alderbank)
  (value :number 44)
  (value :address "44 Wren Lane")
  (value :use :store)
  (value :access :staff)
  (link :street :wren-lane)
  (link :stewards :jules-penn)
  (link :places :alder-boat-store-ticket-rail :alder-boat-store-slip-gate :alder-boat-store-dry-rack :alder-boat-store-boat-porch)
  (link :objects :alder-boat-store-ticket-rail-spring-clip :alder-boat-store-slip-gate-gate-pin :alder-boat-store-dry-rack-rack-peg :alder-boat-store-boat-porch-location-marker :alder-boat-store-kit-inventory-board)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :jules-penn)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tin :wood :green :clear :tile :two :front :high :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
