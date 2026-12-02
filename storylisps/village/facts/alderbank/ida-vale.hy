(require storylisps.village.dsl [defentity])
(defentity :person :ida-vale
  (named "Ida Vale")
  (within :alderbank)
  (value :age 71)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :volunteer)
  (link :home :four-wren-lane)
  (link :child :nora-vale)
  (link :grandchild :kit-vale :mei-vale)
  (link :tends :alderbank-event-card)
  (link :visits :alderbank-notice-board)
  (link :housemate :nora-vale :kit-vale :mei-vale)
  (link :owns :ida-vale-pocket-ruler :ida-vale-cloth-bag :ida-vale-pocket-tin :ida-vale-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :mending :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :wire
    :easy :up :tea :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :wire
    :easy :up :travel :kin :route :out :calm :near :high :ask
    :right :firm :mid :mending :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :mending :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :wire
    :easy :up :mend :kin :hall :inside :calm :work :steady :ask
    :right :firm :mid :mending :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :wire
    :easy :up :read :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mending :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :straw :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :tea :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :straw :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :travel :kin :route :out :calm :near :high :ask
    :right :firm :mid :mending :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :straw :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :mending :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :straw :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :mend :kin :hall :inside :calm :work :steady :ask
    :right :firm :mid :mending :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :straw :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :read :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :straw :none :linen :denim :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mending :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :checked :none :none :wire
    :easy :up :tea :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :checked :none :none :wire
    :easy :up :travel :kin :route :out :calm :near :high :ask
    :right :firm :mid :mending :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :checked :none :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :mending :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :checked :none :none :wire
    :easy :up :mend :kin :hall :inside :calm :work :steady :ask
    :right :firm :mid :mending :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :checked :none :none :wire
    :easy :up :read :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :checked :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mending :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :tea :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :travel :kin :route :out :calm :near :high :ask
    :right :firm :mid :mending :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :mending :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :mend :kin :hall :inside :calm :work :steady :ask
    :right :firm :mid :mending :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :read :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mending :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :white :curls :hazel :tan :slim :short :steady :quiet :easy :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mending :elder :flex :sight :dark :long :deep))
