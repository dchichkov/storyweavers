(require storylisps.village.dsl [defentity])
(defentity :building :primrose-27-rose-bend
  (named "27 Rose Bend")
  (within :primrose)
  (value :number 27)
  (value :address "27 Rose Bend")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :rose-bend)
  (link :residents :tari-day :will-day)
  (link :objects :primrose-bun-brush :primrose-27-rose-bend-doormat :tari-day-dough-card :tari-day-cloth-bag :tari-day-pencil :tari-day-satchel :will-day-paint-comb :will-day-cloth-bag :will-day-key-ring :will-day-pocket-tin)
  (link :pets :primrose-bun)
  (slot :floor :access :family :cover :full :height :low)
  (slot :hook :access :family :cover :full :height :mid)
  (slot :desk :access :family :cover :full :height :mid)
  (slot :shelf :access :family :cover :full :height :mid)
  (slot :feeding-mat :access :family :cover :full :height :low)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :wood :tile :wood :blue :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
