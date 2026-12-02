(require storylisps.village.dsl [defentity])
(defentity :person :ivo-daw
  (named "Ivo Daw")
  (within :dovecote)
  (value :age 9)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :dovecote-23-church-spinney)
  (link :parent :em-daw)
  (link :sibling :alda-daw)
  (link :housemate :em-daw :alda-daw)
  (link :owns :ivo-daw-puzzle-book :ivo-daw-rain-hat :ivo-daw-water-bottle :ivo-daw-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :red :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :olive :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :blue :beige :small :short :brisk :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
