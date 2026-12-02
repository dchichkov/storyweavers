(require storylisps.village.dsl [defentity])
(defentity :person :dian-webb
  (named "Dian Webb")
  (within :primrose)
  (value :age 49)
  (value :group :working)
  (value :pronouns :she)
  (value :role :driver)
  (link :home :primrose-25-violet-row)
  (link :child :zo-webb)
  (link :parent :ella-webb)
  (link :housemate :ella-webb :zo-webb)
  (link :neighbor :farah-bakr :tari-day)
  (link :visits :violet-watchmaker)
  (link :pets :primrose-huff :primrose-thimble)
  (link :owns :dian-webb-route-pad :dian-webb-rain-hat :dian-webb-pencil :dian-webb-notebook)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :record :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :blue :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :near :high :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :record :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :record :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :record :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :record :working :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :hazel :tan :stocky :medium :careful :quiet :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :record :working :flex :sight :dark :long :deep))
