(require storylisps.village.dsl [defentity])
(defentity :place :brook-footbridge
  (named "Brook Footbridge")
  (within :alderbank)
  (value :access :public)
  (value :use :cross)
  (value :setting :outside)
  (link :street :brook-turn)
  (link :objects :brook-footbridge-waymark)
  (slot :floor :access :public :cover :open)
  (axes
    :cover :ground :edge :path :sign :seat :fence :rail :post :gate
    :entry :exit :width :slope :step :height :sight :reach :use :access
    :queue :crowd :staff :sound :light :lamp :shade :air :heat :dry
    :wind :leaf :snow :ice :mud :water :grit :pollen :scent :grip)
  (at :baseline :any
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :low :soft :off :short :still :mild :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :spring :dawn
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :birds :dim :on :long :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :morning
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :steps :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :noon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :high :none :voices :bright :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :afternoon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :voices :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :dusk
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :steps :dim :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :night
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :none :none :wind :dark :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :summer :dawn
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :birds :dim :on :long :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :morning
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :steps :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :noon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :high :none :voices :bright :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :afternoon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :voices :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :dusk
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :steps :dim :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :night
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :none :none :wind :dark :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :autumn :dawn
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :birds :dim :on :long :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :morning
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :steps :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :noon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :high :none :voices :bright :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :afternoon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :voices :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :dusk
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :steps :dim :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :night
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :none :none :wind :dark :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :winter :dawn
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :birds :dim :on :long :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :morning
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :steps :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :noon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :high :none :voices :bright :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :afternoon
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :mid :none :voices :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :dusk
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :low :none :steps :dim :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :night
    :open :wood :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :cross :open
    :none :none :none :wind :dark :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low))
