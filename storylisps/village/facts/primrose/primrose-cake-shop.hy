(require storylisps.village.dsl [defentity])
(defentity :building :primrose-cake-shop
  (named "Primrose Cake Shop")
  (within :primrose)
  (value :number 40)
  (value :address "40 Primrose Road")
  (value :use :bakery)
  (value :access :public)
  (link :street :primrose-road)
  (link :stewards :sacha-noel)
  (link :places :primrose-cake-shop-cooling-rack :primrose-cake-shop-order-spike :primrose-cake-shop-window-shelf :primrose-cake-shop-delivery-nook)
  (link :objects :primrose-cake-shop-cooling-rack-rack-peg :primrose-cake-shop-order-spike-location-marker :primrose-cake-shop-window-shelf-stock-slip :primrose-cake-shop-delivery-nook-location-marker :primrose-cake-shop-kit-order-paddle)
  (link :workers :tari-day)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :sacha-noel)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tin :wood :blue :clear :tile :two :front :high :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
