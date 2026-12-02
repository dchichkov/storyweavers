(require storylisps.village.dsl [defentity])
(defentity :building :six-alder-close
  (named "6 Alder Close")
  (within :alderbank)
  (value :number 6)
  (value :address "6 Alder Close")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :alder-close)
  (link :residents :salim-dari :mina-dari)
  (link :objects :alderbank-patch-lead :six-alder-close-doormat :salim-dari-square :salim-dari-water-bottle :salim-dari-pocket-tin :mina-dari-jump-rope :mina-dari-notebook :mina-dari-gloves :mina-dari-satchel)
  (link :pets :alderbank-patch)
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
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :stone :tile :wood :blue :clear :tile :one :side :low :none
    :wood :wide :open :home :held :none :wide :low :none :ask
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
