(require storylisps.village.dsl [defentity])
(defentity :place :alderbank-notice-board
  (named "Alderbank Notice Board")
  (within :alderbank)
  (value :access :public)
  (value :use :noticeboard)
  (value :setting :outside)
  (link :street :wren-lane)
  (link :building :alderbank-hall)
  (link :objects :alderbank-event-card :alderbank-notice-board-clip)
  (slot :open-end :cover :partial :exposure :wind :access :public)
  (slot :covered-end :cover :full :exposure :still :access :public)
  (slot :cabinet :cover :full :access :locked)
  (axes
    :cover :ground :edge :path :sign :seat :fence :rail :post :gate
    :entry :exit :width :slope :step :height :sight :reach :use :access
    :queue :crowd :staff :sound :light :lamp :shade :air :heat :dry
    :wind :leaf :snow :ice :mud :water :grit :pollen :scent :grip)
  (at :baseline :any
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :low :soft :off :short :still :mild :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :spring :dawn
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :birds :dim :on :long :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :morning
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :steps :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :noon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :high :none :voices :bright :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :afternoon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :voices :clear :off :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :dusk
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :steps :dim :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :spring :night
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :none :none :wind :dark :on :short :still :cool :no
    :low :few :none :none :low :thin :low :high :grass :firm)
  (at :summer :dawn
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :birds :dim :on :long :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :morning
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :steps :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :noon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :high :none :voices :bright :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :afternoon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :voices :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :dusk
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :steps :dim :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :night
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :none :none :wind :dark :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :autumn :dawn
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :birds :dim :on :long :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :morning
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :steps :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :noon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :high :none :voices :bright :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :afternoon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :voices :clear :off :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :dusk
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :steps :dim :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :night
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :none :none :wind :dark :on :short :still :cool :no
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :winter :dawn
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :birds :dim :on :long :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :morning
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :steps :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :noon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :high :none :voices :bright :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :afternoon
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :mid :none :voices :clear :off :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :dusk
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :low :none :steps :dim :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low)
  (at :winter :night
    :partial :paved :curb :firm :clear :none :none :ash :wood :none
    :free :free :wide :low :none :low :wide :low :noticeboard :open
    :none :none :none :wind :dark :on :short :still :cold :yes
    :low :few :thin :patch :none :none :low :low :grass :low))
