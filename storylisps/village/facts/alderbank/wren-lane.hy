(require storylisps.village.dsl [defentity])
(defentity :street :wren-lane
  (named "Wren Lane")
  (within :alderbank)
  (value :speed-limit 20)
  (value :surface :paved)
  (link :buildings :four-wren-lane :alderbank-hall :alderbank-25-wren-lane :alder-boat-store)
  (link :places :alderbank-notice-board :alder-boat-store-ticket-rail :alder-boat-store-slip-gate :alder-boat-store-dry-rack :alder-boat-store-boat-porch)
  (link :joins :alder-close :brook-turn :rose-bend)
  (axes
    :surface :edge :walk :verge :lane :slope :curve :sight :sign :stripe
    :speed :traffic :noise :use :links :crossing :kerb :rail :bench :drain
    :light :lamp :shade :sky :glare :fog :wind :water :grip :leaf
    :litter :dust :snow :ice :mud :heat :access :parking :sound :feel)
  (at :baseline :any
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :soft :off :mixed :wide :low :none :low :dry :firm :few
    :low :low :none :none :none :mild :open :side :steps :calm)
  (at :spring :dawn
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :dim :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :spring :morning
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :mid :local :open :flat :low :wood :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :noon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :grate
    :bright :off :short :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :spring :afternoon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :high :high :local :open :flat :low :wood :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :spring :dusk
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :grate
    :dim :on :long :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :night
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :dark :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :summer :dawn
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :dim :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :birds :calm)
  (at :summer :morning
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :mid :local :open :flat :low :wood :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :noon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :grate
    :bright :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :voices :calm)
  (at :summer :afternoon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :high :high :local :open :flat :low :wood :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :tires :calm)
  (at :summer :dusk
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :grate
    :dim :on :long :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :night
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :dark :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :wind :calm)
  (at :autumn :dawn
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :slow
    :dim :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :autumn :morning
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :mid :local :open :flat :low :wood :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :noon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :slow
    :bright :off :short :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :autumn :afternoon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :high :high :local :open :flat :low :wood :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :autumn :dusk
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :slow
    :dim :on :long :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :night
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :slow
    :dark :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :winter :dawn
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :birds :calm)
  (at :winter :morning
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :mid :local :open :flat :low :wood :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :noon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :grate
    :bright :off :short :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :voices :calm)
  (at :winter :afternoon
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :high :high :local :open :flat :low :wood :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :tires :calm)
  (at :winter :dusk
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :mid :low :local :open :flat :low :wood :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :night
    :tar :curb :paved :grass :two :rise :bend :open :blue :white
    :slow :low :low :local :open :flat :low :wood :none :grate
    :dark :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :wind :calm))
