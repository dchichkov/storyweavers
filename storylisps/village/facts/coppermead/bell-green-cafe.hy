(require storylisps.village.dsl [defentity])
(defentity :building :bell-green-cafe
  (named "Bell Green Cafe")
  (within :coppermead)
  (value :number 40)
  (value :address "40 Copper Way")
  (value :use :cafe)
  (value :access :public)
  (link :street :copper-way)
  (link :stewards :ravi-kaur)
  (link :places :bell-green-cafe-receipt-spike :bell-green-cafe-high-table :bell-green-cafe-tray-door :bell-green-cafe-side-awning)
  (link :objects :bell-green-cafe-receipt-spike-location-marker :bell-green-cafe-high-table-place-marker :bell-green-cafe-tray-door-sorting-scoop :bell-green-cafe-side-awning-location-marker :bell-green-cafe-kit-tray)
  (link :workers :zaki-ames)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :ravi-kaur)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :stone :tin :wood :white :clear :tile :two :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
