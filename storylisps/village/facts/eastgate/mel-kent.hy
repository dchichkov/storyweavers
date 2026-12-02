(require storylisps.village.dsl [defentity])
(defentity :person :mel-kent
  (named "Mel Kent")
  (within :eastgate)
  (value :age 13)
  (value :group :child)
  (value :pronouns :they)
  (value :role :student)
  (link :home :eastgate-25-milk-row)
  (link :parent :lia-kent)
  (link :housemate :lia-kent)
  (link :owns :mel-kent-tally-beads :mel-kent-rain-hat :mel-kent-satchel :mel-kent-gloves)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :gray :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :gray :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :gray :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :gray :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :gray :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :gray :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :bare :wool :cotton :twill :boots :down :blue :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :green :beige :stocky :short :steady :quiet :open :quick
    :knit :tan :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
