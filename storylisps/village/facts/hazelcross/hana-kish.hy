(require storylisps.village.dsl [defentity])
(defentity :person :hana-kish
  (named "Hana Kish")
  (within :hazelcross)
  (value :age 16)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :hazelcross-25-long-paddock)
  (link :parent :pio-kish)
  (link :sibling :aki-kish)
  (link :housemate :pio-kish :aki-kish)
  (link :owns :hana-kish-jump-rope :hana-kish-gloves :hana-kish-water-bottle :hana-kish-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :brown :beige :broad :medium :careful :low :poised :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
