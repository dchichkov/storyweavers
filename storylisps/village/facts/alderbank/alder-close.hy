(require storylisps.village.dsl [defentity])
(defentity :street :alder-close
  (named "Alder Close")
  (within :alderbank)
  (value :speed-limit 15)
  (value :surface :paved)
  (link :joins :wren-lane :miller-row)
  (link :buildings :six-alder-close :alderbank-garden-shed :alderbank-27-alder-close :wren-weigh-house)
  (link :places :bed-three :tool-window :wren-weigh-house-scales-room :wren-weigh-house-sack-step :wren-weigh-house-grain-hatch :wren-weigh-house-mill-court)
  (axes
    :surface :edge :walk :verge :lane :slope :curve :sight :sign :stripe
    :speed :traffic :noise :use :links :crossing :kerb :rail :bench :drain
    :light :lamp :shade :sky :glare :fog :wind :water :grip :leaf
    :litter :dust :snow :ice :mud :heat :access :parking :sound :feel)
  (at :baseline :any
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :soft :off :mixed :wide :low :none :low :dry :firm :few
    :low :low :none :none :none :mild :open :side :steps :calm)
  (at :spring :dawn
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :dim :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :spring :morning
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :mid :garden :open :flat :low :none :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :noon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :grate
    :bright :off :short :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :spring :afternoon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :high :high :garden :open :flat :low :none :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :spring :dusk
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :grate
    :dim :on :long :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :night
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :dark :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :summer :dawn
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :dim :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :birds :calm)
  (at :summer :morning
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :mid :garden :open :flat :low :none :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :noon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :grate
    :bright :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :voices :calm)
  (at :summer :afternoon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :high :high :garden :open :flat :low :none :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :tires :calm)
  (at :summer :dusk
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :grate
    :dim :on :long :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :night
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :dark :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :wind :calm)
  (at :autumn :dawn
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :slow
    :dim :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :autumn :morning
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :mid :garden :open :flat :low :none :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :noon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :slow
    :bright :off :short :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :autumn :afternoon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :high :high :garden :open :flat :low :none :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :autumn :dusk
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :slow
    :dim :on :long :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :night
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :slow
    :dark :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :winter :dawn
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :birds :calm)
  (at :winter :morning
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :mid :garden :open :flat :low :none :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :noon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :grate
    :bright :off :short :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :voices :calm)
  (at :winter :afternoon
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :high :high :garden :open :flat :low :none :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :tires :calm)
  (at :winter :dusk
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :mid :low :garden :open :flat :low :none :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :night
    :paved :curb :paved :grass :one :low :end :open :green :white
    :slow :low :low :garden :open :flat :low :none :none :grate
    :dark :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :wind :calm))
