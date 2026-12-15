"Lee Bell tests a dark edge on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "lee-bell-satchel")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk"))

(assert (= (satchel.one "owner") lee.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")
             (satchel.allowed? "shift" lee.id)))
(assert (and (= (get lee.fields "pronouns") "they")
             (= (get oona.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("lee-bell-satchel" "lee-bell" "oona-bell"
                     "birchfield-21-birch-walk" "birch-walk")
      box "bell-edge-box"
      patch "bell-edge-patch"
      strip "bell-edge-strip"
      cup "bell-edge-cup"
      tray "bell-edge-tray"
      board "bell-edge-board")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn strip-place [w]
  (at-item w strip))

(defn cup-place [w]
  (at-item w cup))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Lee and Oona remember their promise: Lee will move the satchel themselves. Lee has not lent it to the visitor."
    "Lee has not yet explained the promise about moving the satchel."))

(defn cause-state [w]
  (cond
    (in "admit-cup" w.story)
      "Oona says she set the wet cup on the box. The matching ring and the wet strip support that account; nobody needed to guess that rain made the mark."
    (in "compare-ring" w.story)
      "The ring by the cup matches its base. The strip picked up water at the dark patch, but Oona has not yet said how the cup came there."
    (in "test-patch" w.story)
      "The strip picked up water from the dark patch. That alone does not say where the water came from."
    True
      "The dark edge is a surprise. No one has tested the patch yet."))

(defn plan-state [w]
  (cond
    (in "board-end" w.story)
      "Lee left the satchel on the dry board."
    (in "hand-end" w.story)
      "Lee is holding the satchel."
    (in "board-move" w.story)
      "Lee moved the satchel onto the dry board."
    (in "hand-move" w.story)
      "Lee picked up the satchel and is holding it."
    (in "choose-board" w.story)
      "Lee chose the board, but has not moved the satchel yet."
    (in "choose-hand" w.story)
      "Lee chose to hold the satchel, but has not moved it yet."
    (in "weigh-plans" w.story)
      "Lee is studying the board and their own hand. The satchel has not been moved."
    True
      "Lee has not chosen a new place for the satchel."))

(setv story-type
  (connected-story
    "Lee and the Dark Green Edge"
    street.id
    "A dark mark is spreading along the gray edge of Lee's green satchel. It rests on a little box on Birch Walk, beside a cup and a strip of paper. Oona looks up at the sky. ‘Rain?’ she asks. Lee looks at the dry pavement. ‘Let's find out before we move anything.’ A board and a small tray lie nearby; the two children brought them out with the box."
    "Help Lee and Oona test the dark edge, then let Lee decide where their satchel should rest."
    {"board-end" #("satchel-on-board" "The green satchel rests on the board Lee chose.")
     "hand-end" #("satchel-in-hand" "Lee holds the green satchel themselves.")}
    #(
      (Beat "notice-edge" "notice-edge" lee.id
        "Lee bends close to the box, their glasses catching the light. ‘The edge wasn't dark when I brought it out,’ they say. ‘I wanted to carry it on our walk, not set it in water.’ Oona holds a finger over the mark without touching it. Lee points instead to the paper strip. ‘Could we use that to find out what's on the box?’"
        "Lee noticed the changed edge and suggested a test."
        :pattern "ask ?thing about the edge")

      (Beat "test-patch" "test-patch" oona.id
        "Oona points to the dark patch beside the satchel. With her watching, you press the end of the paper strip onto it. The paper darkens and bends; a wet line spreads into the white. ‘That's water,’ Oona says. Lee nods, but keeps looking at the box. ‘Now we know what. We still don't know where it came from.’ The strip stays on the patch."
        "The visitor tested the patch; the strip picked up water."
        :after #("notice-edge")
        :reveal #(#(strip patch))
        :pattern "press the strip with ?thing")

      (Beat "compare-ring" "compare-ring" lee.id
        "Lee points to a round line at the foot of the cup. You follow it with your eyes: it is the same width as the cup's base, and it meets the dark patch. Oona looks up again. ‘But I thought it was rain.’ Lee smiles. ‘A round bit of rain, just the size of that cup?’ Oona gives the cup a long look."
        "Lee compared the cup's base with the wet ring."
        :after #("test-patch")
        :pattern "compare the ring with ?thing")

      (Beat "admit-cup" "admit-cup" oona.id
        "Oona's face grows warm. ‘I filled the cup, and some water ran down the outside. I put it there while I brought the board out. I thought the cup was dry underneath.’ She watches the dark strip. ‘I didn't mean to wet Lee's bag.’ Lee answers, ‘You didn't know. Now we can move the cup and find somewhere else for the satchel.’"
        "Oona remembered putting the wet cup on the box."
        :after #("compare-ring")
        :pattern "hear the cup story from ?thing")

      (Beat "remember-promise" "remember-promise" lee.id
        "Lee reaches toward the satchel, then stops. ‘Oona and I made a promise about our things. We ask before shifting them. I said I'd move this one myself.’ Oona nods. ‘I remember. I can move the cup, though.’ Lee turns to you. ‘You can help us test and plan. Please leave the satchel for me to move.’"
        "Lee recalled the promise and kept responsibility for shifting the satchel."
        :after #("admit-cup")
        :pattern "ask ?thing about the promise")

      (Beat "move-cup" "move-cup" oona.id
        "Oona lifts her cup carefully by its dry rim and sets it on the small tray. A little water shines on the box where the base stood. She keeps the cup upright this time. ‘I can see the ring now,’ she says. Lee leaves the satchel where it is and looks from the wet box to the board on the pavement."
        "Oona moved the cup from the box to the tray."
        :after #("remember-promise")
        :reveal #(#(cup tray))
        :pattern "clear the cup with ?thing")

      (Beat "feel-board" "feel-board" lee.id
        "Lee asks you to feel the board before they use it. You touch its upper side and then its edge; both feel dry. Oona peers underneath while Lee holds one end steady. The board is clear of the wet patch on the box. ‘That could hold the satchel,’ Lee says, ‘or I could keep it in my hand while we wait.’"
        "The visitor and Lee checked the board before using it."
        :after #("move-cup")
        :pattern "feel the board with ?thing")

      (Beat "weigh-plans" "weigh-plans" lee.id
        "Lee holds out one hand, then points to the board. ‘If I hold it, I can keep its wet edge away from my coat. If I use the board, my hands are free and we can see the edge.’ Oona wants to see it. ‘I want to watch it dry!’ Lee laughs. ‘You may have to wait. Which place should I try?’"
        "Lee offered two places without moving the satchel."
        :after #("feel-board")
        :pattern "weigh the places with ?thing")

      (Beat "choose-board" "choose-board" lee.id
        "You point to the board. Lee follows your finger and nods. ‘I'd like my hands free, and Oona can watch the edge without holding my bag.’ Oona sits back on her heels to make space. The satchel is still on the box; Lee has only chosen the board. They take a moment to find a grip clear of the dark trim."
        "Lee chose the board; the satchel remained on the box."
        :after #("weigh-plans")
        :group "satchel-place-choice"
        :pattern "suggest the board to ?thing")

      (Beat "board-move" "board-move" lee.id
        "Lee grips the satchel by its firm handle, lifts it from the box, and sets it on the dry board. The gray edge faces up where both children can see it. The box is clear of the satchel, though the dark patch and strip remain. ‘There,’ Lee says. Oona leans forward, then checks herself before touching the bag."
        "Lee moved their satchel from the box to the board."
        :after #("choose-board")
        :reveal #(#(satchel.id board))
        :pattern "invite ?thing to set the satchel on the board")

      (Beat "board-strip" "board-strip" oona.id
        "Oona asks you to move the wet strip so it will not lie against anything else on the box. You lift its dry end and set it on the tray, away from the cup, with the wet line facing up. Oona studies the line. ‘It went farther than I thought.’ Lee can still see the satchel's edge on the board."
        "The visitor moved the test strip from the patch to the tray."
        :after #("board-move")
        :reveal #(#(strip tray))
        :pattern "set the strip by the cup with ?thing")

      (Beat "board-end" "board-end" lee.id
        "Lee sits beside the board, with enough space for Oona to see the gray trim. ‘I still want to take my satchel on the walk,’ they say. ‘I'll wait here a little first.’ Oona points to the dark edge without touching it. A breeze lifts her hair, and she grins. ‘I can watch without moving it. That counts, doesn't it?’"
        "Lee left the satchel on the board while they waited."
        :after #("board-strip")
        :pattern "settle by the board with ?thing")

      (Beat "choose-hand" "choose-hand" lee.id
        "You suggest that Lee hold the satchel. They try the reach with an empty hand. ‘I can keep the wet edge away from my coat, and I'll be ready when we walk.’ Oona is a little disappointed that the bag will not be on the board, but Lee turns the handle toward themselves. They have not lifted it yet."
        "Lee chose to hold the satchel; it remained on the box."
        :after #("weigh-plans")
        :group "satchel-place-choice"
        :pattern "suggest the hand to ?thing")

      (Beat "hand-move" "hand-move" lee.id
        "Lee takes the handle and lifts the satchel clear of the box. They hold it a little away from their coat, with the dark edge facing outward. The damp patch and paper strip are left behind. Oona looks up at the bag. ‘I can still see it!’ Lee turns their wrist a little so she has a better view."
        "Lee picked up and held their own satchel."
        :after #("choose-hand")
        :reveal #(#(satchel.id lee.id))
        :pattern "invite ?thing to hold the satchel")

      (Beat "hand-strip" "hand-strip" oona.id
        "Oona asks you to move the strip off the wet patch. You lift it by the dry end and lay it across a clear part of the box, wet line up. She can see how far the water traveled along the paper. Lee holds the satchel clear of the box. ‘That little line told us something useful,’ Oona says."
        "The visitor moved the test strip to a clear part of the box."
        :after #("hand-move")
        :reveal #(#(strip box))
        :pattern "spread the strip on the box with ?thing")

      (Beat "hand-end" "hand-end" lee.id
        "Lee tests a step with the satchel in their hand. The wet edge stays clear of their coat, and they stop beside Oona. ‘I don't have to pick it up again when we're ready,’ they say. Oona points at the paper on the box. ‘And I'll remember which side of a cup can be wet.’ Lee gives her a quick smile."
        "Lee kept their satchel in hand while they waited."
        :after #("hand-strip")
        :pattern "settle with the satchel beside ?thing")

      (Beat "edge-detail" "edge-detail" lee.id
        "Lee describes the satchel's small green body and gray trim. ‘The cloth edge is where I saw the dark mark. The rest looked much the same to me.’ They do not claim to know what is inside from looking at the outside. Oona says the green is a good color for a walk; Lee says that was part of why they brought it."
        "Lee described what they noticed on the satchel."
        :after #("notice-edge")
        :pattern "ask ?thing about the gray trim")

      (Beat "sky-detail" "sky-detail" oona.id
        "Oona says she looked up because she thought a drop had fallen from the sky. ‘I couldn't see one, but I thought there might have been one before I looked.’ Lee tells her that looking was a good start. Oona makes a small circle in the air with her finger. ‘Next time I'll look down too,’ she says, with a smile."
        "Oona explained why she first thought of rain."
        :after #("notice-edge")
        :pattern "ask ?thing about the sky")

      (Beat "paper-detail" "paper-detail" oona.id
        "Oona remembers the strip bending when its end touched the patch. ‘The dark bit ran along it. I could see it move.’ She holds her hands a short distance apart to show how much she noticed at the time. Lee says the paper showed that the patch was wet, but did not by itself show who or what left the water."
        "Oona described what the paper showed during the test."
        :after #("test-patch")
        :pattern "ask ?thing what the paper showed")

      (Beat "ring-detail" "ring-detail" lee.id
        "Lee makes a circle with a finger above the box. ‘The line we compared was round, like the bottom of the cup. That made the cup worth asking about.’ They glance at Oona. ‘I was ready to blame a drop from above too, until we compared the shapes.’ Oona raises her hands. ‘I know which cup I'd ask!’"
        "Lee recalled how the ring suggested a question about the cup."
        :after #("compare-ring")
        :pattern "ask ?thing about the round line")

      (Beat "cup-detail" "cup-detail" oona.id
        "Oona holds up her hands to show how she carried the cup. ‘I watched the top so I wouldn't spill it. I didn't look underneath.’ She pauses, then adds, ‘The water outside must have come down when I filled it.’ Lee says they had not looked under it either. Oona points to the tray and asks if you like its shape."
        "Oona explained what she had watched when carrying the cup."
        :after #("admit-cup")
        :pattern "ask ?thing how she carried the cup")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lee.id street.id oona.id street.id}
    :props {satchel.id box
            box street.id
            patch box
            strip box
            cup box
            tray street.id
            board street.id}
    :local {
      box (Entity "feature" "the little box" #("box")
            "A small box brought outside by Lee and Oona. Its top has room for the satchel and the cup.")
      patch (Entity "feature" "the dark patch" #("patch")
              "A dark patch on the top of the box, beside a round line.")
      strip (Entity "feature" "the paper strip" #("strip" "test strip")
              "A narrow strip of paper for testing the patch.")
      cup (Entity "feature" "the cup" #("cup")
            "Oona's small cup has a round base.")
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray with room for the cup and the paper strip.")
      board (Entity "feature" "the dry board" #("board")
              "A small board brought outside with the box.")
    }
    :details {satchel.id "Lee's small green cloth satchel has gray trim and a firm handle."}
    :aliases {lee.id #("lee") oona.id #("oona") satchel.id #("satchel")}
    :fixtures [satchel.id box patch strip cup tray board]
    :open-holders {box "on" patch "on" tray "on" board "on"}
    :answers {"where is lees satchel" satchel-place
              "where is the paper strip" strip-place
              "where is the cup" cup-place
              "what is the promise" promise-state
              "what made the dark mark" cause-state
              "what has lee chosen" plan-state}
    :village v))

(setv common
  #("ask lee about the edge"
    "where is lees satchel"
    "where is the paper strip"
    "press the strip with oona"
    "where is lees satchel"
    "where is the paper strip"
    "compare the ring with lee"
    "hear the cup story from oona"
    "ask lee about the promise"
    "where is the cup"
    "clear the cup with oona"
    "where is the cup"
    "feel the board with lee"
    "weigh the places with lee"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("suggest the board to lee"
         "where is lees satchel"
         "invite lee to set the satchel on the board"
         "where is lees satchel"
         "where is the paper strip"
         "set the strip by the cup with oona"
         "where is the paper strip"
         "settle by the board with lee"))
   "hand-end"
    (+ common
       #("suggest the hand to lee"
         "where is lees satchel"
         "invite lee to hold the satchel"
         "where is lees satchel"
         "where is the paper strip"
         "spread the strip on the box with oona"
         "where is the paper strip"
         "settle with the satchel beside lee"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("ask lee about the gray trim"
         "ask oona about the sky"
         "ask oona what the paper showed"
         "ask lee about the round line"
         "ask oona how she carried the cup"
         "suggest the board to lee"
         "invite lee to set the satchel on the board"
         "set the strip by the cup with oona"
         "settle by the board with lee"))
   "hand-end"
    (+ common
       #("suggest the hand to lee"
         "invite lee to hold the satchel"
         "ask lee about the gray trim"
         "ask oona about the sky"
         "ask oona what the paper showed"
         "ask lee about the round line"
         "ask oona how she carried the cup"
         "spread the strip on the box with oona"
         "settle with the satchel beside lee"))})
