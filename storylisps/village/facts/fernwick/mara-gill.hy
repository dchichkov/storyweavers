(require storylisps.village.dsl [defentity])
(defentity :person :mara-gill
  (named "Mara Gill")
  (within :fernwick)
  (value :age 44)
  (value :group :working)
  (value :pronouns :she)
  (value :role :caretaker)
  (link :home :fernwick-25-school-brae)
  (link :child :tom-gill)
  (link :housemate :tom-gill)
  (link :neighbor :sam-flint :beth-knox)
  (link :visits :bracken-bothy)
  (link :pets :fernwick-sable :fernwick-dice)
  (link :owns :mara-gill-pocket-ruler :mara-gill-key-ring :mara-gill-satchel :mara-gill-pencil)
  (link :works-at :fernwick-school-annex)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :brown :cotton :twill :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :gray :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :braid :blue :brown :broad :tall :steady :bright :easy :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
