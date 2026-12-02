(require storylisps.village.dsl [defentity])
(defentity :person :usha-patel
  (named "Usha Patel")
  (within :gorsewell)
  (value :age 40)
  (value :group :working)
  (value :pronouns :she)
  (value :role :baker)
  (link :home :gorsewell-23-well-steps)
  (link :child :meera-patel :kiran-patel)
  (link :housemate :dev-patel :meera-patel :kiran-patel)
  (link :neighbor :lou-hart :osman-yildiz)
  (link :visits :haw-lane-lunch-room)
  (link :pets :gorsewell-whisk :gorsewell-cloud)
  (link :owns :usha-patel-dough-card :usha-patel-key-ring :usha-patel-pencil :usha-patel-cloth-bag)
  (axes
    :hair :cut :eyes :skin :build :height :gait :voice :bearing :smile
    :hat :coat :shirt :trousers :shoes :cuffs :scarf :gloves :bag :glasses
    :pace :posture :activity :company :place :zone :mood :focus :energy :access
    :hand :grip :reach :skill :role :routine :sense :light :sleeve :pocket)
  (at :baseline :any
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :light :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rest :kin :home :inside :calm :near :steady :ask
    :right :firm :mid :scrape :working :flex :sight :soft :long :deep)
  (at :spring :dawn
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :olive :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :morning
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :olive :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :noon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :olive :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :spring :afternoon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :olive :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :spring :dusk
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :olive :cotton :cord :boots :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :spring :night
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :olive :cotton :cord :boots :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :summer :dawn
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :morning
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :noon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :short :deep)
  (at :summer :afternoon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :short :deep)
  (at :summer :dusk
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :short :deep)
  (at :summer :night
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :brown :none :linen :cord :shoes :down :none :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :short :deep)
  (at :autumn :dawn
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :morning
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :noon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :autumn :afternoon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :autumn :dusk
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :autumn :night
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :bare :wool :cotton :cord :boots :down :olive :none :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep)
  (at :winter :dawn
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :rise :kin :home :inside :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :morning
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :scrape :kin :work :inside :calm :near :high :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :noon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :scrape :kin :work :inside :calm :meal :steady :ask
    :right :firm :mid :scrape :working :flex :sight :bright :long :deep)
  (at :winter :afternoon
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :scrape :kin :work :inside :calm :work :steady :ask
    :right :firm :mid :scrape :working :flex :sight :clear :long :deep)
  (at :winter :dusk
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :up :return :kin :route :out :calm :near :low :ask
    :right :firm :mid :scrape :working :flex :sight :dim :long :deep)
  (at :winter :night
    :blond :bob :blue :beige :stocky :tall :careful :low :poised :quick
    :knit :gray :cotton :cord :boots :down :wool :wool :satchel :none
    :easy :rest :sleep :kin :home :inside :calm :near :low :closed
    :right :firm :mid :scrape :working :flex :sight :dark :long :deep))
