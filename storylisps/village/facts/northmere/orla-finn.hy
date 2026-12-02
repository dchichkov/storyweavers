(require storylisps.village.dsl [defentity])
(defentity :person :orla-finn
  (named "Orla Finn")
  (within :northmere)
  (value :age 46)
  (value :group :working)
  (value :pronouns :she)
  (value :role :guard)
  (link :home :northmere-25-dock-leaf)
  (link :child :asha-finn)
  (link :housemate :asha-finn)
  (link :neighbor :bryn-lake :aled-pond)
  (link :visits :dock-leaf-food-store)
  (link :pets :northmere-nipkin :northmere-step)
  (link :owns :orla-finn-pocket-ruler :orla-finn-pencil :orla-finn-water-bottle :orla-finn-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :light :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :brown :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :brown :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :brown :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :brown :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :brown :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :brown :none :linen :cord :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :braid :hazel :fair :lean :tall :careful :soft :open :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
