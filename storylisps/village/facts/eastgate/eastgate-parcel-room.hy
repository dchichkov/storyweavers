(require storylisps.village.dsl [defentity])
(defentity :building :eastgate-parcel-room
  (named "Eastgate Parcel Room")
  (within :eastgate)
  (value :number 40)
  (value :address "40 East Avenue")
  (value :use :shop)
  (value :access :public)
  (link :street :east-avenue)
  (link :stewards :reem-moss)
  (link :places :eastgate-parcel-room-hatch-queue :eastgate-parcel-room-lost-label-box :eastgate-parcel-room-dispatch-shelf :eastgate-parcel-room-street-scale)
  (link :objects :eastgate-parcel-room-hatch-queue-location-marker :eastgate-parcel-room-lost-label-box-location-marker :eastgate-parcel-room-dispatch-shelf-stock-slip :eastgate-parcel-room-street-scale-check-weight :eastgate-parcel-room-kit-price-holder)
  (link :workers :reem-moss)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :reem-moss)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :brick :tile :wood :white :clear :tile :two :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
