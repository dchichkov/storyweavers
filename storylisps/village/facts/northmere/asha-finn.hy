(require storylisps.village.dsl [defentity])
(defentity :person :asha-finn
  (named "Asha Finn")
  (within :northmere)
  (value :age 14)
  (value :group :child)
  (value :pronouns :she)
  (value :role :student)
  (link :home :northmere-25-dock-leaf)
  (link :parent :orla-finn)
  (link :housemate :orla-finn)
  (link :owns :asha-finn-tally-beads :asha-finn-satchel :asha-finn-cloth-bag :asha-finn-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :tan :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :navy :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :left :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :left :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :bob :gray :brown :stocky :medium :steady :bright :shy :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :child :flex :sight :dark :long :deep))
