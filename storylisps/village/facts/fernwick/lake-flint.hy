(require storylisps.village.dsl [defentity])
(defentity :person :lake-flint
  (named "Lake Flint")
  (within :fernwick)
  (value :age 6)
  (value :group :child)
  (value :pronouns :they)
  (value :role :pupil)
  (link :home :fernwick-23-cress-lane)
  (link :parent :sam-flint)
  (link :housemate :sam-flint)
  (link :owns :lake-flint-toy-boat :lake-flint-gloves :lake-flint-rain-hat :lake-flint-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :blue :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :blue :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :bare :wool :cotton :denim :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :green :beige :small :short :brisk :warm :open :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
