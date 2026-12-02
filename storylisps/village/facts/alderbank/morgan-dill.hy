(require storylisps.village.dsl [defentity])
(defentity :person :morgan-dill
  (named "Morgan Dill")
  (within :alderbank)
  (value :age 53)
  (value :group :working)
  (value :pronouns :they)
  (value :role :carpenter)
  (link :home :alderbank-27-alder-close)
  (link :neighbor :ada-firth :nora-vale)
  (link :pets :alderbank-fern)
  (link :owns :morgan-dill-square :morgan-dill-key-ring :morgan-dill-gloves :morgan-dill-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :mark :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :pouch :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :bare :wool :cotton :twill :boots :down :navy :none :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :bob :gray :fair :lean :tall :easy :low :shy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :pouch :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep))
