(require storylisps.village.dsl [defentity])
(defentity :building :kite-field-pavilion
  (named "Kite Field Pavilion")
  (within :birchfield)
  (value :number 42)
  (value :address "42 Kite Rise")
  (value :use :pavilion)
  (value :access :public)
  (link :street :kite-rise)
  (link :stewards :danny-bell)
  (link :places :kite-field-pavilion-wind-post :kite-field-pavilion-string-bench :kite-field-pavilion-pitch-gate :kite-field-pavilion-picnic-strip)
  (link :objects :kite-field-pavilion-wind-post-location-marker :kite-field-pavilion-string-bench-bench-brush :kite-field-pavilion-pitch-gate-gate-pin :kite-field-pavilion-picnic-strip-location-marker :kite-field-pavilion-kit-score-peg)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :danny-bell)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :slate :wood :gray :clear :tile :one :front :high :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
