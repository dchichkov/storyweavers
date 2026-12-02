(require storylisps.village.dsl [defentity])
(defentity :person :farah-bakr
  (named "Farah Bakr")
  (within :primrose)
  (value :age 39)
  (value :group :working)
  (value :pronouns :she)
  (value :role :shopkeeper)
  (link :home :primrose-23-low-meadow)
  (link :child :tariq-bakr)
  (link :housemate :tariq-bakr)
  (link :neighbor :sacha-noel :dian-webb)
  (link :visits :meadow-board-room)
  (link :pets :primrose-dandy :primrose-holly)
  (link :owns :farah-bakr-pocket-ruler :farah-bakr-gloves :farah-bakr-key-ring :farah-bakr-rain-hat)
  (link :works-at :rose-bend-milk-kiosk)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :brown :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :gray :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :bare :wool :cotton :denim :boots :down :plum :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :curls :gray :brown :slight :short :easy :warm :easy :quick
    :knit :brown :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
