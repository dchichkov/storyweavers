(require storylisps.village.dsl [defentity])
(defentity :building :mill-bakehouse
  (named "Mill Bakehouse")
  (within :alderbank)
  (value :number 40)
  (value :address "40 Miller Row")
  (value :use :bakery)
  (value :access :public)
  (link :street :miller-row)
  (link :stewards :salim-dari)
  (link :places :mill-bakehouse-order-shelf :mill-bakehouse-flour-door :mill-bakehouse-oven-yard :mill-bakehouse-delivery-step)
  (link :objects :mill-bakehouse-order-shelf-stock-slip :mill-bakehouse-flour-door-location-marker :mill-bakehouse-oven-yard-heat-tile :mill-bakehouse-delivery-step-grip-mat :mill-bakehouse-kit-order-paddle)
  (link :workers :mara-venn)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :salim-dari)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :stone :slate :wood :blue :clear :tile :one :front :low :none
    :wood :small :open :bakery :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
