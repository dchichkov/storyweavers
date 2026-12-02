(require storylisps.village.dsl [defentity])
(defentity :building :eastgate-25-milk-row
  (named "25 Milk Row")
  (within :eastgate)
  (value :number 25)
  (value :address "25 Milk Row")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :milk-row)
  (link :residents :lia-kent :mel-kent)
  (link :objects :eastgate-cob-lead :eastgate-flake-hay-bowl :eastgate-25-milk-row-doormat :lia-kent-watch :lia-kent-pocket-tin :lia-kent-key-ring :lia-kent-water-bottle :mel-kent-tally-beads :mel-kent-rain-hat :mel-kent-satchel :mel-kent-gloves)
  (link :pets :eastgate-cob :eastgate-flake)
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
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :morning
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :noon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :spring :night
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :deep :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :morning
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :noon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :summer :night
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :deep :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :autumn :night
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :deep :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :morning
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :noon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none)
  (at :winter :night
    :brick :tile :wood :white :clear :tile :two :front :high :none
    :wood :small :open :home :held :none :wide :low :none :family
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :deep :front :wood :clock :none :none))
