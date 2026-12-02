(require storylisps.village.dsl [defentity])
(defentity :person :miles-knox
  (named "Miles Knox")
  (within :fernwick)
  (value :age 41)
  (value :group :working)
  (value :pronouns :he)
  (value :role :baker)
  (link :home :fernwick-27-bracken-hill)
  (link :child :ewan-knox)
  (link :housemate :beth-knox :ewan-knox)
  (link :visits :cress-print-room)
  (link :owns :miles-knox-dough-card :miles-knox-key-ring :miles-knox-pencil :miles-knox-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :scrape :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :red :cotton :cord :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :gray :none :linen :cord :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :pouch :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :bare :wool :cotton :cord :boots :down :blue :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :waves :blue :beige :broad :medium :steady :soft :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep))
