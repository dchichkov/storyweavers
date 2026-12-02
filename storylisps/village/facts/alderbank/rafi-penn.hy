(require storylisps.village.dsl [defentity])
(defentity :person :rafi-penn
  (named "Rafi Penn")
  (within :alderbank)
  (value :age 5)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :alderbank-23-brook-turn)
  (link :parent :jules-penn)
  (link :housemate :jules-penn)
  (link :owns :rafi-penn-jump-rope :rafi-penn-cloth-bag :rafi-penn-pocket-tin :rafi-penn-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :waves :gray :beige :small :short :careful :low :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
