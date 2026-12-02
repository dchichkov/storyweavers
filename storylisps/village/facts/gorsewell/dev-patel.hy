(require storylisps.village.dsl [defentity])
(defentity :person :dev-patel
  (named "Dev Patel")
  (within :gorsewell)
  (value :age 42)
  (value :group :working)
  (value :pronouns :he)
  (value :role :engineer)
  (link :home :gorsewell-23-well-steps)
  (link :child :meera-patel :kiran-patel)
  (link :housemate :usha-patel :meera-patel :kiran-patel)
  (link :visits :well-steps-joinery)
  (link :owns :dev-patel-pocket-ruler :dev-patel-cloth-bag :dev-patel-key-ring :dev-patel-rain-hat)
  (link :works-at :gorse-pump-house)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :olive :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :braid :green :tan :lean :medium :brisk :warm :shy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep))
