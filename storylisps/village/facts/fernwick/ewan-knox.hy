(require storylisps.village.dsl [defentity])
(defentity :person :ewan-knox
  (named "Ewan Knox")
  (within :fernwick)
  (value :age 15)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :fernwick-27-bracken-hill)
  (link :parent :beth-knox :miles-knox)
  (link :housemate :beth-knox :miles-knox)
  (link :owns :ewan-knox-puzzle-book :ewan-knox-satchel :ewan-knox-rain-hat :ewan-knox-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :tan :none :linen :cord :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :brown :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :bob :green :tan :broad :tall :brisk :soft :shy :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
