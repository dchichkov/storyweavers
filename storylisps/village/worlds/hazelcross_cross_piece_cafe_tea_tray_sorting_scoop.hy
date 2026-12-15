"An extra fold on Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "cross-piece-cafe-tea-tray-sorting-scoop")
      cafe (v.fact "cross-piece-cafe")
      tea (v.fact "cross-piece-cafe-tea-tray")
      road (v.fact "cross-piece")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      table "fold-incident-table"
      box "fold-incident-box"
      patch "fold-incident-patch"
      tray "fold-incident-tray"
      card "fold-incident-card"
      blue "fold-incident-blue-pieces"
      gold "fold-incident-gold-pieces"
      shelf "fold-incident-shelf")

(assert (= (scoop.one "owner") cafe.id))
(assert (= (scoop.one "kept-at") tea.id))
(assert (and (scoop.allowed? "lend" deniz.id)
             (scoop.allowed? "shift" deniz.id)))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("cross-piece-cafe-tea-tray-sorting-scoop"
                     "cross-piece-cafe"
                     "cross-piece-cafe-tea-tray"
                     "cross-piece"
                     "deniz-lowe"
                     "oded-lowe"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn blue-place [w]
  (at-item w blue True))

(defn card-state [w]
  (cond
    (in "fold-card" w.story)
      (+ "You folded the card into a little scoop. The fold crosses Oded's picture; "
         "the card is on the tray.")
    True
      "Oded's picture card is flat on the table. It has not been folded for this job."))

(defn loan-state [w]
  (cond
    (in "shelve-scoop" w.story)
      "Deniz has put the cafe scoop back on the high shelf."
    (in "return-scoop" w.story)
      "Oded returned the scoop to Deniz. They have it for the cafe."
    (in "set-scoop" w.story)
      "Deniz agreed to extra time. Oded has set the scoop on the street table for them."
    (in "extend-loan" w.story)
      "Deniz agreed that Oded could use the scoop a little longer, then set it on the table."
    (in "choose-extension" w.story)
      "You chose to ask for more time. Deniz has not agreed yet."
    (in "choose-return" w.story)
      "You chose to return the scoop. Oded has not handed it back yet."
    True
      "Deniz lent Oded the scoop, but needs it back for the cafe's tea."))

(defn box-state [w]
  (cond
    (in "spill-pieces" w.story)
      "Oded tipped the box, expecting the blue pieces to stay in. They fell onto the paving."
    True
      "The blue and gold pieces are together in the box. Oded has not tried his tip yet."))

(setv story-type
  (connected-story
    "An Extra Fold on Cross Piece"
    road.id
    "A blue paper square darts out of Oded's box and catches on his sleeve. He has a box of blue and gold pieces to sort for a picture, and the cafe's green wooden scoop is in his hand. Deniz lent it to him, but they have come for it: there is tea to sort inside. A small table stands on the paving beside them."
    "Help Oded deal with the pieces and the scoop that Deniz needs back."
    {"shelve-scoop" #("scoop-on-shelf"
                     "The scoop is back at the cafe. Outside, Oded has his sorted pieces and a card with a new fold across its picture.")
     "leave-scoop" #("scoop-on-table"
                    "The blue pieces are sorted, the picture card is flat, and the scoop waits on the table beside Deniz.")}
    #(
      (Beat "hear-oded" "hear-oded" oded.id
        "Oded catches the square against his sleeve and slips it back into the box. ‘I want blue on one side and gold on the other,’ he says. ‘Then I can finish my picture.’ He has been using the round wooden scoop that Deniz lent him. A flat card with his picture rests on the table, beside an empty tray."
        "Oded explained his picture and the sorting job."
        :pattern "listen to ?thing about the pieces")

      (Beat "spill-pieces" "spill-pieces" oded.id
        "‘The blue ones are bigger. They won't fall out,’ Oded says. He tips the box to show you, and the blue pieces slide straight over its edge. They scatter across a dry patch of paving. The gold pieces stay in the box. Oded looks at the ground, then gives a short laugh. ‘That was the wrong way round.’"
        "Oded tipped the box; the blue pieces fell onto the paving."
        :after #("hear-oded")
        :reveal #(#(blue patch))
        :pattern "try the box with ?thing")

      (Beat "hear-deniz" "hear-deniz" deniz.id
        "Deniz bends to look at the pieces, their brown hair falling forward. ‘I lent him the cafe scoop for a little while,’ they say. ‘Now I need it for the tea at the cafe.’ Oded holds the scoop close to the box. He wants to finish the picture, but the blue pieces are still spread on the paving."
        "Deniz said the loan is due back for the cafe's tea."
        :after #("spill-pieces")
        :pattern "hear the loan from ?thing")

      (Beat "study-pieces" "study-pieces" oded.id
        "You crouch beside Oded. The blue pieces are light and flat, with corners that catch against the paving. He points to the empty tray on the table. ‘They go there, not back with the gold ones.’ The scoop would lift several at once. He looks at the card, too, but doesn't touch it."
        "Oded showed you where the blue pieces should go."
        :after #("hear-deniz")
        :pattern "study the blue pieces with ?thing")

      (Beat "weigh-choices" "weigh-choices" deniz.id
        "Deniz looks from the cafe door to Oded's tray. ‘You could give the scoop back now and find another way,’ they say. ‘Or you could ask me for a little more time. I haven't said yes to that yet.’ Oded's fingers close around the handle. ‘I don't want my picture to be late,’ he says. Deniz waits for you to decide what to ask."
        "Deniz offered a return or a request for more time."
        :after #("study-pieces")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-return" "choose-return" deniz.id
        "You choose to return the scoop now. Deniz nods toward the cafe. ‘Thank you. I can get the tea started.’ Oded looks at the blue pieces, then at his picture card. ‘We'll need something else to lift them,’ he says. He still has the scoop in his hand; neither the pieces nor the card has moved."
        "You chose to return the scoop, but it has not changed hands."
        :after #("weigh-choices")
        :group "scoop-choice"
        :pattern "choose to return the scoop with ?thing")

      (Beat "return-scoop" "return-scoop" oded.id
        "Oded offers the handle to Deniz. They take the cafe's scoop and hold it by its firm grip. ‘I can wait here a moment,’ they tell him. Oded wipes his empty hand on his trouser leg and looks down at the blue pieces. The tray is waiting on the table; the flat picture card lies beside it."
        "Oded returned the scoop to Deniz."
        :after #("choose-return")
        :reveal #(#(scoop.id deniz.id))
        :pattern "hand the scoop back with ?thing")

      (Beat "fold-card" "fold-card" oded.id
        "You lift the card and fold one side up to make a small paper scoop. It holds its shape, but the fold runs straight across Oded's picture. He leans close. ‘Oh. That was the front.’ He hadn't noticed where your fingers were going. You set the folded card on the tray. The picture is still there, but it won't lie flat."
        "You folded Oded's picture card into a paper scoop, creasing the picture."
        :after #("return-scoop")
        :reveal #(#(card tray))
        :pattern "fold the card with ?thing")

      (Beat "sweep-blue" "sweep-blue" oded.id
        "Oded steadies the tray while you use the folded card to lift the blue pieces from the paving. A few corners catch, so you bring them up in small groups. At last the blue pieces are on the tray, separate from the gold ones in the box. Oded touches the crease in his picture. ‘I can make another front,’ he says, quietly."
        "You used the folded card to move the blue pieces onto the tray."
        :after #("fold-card")
        :reveal #(#(blue tray))
        :pattern "sweep the blue pieces with ?thing")

      (Beat "send-deniz" "send-deniz" deniz.id
        "Deniz glances at the folded card, then at Oded. ‘I'm sorry the picture got bent.’ He raises and lowers his shoulders, though he keeps a finger on the crease. Deniz carries the wooden scoop through the cafe door. ‘Come and see where it goes,’ they tell you. Oded stays outside with his pieces and starts planning a new front."
        "Deniz carried the returned scoop into the cafe."
        :after #("sweep-blue")
        :reveal #(#(deniz.id cafe.id))
        :pattern "walk the scoop inside with ?thing")

      (Beat "shelve-scoop" "shelve-scoop" deniz.id
        "Inside the cafe, the clock sounds above the quiet room. Deniz wipes the scoop and reaches up to set it on the high shelf by the Tea Tray. Its green wood shows against the shelf. ‘Now for the tea,’ they say. Through the wide window you can see Oded at the table, bending over his folded card."
        "Deniz wiped the scoop and returned it to the high shelf."
        :after #("send-deniz")
        :reveal #(#(scoop.id shelf))
        :pattern "shelve the scoop with ?thing")

      (Beat "choose-extension" "choose-extension" deniz.id
        "You choose to ask Deniz for more time with the scoop. Oded looks pleased, but Deniz lifts a hand. ‘Let me think how long you need,’ they say. The scoop is still with Oded; choosing to ask has not changed the loan. The blue pieces remain on the paving, and the picture card is flat on the table."
        "You chose to request more time; Deniz has not agreed yet."
        :after #("weigh-choices")
        :group "scoop-choice"
        :pattern "choose to request more time from ?thing")

      (Beat "extend-loan" "extend-loan" deniz.id
        "‘One more short turn,’ Deniz says. ‘Lift the blue pieces, then set the scoop on the table for me. I can start the tea a little later.’ Oded nods hard enough to move his glasses. Deniz agrees to the delay, not to an open loan. They stay by the table while Oded gets ready to use the scoop."
        "Deniz agreed to a little more time and a return to the table."
        :after #("choose-extension")
        :pattern "request the extra turn from ?thing")

      (Beat "scoop-blue" "scoop-blue" oded.id
        "You hold the tray low while Oded slides the round edge of the scoop under the blue pieces. They lift cleanly from the paving. He tips them onto the tray, then checks the patch for a corner left behind. ‘All blue here,’ he says. The gold pieces remain in the box, and his picture card is still flat."
        "Oded used the scoop to move the blue pieces onto the tray."
        :after #("extend-loan")
        :reveal #(#(blue tray))
        :pattern "lift the blue pieces with ?thing")

      (Beat "set-scoop" "set-scoop" oded.id
        "Oded turns the empty scoop over and sets it on the table beside Deniz, its green handle pointing toward them. ‘That's my extra turn,’ he says. He reaches for the tray instead. Deniz gives the scoop a quick look and smiles. The picture card has not been folded, and the blue pieces are clear of the paving."
        "Oded set the cafe scoop on the table for Deniz."
        :after #("scoop-blue")
        :reveal #(#(scoop.id table))
        :pattern "set the scoop by ?thing")

      (Beat "leave-scoop" "leave-scoop" deniz.id
        "Deniz rests a hand beside the scoop. ‘I'll take it in when I go,’ they say. ‘The tea has had to wait, but I can still sort it.’ Oded holds his tray next to the flat card and starts arranging blue shapes around the picture. A little breeze lifts one corner, and he pins it with his thumb."
        "Deniz accepted the scoop on the table; Oded began arranging his picture."
        :after #("set-scoop")
        :pattern "finish the extra turn with ?thing")

      (Beat "picture-story" "picture-story" oded.id
        "Oded tells you about the picture on his card. ‘Those are the windows, and that's the door. The blue pieces go around it like sky.’ He points with a careful finger rather than picking the card up. ‘I made the door too big at first. I liked it, so I kept it.’ He grins at his own drawing."
        "Oded described the picture he wants to finish."
        :after #("hear-oded")
        :pattern "ask ?thing about the picture")

      (Beat "wood-story" "wood-story" deniz.id
        "Deniz describes the cafe scoop with a small curve of their hand. ‘The edge is round, and the wood is light. It fits in a hand without much trouble.’ They lent it for the sorting, not for cutting or drawing. ‘I like things that do one job well,’ they say, then smile. ‘Though today we may need another idea.’"
        "Deniz described the light wooden scoop."
        :after #("hear-deniz")
        :pattern "ask ?thing about the wood")

      (Beat "color-story" "color-story" oded.id
        "Oded remembers watching the blue pieces go over the edge of the box. ‘I thought bigger meant they would stay in. They were flat enough to slide.’ He taps one finger against another to show the way they went. The gold pieces didn't follow them. ‘Next time I'll look at the edge before I tip anything,’ he says."
        "Oded explained what surprised him when the box tipped."
        :after #("study-pieces")
        :pattern "ask ?thing about the falling pieces")

      (Beat "shelf-story" "shelf-story" deniz.id
        "‘The scoop's place is the high shelf by the Tea Tray,’ Deniz says. ‘I can reach it when I put it away.’ They describe the cafe's wide window and the quiet sound of its clock. The shelf belongs to the cafe, not to the picture job. Deniz wants the scoop there again when it has been used and wiped."
        "Deniz described the scoop's place at the cafe."
        :after #("hear-deniz")
        :pattern "ask ?thing about the shelf")

      (Beat "box-story" "box-story" oded.id
        "Oded runs a finger along the edge of the box. ‘I made it for keeping the pieces together, not for making them separate,’ he says. He likes the way the gold looks against the brown inside. ‘The tray is better for seeing the blue ones. I can move them around without putting my hand into the box every time.’"
        "Oded explained why he wants the blue pieces on the tray."
        :after #("study-pieces")
        :pattern "ask ?thing about the box")
    )
    :rooms [road.id cafe.id]
    :cast {deniz.id road.id oded.id road.id}
    :props {scoop.id oded.id
            table road.id
            box table
            patch road.id
            tray table
            card table
            blue box
            gold box
            shelf cafe.id}
    :local {
      table (Entity "feature" "the small table" #("table")
                    "A small table stands beside the public path.")
      box (Entity "feature" "the piece box" #("box")
                  "A brown box for Oded's paper pieces.")
      patch (Entity "feature" "the paving patch" #("patch")
                    "A dry patch of paving beside the table.")
      tray (Entity "feature" "the picture tray" #("tray")
                   "A shallow tray for arranging the blue pieces.")
      card (Entity "feature" "the picture card" #("card")
                   "Oded's card has a picture of a door and windows.")
      blue (Entity "feature" "the blue pieces" #("blue pieces")
                   "Light blue paper pieces for the space around Oded's picture.")
      gold (Entity "feature" "the gold pieces" #("gold pieces")
                   "Gold paper pieces for another part of Oded's picture.")
      shelf (Entity "feature" "the high shelf" #("shelf")
                    "The cafe's high shelf stands by the Tea Tray.")
    }
    :fixtures [scoop.id table box patch tray card blue gold shelf]
    :open-holders {table "on" box "in" patch "on" tray "on" shelf "on"}
    :aliases {deniz.id #("deniz")
              oded.id #("oded")
              scoop.id #("scoop")}
    :answers {"where is the scoop" scoop-place
              "where are the blue pieces" blue-place
              "what happened to the card" card-state
              "what did deniz agree" loan-state
              "what happened to the box" box-state}
    :village v))

(setv common
  #("listen to oded about the pieces"
    "where is the scoop"
    "where are the blue pieces"
    "what happened to the card"
    "what did deniz agree"
    "what happened to the box"
    "try the box with oded"
    "where are the blue pieces"
    "what happened to the box"
    "hear the loan from deniz"
    "study the blue pieces with oded"
    "weigh the two ways with deniz"))

(setv return-steps
  #("choose to return the scoop with deniz"
    "what did deniz agree"
    "where is the scoop"
    "hand the scoop back with oded"
    "where is the scoop"
    "what did deniz agree"
    "fold the card with oded"
    "what happened to the card"
    "sweep the blue pieces with oded"
    "where are the blue pieces"
    "walk the scoop inside with deniz"
    "go to cross piece cafe"
    "shelve the scoop with deniz"
    "where is the scoop"
    "what happened to the card"))

(setv extension-steps
  #("choose to request more time from deniz"
    "what did deniz agree"
    "where is the scoop"
    "request the extra turn from deniz"
    "what did deniz agree"
    "lift the blue pieces with oded"
    "where are the blue pieces"
    "set the scoop by oded"
    "where is the scoop"
    "what happened to the card"
    "finish the extra turn with deniz"
    "what did deniz agree"))

(setv walkthroughs
  {"shelve-scoop" (+ common return-steps)
   "leave-scoop" (+ common extension-steps)})

(setv optional-walkthroughs
  {"shelve-scoop"
    (+ common
       #("ask oded about the picture"
         "ask deniz about the wood"
         "ask oded about the falling pieces"
         "ask deniz about the shelf"
         "ask oded about the box")
       return-steps)
   "leave-scoop"
    (+ common
       #("ask oded about the box"
         "ask deniz about the shelf"
         "ask oded about the falling pieces"
         "ask deniz about the wood"
         "ask oded about the picture")
       extension-steps)})
