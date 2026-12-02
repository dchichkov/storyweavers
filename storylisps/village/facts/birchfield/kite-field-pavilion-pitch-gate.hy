(require storylisps.village.dsl [defentity])
(defentity :place :kite-field-pavilion-pitch-gate
  (named "Pitch Gate")
  (within :birchfield)
  (value :use :secure)
  (value :access :public)
  (value :setting :outside)
  (link :street :kite-rise)
  (link :building :kite-field-pavilion)
  (link :objects :kite-field-pavilion-pitch-gate-gate-pin)
  (slot :shelf :access :keeper :cover :full :height :high)
  (slot :counter :access :public :cover :open :height :mid)
  (slot :floor :access :public :cover :open :height :low)
  (axes
    :cover :ground :edge :path :sign :seat :fence :rail :post :gate
    :entry :exit :width :slope :step :height :sight :reach :use :access
    :queue :crowd :staff :sound :light :lamp :shade :air :heat :dry
    :wind :leaf :snow :ice :mud :water :grit :pollen :scent :grip)
  (at :baseline :any
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :low :soft :off :short :still :mild :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :spring :dawn
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :birds :dim :on :long :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :morning
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :steps :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :noon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :high :none :voices :bright :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :afternoon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :voices :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :dusk
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :steps :dim :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :night
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :none :none :wind :dark :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :summer :dawn
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :birds :dim :on :long :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :morning
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :steps :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :noon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :high :none :voices :bright :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :afternoon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :voices :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :dusk
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :steps :dim :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :night
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :none :none :wind :dark :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :autumn :dawn
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :birds :dim :on :long :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :morning
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :steps :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :noon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :high :none :voices :bright :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :afternoon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :voices :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :dusk
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :steps :dim :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :night
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :none :none :wind :dark :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :winter :dawn
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :birds :dim :on :long :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :morning
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :steps :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :noon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :high :none :voices :bright :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :afternoon
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :mid :none :voices :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :dusk
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :low :none :steps :dim :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :night
    :open :stone :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :secure :public
    :none :none :none :wind :dark :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low))
