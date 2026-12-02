(require storylisps.village.dsl [defentity])
(defentity :building :four-wren-lane
  (named "4 Wren Lane")
  (within :alderbank)
  (value :number 4)
  (value :address "4 Wren Lane")
  (value :use :home)
  (value :access :family)
  (value :approach :front-path)
  (link :street :wren-lane)
  (link :residents :nora-vale :kit-vale :ida-vale :mei-vale)
  (link :pets :bramble :alderbank-juniper :alderbank-soot)
  (link :objects :bramble-lead :alderbank-juniper-hay-basket :alderbank-soot-hay-bowl :four-wren-lane-doormat :nora-vale-pocket-ruler :nora-vale-gloves :nora-vale-key-ring :nora-vale-rain-hat :kit-vale-tally-beads :kit-vale-notebook :kit-vale-gloves :kit-vale-rain-hat :ida-vale-pocket-ruler :ida-vale-cloth-bag :ida-vale-pocket-tin :ida-vale-water-bottle :mei-vale-puzzle-book :mei-vale-notebook :mei-vale-rain-hat)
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
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :spring :dawn
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :morning
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :noon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :afternoon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :dusk
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :spring :night
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :small :front :wood :clock :none :none)
  (at :summer :dawn
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :morning
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :noon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :afternoon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :dusk
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :summer :night
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :small :front :wood :clock :none :none)
  (at :autumn :dawn
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :morning
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :noon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :afternoon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :dusk
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :autumn :night
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :small :front :wood :clock :none :none)
  (at :winter :dawn
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :morning
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :noon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :afternoon
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :dusk
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none)
  (at :winter :night
    :brick :slate :wood :cream :clear :tile :one :front :low :side
    :wood :small :open :home :family :none :wide :low :none :ask
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :small :front :wood :clock :none :none))
