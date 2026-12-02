(require storylisps.village.dsl [defentity])
(defentity :person :beni-saab
  (named "Beni Saab")
  (within :kingfisher)
  (value :age 39)
  (value :group :working)
  (value :pronouns :he)
  (value :role :boatwright)
  (link :home :kingfisher-21-kingfisher-way)
  (link :child :fia-saab :rami-saab)
  (link :housemate :salma-saab :fia-saab :rami-saab)
  (link :neighbor :liv-aster :sue-hale)
  (link :visits :leat-boat-workshop)
  (link :pets :kingfisher-nettle :kingfisher-barge)
  (link :owns :beni-saab-pocket-ruler :beni-saab-key-ring :beni-saab-satchel :beni-saab-rain-hat)
  (link :works-at :leat-boat-workshop)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :navy :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :tan :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :bare :wool :cotton :cord :boots :down :plum :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :waves :blue :brown :broad :short :careful :low :open :quick
    :knit :tan :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
