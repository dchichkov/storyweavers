(require storylisps.village.dsl [defentity])
(defentity :person :ciro-lane
  (named "Ciro Lane")
  (within :eastgate)
  (value :age 15)
  (value :group :child)
  (value :pronouns :he)
  (value :role :student)
  (link :home :eastgate-23-market-walk)
  (link :parent :enzo-lane)
  (link :housemate :enzo-lane)
  (link :owns :ciro-lane-puzzle-book :ciro-lane-notebook :ciro-lane-pencil :ciro-lane-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :light :cotton :cord :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :child :flex :sight :soft :long :deep)
  (at :spring :dawn
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :morning
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :noon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :spring :dusk
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :spring :night
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :olive :cotton :cord :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :summer :dawn
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :morning
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :noon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :short :deep)
  (at :summer :dusk
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :short :deep)
  (at :summer :night
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :olive :none :linen :cord :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :morning
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :noon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :autumn :night
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :bare :wool :cotton :cord :boots :down :red :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep)
  (at :winter :dawn
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :morning
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :study :kin :school :inside :calm :near :high :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :noon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :eat :kin :school :inside :calm :meal :steady :ask
    :right :firm :mid :social :child :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :play :kin :home :out :calm :work :steady :ask
    :right :firm :mid :social :child :flex :sight :clear :long :deep)
  (at :winter :dusk
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :up :return :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :child :flex :sight :dim :long :deep)
  (at :winter :night
    :black :waves :green :beige :slight :medium :steady :quiet :shy :quick
    :knit :plum :cotton :cord :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :child :flex :sight :dark :long :deep))
