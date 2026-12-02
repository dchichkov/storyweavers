(require storylisps.village.dsl [defentity])
(defentity :person :billy-dean
  (named "Billy Dean")
  (within :dovecote)
  (value :age 58)
  (value :group :working)
  (value :pronouns :he)
  (value :role :builder)
  (link :home :dovecote-27-stone-arch)
  (link :child :tim-dean)
  (link :housemate :tim-dean)
  (link :neighbor :anna-yu :tari-okoro)
  (link :visits :pear-row-frame-shop)
  (link :pets :dovecote-rill)
  (link :owns :billy-dean-pocket-ruler :billy-dean-key-ring :billy-dean-pencil :billy-dean-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :tan :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :crop :blue :beige :broad :medium :careful :low :poised :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
