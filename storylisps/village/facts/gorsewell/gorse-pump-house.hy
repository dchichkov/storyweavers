(require storylisps.village.dsl [defentity])
(defentity :building :gorse-pump-house
  (named "Gorse Pump House")
  (within :gorsewell)
  (value :number 40)
  (value :address "40 Gorse Way")
  (value :use :utility)
  (value :access :staff)
  (link :street :gorse-way)
  (link :stewards :lou-hart)
  (link :places :gorse-pump-house-tap-stand :gorse-pump-house-filter-bench :gorse-pump-house-water-board :gorse-pump-house-gravel-forecourt)
  (link :objects :gorse-pump-house-tap-stand-rinse-cup :gorse-pump-house-filter-bench-bench-brush :gorse-pump-house-water-board-notice-card :gorse-pump-house-gravel-forecourt-location-marker :gorse-pump-house-kit-gauge)
  (link :workers :dev-patel)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :lou-hart)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :morning
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :noon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :night
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :morning
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :noon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :night
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :night
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :morning
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :noon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :night
    :brick :slate :wood :gray :clear :tile :two :front :high :none
    :wood :small :open :utility :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none))
