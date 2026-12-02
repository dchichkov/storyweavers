(require storylisps.village.dsl [defentity])
(defentity :building :maplefold-menswear
  (named "Maplefold Menswear")
  (within :maplefold)
  (value :number 40)
  (value :address "40 Maple Drive")
  (value :use :shop)
  (value :access :public)
  (link :street :maple-drive)
  (link :stewards :tom-soto)
  (link :places :maplefold-menswear-button-drawer :maplefold-menswear-measure-rail :maplefold-menswear-order-hook :maplefold-menswear-fitting-step)
  (link :objects :maplefold-menswear-button-drawer-index-tab :maplefold-menswear-measure-rail-spring-clip :maplefold-menswear-order-hook-loop :maplefold-menswear-fitting-step-grip-mat :maplefold-menswear-kit-price-holder)
  (link :workers :tom-soto)
  (slot :floor :access :public :cover :full)
  (slot :hook :access :public :cover :full)
  (permit :manage :tom-soto)
  (axes
    :wall :roof :door :trim :glass :floor :levels :entry :step :ramp
    :rail :yard :plan :use :keys :bench :window :eaves :sign :access
    :lock :staff :crowd :noise :light :lamp :shade :wind :heat :damp
    :mat :roofline :drain :sill :porch :exit :scent :sound :bars :shadecloth)
  (at :baseline :any
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :soft :off :mixed :low :mild :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :spring :dawn
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :morning
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :noon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :afternoon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :dusk
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :spring :night
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :low :cool :mid
    :damp :flat :fast :wet :none :front :wood :clock :none :none)
  (at :summer :dawn
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :morning
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :noon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :afternoon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :dusk
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :summer :night
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :short :low :warm :low
    :dry :flat :clear :dry :none :front :wood :clock :none :none)
  (at :autumn :dawn
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :morning
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :noon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :afternoon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :dusk
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :autumn :night
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :mixed :high :cool :low
    :leaf :flat :slow :dry :none :front :wood :clock :none :none)
  (at :winter :dawn
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :morning
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :low :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :noon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :mid :low :bright :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :afternoon
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :open :none :low :mid :clear :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :dusk
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :low :low :dim :on :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none)
  (at :winter :night
    :wood :tile :wood :white :clear :tile :one :front :low :none
    :wood :small :open :shop :held :none :wide :low :none :public
    :shut :none :none :low :dark :off :long :low :cool :low
    :wet :flat :clear :frost :none :front :wood :clock :none :none))
