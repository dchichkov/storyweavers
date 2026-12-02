(require storylisps.village.dsl [defentity])
(defentity :person :mae-cole
  (named "Mae Cole")
  (within :birchfield)
  (value :age 31)
  (value :group :working)
  (value :pronouns :she)
  (value :role :barber)
  (link :home :birchfield-23-kite-rise)
  (link :child :erin-cole)
  (link :housemate :erin-cole)
  (link :neighbor :iona-bell :anwar-hess)
  (link :visits :orchard-press)
  (link :pets :birchfield-william :birchfield-wiggle)
  (link :owns :mae-cole-pocket-ruler :mae-cole-pocket-tin :mae-cole-gloves :mae-cole-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :brown :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :brown :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :brown :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :brown :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :brown :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :brown :none :linen :cord :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :brown :beige :lean :medium :brisk :warm :shy :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
