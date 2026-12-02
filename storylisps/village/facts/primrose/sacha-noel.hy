(require storylisps.village.dsl [defentity])
(defentity :person :sacha-noel
  (named "Sacha Noel")
  (within :primrose)
  (value :age 32)
  (value :group :working)
  (value :pronouns :they)
  (value :role :orderly)
  (link :home :primrose-21-primrose-road)
  (link :child :arno-noel :suri-noel)
  (link :housemate :arno-noel :suri-noel)
  (link :neighbor :farah-bakr :blythe-pope)
  (link :visits :primrose-cake-shop)
  (link :pets :primrose-clap :primrose-snow)
  (link :owns :sacha-noel-pocket-ruler :sacha-noel-cloth-bag :sacha-noel-notebook :sacha-noel-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :tan :cotton :denim :boots :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :bare :wool :cotton :denim :boots :down :red :none :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :waves :blue :tan :slight :tall :careful :soft :poised :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :pouch :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :social :working :flex :sight :dark :long :deep))
