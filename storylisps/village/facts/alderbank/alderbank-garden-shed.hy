(require storylisps.village.dsl [defentity])
(defentity :building :alderbank-garden-shed
  (named "Alderbank Garden Shed")
  (within :alderbank)
  (value :number 12)
  (value :address "12 Alder Close")
  (value :use :shed)
  (value :access :staff)
  (link :street :alder-close)
  (link :places :tool-window :bed-three)
  (link :objects :shed-trowel :alderbank-garden-shed-bench-key)
  (link :stewards :salim-dari)
  (permit :unlock :salim-dari)
  (permit :manage :salim-dari)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :wood :tin :wood :white :clear :tile :one :front :low :none
    :wood :wide :open :shed :shared :none :wide :low :none :ask
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
