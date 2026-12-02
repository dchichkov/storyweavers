(require storylisps.village.dsl [defentity])
(defentity :building :rose-bend-milk-kiosk
  (named "Rose Bend Milk Kiosk")
  (within :primrose)
  (value :number 46)
  (value :address "46 Rose Bend")
  (value :use :kiosk)
  (value :access :public)
  (link :street :rose-bend)
  (link :stewards :tari-day)
  (link :places :rose-bend-milk-kiosk-doorstep-crate :rose-bend-milk-kiosk-change-slot :rose-bend-milk-kiosk-milk-board)
  (link :objects :rose-bend-milk-kiosk-doorstep-crate-stock-tag :rose-bend-milk-kiosk-change-slot-location-marker :rose-bend-milk-kiosk-milk-board-notice-card :rose-bend-milk-kiosk-kit-change-dish)
  (link :workers :farah-bakr)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :tari-day)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :wood :tin :wood :green :clear :tile :one :front :low :none
    :wood :small :open :kiosk :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
