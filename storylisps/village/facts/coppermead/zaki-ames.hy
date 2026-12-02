(require storylisps.village.dsl [defentity])
(defentity :person :zaki-ames
  (named "Zaki Ames")
  (within :coppermead)
  (value :age 33)
  (value :group :working)
  (value :pronouns :he)
  (value :role :cook)
  (link :home :coppermead-25-pond-walk)
  (link :child :safa-ames)
  (link :housemate :safa-ames)
  (link :neighbor :june-cope :mika-north)
  (link :visits :copper-key-box)
  (link :pets :coppermead-rice)
  (link :owns :zaki-ames-measuring-cup :zaki-ames-satchel :zaki-ames-pocket-tin :zaki-ames-pencil)
  (link :works-at :bell-green-cafe)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :measure :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :navy :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :gray :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :gray :none :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :gray :none :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :gray :none :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :gray :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :bare :wool :cotton :twill :boots :down :gray :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :near :high :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :measure :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :measure :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :measure :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :measure :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :hazel :beige :lean :tall :brisk :warm :open :quick
    :knit :gray :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :measure :working :flex :sight :dark :long :deep))
