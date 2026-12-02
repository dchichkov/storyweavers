(require storylisps.village.dsl [defentity])
(defentity :building :cross-piece-cafe
  (named "Cross Piece Cafe")
  (within :hazelcross)
  (value :number 46)
  (value :address "46 Cross Piece")
  (value :use :cafe)
  (value :access :public)
  (link :street :cross-piece)
  (link :stewards :deniz-lowe)
  (link :places :cross-piece-cafe-tea-tray :cross-piece-cafe-window-chair :cross-piece-cafe-biscuit-tin)
  (link :objects :cross-piece-cafe-tea-tray-sorting-scoop :cross-piece-cafe-window-chair-desk-bell :cross-piece-cafe-biscuit-tin-location-marker :cross-piece-cafe-kit-tray)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :deniz-lowe)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :brick :tile :wood :cream :clear :tile :one :front :low :none
    :wood :small :open :cafe :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
