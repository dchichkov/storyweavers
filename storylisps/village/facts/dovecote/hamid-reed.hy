(require storylisps.village.dsl [defentity])
(defentity :person :hamid-reed
  (named "Hamid Reed")
  (within :dovecote)
  (value :age 43)
  (value :group :working)
  (value :pronouns :he)
  (value :role :setter)
  (link :home :dovecote-21-dove-street)
  (link :child :jo-reed)
  (link :housemate :nell-reed :jo-reed)
  (link :visits :pear-tree-kiln)
  (link :owns :hamid-reed-pocket-ruler :hamid-reed-notebook :hamid-reed-pocket-tin :hamid-reed-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :plum :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :plum :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :plum :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :plum :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :plum :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :plum :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :braid :hazel :tan :broad :tall :easy :soft :shy :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
