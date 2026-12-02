(require storylisps.village.dsl [defentity])
(defentity :person :eli-fay
  (named "Eli Fay")
  (within :kingfisher)
  (value :age 6)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :kingfisher-27-dock-end)
  (link :parent :zora-fay)
  (link :housemate :zora-fay)
  (link :owns :eli-fay-chalk-box :eli-fay-rain-hat :eli-fay-pocket-tin :eli-fay-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :bare :wool :cotton :cord :boots :down :gray :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :braid :brown :brown :small :short :brisk :low :open :quick
    :knit :blue :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
