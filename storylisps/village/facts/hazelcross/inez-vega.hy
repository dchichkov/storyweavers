(require storylisps.village.dsl [defentity])
(defentity :person :inez-vega
  (named "Inez Vega")
  (within :hazelcross)
  (value :age 68)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :hazelcross-21-hazel-crescent)
  (link :grandchild :santi-vega)
  (link :child :lena-vega)
  (link :housemate :lena-vega :santi-vega)
  (link :neighbor :huw-lang :rosa-dale)
  (link :owns :inez-vega-needle-case :inez-vega-pencil :inez-vega-cloth-bag :inez-vega-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :blue :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :blue :fair :stocky :medium :careful :soft :easy :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
