"An unexpected cluck gives one scoop two jobs."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "eastgate-clack-feed-scoop")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      clack (v.fact "eastgate-clack")
      home (v.fact "eastgate-23-market-walk")
      road (v.fact "market-walk")
      avenue (v.fact "east-avenue")
      tray "cluck-local-tray"
      paper "cluck-local-paper"
      grain "cluck-local-spilled-grain"
      tin "cluck-local-tin"
      table "cluck-local-table"
      bag "cluck-local-feed-bag"
      meal "cluck-local-bag-grain"
      bowl "cluck-local-bowl")

(assert (and (= (scoop.one "owner") enzo.id)
             (= (scoop.one "used-with") clack.id)
             (scoop.allowed? "lend" enzo.id)
             (scoop.allowed? "shift" enzo.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "shape") "oval")
             (= (get scoop.fields "slot") "shelf")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get clack.fields "pronouns") "it")))
(assert (and (= (road.attribute "access") "open")
             (in avenue.id (road.targets "joins"))
             (= (home.one "street") road.id)
             (in enzo.id (ciro.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("eastgate-clack-feed-scoop" "enzo-lane" "ciro-lane"
                     "eastgate-clack" "eastgate-23-market-walk"
                     "market-walk" "east-avenue"))

(defn scoop-place [w] (at-item w scoop.id))
(defn grain-place [w] (at-item w grain))
(defn meal-place [w] (at-item w meal))
(defn paper-place [w] (at-item w paper))

(defn ciro-promise [w]
  (cond
    (in "save-first" w.story)
    "You promised Ciro that the spilled grain would be gathered. He gathered it in the tin before Enzo used it."
    (in "save-after-feed" w.story)
    "You promised Ciro that the spilled grain would be gathered. He gathered it in the tin after Clack's meal."
    (in "promise-ciro" w.story)
    "You promised Ciro that the spilled grain would be gathered. It hasn't been gathered yet."
    True
    "Ciro hasn't asked you to promise to help with the spilled grain yet."))

(defn enzo-promise [w]
  (cond
    (in "feed-from-tin" w.story)
    "You promised Enzo the scoop for Clack's meal. He used it to serve the grain from the tin."
    (in "feed-from-bag" w.story)
    "You promised Enzo the scoop for Clack's meal. He used it to serve grain from the bag."
    (in "promise-enzo" w.story)
    "You promised Enzo the scoop for Clack's meal. He hasn't served it yet."
    True
    "Enzo hasn't asked you to promise to help with Clack's meal yet."))

(defn joke-state [w]
  (if (in "try-paper" w.story)
    "Ciro made the cluck. You and he tried to lift the paper, but it folded and the grain fell onto the tray."
    "Ciro has made a cluck from behind the paper. The grain is still on the paper."))

(setv story-type
 (connected-story
  "Ciro's Cluck and the One Scoop"
  road.id
  "A loud cluck comes from behind a sheet of paper on Market Walk. Enzo jumps, and the light tin scoop taps his boot. Then Ciro lowers the paper and grins. The real Clack gives a small, questioning cluck beside him. Some grain lies on the paper over a clean tray. Enzo has brought his scoop out from home; he and Ciro both have a use for it."
  "Keep both promises, using the one scoop at the times Ciro and Enzo need it."
  {"feed-end" #("meal-first" "Clack has grain from the bag, and Ciro's saved grain is in the tin.")
   "save-end" #("saved-grain-first" "Clack has the saved grain, and the scoop rests on the tray.")}

  #((Beat "try-paper" "try-paper" ciro.id
     "Ciro asks you to hold one end of the paper while he lifts the other. You both raise it, hoping to slide the grain straight into the tin. The middle folds instead. Grain falls with a patter onto the clean tray, and Ciro catches the empty edge against his coat. ‘That worked less well than the cluck,’ he says. Enzo stops his laugh long enough to steady the tray."
     "The paper folded; the grain fell onto the tray."
     :reveal #(#(grain tray))
     :pattern "try the paper with ?thing")

    (Beat "see-tray" "see-tray" enzo.id
     "You crouch beside Enzo. He tips the tray just enough for the grain to gather at one edge, then sets it flat again. Its surface is clean and dry; the grain has stayed on it, not fallen onto the road. ‘A round edge will reach that corner better than our fingers,’ he says, with a quick glance at the scoop in his hand. Ciro holds the paper still."
     "Enzo found the spilled grain on the clean tray."
     :after #("try-paper")
     :pattern "check the tray with ?thing")

    (Beat "promise-ciro" "promise-ciro" ciro.id
     "Ciro sets the paper down and points to the small tin on the table. ‘I want that grain saved, not brushed away because I made a bad joke. Will you help me get a turn with the scoop?’ You promise to help him gather it into the tin. He lets out a breath. ‘It doesn't have to be this very second,’ he adds."
     "You promised to help Ciro gather the spilled grain."
     :after #("see-tray")
     :pattern "promise to help ?thing save the grain")

    (Beat "promise-enzo" "promise-enzo" enzo.id
     "Clack steps toward the feed bag and taps it with its beak. Enzo smiles. ‘I need my scoop to give Clack a meal, too. Will you help me make sure I get it for that?’ You promise him a turn as well. He opens the bag enough to show the grain inside. ‘We can use that, or the grain Ciro saves.’"
     "You promised to help Enzo use his scoop for Clack's meal."
     :after #("promise-ciro")
     :pattern "promise to help ?thing feed clack")

    (Beat "weigh-order" "weigh-order" ciro.id
     "Ciro holds the tin beside the tray. ‘If I go first, Dad can use what I save for Clack. If he goes first, he can feed Clack from the bag while I wait.’ Enzo nods. He still holds the scoop, and neither the grain nor the scoop has changed hands. Ciro looks at you. ‘You promised both of us. Which turn comes first?’"
     "Ciro offered two orders for the same scoop."
     :after #("promise-enzo")
     :pattern "compare the turns with ?thing")

    (Beat "choose-feed" "choose-feed" enzo.id
     "You ask Enzo to feed Clack first. Ciro sets the tin back on the table and waits beside the tray. ‘All right,’ he says, ‘but don't forget my turn.’ Enzo lifts the scoop a little in answer. Clack watches the open bag. The choice alone moves no grain: the bowl is empty, and the spilled grain remains on the tray."
     "You chose Enzo's feeding turn first."
     :after #("weigh-order") :group "turn-order"
     :pattern "give the first turn to ?thing")

    (Beat "feed-from-bag" "feed-from-bag" enzo.id
     "You hold the bag open while Enzo dips his scoop into it. Grain rattles against the tin and pours into Clack's bowl. Clack steps up and begins to peck, its gray front moving up and down over the rim. Enzo keeps the scoop in his hand. ‘There,’ he says. ‘Now Ciro needs this more than I do.’ The grain on the tray has not been touched."
     "Enzo served grain from the bag to Clack."
     :after #("choose-feed") :reveal #(#(meal bowl))
     :pattern "help ?thing serve from the bag")

    (Beat "lend-after-feed" "lend-after-feed" enzo.id
     "You remind Enzo of Ciro's waiting turn. ‘I remember,’ he says, and offers the scoop handle first. Ciro takes it carefully, keeping the round edge above the tray. Enzo closes the feed bag and moves it aside with his boot. Clack continues pecking at the bowl. Ciro gives you a quick smile; his job is still in front of him."
     "Enzo lent the scoop to Ciro after feeding Clack."
     :after #("feed-from-bag") :reveal #(#(scoop.id ciro.id))
     :pattern "remind ?thing of ciros turn")

    (Beat "save-after-feed" "save-after-feed" ciro.id
     "You hold the tin close to the tray while Ciro works the scoop under the grain. A few careful passes clear the corner. He tips the grain into the tin, then lays the scoop on the small table beside it. ‘I thought the paper would be quicker,’ he says, looking at the fold. ‘It was quicker at making a noise, anyway.’"
     "Ciro saved the spilled grain in the tin and set the scoop on the table."
     :after #("lend-after-feed")
     :reveal #(#(grain tin) #(scoop.id table))
     :pattern "hold the tin for ?thing")

    (Beat "feed-end" "feed-end" ciro.id
     "Ciro looks into the tin, then at Clack's bowl. ‘Mine can wait here for another meal,’ he says. Enzo touches the scoop handle on the table but leaves it where Ciro set it. Clack gives a low cluck between pecks. Ciro tries the sound again, very softly this time. Enzo looks up, catches the smile, and does not jump."
     "Ciro kept the saved grain in the tin after Clack's meal."
     :after #("save-after-feed")
     :pattern "finish the waiting turn with ?thing")

    (Beat "choose-save" "choose-save" ciro.id
     "You ask Ciro to gather the spilled grain first. Enzo holds out the scoop where Ciro can see it, but waits for the next move. ‘Then Dad can use the grain I save,’ Ciro says. Clack noses the edge of the empty bowl. The grain is still on the tray, the scoop is still with Enzo, and the tin is empty."
     "You chose Ciro's gathering turn first."
     :after #("weigh-order") :group "turn-order"
     :pattern "give the gathering turn to ?thing")

    (Beat "lend-before-feed" "lend-before-feed" enzo.id
     "You ask Enzo to lend Ciro the scoop. He passes it handle first, and Ciro closes his hand around the firm grip. ‘Bring it back when you've filled the tin,’ Enzo says. Ciro nods and turns toward the tray. Clack takes a slow step after him, but Enzo calls it back beside the bowl with a light rattle of the feed bag."
     "Enzo lent the scoop to Ciro for the gathering turn."
     :after #("choose-save") :reveal #(#(scoop.id ciro.id))
     :pattern "request the scoop from ?thing")

    (Beat "save-first" "save-first" ciro.id
     "You hold the tin at the edge of the tray. Ciro slides the oval scoop beneath the grain and tips it into the tin. One last pass clears the corner he missed. He keeps the scoop in his hand and peers into the tin. ‘Enough for Clack's meal,’ he says. Enzo brings the empty bowl closer, ready for his turn."
     "Ciro gathered the spilled grain into the tin."
     :after #("lend-before-feed") :reveal #(#(grain tin))
     :pattern "steady the tin for ?thing")

    (Beat "return-for-feed" "return-for-feed" ciro.id
     "You remind Ciro that Enzo is waiting for the scoop. ‘I know,’ he says, with a small smile, and passes it back to his father. Enzo takes the handle and rests the scoop above the tin. The saved grain remains inside; giving back the scoop has not filled the bowl. Clack watches Enzo's hand, then gives another small cluck."
     "Ciro returned the scoop to Enzo for Clack's meal."
     :after #("save-first") :reveal #(#(scoop.id enzo.id))
     :pattern "remind ?thing of enzos turn")

    (Beat "feed-from-tin" "feed-from-tin" enzo.id
     "You hold the tin steady while Enzo scoops out the saved grain. He tips it into Clack's bowl, where it makes a bright little rattle. Clack steps forward and pecks. Enzo lays the empty scoop on the tray; its round edge fits neatly into the corner Ciro cleared. The grain in the feed bag stays where it was."
     "Enzo served the saved grain and set the scoop on the tray."
     :after #("return-for-feed")
     :reveal #(#(grain bowl) #(scoop.id tray))
     :pattern "help ?thing serve from the tin")

    (Beat "save-end" "save-end" enzo.id
     "Enzo watches Clack eat, then points to the clear corner of the tray. ‘That scoop does fit,’ he says. Ciro raises the empty tin as if it were a hat, thinks better of it, and sets it down again. Enzo catches his eye. ‘I saw that idea coming.’ This time Ciro laughs before he can make a sound like a hen."
     "Clack ate the saved grain while the scoop rested on the tray."
     :after #("feed-from-tin")
     :pattern "finish the shared meal with ?thing")

    (Beat "fold-paper" "fold-paper" ciro.id
     "You and Ciro pick up the now empty sheet by opposite edges. This time you fold it down the middle on purpose, then Ciro puts it on the small table. ‘A fold is useful when you ask for one,’ he says. He presses the crease flat with his palm. The tray stays where it is, and you leave the grain alone."
     "Ciro folded the empty paper and placed it on the table."
     :after #("try-paper") :reveal #(#(paper table))
     :pattern "fold the paper with ?thing")

    (Beat "joke-detail" "joke-detail" ciro.id
     "‘I was trying to make Dad look for Clack,’ Ciro says quietly. ‘I didn't mean to make him jump quite so high.’ He shows you how he hid his mouth behind the paper, then stops before making the sound. Enzo raises an eyebrow at him. Ciro's quick smile comes back. ‘I'll give you a warning before I do that again,’ he tells him."
     "Ciro explained the cluck and offered Enzo a warning next time."
     :after #("try-paper")
     :pattern "ask ?thing about the cluck")

    (Beat "scoop-detail" "scoop-detail" enzo.id
     "Enzo describes the scoop with a little curve of his hand. ‘It's light, and that round edge is good for getting into a corner. I keep it on the shelf at home for Clack's feed.’ He looks at Ciro. ‘You can ask to borrow it. I'd rather know who has it than find an empty place on the shelf and wonder.’"
     "Enzo described his scoop and invited Ciro to ask before borrowing it."
     :after #("see-tray")
     :pattern "ask ?thing about his scoop")

    (Beat "clack-detail" "clack-detail" enzo.id
     "Enzo makes a small rattling sound with the feed bag. Clack turns its head toward him, then takes a slow step. ‘It knows that sound,’ he says. He doesn't shake the bag again. Ciro says his own cluck was much louder. ‘Much louder,’ Enzo agrees, and gives him a look that makes Ciro press his lips together so he does not laugh."
     "Enzo showed how Clack reacted to the feed bag's rattle."
     :after #("try-paper")
     :pattern "ask ?thing about clacks rattle")

    (Beat "mistake-detail" "mistake-detail" ciro.id
     "Ciro traces the fold in the air with one finger. ‘I thought the paper would stay flat between our hands. When it bent, the grain went down instead of across.’ He glances at the tray. ‘Good thing we had that underneath.’ He offers you one end of an imaginary sheet and lifts his own slowly; even his careful pretend paper bends."
     "Ciro explained why lifting the paper failed."
     :after #("try-paper")
     :pattern "ask ?thing why the paper bent"))

  :rooms [road.id avenue.id home.id]
  :closed [home.id]
  :cast {enzo.id road.id ciro.id road.id clack.id road.id}
  :props {scoop.id enzo.id
          tray road.id
          paper tray
          grain paper
          table road.id
          tin table
          bag road.id
          meal bag
          bowl road.id}
  :local {tray (Entity "feature" "the clean tray" #("tray")
                 "A clean, dry tray with a shallow edge.")
          paper (Entity "feature" "the paper" #("sheet")
                  "A light sheet of paper with a fold across its middle.")
          grain (Entity "feature" "the spilled grain" #("spilled grain")
                  "Small grains that Ciro wants to save.")
          table (Entity "feature" "the small table" #("table")
                  "A small table beside the tray.")
          tin (Entity "feature" "the small tin" #("tin")
                "A small open tin for the saved grain.")
          bag (Entity "feature" "the feed bag" #("bag")
                "A bag containing grain for Clack.")
          meal (Entity "feature" "the bag grain" #("bag grain")
                 "Grain from the feed bag.")
          bowl (Entity "feature" "Clack's bowl" #("bowl")
                 "A tin bowl for Clack's meal.")}
  :fixtures [scoop.id clack.id tray paper grain table tin bag meal bowl]
  :open-holders {tray "on" paper "on" table "on" tin "in" bag "in" bowl "in"}
  :aliases {enzo.id #("enzo") ciro.id #("ciro") clack.id #("clack")
            scoop.id #("scoop")}
  :answers {"where is clacks feed scoop" scoop-place
            "where is the spilled grain" grain-place
            "where is the bag grain" meal-place
            "where is the paper" paper-place
            "what did ciro ask" ciro-promise
            "what did enzo ask" enzo-promise
            "what happened to the cluck" joke-state}
  :village v))

(setv q "where is clacks feed scoop"
      common #("try the paper with ciro"
               "where is clacks feed scoop"
               "check the tray with enzo"
               "where is clacks feed scoop"
               "promise to help ciro save the grain"
               "where is clacks feed scoop"
               "promise to help enzo feed clack"
               "where is clacks feed scoop"
               "compare the turns with ciro"
               "where is clacks feed scoop")
      feed-route #("give the first turn to enzo"
                   "where is clacks feed scoop"
                   "help enzo serve from the bag"
                   "where is clacks feed scoop"
                   "remind enzo of ciros turn"
                   "where is clacks feed scoop"
                   "hold the tin for ciro"
                   "where is clacks feed scoop"
                   "finish the waiting turn with ciro"
                   "where is clacks feed scoop")
      save-route #("give the gathering turn to ciro"
                   "where is clacks feed scoop"
                   "request the scoop from enzo"
                   "where is clacks feed scoop"
                   "steady the tin for ciro"
                   "where is clacks feed scoop"
                   "remind ciro of enzos turn"
                   "where is clacks feed scoop"
                   "help enzo serve from the tin"
                   "where is clacks feed scoop"
                   "finish the shared meal with enzo"
                   "where is clacks feed scoop")
      extras #("fold the paper with ciro"
               "where is clacks feed scoop"
               "ask ciro about the cluck"
               "where is clacks feed scoop"
               "ask enzo about his scoop"
               "where is clacks feed scoop"
               "ask enzo about clacks rattle"
               "where is clacks feed scoop"
               "ask ciro why the paper bent"
               "where is clacks feed scoop"
               "where is the paper"
               "where is the spilled grain"
               "what did ciro ask"
               "what did enzo ask"))

(setv walkthroughs
  {"feed-end" (+ common feed-route)
   "save-end" (+ common save-route)}
  optional-walkthroughs
  {"feed-end" (+ common extras feed-route)
   "save-end" (+ common extras save-route)})
