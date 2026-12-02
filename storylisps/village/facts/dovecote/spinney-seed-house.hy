(require storylisps.village.dsl [defentity])
(defentity :building :spinney-seed-house
  (named "Spinney Seed House")
  (within :dovecote)
  (value :number 50)
  (value :address "50 Church Spinney")
  (value :use :store)
  (value :access :staff)
  (link :street :church-spinney)
  (link :stewards :tari-okoro)
  (link :places :spinney-seed-house-sieve-table :spinney-seed-house-sorting-tray :spinney-seed-house-cold-box)
  (link :objects :spinney-seed-house-sieve-table-place-marker :spinney-seed-house-sorting-tray-sorting-scoop :spinney-seed-house-cold-box-location-marker :spinney-seed-house-kit-inventory-board)
  (slot :floor :access :staff :cover :full)
  (slot :hook :access :staff :cover :full)
  (permit :manage :tari-okoro)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :brick :tin :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :store :held :none :wide :low :none :staff
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
