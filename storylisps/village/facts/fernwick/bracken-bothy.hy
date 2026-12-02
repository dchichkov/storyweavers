(require storylisps.village.dsl [defentity])
(defentity :building :bracken-bothy
  (named "Bracken Bothy")
  (within :fernwick)
  (value :number 44)
  (value :address "44 School Brae")
  (value :use :shelter)
  (value :access :public)
  (link :street :school-brae)
  (link :stewards :mara-gill)
  (link :places :bracken-bothy-lost-mittens-hook :bracken-bothy-water-tap :bracken-bothy-west-bench)
  (link :objects :bracken-bothy-lost-mittens-hook-loop :bracken-bothy-water-tap-rinse-cup :bracken-bothy-west-bench-bench-brush :bracken-bothy-kit-route-card)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :mara-gill)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :stone :slate :wood :white :clear :tile :two :front :low :none
    :wood :small :open :shelter :held :none :wide :low :none :public
    :open :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
