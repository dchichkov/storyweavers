(require storylisps.village.dsl [defentity])
(defentity :person :aled-pond
  (named "Aled Pond")
  (within :northmere)
  (value :age 56)
  (value :group :working)
  (value :pronouns :he)
  (value :role :postman)
  (link :home :northmere-27-basin-edge)
  (link :child :luka-pond)
  (link :parent :irma-pond)
  (link :housemate :irma-pond :luka-pond)
  (link :neighbor :orla-finn :kim-ross)
  (link :visits :northmere-barber-shop)
  (link :pets :northmere-pond)
  (link :owns :aled-pond-pocket-ruler :aled-pond-satchel :aled-pond-pencil :aled-pond-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :gray :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :olive :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :curls :green :brown :stocky :medium :careful :quiet :poised :quick
    :knit :olive :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
