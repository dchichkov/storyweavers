(require storylisps.village.dsl [defentity])
(defentity :person :rosa-dale
  (named "Rosa Dale")
  (within :hazelcross)
  (value :age 60)
  (value :group :working)
  (value :pronouns :she)
  (value :role :gardener)
  (link :home :hazelcross-31-clock-lane)
  (link :neighbor :femi-blake :inez-vega)
  (link :visits :clock-lane-fitting-shop)
  (link :pets :hazelcross-rimmer)
  (link :owns :rosa-dale-sowing-dibber :rosa-dale-cloth-bag :rosa-dale-pocket-tin :rosa-dale-water-bottle)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :light :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :plant :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :tan :cotton :twill :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :olive :none :linen :twill :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :bare :wool :cotton :twill :boots :down :tan :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :plant :kin :work :out :calm :near :high :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :plant :kin :work :out :calm :meal :steady :ask
    :left :firm :mid :plant :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :plant :kin :work :out :calm :work :steady :ask
    :left :firm :mid :plant :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :plant :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :bob :brown :beige :broad :medium :careful :soft :easy :quick
    :knit :plum :cotton :twill :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :plant :working :flex :sight :dark :long :deep))
