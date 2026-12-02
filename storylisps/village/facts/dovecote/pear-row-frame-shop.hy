(require storylisps.village.dsl [defentity])
(defentity :building :pear-row-frame-shop
  (named "Pear Row Frame Shop")
  (within :dovecote)
  (value :number 48)
  (value :address "48 Dove Street")
  (value :use :workshop)
  (value :access :staff)
  (link :street :dove-street)
  (link :stewards :billy-dean)
  (link :places :pear-row-frame-shop-offcut-bin :pear-row-frame-shop-hanging-rail :pear-row-frame-shop-miter-bench)
  (link :objects :pear-row-frame-shop-offcut-bin-location-marker :pear-row-frame-shop-hanging-rail-spring-clip :pear-row-frame-shop-miter-bench-bench-brush :pear-row-frame-shop-kit-bench-key)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :billy-dean)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :morning
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :noon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :night
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :morning
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :noon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :night
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :night
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :morning
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :noon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :night
    :stone :slate :wood :cream :clear :tile :one :front :none :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none))
