(require storylisps.village.dsl [defentity])
(defentity :building :lime-fold-shelter
  (named "Lime Fold Shelter")
  (within :birchfield)
  (value :number 46)
  (value :address "46 Orchard Bank")
  (value :use :shelter)
  (value :access :public)
  (link :street :orchard-bank)
  (link :stewards :anwar-hess)
  (link :places :lime-fold-shelter-timetable-glass :lime-fold-shelter-ticket-box :lime-fold-shelter-trestle-bay)
  (link :objects :lime-fold-shelter-timetable-glass-wipe :lime-fold-shelter-ticket-box-location-marker :lime-fold-shelter-trestle-bay-location-marker :lime-fold-shelter-kit-route-card)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :anwar-hess)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :wood :tile :wood :green :clear :tile :two :front :none :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
