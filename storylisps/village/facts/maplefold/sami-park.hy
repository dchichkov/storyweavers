(require storylisps.village.dsl [defentity])
(defentity :person :sami-park
  (named "Sami Park")
  (within :maplefold)
  (value :age 57)
  (value :group :working)
  (value :pronouns :he)
  (value :role :orderly)
  (link :home :maplefold-27-elm-turn)
  (link :child :tao-park)
  (link :housemate :tao-park)
  (link :neighbor :lise-clay :erin-muir)
  (link :visits :maple-first-aid-room)
  (link :pets :maplefold-frond)
  (link :owns :sami-park-pocket-ruler :sami-park-satchel :sami-park-cloth-bag :sami-park-pencil)
  (link :works-at :maple-first-aid-room)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :red :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :tan :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :waves :blue :beige :lean :medium :steady :bright :poised :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
