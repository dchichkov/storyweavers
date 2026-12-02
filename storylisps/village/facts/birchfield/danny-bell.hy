(require storylisps.village.dsl [defentity])
(defentity :person :danny-bell
  (named "Danny Bell")
  (within :birchfield)
  (value :age 39)
  (value :group :working)
  (value :pronouns :he)
  (value :role :usher)
  (link :home :birchfield-21-birch-walk)
  (link :child :lee-bell :oona-bell)
  (link :housemate :iona-bell :lee-bell :oona-bell)
  (link :visits :kite-field-pavilion)
  (link :owns :danny-bell-pocket-ruler :danny-bell-notebook :danny-bell-gloves :danny-bell-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :blue :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :tan :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :hazel :brown :broad :medium :steady :quiet :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
