(require storylisps.village.dsl [defentity])
(defentity :person :anna-yu
  (named "Anna Yu")
  (within :dovecote)
  (value :age 28)
  (value :group :working)
  (value :pronouns :she)
  (value :role :weaver)
  (link :home :dovecote-25-pear-tree-row)
  (link :child :cora-yu)
  (link :housemate :cora-yu)
  (link :neighbor :em-daw :billy-dean)
  (link :visits :dovecote-pantry)
  (link :pets :dovecote-sweeper :dovecote-wink)
  (link :owns :anna-yu-thread-shuttle :anna-yu-cloth-bag :anna-yu-satchel :anna-yu-pencil)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :light :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :left :firm :mid :weave :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :tote :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :left :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :tote :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :weave :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :tote :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :spring :night
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :tan :cotton :denim :boots :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :weave :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :red :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :red :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :left :firm :mid :weave :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :red :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :weave :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :red :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :weave :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :red :none :linen :denim :shoes :down :none :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :short :deep)
  (at :summer :night
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :red :none :linen :denim :shoes :down :none :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :weave :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :tote :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :left :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :tote :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :weave :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :tote :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :bare :wool :cotton :denim :boots :down :red :none :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :weave :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :weave :kin :work :inside :calm :near :high :ask
    :left :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :weave :kin :work :inside :calm :meal :steady :ask
    :left :firm :mid :weave :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :weave :kin :work :inside :calm :work :steady :ask
    :left :firm :mid :weave :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :left :firm :mid :weave :working :flex :sight :dim :long :deep)
  (at :winter :night
    :auburn :braid :brown :beige :broad :short :careful :warm :open :quick
    :knit :navy :cotton :denim :boots :down :wool :wool :tote :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :left :firm :mid :weave :working :flex :sight :dark :long :deep))
