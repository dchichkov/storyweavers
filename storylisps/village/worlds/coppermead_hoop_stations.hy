"Mira and Nila choose how to use a shared group of hoops."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shelf (village.fact "bell-play-shed-hoop-shelf") slip (village.fact "bell-play-shed-hoop-shelf-stock-slip") shed (village.fact "bell-play-shed") street (village.one shed.id "street") ren (village.fact "ren-tan") mira (village.fact "mira-kaur") nila (village.fact "nila-kaur") reserve "hoop-reserved-place" one "hoop-first-station" two "hoop-second-station" three "hoop-third-station" h1 "hoop-one" h2 "hoop-two" h3 "hoop-three" h4 "hoop-four" h5 "hoop-five" h6 "hoop-six" h7 "hoop-seven" h8 "hoop-eight" h9 "hoop-nine" countcard "hoop-early-count" cue "hoop-turn-cue")
(assert (= (get shelf.fields "access") "staff"))
(assert (= (shelf.one "building") shed.id))
(assert (in ren.id (shed.targets "stewards")))
(assert (= (slip.one "kept-at") shelf.id))
(assert (= (get slip.fields "count") 9))
(assert (slip.allowed? "shift" ren.id))
(assert (in nila.id (mira.targets "sibling")))
(setv entry-room street.id anchor-facts #("bell-play-shed-hoop-shelf" "bell-play-shed-hoop-shelf-stock-slip" "bell-play-shed" "copper-way" "ren-tan" "mira-kaur" "nila-kaur"))
(defn outcome [w] (cond (in "stations-end" w.story) "Three stations use six hoops, so Mira and Nila can play at separate places. One unreserved hoop remains on the shelf and two are reserved." (in "relay-end" w.story) "One shared station uses three hoops, so the players take turns. Four unreserved hoops remain on the shelf and two are reserved." True "The group has not yet chosen the hoop layout."))
(defn counts [w] (cond (in "stations-set" w.story) "Of nine hoops, six are at the three stations, one is free on the shelf, and two remain reserved." (in "first-station" w.story) "Two hoops are at the first station, four are with Ren, one is free at the shelf, and two are reserved." (in "stations-choice" w.story) "Six hoops are with Ren, one is free at the shelf, and two are reserved." (in "relay-set" w.story) "Of nine hoops, three are at the shared station, four are free on the shelf, and two remain reserved." (in "relay-choice" w.story) "Three hoops are with Ren, four are free at the shelf, and two are reserved." (in "reserved" w.story) "Two of the nine hoops are reserved for another group, leaving seven for this game." True "The stock slip begins with nine hoops."))
(setv story-type
 (connected-story "Nine Hoops, Two Games" street.id
  "Ren manages the staff Bell Play Shed. Its Hoop Shelf stock slip begins with nine hoops, two of which are reserved for another group. Mira and Nila want to play. Ren can admit them to prepare either three small stations using six of the seven available hoops, or one shared station using three. The first lets them play at separate places; the second leaves more hoops free but needs turn taking."
  "Count and reserve the hoops, build one layout, and actually play it."
  {"stations-end" #("three-stations" "Three stations used six available hoops.") "relay-end" #("one-shared-station" "One shared station used three available hoops.")}
  #((Beat "invited" "ask-hoops" ren.id
      "Ren says, ‘The Hoop Shelf is in a staff shed. You may come in with me for this game preparation. The stock slip starts at nine; two hoops are already promised to another group and must stay reserved.’ Mira and Nila agree to count and set those two apart before choosing a game."
      "Ren admitted the group to prepare a game and protect two reserved hoops." :reveal #(#(ren.id shelf.id) #(mira.id shelf.id) #(nila.id shelf.id)) :pattern "ask ?thing about the hoops")
    (Beat "reserved" "reserve-two" ren.id
      "At the Hoop Shelf, Ren and the children count nine hoops. Ren places two in a marked reserved place on the shelf for the other group. Nila counts seven still available for this game. Ren changes the slip to show nine in all, with two reserved; none has disappeared."
      "Two hoops were reserved and seven remained available." :after #("invited") :reveal #(#(h8 reserve) #(h9 reserve)) :pattern "reserve the two hoops with ?thing")
    (Beat "heard-choice" "ask-game" mira.id
      "Mira suggests three stations with two hoops at each, using six of the seven available. Nila suggests one shared station with three hoops, leaving four free. The first gives them separate places; the second means taking turns. Ren says both plans keep the other group's two reserved hoops untouched."
      "The children offered three stations or one shared station." :after #("reserved") :pattern "ask ?thing about the two games")
    (Beat "detail-nine" "detail-nine" ren.id
      "Ren reads the stock slip: nine hoops in all. He set two in the separate reserved place for another group, leaving seven available. A reserved hoop still counts toward the nine; it is simply not available for this game. Mira checks both groups before choosing."
      "The group discussed nine." :after #("heard-choice") :pattern "ask ?thing about the nine hoops")
    (Beat "detail-reserve" "detail-reserve" nila.id
      "Nila points to the two hoops in the marked reserved place. They remain for the other group in either plan. She asks Ren not to count them as free just because they stay on the shelf. Ren agrees to keep their status visible on the stock slip."
      "The group discussed reserve." :after #("heard-choice") :pattern "ask ?thing about the reserved pair")
    (Beat "detail-three" "detail-three" mira.id
      "Mira wants three places with two hoops at each. That uses six of the seven available and leaves one free. She and Nila can play in different places without waiting for the same station. Ren asks them to set each pair and check the public path before playing."
      "The group discussed three." :after #("heard-choice") :pattern "ask ?thing about three stations")
    (Beat "detail-one" "detail-one" nila.id
      "Nila wants one station with three hoops. That uses three and leaves four of the seven available on the shelf. Mira can take a turn, then Nila can use the same route. Both will have to wait while the other is using the station."
      "The group discussed one." :after #("heard-choice") :pattern "ask ?thing about one shared station")
    (Beat "detail-count" "detail-count" nila.id
      "Nila counts the seven available hoops separately from the two reserved ones. Ren offers a small card for the early count. When hoops later go into a game, that card will describe the count before the layout, while the stock slip will show the plan for the game."
      "The group discussed count." :after #("heard-choice") :pattern "ask ?thing how she counts seven")
    (Beat "detail-turn" "detail-turn" mira.id
      "Mira says she can wait beside the shared station until Nila finishes. Nila asks her to say when her turn is done, so there is no need to guess. They can practice passing a separate cue before choosing; that practice does not use any hoops."
      "The group discussed turn." :after #("heard-choice") :pattern "ask ?thing about taking turns")
    (Beat "detail-space" "detail-space" ren.id
      "Ren points outside toward a public play area on Copper Way. He will carry the chosen hoops out and bring the group there; the Hoop Shelf itself is inside the staff shed. He can check the path before they choose. The two reserved hoops will remain at the shelf."
      "The group discussed space." :after #("heard-choice") :pattern "ask ?thing about the play area")
    (Beat "detail-slip" "detail-slip" ren.id
      "The slip belongs at the Hoop Shelf and began at nine. Ren may shift it and writes how many hoops are assigned to the chosen game, how many are free, and how many are reserved. He does this when he takes the chosen hoops; the players do not carry the slip outside."
      "The group discussed slip." :after #("heard-choice") :pattern "ask ?thing about the stock slip")
    (Beat "detail-choice" "detail-choice" nila.id
      "Nila says three stations let the players use separate places but assign six hoops to this game. One station uses only three but asks them to take turns. Mira says both plans keep the reserved pair safe. Ren waits for the children to choose an actual layout."
      "The group discussed choice." :after #("heard-choice") :pattern "ask ?thing what each game costs")
    (Beat "detail-later" "detail-later" mira.id
      "Mira asks whether a different layout can be tried another day. Ren says they can ask when the hoops are available and return the current game’s equipment first. Today they will build and play one layout. A plan for another game does not move any hoops now."
      "The group discussed later." :after #("heard-choice") :pattern "ask ?thing about another game")
    (Beat "count-seven" "count-seven" nila.id
      "Nila counts the seven available hoops separately from the two in the reserved place. Ren writes ‘seven available, two reserved before the game’ on a small card and leaves it at the shelf. They have counted all nine without moving any of the seven into play yet."
      "Nila counted seven available and two reserved before the layout." :after #("heard-choice") :reveal #(#(countcard shelf.id)) :pattern "count the available hoops with ?thing")
    (Beat "practice-turn" "practice-turn" mira.id
      "Mira takes a separate turn cue, then gives it to Nila after saying ‘your turn.’ Nila gives it back and says ‘your turn’ in return. Ren says this is a practice for the shared-station plan, not a hoop game already played. The nine hoops stay where they are."
      "Mira and Nila practiced passing a turn cue." :after #("heard-choice") :reveal #(#(cue mira.id)) :pattern "practice taking turns with ?thing")
    (Beat "check-path" "check-path" ren.id
      "Ren steps outside, checks that the public play area has room for the station places without blocking Copper Way, and returns to the shelf. He points out where the group can set hoops if they choose a game. This check moves no hoop and does not decide the layout."
      "Ren checked the public play space and returned to the shelf." :after #("heard-choice") :pattern "check the play space with ?thing")
    (Beat "stations-choice" "choose-stations" mira.id
      "Mira chooses the three-station game, and Nila agrees. Ren records six for this game, takes those six, and brings the group out to the public play area. The seventh available hoop stays on the shelf; the two reserved hoops stay in their marked place. The work of arranging the stations is still ahead."
      "Mira chose three stations using six available hoops." :after #("heard-choice") :group "game" :reveal #(#(h1 ren.id) #(h2 ren.id) #(h3 ren.id) #(h4 ren.id) #(h5 ren.id) #(h6 ren.id) #(ren.id street.id) #(mira.id street.id) #(nila.id street.id)) :pattern "choose three stations with ?thing")
    (Beat "first-station" "set-first" mira.id
      "Mira sets two hoops at the first station on the clear public play area. Nila checks that both came from the seven available, not the reserved place. Four more available hoops are still to be placed for this plan. Ren keeps the other four hoops with him; the reserved pair stays at the shelf."
      "Mira placed the first two hoops at the first station." :after #("stations-choice") :reveal #(#(h1 one) #(h2 one)) :pattern "set the first station with ?thing")
    (Beat "stations-set" "set-others" nila.id
      "Nila sets two hoops at the second station and two at the third. Mira checks the three pairs. Six are now in use; one unreserved hoop and the two reserved for the other group remain at the shelf. The stock slip already names the six for this game and the three left at the shelf."
      "Three stations now contain two hoops each." :after #("first-station") :reveal #(#(h3 two) #(h4 two) #(h5 three) #(h6 three)) :pattern "set the other stations with ?thing")
    (Beat "stations-end" "play-stations" mira.id
      "Mira plays at the first station while Nila plays at the second, then they change places. Ren checks that the third is clear and the public path stays open. They did not need to wait for the same station, but six hoops are in use and only one unreserved hoop stays on the shelf."
      "Mira and Nila played at separate stations." :after #("stations-set") :pattern "play the three stations with ?thing")
    (Beat "relay-choice" "choose-relay" nila.id
      "Nila chooses one shared station, and Mira agrees to take turns. Ren records three for this game, takes them, and brings the group to the public play area. Four other unreserved hoops stay on the shelf, as do the two reserved for the other group. The shared station must still be made before anyone plays."
      "Nila chose a shared station using three available hoops." :after #("heard-choice") :group "game" :reveal #(#(h1 ren.id) #(h2 ren.id) #(h3 ren.id) #(ren.id street.id) #(mira.id street.id) #(nila.id street.id)) :pattern "choose the shared station with ?thing")
    (Beat "relay-set" "set-relay" nila.id
      "Nila places three hoops at the single station in the clear public play area. Mira counts four available hoops still on the shelf and checks that the reserved two remain apart. The stock slip already names three for this game, four free, and two reserved."
      "The shared station contains three hoops." :after #("relay-choice") :reveal #(#(h1 one) #(h2 one) #(h3 one)) :pattern "set the shared station with ?thing")
    (Beat "relay-test" "play-relay" mira.id
      "Mira takes a turn through the shared station while Nila waits at the side. When Mira finishes, she says so and Nila takes the same route. Nila likes that more hoops remain for others; Mira notices they cannot both use the single place at once. Ren keeps the public path clear."
      "Mira and Nila took turns at the shared station." :after #("relay-set") :pattern "play the shared station with ?thing")
    (Beat "relay-end" "finish-relay" nila.id
      "Nila and Mira finish their turns with the three-hoop station still in use. Four unreserved hoops remain on the shelf, and the other group's two stay reserved. The players waited for one another but left more equipment free. Ren keeps the stock slip at the staff shelf."
      "The shared game left four unreserved hoops at the shelf." :after #("relay-test") :pattern "finish the shared station with ?thing"))
  :rooms [street.id shed.id shelf.id] :cast {ren.id street.id mira.id street.id nila.id street.id}
  :props {slip.id shelf.id reserve shelf.id one street.id two street.id three street.id h1 shelf.id h2 shelf.id h3 shelf.id h4 shelf.id h5 shelf.id h6 shelf.id h7 shelf.id h8 shelf.id h9 shelf.id countcard None cue None}
  :local {countcard (Entity "item" "the early hoop count card" #("count card") "A card recording seven available and two reserved before the game layout.") cue (Entity "item" "the practice turn cue" #("turn cue" "cue") "A small cue for practicing whose turn comes next.") reserve (Entity "feature" "the reserved hoop place" #("reserved place") "A marked place at the shelf for two hoops promised to another group.") one (Entity "feature" "the first hoop station" #("first station") "A clear public play place for the first station.") two (Entity "feature" "the second hoop station" #("second station") "A clear public play place for the second station.") three (Entity "feature" "the third hoop station" #("third station") "A clear public play place for the third station.") h1 (Entity "item" "the first hoop" #("first hoop") "One hoop from the available group.") h2 (Entity "item" "the second hoop" #("second hoop") "One hoop from the available group.") h3 (Entity "item" "the third hoop" #("third hoop") "One hoop from the available group.") h4 (Entity "item" "the fourth hoop" #("fourth hoop") "One hoop from the available group.") h5 (Entity "item" "the fifth hoop" #("fifth hoop") "One hoop from the available group.") h6 (Entity "item" "the sixth hoop" #("sixth hoop") "One hoop from the available group.") h7 (Entity "item" "the seventh hoop" #("seventh hoop") "One hoop from the available group.") h8 (Entity "item" "the first reserved hoop" #("first reserved hoop") "A hoop reserved for the other group.") h9 (Entity "item" "the second reserved hoop" #("second reserved hoop") "A hoop reserved for the other group.")}
  :fixtures [slip.id reserve one two three h1 h2 h3 h4 h5 h6 h7 h8 h9 countcard cue] :open-holders {reserve "on" one "on" two "on" three "on"} :aliases {ren.id #("ren") mira.id #("mira") nila.id #("nila")}
  :answers {"which hoop game did they play" outcome "how are the nine hoops counted" counts "where is the first hoop" (fn [w] (at-item w h1)) "where is the seventh hoop" (fn [w] (at-item w h7)) "where is the first reserved hoop" (fn [w] (at-item w h8))} :village village))
(defclass HoopStations [story-type]
 (defn before-travel [self room]
  (when (and (in room [shed.id shelf.id]) (not (in "invited" self.story)))
   (raise (RuleError "The play shed is a staff place. Ask Ren for an invitation first.")))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item slip.id)
   (cond (in "stations-set" self.story) "The slip shows nine hoops: six in use, one free at the shelf, and two reserved." (in "relay-set" self.story) "The slip shows nine hoops: three in use, four free at the shelf, and two reserved." (in "stations-choice" self.story) "The slip shows nine hoops: six for the game, one free at the shelf, and two reserved." (in "relay-choice" self.story) "The slip shows nine hoops: three for the game, four free at the shelf, and two reserved." (in "reserved" self.story) "The slip shows nine hoops: seven available and two reserved." True "The stock slip starts with nine hoops.")
   (.description (super) item))))
(setv story-type HoopStations)
(setv walkthroughs {"stations-end" #("ask ren about the hoops" "go to bell play shed" "go to hoop shelf" "reserve the two hoops with ren" "ask mira about the two games" "choose three stations with mira" "go to bell play shed" "go to copper way" "set the first station with mira" "set the other stations with nila" "play the three stations with mira") "relay-end" #("ask ren about the hoops" "go to bell play shed" "go to hoop shelf" "reserve the two hoops with ren" "ask mira about the two games" "choose the shared station with nila" "go to bell play shed" "go to copper way" "set the shared station with nila" "play the shared station with mira" "finish the shared station with nila")})
(setv optional-walkthroughs {"relay-end" #("ask ren about the hoops" "go to bell play shed" "go to hoop shelf" "reserve the two hoops with ren" "ask mira about the two games" "ask ren about the nine hoops" "ask nila about the reserved pair" "ask mira about three stations" "ask nila about one shared station" "ask nila how she counts seven" "ask mira about taking turns" "ask ren about the play area" "ask ren about the stock slip" "ask nila what each game costs" "ask mira about another game" "count the available hoops with nila" "practice taking turns with mira" "check the play space with ren" "choose the shared station with nila" "go to bell play shed" "go to copper way" "set the shared station with nila" "play the shared station with mira" "finish the shared station with nila")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
