(require storylisps.village.dsl [defentity])
(defentity :street :northmere-lane
  (named "Northmere Lane")
  (within :northmere)
  (value :surface :paved)
  (value :speed-limit 20)
  (link :joins :mirror-turn :basin-edge :elm-turn)
  (link :buildings :northmere-21-northmere-lane :northmere-29-northmere-lane :northmere-greenhouse :northmere-barber-shop)
  (link :places :northmere-greenhouse-plant-stand :northmere-greenhouse-potting-tray :northmere-greenhouse-side-vent :northmere-greenhouse-seed-bench :northmere-barber-shop-waiting-chair :northmere-barber-shop-coat-peg :northmere-barber-shop-clippers-shelf)
  (axes
    :surface :edge :walk :verge :lane :slope :curve :sight :sign :stripe
    :speed :traffic :noise :use :links :crossing :kerb :rail :bench :drain
    :light :lamp :shade :sky :glare :fog :wind :water :grip :leaf
    :litter :dust :snow :ice :mud :heat :access :parking :sound :feel)
  (at :baseline :any
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :soft :off :mixed :wide :low :none :low :dry :firm :few
    :low :low :none :none :none :mild :open :side :steps :calm)
  (at :spring :dawn
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dim :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :spring :morning
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :noon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :bright :off :short :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :spring :afternoon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :spring :dusk
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :night
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dark :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :summer :dawn
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dim :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :birds :calm)
  (at :summer :morning
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :noon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :bright :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :voices :calm)
  (at :summer :afternoon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :tires :calm)
  (at :summer :dusk
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :night
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dark :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :wind :calm)
  (at :autumn :dawn
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :slow
    :dim :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :autumn :morning
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :noon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :slow
    :bright :off :short :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :autumn :afternoon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :autumn :dusk
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :slow
    :dim :on :long :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :night
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :slow
    :dark :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :winter :dawn
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :birds :calm)
  (at :winter :morning
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :noon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :bright :off :short :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :voices :calm)
  (at :winter :afternoon
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :tires :calm)
  (at :winter :dusk
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :night
    :paving :curb :paved :grass :two :flat :end :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dark :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :wind :calm))
