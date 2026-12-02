(require storylisps.village.dsl [defentity])
(defentity :person :aki-kish
  (named "Aki Kish")
  (within :hazelcross)
  (value :age 13)
  (value :group :child)
  (value :pronouns :they)
  (value :role :student)
  (link :home :hazelcross-25-long-paddock)
  (link :parent :pio-kish)
  (link :sibling :hana-kish)
  (link :housemate :pio-kish :hana-kish)
  (link :owns :aki-kish-jump-rope :aki-kish-satchel :aki-kish-rain-hat :aki-kish-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :red :cotton :denim :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :red :none :linen :denim :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :navy :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :bob :green :fair :lean :tall :careful :soft :poised :quick
    :knit :red :cotton :denim :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
