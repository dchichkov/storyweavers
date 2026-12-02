(require storylisps.village.dsl [defentity])
(defentity :person :hal-amin
  (named "Hal Amin")
  (within :fernwick)
  (value :age 35)
  (value :group :working)
  (value :pronouns :he)
  (value :role :librarian)
  (link :home :fernwick-21-fern-road)
  (link :child :lena-amin :ivy-amin)
  (link :housemate :lena-amin :ivy-amin)
  (link :neighbor :sam-flint :joan-fox)
  (link :visits :fernwick-school-annex)
  (link :pets :fernwick-twig :fernwick-thistle)
  (link :owns :hal-amin-date-stamp :hal-amin-notebook :hal-amin-cloth-bag :hal-amin-gloves)
  (link :works-at :cress-steps-library)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :stamp :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :right :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :stamp :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :stamp :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :right :firm :mid :stamp :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :stamp :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :stamp :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :stamp :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :right :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :stamp :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :stamp :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :stamp :kin :work :inside :calm :near :high :ask
    :right :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :stamp :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :stamp :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :stamp :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :stamp :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :stamp :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :curls :gray :tan :lean :tall :steady :soft :easy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :stamp :working :flex :sight :dark :long :deep))
