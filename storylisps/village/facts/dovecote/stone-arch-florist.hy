(require storylisps.village.dsl [defentity])
(defentity :building :stone-arch-florist
  (named "Stone Arch Florist")
  (within :dovecote)
  (value :number 44)
  (value :address "44 Pear Tree Row")
  (value :use :shop)
  (value :access :public)
  (link :street :pear-tree-row)
  (link :stewards :em-daw)
  (link :places :stone-arch-florist-stem-bench :stone-arch-florist-water-pails :stone-arch-florist-petal-tray)
  (link :objects :stone-arch-florist-stem-bench-bench-brush :stone-arch-florist-water-pails-location-marker :stone-arch-florist-petal-tray-sorting-scoop :stone-arch-florist-kit-price-holder)
  (link :workers :nell-reed)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :em-daw)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :stone :slate :wood :cream :clear :tile :two :front :high :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
