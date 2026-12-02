(require storylisps.village.dsl [defentity])
(defentity :person :meg-gray
  (named "Meg Gray")
  (within :eastgate)
  (value :age 31)
  (value :group :working)
  (value :pronouns :she)
  (value :role :florist)
  (link :home :eastgate-27-gravel-cross)
  (link :child :nia-gray)
  (link :housemate :bina-gray :nia-gray)
  (link :visits :eastgate-needle-room)
  (link :owns :meg-gray-stem-gauge :meg-gray-notebook :meg-gray-pencil :meg-gray-key-ring)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :gray :cotton :cord :boots :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :red :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :red :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :red :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :red :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :red :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :red :none :linen :cord :shoes :down :none :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :bare :wool :cotton :cord :boots :down :blue :none :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :bob :gray :beige :slight :short :brisk :soft :poised :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep))
