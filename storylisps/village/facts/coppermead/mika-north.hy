(require storylisps.village.dsl [defentity])
(defentity :person :mika-north
  (named "Mika North")
  (within :coppermead)
  (value :age 30)
  (value :group :working)
  (value :pronouns :they)
  (value :role :clerk)
  (link :home :coppermead-27-nettle-end)
  (link :child :jay-north)
  (link :housemate :jay-north)
  (link :neighbor :zaki-ames :ren-tan)
  (link :visits :nettle-washhouse)
  (link :pets :coppermead-snap)
  (link :owns :mika-north-receipt-folder :mika-north-gloves :mika-north-cloth-bag :mika-north-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :file :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :right :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :plum :cotton :twill :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :file :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :right :firm :mid :file :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :file :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :file :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :file :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :right :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :bare :wool :cotton :twill :boots :down :plum :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :file :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :file :kin :work :inside :calm :near :high :ask
    :right :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :file :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :file :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :file :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :file :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :file :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :brown :brown :slight :medium :careful :quiet :shy :quick
    :knit :olive :cotton :twill :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :file :working :flex :sight :dark :long :deep))
