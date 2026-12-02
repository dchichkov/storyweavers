(require storylisps.village.dsl [defentity])
(defentity :building :mirror-embroidery-shop
  (named "Mirror Embroidery Shop")
  (within :northmere)
  (value :number 44)
  (value :address "44 Dock Leaf")
  (value :use :workshop)
  (value :access :staff)
  (link :street :dock-leaf)
  (link :stewards :bryn-lake)
  (link :places :mirror-embroidery-shop-color-tray :mirror-embroidery-shop-sample-frame :mirror-embroidery-shop-work-rail)
  (link :objects :mirror-embroidery-shop-color-tray-sorting-scoop :mirror-embroidery-shop-sample-frame-location-marker :mirror-embroidery-shop-work-rail-spring-clip :mirror-embroidery-shop-kit-bench-key)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :bryn-lake)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tile :wood :gray :clear :tile :one :front :low :none
    :wood :small :open :workshop :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
