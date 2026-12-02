(require storylisps.village.dsl [defentity])
(defentity :person :cora-yu
  (named "Cora Yu")
  (within :dovecote)
  (value :age 8)
  (value :group :child)
  (value :pronouns :she)
  (value :role :pupil)
  (link :home :dovecote-25-pear-tree-row)
  (link :parent :anna-yu)
  (link :housemate :anna-yu)
  (link :owns :cora-yu-chalk-box :cora-yu-notebook :cora-yu-cloth-bag :cora-yu-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :gray :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :gray :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :gray :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :gray :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :gray :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :gray :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :tan :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :twill :boots :down :olive :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :twill :boots :down :olive :none :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :twill :boots :down :olive :none :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :twill :boots :down :olive :none :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :twill :boots :down :olive :none :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :bare :wool :cotton :twill :boots :down :olive :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :crop :hazel :beige :small :short :easy :soft :open :quick
    :knit :navy :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
