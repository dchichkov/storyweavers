(require storylisps.village.dsl [defentity])
(defentity :person :huw-lang
  (named "Huw Lang")
  (within :hazelcross)
  (value :age 36)
  (value :group :working)
  (value :pronouns :he)
  (value :role :bookbinder)
  (link :home :hazelcross-23-clock-lane)
  (link :child :ruth-lang)
  (link :housemate :ruth-lang)
  (link :neighbor :inez-vega :pio-kish)
  (link :visits :hazelcross-clock-room)
  (link :pets :hazelcross-brass :hazelcross-peg)
  (link :owns :huw-lang-bone-folder :huw-lang-cloth-bag :huw-lang-pocket-tin :huw-lang-key-ring)
  (link :works-at :clock-lane-bookbindery)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :fold :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :none
    :easy :up :fold :kin :work :inside :calm :near :high :ask
    :right :firm :mid :fold :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :none
    :easy :up :fold :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :fold :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :none
    :easy :up :fold :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :fold :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :fold :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :fold :kin :work :inside :calm :near :high :ask
    :right :firm :mid :fold :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :fold :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :fold :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :fold :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :fold :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :brown :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :fold :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :none :none
    :easy :up :fold :kin :work :inside :calm :near :high :ask
    :right :firm :mid :fold :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :none :none
    :easy :up :fold :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :fold :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :none :none
    :easy :up :fold :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :fold :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :bare :wool :cotton :denim :boots :down :gray :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :fold :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :fold :kin :work :inside :calm :near :high :ask
    :right :firm :mid :fold :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :fold :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :fold :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :fold :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :fold :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :fold :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :green :beige :lean :short :brisk :low :shy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :fold :working :flex :sight :dark :long :deep))
