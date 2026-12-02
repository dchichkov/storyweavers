(require storylisps.village.dsl [defentity])
(defentity :building :clock-lane-fitting-shop
  (named "Clock Lane Fitting Shop")
  (within :hazelcross)
  (value :number 50)
  (value :address "50 Clock Lane")
  (value :use :shop)
  (value :access :public)
  (link :street :clock-lane)
  (link :stewards :rosa-dale)
  (link :places :clock-lane-fitting-shop-small-parts-counter :clock-lane-fitting-shop-loan-shelf :clock-lane-fitting-shop-grip-stand)
  (link :objects :clock-lane-fitting-shop-small-parts-counter-claim-token :clock-lane-fitting-shop-loan-shelf-stock-slip :clock-lane-fitting-shop-grip-stand-location-marker :clock-lane-fitting-shop-kit-price-holder)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :rosa-dale)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :stone :tin :wood :blue :clear :tile :one :front :none :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
