(require storylisps.village.dsl [defentity])
(defentity :building :basin-sports-hut
  (named "Basin Sports Hut")
  (within :northmere)
  (value :number 42)
  (value :address "42 Mirror Turn")
  (value :use :pavilion)
  (value :access :public)
  (link :street :mirror-turn)
  (link :stewards :celia-cruz)
  (link :places :basin-sports-hut-score-board :basin-sports-hut-short-mat :basin-sports-hut-medal-hook :basin-sports-hut-gate-deck)
  (link :objects :basin-sports-hut-score-board-notice-card :basin-sports-hut-short-mat-location-marker :basin-sports-hut-medal-hook-loop :basin-sports-hut-gate-deck-gate-pin :basin-sports-hut-kit-score-peg)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :celia-cruz)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :wood :slate :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :pavilion :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
