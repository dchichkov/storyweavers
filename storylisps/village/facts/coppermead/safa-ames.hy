(require storylisps.village.dsl [defentity])
(defentity :person :safa-ames
  (named "Safa Ames")
  (within :coppermead)
  (value :age 5)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :coppermead-25-pond-walk)
  (link :parent :zaki-ames)
  (link :housemate :zaki-ames)
  (link :owns :safa-ames-plant-labels :safa-ames-cloth-bag :safa-ames-pocket-tin :safa-ames-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :blue :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :bare :wool :cotton :cord :boots :down :plum :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :curls :hazel :tan :small :short :easy :warm :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
