(require storylisps.village.dsl [defentity])
(defentity :person :kit-hart
  (named "Kit Hart")
  (within :gorsewell)
  (value :age 7)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :gorsewell-21-gorse-way)
  (link :parent :lou-hart)
  (link :housemate :lou-hart)
  (link :owns :kit-hart-jump-rope :kit-hart-gloves :kit-hart-satchel :kit-hart-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :brown :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :red :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :green :tan :small :short :careful :quiet :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
