(require storylisps.village.dsl [defentity])
(defentity :building :paddock-lodge
  (named "Paddock Lodge")
  (within :hazelcross)
  (value :number 44)
  (value :address "44 Long Paddock")
  (value :use :shelter)
  (value :access :public)
  (link :street :long-paddock)
  (link :stewards :pio-kish)
  (link :places :paddock-lodge-lead-hook :paddock-lodge-water-trough :paddock-lodge-gate-seat)
  (link :objects :paddock-lodge-lead-hook-loop :paddock-lodge-water-trough-location-marker :paddock-lodge-gate-seat-gate-pin :paddock-lodge-kit-route-card)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :pio-kish)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tin :wood :gray :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
