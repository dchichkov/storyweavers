(require storylisps.village.dsl [defentity])
(defentity :place :bed-three
  (named "Garden Bed Three")
  (within :alderbank)
  (value :access :public)
  (value :use :garden)
  (value :bed 3)
  (value :setting :outside)
  (link :street :alder-close)
  (link :building :alderbank-garden-shed)
  (link :objects :seed-tin :bed-three-marker)
  (slot :dry-ledge :cover :full :access :public)
  (slot :bench-side :cover :none :access :public)
  (axes
    :cover :ground :edge :path :sign :seat :fence :rail :post :gate
    :entry :exit :width :slope :step :height :sight :reach :use :access
    :queue :crowd :staff :sound :light :lamp :shade :air :heat :dry
    :wind :leaf :snow :ice :mud :water :grit :pollen :scent :grip)
  (at :baseline :any
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :low :soft :off :short :still :mild :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :spring :dawn
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :birds :dim :on :long :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :morning
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :steps :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :noon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :high :none :voices :bright :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :afternoon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :voices :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :dusk
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :steps :dim :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :night
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :none :none :wind :dark :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :summer :dawn
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :birds :dim :on :long :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :morning
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :steps :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :noon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :high :none :voices :bright :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :afternoon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :voices :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :dusk
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :steps :dim :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :night
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :none :none :wind :dark :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :autumn :dawn
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :birds :dim :on :long :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :morning
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :steps :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :noon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :high :none :voices :bright :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :afternoon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :voices :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :dusk
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :steps :dim :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :night
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :none :none :wind :dark :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :winter :dawn
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :birds :dim :on :long :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :morning
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :steps :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :noon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :high :none :voices :bright :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :afternoon
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :mid :none :voices :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :dusk
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :low :none :steps :dim :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :night
    :open :soil :wood :gravel :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :garden :open
    :none :none :none :wind :dark :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low))
