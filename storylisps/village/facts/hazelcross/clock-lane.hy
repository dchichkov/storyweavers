(require storylisps.village.dsl [defentity])
(defentity :street :clock-lane
  (named "Clock Lane")
  (within :hazelcross)
  (value :surface :paved)
  (value :speed-limit 20)
  (link :joins :hazel-crescent :long-paddock)
  (link :buildings :hazelcross-23-clock-lane :hazelcross-31-clock-lane :hazelcross-clock-room :clock-lane-fitting-shop)
  (link :places :hazelcross-clock-room-pendulum-case :hazelcross-clock-room-timing-stool :hazelcross-clock-room-key-shelf :hazelcross-clock-room-queue-porch :clock-lane-fitting-shop-small-parts-counter :clock-lane-fitting-shop-loan-shelf :clock-lane-fitting-shop-grip-stand)
  (axes
    :surface :edge :walk :verge :lane :slope :curve :sight :sign :stripe
    :speed :traffic :noise :use :links :crossing :kerb :rail :bench :drain
    :light :lamp :shade :sky :glare :fog :wind :water :grip :leaf
    :litter :dust :snow :ice :mud :heat :access :parking :sound :feel)
  (at :baseline :any
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :soft :off :mixed :wide :low :none :low :dry :firm :few
    :low :low :none :none :none :mild :open :side :steps :calm)
  (at :spring :dawn
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dim :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :spring :morning
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :noon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :bright :off :short :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :spring :afternoon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :grate
    :clear :off :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :spring :dusk
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :spring :night
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dark :on :mixed :wide :low :thin :low :wet :damp :few
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :summer :dawn
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dim :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :birds :calm)
  (at :summer :morning
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :noon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :bright :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :voices :calm)
  (at :summer :afternoon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :grate
    :clear :off :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :tires :calm)
  (at :summer :dusk
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :steps :calm)
  (at :summer :night
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dark :on :short :wide :high :none :low :dry :firm :few
    :low :high :none :none :none :warm :open :side :wind :calm)
  (at :autumn :dawn
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :slow
    :dim :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :birds :calm)
  (at :autumn :morning
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :noon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :slow
    :bright :off :short :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :voices :calm)
  (at :autumn :afternoon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :slow
    :clear :off :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :tires :calm)
  (at :autumn :dusk
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :slow
    :dim :on :long :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :steps :calm)
  (at :autumn :night
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :slow
    :dark :on :mixed :wide :low :none :high :dry :damp :many
    :low :low :none :none :none :cool :open :side :wind :calm)
  (at :winter :dawn
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :birds :calm)
  (at :winter :morning
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :mid :local :open :flat :low :none :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :noon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :bright :off :short :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :voices :calm)
  (at :winter :afternoon
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :high :high :local :open :flat :low :none :none :grate
    :clear :off :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :tires :calm)
  (at :winter :dusk
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :mid :low :local :open :flat :low :none :none :grate
    :dim :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :steps :calm)
  (at :winter :night
    :tar :curb :paved :hedge :two :low :straight :open :cream :white
    :slow :low :low :local :open :flat :low :none :none :grate
    :dark :on :long :wide :low :none :low :dry :low :few
    :low :low :thin :patch :none :cold :open :side :wind :calm))
