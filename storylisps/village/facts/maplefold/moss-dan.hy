(require storylisps.village.dsl [defentity])
(defentity :person :moss-dan
  (named "Moss Dan")
  (within :maplefold)
  (value :age 33)
  (value :group :working)
  (value :pronouns :they)
  (value :role :gardener)
  (link :home :maplefold-23-red-sill)
  (link :child :rin-dan :ami-dan)
  (link :housemate :rin-dan :ami-dan)
  (link :neighbor :tom-soto :lise-clay)
  (link :visits :red-sill-grocer)
  (link :pets :maplefold-stitch :maplefold-whistle)
  (link :owns :moss-dan-sowing-dibber :moss-dan-notebook :moss-dan-gloves :moss-dan-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :plant :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :tan :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :gray :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :bare :wool :cotton :cord :boots :down :gray :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :right :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :right :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :bob :blue :brown :slight :short :brisk :low :poised :quick
    :knit :olive :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :plant :working :flex :sight :dark :long :deep))
