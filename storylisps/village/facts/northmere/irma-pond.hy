(require storylisps.village.dsl [defentity])
(defentity :person :irma-pond
  (named "Irma Pond")
  (within :northmere)
  (value :age 78)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :northmere-27-basin-edge)
  (link :grandchild :luka-pond)
  (link :child :aled-pond)
  (link :housemate :aled-pond :luka-pond)
  (link :owns :irma-pond-needle-case :irma-pond-water-bottle :irma-pond-key-ring :irma-pond-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :silver :curls :blue :beige :stocky :medium :steady :soft :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
