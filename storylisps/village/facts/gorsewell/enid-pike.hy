(require storylisps.village.dsl [defentity])
(defentity :person :enid-pike
  (named "Enid Pike")
  (within :gorsewell)
  (value :age 73)
  (value :group :elder)
  (value :pronouns :she)
  (value :role :retiree)
  (link :home :gorsewell-31-well-steps)
  (link :neighbor :jemal-kade :lou-hart)
  (link :owns :enid-pike-needle-case :enid-pike-water-bottle :enid-pike-gloves :enid-pike-rain-hat)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :light :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :store :elder :flex :sight :soft :long :deep)
  (at :spring :dawn
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :red :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :morning
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :red :cotton :cord :boots :down :none :none :tote :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :noon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :red :cotton :cord :boots :down :none :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :red :cotton :cord :boots :down :none :none :tote :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :spring :dusk
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :red :cotton :cord :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :spring :night
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :red :cotton :cord :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :summer :dawn
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :brown :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :morning
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :brown :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :noon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :brown :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :brown :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :short :deep)
  (at :summer :dusk
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :brown :none :linen :cord :shoes :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :short :deep)
  (at :summer :night
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :brown :none :linen :cord :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :morning
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :noon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :autumn :night
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :bare :wool :cotton :cord :boots :down :olive :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :long :deep)
  (at :winter :dawn
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :morning
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :read :kin :home :inside :calm :near :high :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :noon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :eat :kin :home :inside :calm :meal :steady :ask
    :left :firm :mid :store :elder :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :visit :kin :local :out :calm :work :steady :ask
    :left :firm :mid :store :elder :flex :sight :clear :long :deep)
  (at :winter :dusk
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :up :rest :kin :home :inside :calm :near :low :ask
    :left :firm :mid :store :elder :flex :sight :dim :long :deep)
  (at :winter :night
    :white :bob :green :brown :broad :short :easy :warm :open :quick
    :knit :brown :cotton :cord :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :store :elder :flex :sight :dark :long :deep))
