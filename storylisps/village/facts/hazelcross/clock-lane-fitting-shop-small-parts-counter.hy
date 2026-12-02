(require storylisps.village.dsl [defentity])
(defentity :place :clock-lane-fitting-shop-small-parts-counter
  (named "Small Parts Counter")
  (within :hazelcross)
  (value :use :claim)
  (value :access :public)
  (value :setting :inside)
  (link :street :clock-lane)
  (link :building :clock-lane-fitting-shop)
  (link :objects :clock-lane-fitting-shop-small-parts-counter-claim-token)
  (slot :shelf :access :keeper :cover :full :height :high)
  (slot :counter :access :public :cover :full :height :mid)
  (slot :floor :access :public :cover :full :height :low)
  (axes
    :cover :ground :edge :path :sign :seat :fence :rail :post :gate
    :entry :exit :width :slope :step :height :sight :reach :use :access
    :queue :crowd :staff :sound :light :lamp :shade :air :heat :dry
    :wind :leaf :snow :ice :mud :water :grit :pollen :scent :grip)
  (at :baseline :any
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :low :soft :off :short :still :mild :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :spring :dawn
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :birds :dim :on :long :still :cool :yes
    :low :few :none :none :none :none :low :high :grass :firm)
  (at :spring :morning
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :steps :clear :off :short :still :cool :yes
    :low :few :none :none :none :none :low :high :grass :firm)
  (at :spring :noon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :high :none :voices :bright :off :short :still :cool :yes
    :low :few :none :none :none :none :low :high :grass :firm)
  (at :spring :afternoon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :voices :clear :off :short :still :cool :yes
    :low :few :none :none :none :none :low :high :grass :firm)
  (at :spring :dusk
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :steps :dim :on :short :still :cool :yes
    :low :few :none :none :none :none :low :high :grass :firm)
  (at :spring :night
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :none :none :wind :dark :on :short :still :cool :yes
    :low :few :none :none :none :none :low :high :grass :firm)
  (at :summer :dawn
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :birds :dim :on :long :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :morning
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :steps :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :noon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :high :none :voices :bright :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :afternoon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :voices :clear :off :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :dusk
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :steps :dim :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :summer :night
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :none :none :wind :dark :on :short :still :warm :yes
    :low :few :none :none :none :none :high :mid :grass :firm)
  (at :autumn :dawn
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :birds :dim :on :long :still :cool :yes
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :morning
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :steps :clear :off :short :still :cool :yes
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :noon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :high :none :voices :bright :off :short :still :cool :yes
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :afternoon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :voices :clear :off :short :still :cool :yes
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :dusk
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :steps :dim :on :short :still :cool :yes
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :autumn :night
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :none :none :wind :dark :on :short :still :cool :yes
    :high :many :none :none :none :none :low :low :grass :firm)
  (at :winter :dawn
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :birds :dim :on :long :still :cold :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :winter :morning
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :steps :clear :off :short :still :cold :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :winter :noon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :high :none :voices :bright :off :short :still :cold :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :winter :afternoon
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :mid :none :voices :clear :off :short :still :cold :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :winter :dusk
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :low :none :steps :dim :on :short :still :cold :yes
    :low :few :none :none :none :none :low :low :grass :firm)
  (at :winter :night
    :full :tile :curb :firm :clear :none :none :none :wood :none
    :free :free :wide :low :none :low :wide :low :claim :public
    :none :none :none :wind :dark :on :short :still :cold :yes
    :low :few :none :none :none :none :low :low :grass :firm))
