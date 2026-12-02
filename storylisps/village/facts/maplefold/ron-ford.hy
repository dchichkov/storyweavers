(require storylisps.village.dsl [defentity])
(defentity :person :ron-ford
  (named "Ron Ford")
  (within :maplefold)
  (value :age 77)
  (value :group :elder)
  (value :pronouns :he)
  (value :role :retiree)
  (link :home :maplefold-31-red-sill)
  (link :neighbor :erin-muir :tom-soto)
  (link :owns :ron-ford-needle-case :ron-ford-pencil :ron-ford-cloth-bag :ron-ford-satchel)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :blue :none :linen :twill :shoes :down :none :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :right :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :right :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :right :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :silver :braid :blue :tan :lean :short :careful :quiet :easy :quick
    :knit :blue :cotton :twill :boots :down :wool :wool :none :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :store :elder :flex :sight :dark :long :deep))
