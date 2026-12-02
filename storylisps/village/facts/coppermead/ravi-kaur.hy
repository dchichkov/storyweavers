(require storylisps.village.dsl [defentity])
(defentity :person :ravi-kaur
  (named "Ravi Kaur")
  (within :coppermead)
  (value :age 36)
  (value :group :working)
  (value :pronouns :he)
  (value :role :teacher)
  (link :home :coppermead-21-copper-way)
  (link :child :mira-kaur :nila-kaur)
  (link :parent :selma-kaur)
  (link :housemate :selma-kaur :mira-kaur :nila-kaur)
  (link :visits :bell-green-cafe)
  (link :pets :coppermead-button :coppermead-hush)
  (link :owns :ravi-kaur-stamp :ravi-kaur-rain-hat :ravi-kaur-satchel :ravi-kaur-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :mark :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :plum :cotton :denim :boots :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :plum :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :plum :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :plum :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :plum :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :plum :none :linen :denim :shoes :down :none :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :plum :none :linen :denim :shoes :down :none :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :none :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :none :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :none :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :bare :wool :cotton :denim :boots :down :brown :none :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :wire
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :curls :hazel :beige :stocky :short :careful :quiet :easy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :wire
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :mark :working :flex :sight :dark :long :deep))
