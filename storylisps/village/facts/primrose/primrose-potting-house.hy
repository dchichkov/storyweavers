(require storylisps.village.dsl [defentity])
(defentity :building :primrose-potting-house
  (named "Primrose Potting House")
  (within :primrose)
  (value :number 50)
  (value :address "50 Low Meadow")
  (value :use :workshop)
  (value :access :staff)
  (link :street :low-meadow)
  (link :stewards :abel-nunn)
  (link :places :primrose-potting-house-terracotta-stack :primrose-potting-house-sand-tray :primrose-potting-house-sowing-bench)
  (link :objects :primrose-potting-house-terracotta-stack-location-marker :primrose-potting-house-sand-tray-sorting-scoop :primrose-potting-house-sowing-bench-bench-brush :primrose-potting-house-kit-bench-key)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :abel-nunn)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :stone :tile :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
