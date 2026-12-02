(require storylisps.village.dsl [defentity])
(defentity :person :nia-gray
  (named "Nia Gray")
  (within :eastgate)
  (value :age 9)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :eastgate-27-gravel-cross)
  (link :parent :bina-gray :meg-gray)
  (link :housemate :bina-gray :meg-gray)
  (link :owns :nia-gray-toy-boat :nia-gray-satchel :nia-gray-pocket-tin :nia-gray-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :red :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :bare :wool :cotton :denim :boots :down :olive :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :curls :blue :fair :small :short :easy :bright :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
