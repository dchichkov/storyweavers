"Mira and Ula choose how to play a route game."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) mira (village.fact "mira-kaur") chalk (village.fact "mira-kaur-chalk-box") ula (village.fact "ula-dunn") ravi (village.fact "ravi-kaur") home (village.one mira.id "home") street (village.one home.id "street") ground "mira-route-ground" table "mira-route-table" tree "mira-tree-mark" boat "mira-boat-mark" star "mira-star-mark" cards "mira-route-cards" note "mira-game-note" tree-card "mira-tree-card" boat-card "mira-boat-card" star-card "mira-star-card" first-place "mira-card-first" second-place "mira-card-second" third-place "mira-card-third")
(assert (= (get mira.fields "age") 8))
(assert (= (chalk.one "owner") mira.id))
(assert (chalk.allowed? "lend" mira.id))
(assert (not (chalk.allowed? "take" ula.id)))
(assert (in mira.id (ravi.targets "child")))
(setv entry-room street.id anchor-facts #("mira-kaur" "mira-kaur-chalk-box" "ula-dunn" "ravi-kaur" "coppermead-21-copper-way" "copper-way"))
(defn outcome [w] (cond (in "ground-end" w.story) "Mira and Ula followed the chalk route on the ground; the three marks remain in that play space." (in "table-end" w.story) "Mira and Ula arranged the three picture cards on a table and followed the route there; no chalk marks were made." True "Mira and Ula have not chosen how to play the route."))
(defn route [w] (if (in "agreed" w.story) "The route they agreed is tree, then boat, then star. Both plans use that same order." "Mira and Ula have not yet agreed on the route order."))
(setv story-type
 (connected-story "A Route Both Can Play" street.id
  "Mira wants to play a route game with Ula on Copper Way. Her route goes from a tree to a boat and then a star. Mira can draw the places with her own chalk and walk the route, or make picture cards for Ula to arrange at a small table. Ula says she wants to stay by the table for this round. Ravi asks them to make a game both can actually play."
  "Agree on the route, choose a way to play, and carry out the three stops."
  {"ground-end" #("ground-route" "The players followed a chalk route.") "table-end" #("table-route" "The players arranged and followed picture cards.")}
  #((Beat "heard" "ask-game" mira.id
      "Mira opens her own chalk box. ‘I want to go from the tree to the boat to the star,’ she says. Ula likes the route but wants to stay beside the table today. Ravi asks Mira to find a way Ula can take a real turn, not merely watch. Mira offers a ground path or a card version."
      "Mira offered a route that can be played in two ways." :pattern "ask ?thing about the game")
    (Beat "heard-ula" "ask-turn" ula.id
      "Ula says she can point and arrange cards at the table. She could also call the stops while Mira walks a short chalk route within view. ‘Please ask which job I want,’ she says. Mira agrees that Ula should choose a role in either version, not be assigned one without asking."
      "Ula offered two ways to take part while staying by the table." :after #("heard") :pattern "ask ?thing about her turn")
    (Beat "agreed" "agree-route" ravi.id
      "Ravi repeats the proposed order: tree, boat, star. Mira points in that order on a scrap, and Ula repeats it. They agree the order before making any marks. Ravi checks that the public path can stay clear; a drawing game does not require them to block Copper Way."
      "The group agreed on tree, boat, then star." :after #("heard-ula") :reveal #(#(ground street.id) #(table street.id)) :pattern "agree the route with ?thing")
    (Beat "detail-order" "detail-order" mira.id
      "Mira says tree, boat, star. Ula repeats the words and asks whether the boat can be first. Mira says the players can discuss a different order later, but this round will use the one they agreed. Ravi asks them to make the three places visible before they play."
      "Mira and Ula discussed order." :after #("agreed") :pattern "ask ?thing about the order")
    (Beat "detail-role" "detail-role" ula.id
      "Ula says she can call the stops while Mira walks a short ground path within view, or arrange and follow the picture cards herself at the table. She wants to choose her role, not simply be given a task. Mira says both sound like real turns."
      "Mira and Ula discussed role." :after #("agreed") :pattern "ask ?thing how she wants to play")
    (Beat "detail-ground" "detail-ground" mira.id
      "Mira can draw three separate marks with her chalk in the small play space. Ula can call their order from the table while Mira follows. The path is a game, not a public route to those places. Ravi will keep the public way clear."
      "Mira and Ula discussed ground." :after #("agreed") :pattern "ask ?thing about the ground path")
    (Beat "detail-cards" "detail-cards" ula.id
      "Ula can arrange separate tree, boat, and star cards on the table. She will place them in the agreed order and then follow the row with a finger. Mira can follow too. This makes a smaller route than the ground version but does not require Ula to leave her place."
      "Mira and Ula discussed cards." :after #("agreed") :pattern "ask ?thing about the picture cards")
    (Beat "detail-chalk" "detail-chalk" mira.id
      "Mira owns the chalk box and can lend it, but she can make the ground marks herself. Ula does not need to take it to call the route. If they choose cards, the chalk stays unused. Mira will keep the box after either game."
      "Mira and Ula discussed chalk." :after #("agreed") :pattern "ask ?thing about her chalk")
    (Beat "detail-path" "detail-path" ravi.id
      "Ravi points to a small play space beside Copper Way and checks that people can pass. A ground route must stay inside that space. The table must also leave the way clear. Mira agrees that a game is not a reason to block the public path."
      "Mira and Ula discussed path." :after #("agreed") :pattern "ask ?thing about the public path")
    (Beat "detail-call" "detail-call" ula.id
      "Ula says calling is a real part of the ground game: she can choose when to say each stop and check that the walker follows. Mira asks her to call all three in the agreed order. Ula offers to practice the words before the group chooses a way to play."
      "Mira and Ula discussed call." :after #("agreed") :pattern "ask ?thing about calling")
    (Beat "detail-arrange" "detail-arrange" ula.id
      "Ula wants to handle the picture cards herself if they choose the table route. She can ask Mira to check the order before placing the last card. Ravi says the separate places on the table will show what she has already put down and what remains."
      "Mira and Ula discussed arrange." :after #("agreed") :pattern "ask ?thing about arranging")
    (Beat "detail-choice" "detail-choice" mira.id
      "Mira says the ground route lets her walk and gives Ula the calling role she offered. The table route lets Ula arrange and follow the cards while both stay at the table. Ravi asks Ula if she accepts either role. She says yes, and Mira chooses for this round."
      "Mira and Ula discussed choice." :after #("agreed") :pattern "ask ?thing what each way gives")
    (Beat "detail-roles" "detail-roles" ravi.id
      "Ravi asks Mira to ask Ula before assigning her a role. Ula has offered to call or arrange, but she should agree to the actual choice. Mira repeats the plan to her at the start of the selected route. Ula can say if she needs a pause."
      "Mira and Ula discussed roles." :after #("agreed") :pattern "ask ?thing about asking first")
    (Beat "detail-later" "detail-later" ula.id
      "Ula says they can ask about a different order or method another time. The current round is tree, boat, star. Mira likes the idea of trying it backward later, but agrees not to change the route halfway through without asking both players."
      "Mira and Ula discussed later." :after #("agreed") :pattern "ask ?thing about another round")
    (Beat "detail-note" "detail-note" ravi.id
      "Ravi offers a separate note to record whether the group made chalk marks or arranged cards. If Ula practices calling first, the note can say that too; it should not claim the final route is already finished. Ula can keep the note after the round."
      "Mira and Ula discussed note." :after #("agreed") :pattern "ask ?thing about the game note")
    (Beat "practice-call" "practice-call" ula.id
      "Ula practices calling ‘tree, boat, star’ while Mira points to a blank scrap in three places. Ravi places a small role cue with Ula to record that she has tried the calling role. This is a practice, not the finished ground route or the arranged picture-card row."
      "Ula practiced calling the agreed order." :after #("agreed") :reveal #(#(note ula.id)) :pattern "practice calling the order with ?thing")
    (Beat "ground-choice" "choose-ground" mira.id
      "Mira chooses a short ground route. She asks Ula whether she wants to call the stops from the table. Ula says yes. Mira keeps and uses her own chalk; Ravi marks a clear play space away from the public path. Ula will call the order while Mira walks it."
      "Mira chose a ground route and Ula agreed to call the stops." :after #("agreed") :group "method" :pattern "choose the ground route with ?thing")
    (Beat "ground-marks" "draw-ground" mira.id
      "Mira uses her chalk to draw a tree and a boat inside the agreed play space. Ula points out that the star still needs to come after the boat. Ravi keeps the nearby path clear while Mira leaves room for the last mark."
      "Mira drew the tree and boat; the star still needs a place." :after #("ground-choice") :reveal #(#(tree ground) #(boat ground)) :pattern "draw the ground route with ?thing")
    (Beat "ground-star" "draw-star" mira.id
      "Mira adds the star after the boat. Ula calls tree, boat, star and points to each separate mark. Ravi checks that the three marks remain inside the play space and the public path is clear. The ground route is ready for the calling round."
      "Mira added the final star after the boat." :after #("ground-marks") :reveal #(#(star ground)) :pattern "add the ground star with ?thing")
    (Beat "ground-end" "finish-ground" ula.id
      "Ula calls ‘tree, boat, star’ from beside the table. Mira walks to each chalk mark in that order and stops after the star. Ula calls a second round for Ravi, who follows too. Mira keeps her chalk box and Ula records that they played the ground route. Ula took the calling role she chose; she did not have to leave the table."
      "Ula called the chalk route and the others followed." :after #("ground-star") :reveal #(#(note ula.id)) :pattern "finish the ground game with ?thing")
    (Beat "table-choice" "choose-table" mira.id
      "Mira chooses picture cards at the table. Ula asks to arrange them herself, and Mira agrees. Ravi sets down three separate cards showing tree, boat, and star. The chalk box stays with Mira and no marks are made on the ground; the route is smaller but both can handle it at the table."
      "Mira chose a table route for Ula to arrange." :after #("agreed") :group "method" :reveal #(#(cards table) #(tree-card cards) #(boat-card cards) #(star-card cards) #(first-place table) #(second-place table) #(third-place table)) :pattern "choose the table route with ?thing")
    (Beat "table-order" "order-cards" ula.id
      "Ula puts the tree card first and the boat card next. She leaves the star in the holder while she asks Mira to check. Mira reads “tree, boat, star” and confirms the star belongs after the boat. Ula has one more card to place."
      "Ula placed the tree and boat; the star remains in the holder." :after #("table-choice") :reveal #(#(tree-card first-place) #(boat-card second-place)) :pattern "order the picture cards with ?thing")
    (Beat "table-star" "place-star" ula.id
      "Ula takes the star card from the holder and places it third, after the boat. Mira reads the separate cards in order: tree, boat, star. Ravi sees that all three places are filled, and Ula gets ready to follow the row with a finger."
      "Ula placed the star card third." :after #("table-order") :reveal #(#(star-card third-place)) :pattern "place the star card with ?thing")
    (Beat "table-end" "finish-table" ula.id
      "Ula traces from tree to boat to star with a finger. Mira follows the same order and asks to try backward afterward; Ula says the agreed round came first and they can discuss another later. Both have played at the table. Ula records the table route, Mira keeps her chalk unused, and Ravi keeps the separate card set."
      "Ula arranged and followed the route at the table." :after #("table-star") :reveal #(#(tree-card cards) #(boat-card cards) #(star-card cards) #(cards ravi.id) #(note ula.id)) :pattern "finish the table game with ?thing"))
  :rooms [street.id] :cast {mira.id street.id ula.id street.id ravi.id street.id}
  :props {chalk.id mira.id ground None table None tree None boat None star None cards None note None tree-card None boat-card None star-card None first-place None second-place None third-place None}
  :local {tree-card (Entity "item" "the tree picture card" #("tree card") "A card showing the tree.") boat-card (Entity "item" "the boat picture card" #("boat card") "A card showing the boat.") star-card (Entity "item" "the star picture card" #("star card") "A card showing the star.") first-place (Entity "feature" "the first card place" #("first place") "The first place in the route row.") second-place (Entity "feature" "the second card place" #("second place") "The second place in the route row.") third-place (Entity "feature" "the third card place" #("third place") "The third place in the route row.") ground (Entity "feature" "the chalk play space" #("ground" "play space") "A small play space away from the public path.") table (Entity "feature" "the route game table" #("table") "A small table where Ula can take a turn.") tree (Entity "feature" "the chalk tree mark" #("tree mark") "A chalk tree, the first route place.") boat (Entity "feature" "the chalk boat mark" #("boat mark") "A chalk boat, the second route place.") star (Entity "feature" "the chalk star mark" #("star mark") "A chalk star, the third route place.") cards (Entity "feature" "the route card holder" #("picture cards" "cards") "A holder for the separate tree, boat, and star cards.") note (Entity "item" "the route game note" #("game note" "note") "A note of the chosen way to play the route.")}
  :fixtures [chalk.id ground table tree boat star cards note tree-card boat-card star-card first-place second-place third-place] :open-holders {ground "on" table "on" cards "in" first-place "on" second-place "on" third-place "on"} :aliases {mira.id #("mira") ula.id #("ula") ravi.id #("ravi")}
  :answers {"how did they play the route" outcome "what order did they agree" route "where are the picture cards" (fn [w] (at-item w cards)) "where is the chalk tree" (fn [w] (at-item w tree)) "where is the game note" (fn [w] (at-item w note))} :village village))
(defclass RouteGame [story-type]
 (defn description [self item]
  (cond (and (= item note) (in "ground-end" self.story)) "The note says Ula called the ground route while Mira and Ravi followed." (and (= item note) (in "table-end" self.story)) "The note says Ula arranged and followed the picture-card route at the table." (and (= item cards) (in "table-end" self.story)) "The three cards were gathered here after the game." (and (= item cards) (in "table-star" self.story)) "The tree, boat, and star cards are in their three places on the table." (and (= item cards) (in "table-order" self.story)) "The tree and boat are in their places; the star remains in this holder." (and (= item ground) (in "ground-star" self.story)) "Three chalk marks show the route: tree, then boat, then star." (and (= item ground) (in "ground-marks" self.story)) "The tree and boat are drawn; the star still needs a place." True (.description (super) item))))
(setv story-type RouteGame)
(setv walkthroughs {"ground-end" #("ask mira about the game" "ask ula about her turn" "agree the route with ravi" "choose the ground route with mira" "draw the ground route with mira" "add the ground star with mira" "finish the ground game with ula") "table-end" #("ask mira about the game" "ask ula about her turn" "agree the route with ravi" "choose the table route with mira" "order the picture cards with ula" "place the star card with ula" "finish the table game with ula")})
(setv optional-walkthroughs {"table-end" #("ask mira about the game" "ask ula about her turn" "agree the route with ravi" "ask mira about the order" "ask ula how she wants to play" "ask mira about the ground path" "ask ula about the picture cards" "ask mira about her chalk" "ask ravi about the public path" "ask ula about calling" "ask ula about arranging" "ask mira what each way gives" "ask ravi about asking first" "ask ula about another round" "ask ravi about the game note" "practice calling the order with ula" "choose the table route with mira" "order the picture cards with ula" "place the star card with ula" "finish the table game with ula")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
