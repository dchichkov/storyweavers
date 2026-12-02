(require storylisps.village.dsl [defentity])
(defentity :person :jemal-kade
  (named "Jemal Kade")
  (within :gorsewell)
  (value :age 60)
  (value :group :working)
  (value :pronouns :he)
  (value :role :carpenter)
  (link :home :gorsewell-29-gorse-way)
  (link :neighbor :eva-piper :enid-pike)
  (link :visits :haw-garden-hut)
  (link :pets :gorsewell-dove)
  (link :owns :jemal-kade-square :jemal-kade-satchel :jemal-kade-rain-hat :jemal-kade-gloves)
  (link :works-at :well-steps-joinery)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :mark :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :night
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :olive :cotton :twill :boots :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :night
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :red :none :linen :twill :shoes :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :night
    :gray :waves :blue :tan :broad :medium :steady :bright :easy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep))
