(require storylisps.village.dsl [defentity])
(defentity :person :faris-moss
  (named "Faris Moss")
  (within :eastgate)
  (value :age 7)
  (value :group :child)
  (value :pronouns :he)
  (value :role :pupil)
  (link :home :eastgate-21-east-avenue)
  (link :parent :reem-moss)
  (link :sibling :rana-moss)
  (link :housemate :reem-moss :rana-moss)
  (link :owns :faris-moss-toy-boat :faris-moss-satchel :faris-moss-gloves :faris-moss-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :light :cotton :denim :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :navy :cotton :denim :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :navy :none :linen :denim :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :wool :cotton :denim :boots :down :navy :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :wool :cotton :denim :boots :down :navy :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :wool :cotton :denim :boots :down :navy :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :wool :cotton :denim :boots :down :navy :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :wool :cotton :denim :boots :down :navy :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :bare :wool :cotton :denim :boots :down :navy :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :hazel :beige :small :short :steady :soft :shy :quick
    :knit :blue :cotton :denim :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
