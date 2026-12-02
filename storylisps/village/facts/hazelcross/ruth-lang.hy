(require storylisps.village.dsl [defentity])
(defentity :person :ruth-lang
  (named "Ruth Lang")
  (within :hazelcross)
  (value :age 7)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :hazelcross-23-clock-lane)
  (link :parent :huw-lang)
  (link :housemate :huw-lang)
  (link :owns :ruth-lang-chalk-box :ruth-lang-rain-hat :ruth-lang-satchel :ruth-lang-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :curls :blue :brown :small :short :careful :soft :easy :quick
    :knit :brown :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
