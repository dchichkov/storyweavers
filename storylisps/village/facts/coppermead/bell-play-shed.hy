(require storylisps.village.dsl [defentity])
(defentity :building :bell-play-shed
  (named "Bell Play Shed")
  (within :coppermead)
  (value :number 48)
  (value :address "48 Copper Way")
  (value :use :store)
  (value :access :staff)
  (link :street :copper-way)
  (link :stewards :ren-tan)
  (link :places :bell-play-shed-hoop-shelf :bell-play-shed-chalk-crate :bell-play-shed-corner-peg)
  (link :objects :bell-play-shed-hoop-shelf-stock-slip :bell-play-shed-chalk-crate-stock-tag :bell-play-shed-corner-peg-location-marker :bell-play-shed-kit-inventory-board)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :ren-tan)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :brick :slate :wood :green :clear :tile :two :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
