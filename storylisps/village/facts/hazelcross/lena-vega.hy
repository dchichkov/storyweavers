(require storylisps.village.dsl [defentity])
(defentity :person :lena-vega
  (named "Lena Vega")
  (within :hazelcross)
  (value :age 37)
  (value :group :working)
  (value :pronouns :she)
  (value :role :carer)
  (link :home :hazelcross-21-hazel-crescent)
  (link :child :santi-vega)
  (link :parent :inez-vega)
  (link :housemate :inez-vega :santi-vega)
  (link :visits :clock-lane-bookbindery)
  (link :pets :hazelcross-handel :hazelcross-paws)
  (link :owns :lena-vega-pocket-ruler :lena-vega-pencil :lena-vega-gloves :lena-vega-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :navy :cotton :denim :boots :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :plum :none :linen :denim :shoes :down :none :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :braid :hazel :beige :broad :tall :careful :low :open :quick
    :knit :gray :cotton :denim :boots :down :wool :wool :satchel :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
