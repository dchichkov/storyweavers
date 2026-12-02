(require storylisps.village.dsl [defentity])
(defentity :building :birchfield-reading-room
  (named "Birchfield Reading Room")
  (within :birchfield)
  (value :number 40)
  (value :address "40 Birch Walk")
  (value :use :library)
  (value :access :public)
  (link :street :birch-walk)
  (link :stewards :iona-bell)
  (link :places :birchfield-reading-room-reading-steps :birchfield-reading-room-returns-desk :birchfield-reading-room-map-drawer :birchfield-reading-room-quiet-table)
  (link :objects :birchfield-reading-room-reading-steps-location-marker :birchfield-reading-room-returns-desk-location-marker :birchfield-reading-room-map-drawer-index-tab :birchfield-reading-room-quiet-table-place-marker :birchfield-reading-room-kit-return-stamp)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :iona-bell)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tile :wood :green :clear :tile :one :front :none :none
    :wood :small :open :library :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
