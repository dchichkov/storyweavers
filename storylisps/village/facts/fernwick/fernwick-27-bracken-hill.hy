(require storylisps.village.dsl [defentity])
(defentity :building :fernwick-27-bracken-hill
  (named "27 Bracken Hill")
  (within :fernwick)
  (value :number 27)
  (value :address "27 Bracken Hill")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :bracken-hill)
  (link :residents :beth-knox :miles-knox :ewan-knox)
  (link :objects :fernwick-wool-hay-bowl :fernwick-27-bracken-hill-doormat :beth-knox-pocket-ruler :beth-knox-pencil :beth-knox-notebook :beth-knox-pocket-tin :miles-knox-dough-card :miles-knox-key-ring :miles-knox-pencil :miles-knox-gloves :ewan-knox-puzzle-book :ewan-knox-satchel :ewan-knox-rain-hat :ewan-knox-gloves)
  (link :pets :fernwick-wool)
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
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :morning
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :noon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :night
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :morning
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :noon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :night
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :night
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :morning
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :noon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :night
    :stone :tile :wood :white :clear :tile :one :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none))
