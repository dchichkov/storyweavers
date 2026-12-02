(require storylisps.village.dsl [defentity])
(defentity :person :liv-aster
  (named "Liv Aster")
  (within :kingfisher)
  (value :age 28)
  (value :group :working)
  (value :pronouns :she)
  (value :role :instructor)
  (link :home :kingfisher-23-leat-road)
  (link :child :mo-aster)
  (link :housemate :mo-aster)
  (link :neighbor :beni-saab :vik-crow)
  (link :visits :willow-fuel-shed)
  (link :pets :kingfisher-rusk :kingfisher-bob)
  (link :owns :liv-aster-pocket-ruler :liv-aster-cloth-bag :liv-aster-gloves :liv-aster-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :navy :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :plum :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :gray :beige :stocky :tall :steady :warm :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
