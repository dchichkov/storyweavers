(require storylisps.village.dsl [defentity])
(defentity :person :femi-blake
  (named "Femi Blake")
  (within :hazelcross)
  (value :age 33)
  (value :group :working)
  (value :pronouns :he)
  (value :role :carpenter)
  (link :home :hazelcross-29-hazel-crescent)
  (link :neighbor :deniz-lowe :rosa-dale)
  (link :visits :hazel-stage-store)
  (link :pets :hazelcross-chickpea)
  (link :owns :femi-blake-square :femi-blake-satchel :femi-blake-rain-hat :femi-blake-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :light :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :mark :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :tote :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :left :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :tote :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :tote :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :spring :night
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :blue :cotton :twill :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :left :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :mark :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :mark :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :short :deep)
  (at :summer :night
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :brown :none :linen :twill :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :mark :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :left :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :bare :wool :cotton :twill :boots :down :brown :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :mark :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :mark :kin :work :inside :calm :near :high :ask
    :left :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :mark :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :mark :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :mark :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :mark :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :mark :working :flex :sight :dim :long :deep)
  (at :winter :night
    :brown :crop :green :brown :slight :tall :steady :warm :shy :quick
    :knit :red :cotton :twill :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :mark :working :flex :sight :dark :long :deep))
