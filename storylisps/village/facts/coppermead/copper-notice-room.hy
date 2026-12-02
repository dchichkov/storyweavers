(require storylisps.village.dsl [defentity])
(defentity :building :copper-notice-room
  (named "Copper Notice Room")
  (within :coppermead)
  (value :number 50)
  (value :address "50 Bell Green")
  (value :use :hall)
  (value :access :public)
  (link :street :bell-green)
  (link :stewards :ula-dunn)
  (link :places :copper-notice-room-folding-screen :copper-notice-room-pinboard :copper-notice-room-long-bench)
  (link :objects :copper-notice-room-folding-screen-location-marker :copper-notice-room-pinboard-location-marker :copper-notice-room-long-bench-bench-brush :copper-notice-room-kit-booking-slate)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :ula-dunn)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :morning
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :noon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :night
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :morning
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :noon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :night
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :night
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :morning
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :noon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :night
    :brick :slate :wood :green :clear :tile :one :front :low :none
    :wood :small :open :hall :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none))
