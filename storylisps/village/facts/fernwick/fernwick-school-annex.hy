(require storylisps.village.dsl [defentity])
(defentity :building :fernwick-school-annex
  (named "Fernwick School Annex")
  (within :fernwick)
  (value :number 40)
  (value :address "40 Fern Road")
  (value :use :school)
  (value :access :staff)
  (link :street :fern-road)
  (link :stewards :hal-amin)
  (link :places :fernwick-school-annex-projects-shelf :fernwick-school-annex-stone-yard :fernwick-school-annex-dry-lobby :fernwick-school-annex-paper-table)
  (link :objects :fernwick-school-annex-projects-shelf-stock-slip :fernwick-school-annex-stone-yard-location-marker :fernwick-school-annex-dry-lobby-location-marker :fernwick-school-annex-paper-table-place-marker :fernwick-school-annex-kit-register)
  (link :workers :mara-gill)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :hal-amin)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :stone :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :school :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
