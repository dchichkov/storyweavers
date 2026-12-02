(require storylisps.village.dsl [defentity])
(defentity :person :pio-kish
  (named "Pio Kish")
  (within :hazelcross)
  (value :age 47)
  (value :group :working)
  (value :pronouns :he)
  (value :role :inspector)
  (link :home :hazelcross-25-long-paddock)
  (link :child :aki-kish :hana-kish)
  (link :housemate :aki-kish :hana-kish)
  (link :neighbor :huw-lang :deniz-lowe)
  (link :visits :paddock-lodge)
  (link :pets :hazelcross-tofu)
  (link :owns :pio-kish-pocket-ruler :pio-kish-notebook :pio-kish-key-ring :pio-kish-pocket-tin)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :social :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :navy :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :navy :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :bare :wool :cotton :denim :boots :down :brown :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :near :high :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :social :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :work :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :social :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :social :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :bob :blue :beige :slight :medium :careful :warm :poised :quick
    :knit :tan :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :social :working :flex :sight :dark :long :deep))
