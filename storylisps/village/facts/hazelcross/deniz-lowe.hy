(require storylisps.village.dsl [defentity])
(defentity :person :deniz-lowe
  (named "Deniz Lowe")
  (within :hazelcross)
  (value :age 25)
  (value :group :working)
  (value :pronouns :they)
  (value :role :painter)
  (link :home :hazelcross-27-cross-piece)
  (link :child :oded-lowe)
  (link :housemate :oded-lowe)
  (link :neighbor :pio-kish :femi-blake)
  (link :visits :cross-piece-cafe)
  (link :pets :hazelcross-lune)
  (link :owns :deniz-lowe-paint-comb :deniz-lowe-satchel :deniz-lowe-cloth-bag :deniz-lowe-water-bottle)
  (link :works-at :hazel-stage-store)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :clean :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :gray :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :clean :kin :work :inside :calm :near :high :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :clean :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :clean :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :clean :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :clean :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :clean :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :green :beige :lean :tall :easy :warm :shy :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :clean :working :flex :sight :dark :long :deep))
