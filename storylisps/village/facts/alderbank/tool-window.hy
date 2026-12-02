(require storylisps.village.dsl [defentity])
(defentity :place :tool-window
  (named "Garden Tool Window")
  (within :alderbank)
  (value :access :public)
  (value :use :loan)
  (value :setting :outside)
  (link :street :alder-close)
  (link :building :alderbank-garden-shed)
  (link :objects :shed-trowel :tool-window-marker)
  (slot :rack :cover :full :access :keeper)
  (slot :counter :cover :full :access :public)
  (axes
    :cover :ground :edge :path :sign :seat :fence :rail :post :gate
    :entry :exit :width :slope :step :height :sight :reach :use :access
    :queue :crowd :staff :sound :light :lamp :shade :air :heat :dry
    :wind :leaf :snow :ice :mud :water :grit :pollen :scent :grip)
  (at :baseline :any
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :low :soft :off :short :still :mild :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :spring :dawn
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :birds :dim :on :long :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :morning
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :steps :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :noon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :high :none :voices :bright :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :afternoon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :voices :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :dusk
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :steps :dim :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :night
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :none :none :wind :dark :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :summer :dawn
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :birds :dim :on :long :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :morning
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :steps :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :noon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :high :none :voices :bright :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :afternoon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :voices :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :dusk
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :steps :dim :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :night
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :none :none :wind :dark :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :autumn :dawn
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :birds :dim :on :long :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :morning
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :steps :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :noon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :high :none :voices :bright :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :afternoon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :voices :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :dusk
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :steps :dim :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :night
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :none :none :wind :dark :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :winter :dawn
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :birds :dim :on :long :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :morning
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :steps :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :noon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :high :none :voices :bright :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :afternoon
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :mid :none :voices :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :dusk
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :low :none :steps :dim :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :night
    :full :tile :curb :firm :clear :none :none :wood :wood :none
    :free :free :wide :low :none :low :wide :low :loan :ask
    :none :none :none :wind :dark :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low))
