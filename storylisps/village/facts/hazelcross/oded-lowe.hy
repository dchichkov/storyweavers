(require storylisps.village.dsl [defentity])
(defentity :person :oded-lowe
  (named "Oded Lowe")
  (within :hazelcross)
  (value :age 6)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :hazelcross-27-cross-piece)
  (link :parent :deniz-lowe)
  (link :housemate :deniz-lowe)
  (link :owns :oded-lowe-chalk-box :oded-lowe-rain-hat :oded-lowe-pencil :oded-lowe-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :light :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :blue :cotton :cord :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :gray :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :gray :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :gray :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :gray :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :gray :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :gray :none :linen :cord :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :bare :wool :cotton :cord :boots :down :blue :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :crop :hazel :brown :small :short :brisk :quiet :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
