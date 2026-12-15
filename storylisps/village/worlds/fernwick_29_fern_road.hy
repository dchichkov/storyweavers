"An arrow, a wet line, and two ways to leave it."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "fernwick-29-fern-road")
      road (v.fact "fern-road")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      yard (v.fact "fernwick-school-annex-stone-yard"))

(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")))
(assert (and (= (ava.one "home") home.id)
             (in beth.id (ava.targets "neighbor"))))
(assert (and (= (get yard.fields "access") "public")
             (= (yard.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("fernwick-29-fern-road" "fern-road" "ava-watt"
                     "beth-knox" "fernwick-school-annex-stone-yard")
      board "fern-wet-board"
      line "fern-wet-line"
      card "fern-wet-card"
      bottle "fern-wet-bottle"
      strip "fern-wet-strip"
      tray "fern-wet-tray"
      lid "fern-wet-lid"
      rack "fern-wet-rack"
      clip "fern-wet-clip")

(defn card-place [w]
  (if (= (.get w.positions lid) tray)
    (+ (at-item w card) " The lid covers it.")
    (at-item w card)))

(defn bottle-place [w] (at-item w bottle))

(defn strip-place [w] (at-item w strip))

(defn wet-cause [w]
  (cond
    (in "tip-bottle" w.story)
    "The strip picked up water from the dark line. A drop also came from the bottle neck, and the ring under the bottle met the line. The bottle is a likely source; no one has proved where every drop came from."
    (in "compare-strip" w.story)
    "The strip picked up water from the dark line, but not from the dry part of the board. That does not yet show where the water came from."
    (in "press-strip" w.story)
    "The end of the strip that touched the dark line is wet. The other end has not yet been tried against the dry part of the board."
    True
    "There is a dark line under the card. Beth has a guess, but the line has not yet been tested."))

(defn beth-mind [w]
  (cond
    (in "rethink" w.story)
    "Beth no longer thinks they need to wait for rain to stop. The wet board and the drop at the bottle neck gave her a better reason to change the plan."
    (in "guess-rain" w.story)
    "Beth thought rain had reached the card. She has not yet said whether the test changes her mind."
    True
    "Beth has not yet offered a cause for the wet edge."))

(defn plan-state [w]
  (cond
    (in "cover-tray" w.story)
    "The card is on the tray under its lid. Ava plans to carry the tray only as far as the yard and open it there."
    (in "tray-card" w.story)
    "The card is on the tray, and the lid is still off."
    (in "choose-tray" w.story)
    "Ava and Beth have chosen the tray. The choice itself did not move the card."
    (in "weight-rack" w.story)
    "The card is on the rack with a clip over its dry corner. Its wet edge is open to the air."
    (in "rack-card" w.story)
    "The card is on the rack. The clip is not on it yet."
    (in "choose-rack" w.story)
    "Ava and Beth have chosen the rack. The choice itself did not move the card."
    (in "plans" w.story)
    "The tray and the rack are both possible. Neither has been chosen."
    True
    "Ava and Beth have not yet settled on a way to handle the card."))

(setv story-type
  (connected-story
    "Beth's Arrow and the Bottle Ring"
    road.id
    "Ava calls from Fern Road, just outside 29 Fern Road. A dark line has reached the edge of Beth's arrow card, which lies on a small board. Ava catches the card before it slides any farther. Beth looks up at a dry sky. The card is meant for the public Stone Yard, but neither woman wants to carry a wet mark across its arrow."
    "Find what is wetting the card, then help Ava and Beth choose what happens to it."
    {"tray-end" #("covered-arrow" "The covered tray waits on the board, ready for a short trip to the yard.")
     "rack-end" #("airing-arrow" "The arrow card stays on the rack, with its wet edge in the air.")}
    #((Beat "call" "answer-call" ava.id
       "Ava has one hand near the card, not on the wet edge. ‘I was going to carry this to the yard,’ she says softly. ‘Beth made the arrow big enough to see from the road. Then I saw that line creeping toward it.’ She lets you come close to the board. Beth keeps her hands in her pockets and watches the dark edge."
       "Ava asked for help with the wet card."
       :pattern "answer ?thing call")
      (Beat "edge" "point-edge" beth.id
       "You point to the lower edge. The dark mark is narrow, but it has reached the card's back; the blue arrow on the front is still clear. Beth bends until her hair nearly touches the board. ‘I wanted that arrow to be the first thing people see,’ she says. ‘Not a great brown blur.’ Ava holds the board steady without lifting the card."
       "Beth saw that the wet mark had reached the back."
       :after #("call") :pattern "point out the edge to ?thing")
      (Beat "guess-rain" "guess-rain" beth.id
       "Beth looks from the card to the sky. ‘It must have been rain under the eaves. I should wait before we take it anywhere.’ Ava looks up too, then down at the board. ‘I didn't feel any rain,’ she says. Beth's guess would explain a wet card, but neither of them has checked the board or the bottle beside it."
       "Beth guessed that rain reached the card."
       :after #("edge") :pattern "ask ?thing about the rain")
      (Beat "prepare-strip" "prepare-strip" ava.id
       "You ask Ava for a small piece of paper to test the line. She finds a clean strip among the loose pieces on the board and lays it at the dry end, away from the card. ‘Try that,’ she says. ‘It doesn't have any writing on it.’ Beth leans closer. The strip is dry now, and both ends are easy to tell apart."
       "Ava set out a dry test strip."
       :after #("guess-rain") :reveal #(#(strip board))
       :pattern "set a test with ?thing")
      (Beat "press-strip" "press-strip" beth.id
       "You press one end of the strip onto the dark line, well away from the arrow card. When you lift your finger, the end of the strip has turned dark too. Beth catches her breath. ‘So the board is wet there.’ She had been looking up for rain; now she follows the line across the board with her eyes instead."
       "The line made one end of the test strip wet."
       :after #("prepare-strip") :reveal #(#(strip line))
       :pattern "touch the line with ?thing")
      (Beat "compare-strip" "compare-strip" beth.id
       "You lift the strip by its dry end and touch that end to the clear part of the board. It stays pale. You leave the strip there, where both ends can be seen. ‘One wet place, not the whole board,’ Beth says. She draws a finger through the air above the line, following it toward Ava's water bottle."
       "The strip stayed dry at the clear part of the board."
       :after #("press-strip") :reveal #(#(strip board))
       :pattern "compare the ends with ?thing")
      (Beat "tip-bottle" "tip-bottle" ava.id
       "Ava lifts the bottle. A round wet ring is left on the board, joined to the dark line. You ask her to tip the bottle over the ring; a drop comes from its loose neck. ‘Oh,’ she says, and tightens it. She keeps the bottle in her hand. The ring and the drop make it a likely source, although they cannot account for every drop."
       "Ava found a loose bottle neck and a wet ring."
       :after #("compare-strip") :reveal #(#(bottle ava.id))
       :pattern "tilt the bottle with ?thing")
      (Beat "rethink" "hear-rethink" beth.id
       "Beth looks up once more, then laughs at herself. ‘I was ready to wait for rain that isn't falling. The board is wet, and Ava's bottle can make a drop just there.’ She wants the card clear of the line now. Ava smiles. ‘I can keep the bottle in my hand. What shall we do with your arrow?’"
       "Beth changed her mind after seeing the test."
       :after #("tip-bottle") :pattern "hear ?thing reconsider")
      (Beat "lift-clear" "lift-clear" ava.id
       "At Ava's invitation, you lift the card by its dry sides and move it from the wet line to the clear end of the board. The arrow faces up. Its lower edge is still damp; moving it has not dried it. Beth watches the ink rather than reaching across you. ‘There,’ she says. ‘It isn't drinking any more, anyway.’"
       "You moved the card off the wet line."
       :after #("rethink") :reveal #(#(card board))
       :pattern "lift the card clear with ?thing")
      (Beat "plans" "weigh-plans" beth.id
       "Beth points to the shallow tray and its lid. Ava could cover the card for the short trip to the yard, then open it there. Or the card could stay here on the raised rack, its wet edge open to the air. Ava wants to get going; Beth wants the edge to dry. Both look to you. The card remains on the board."
       "Ava and Beth considered a covered trip or airing the card."
       :after #("lift-clear") :pattern "weigh the choices with ?thing")
      (Beat "choose-tray" "choose-tray" ava.id
       "You suggest the tray. Ava nods quickly. ‘I can carry that to the yard without putting my hand on the arrow.’ Beth accepts the short covered trip, provided the lid comes off there; a damp edge shut away for long would not help her drawing. Ava points to the tray. The card is still on the board, and the lid is still beside the tray."
       "Ava and Beth chose the tray without moving the card."
       :after #("plans") :group "arrow-choice"
       :pattern "choose the tray with ?thing")
      (Beat "tray-card" "tray-card" ava.id
       "You slide your fingers under the card's dry sides and lift it onto the tray. Ava steadies the tray with her free hand. The damp edge lies flat, clear of the wet line, and the blue arrow still faces up. ‘I can see the whole thing,’ Beth says. The lid is off; she gets one more look before it is covered."
       "You moved the card onto the tray."
       :after #("choose-tray") :reveal #(#(card tray))
       :pattern "slide the card onto the tray with ?thing")
      (Beat "cover-tray" "cover-tray" beth.id
       "Beth holds one side of the tray while you set the lid over it. The card disappears from view, though you know where you left it. Ava curls her free fingers around the tray's edge without lifting it yet. ‘Just to the yard,’ she says. Beth taps the lid. ‘Then this comes off, and the wet edge gets some air.’"
       "You covered the card on the tray."
       :after #("tray-card") :reveal #(#(lid tray))
       :pattern "cover the tray with ?thing")
      (Beat "tray-end" "finish-tray" ava.id
       "Ava shifts her bottle to one hand and tries the tray edge with the other. She decides to set the bottle aside before carrying anything; for now she keeps both feet beside the board. ‘I'll open it when I get there,’ she tells Beth. Beth smiles at the covered tray. She cannot see the arrow, but she knows it is underneath."
       "The covered card is ready for a short trip."
       :after #("cover-tray") :pattern "settle the covered trip with ?thing")
      (Beat "choose-rack" "choose-rack" beth.id
       "You suggest the rack. Beth's face clears. ‘A little air first, then. I can wait for the arrow to go out.’ Ava looks toward the yard, then agrees to wait with her. The raised rack is beside the tray on the board, but neither woman has touched the card yet. Its damp edge remains where you left it."
       "Ava and Beth chose to air the card without moving it."
       :after #("plans") :group "arrow-choice"
       :pattern "choose the rack with ?thing")
      (Beat "rack-card" "rack-card" beth.id
       "You lift the card by its dry sides and set it on the raised rack. Beth turns the rack a little so the damp edge is clear of the solid part beneath it. The arrow is still visible from the road. Ava looks at the space under the card. ‘That should give the wet side more air than the board did.’"
       "You moved the card onto the raised rack."
       :after #("choose-rack") :reveal #(#(card rack))
       :pattern "set the card on the rack with ?thing")
      (Beat "weight-rack" "weight-rack" ava.id
       "Ava offers the small clip from the board. You fit it over the card's dry corner and the rack, leaving the wet edge free. A little air lifts the opposite corner and lets it settle again. Beth watches the arrow stay in place. ‘Good,’ she says. ‘I can still see the edge, so I won't have to guess when it is dry.’"
       "You clipped the dry corner to the rack."
       :after #("rack-card") :reveal #(#(clip rack))
       :pattern "clip the dry corner with ?thing")
      (Beat "rack-end" "finish-rack" beth.id
       "Beth takes a step back and reads the arrow from the road. ‘That is the size I wanted,’ she says. Ava stands beside her, bottle in hand, and looks toward the yard. She has not taken the card there yet. The clipped card remains on the rack, its wet edge open and its arrow visible while the two of them wait."
       "The visible card remains on the rack to air."
       :after #("weight-rack") :pattern "settle the airing with ?thing")
      (Beat "arrow-talk" "discuss-arrow" beth.id
       "Beth explains why the arrow is so broad. ‘Someone coming along Fern Road can see the turn toward the yard without having to stand right over my writing.’ She traces the shape in the air with a finger, not touching the card. ‘I made the point first and the words second. Ava said the point was the part she noticed from a distance.’"
       "Beth explained the large arrow."
       :after #("edge") :pattern "discuss the arrow with ?thing")
      (Beat "yard-talk" "discuss-yard" ava.id
       "Ava says the Stone Yard is outside and open to the public. She had offered to take the card there because she was going that way. ‘Beth can make a line look right from far away,’ she says. ‘I am better at getting things from one place to another.’ She gives Beth a quick smile, and Beth makes a small bow."
       "Ava explained why the yard matters to her."
       :after #("call") :pattern "discuss the yard with ?thing")
      (Beat "ring-talk" "discuss-ring" ava.id
       "Ava remembers the bottle resting beside the card before she called out. ‘I set it there without looking at the neck. I thought I had closed it.’ She does not say she saw the whole line form. She saw the ring when she lifted the bottle, and the drop when she tipped it; that is enough for her to check the neck next time."
       "Ava separated what she remembered from what she saw in the test."
       :after #("tip-bottle") :pattern "discuss the ring with ?thing")
      (Beat "ink-talk" "discuss-ink" beth.id
       "Beth says the blue arrow was clear when you lifted the card away from the wet line. ‘I was glad to see that. I can't tell you the edge is dry just because the writing is clear, though.’ She presses her thumb against her own palm to show how little space there is between the edge and the arrow's tail."
       "Beth distinguished clear writing from a dry edge."
       :after #("lift-clear") :pattern "discuss the ink with ?thing"))
    :rooms [road.id home.id yard.id]
    :closed [home.id]
    :cast {ava.id road.id beth.id road.id}
    :props {board road.id line board card line bottle board
            strip None tray board lid board rack board clip board}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small board with room for paper and a few things.")
            line (Entity "feature" "the dark line" #("line")
                   "A narrow dark line across part of the board.")
            card (Entity "item" "the arrow card" #("card" "arrow card")
                   "A card with a broad blue arrow on its front.")
            bottle (Entity "feature" "the water bottle" #("bottle")
                     "A water bottle with a neck that can be tightened.")
            strip (Entity "feature" "the test strip" #("strip" "test strip")
                    "A small strip of plain paper with two ends.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with space for the arrow card.")
            lid (Entity "feature" "the tray lid" #("lid")
                  "A lid that fits over the shallow tray.")
            rack (Entity "feature" "the raised rack" #("rack")
                   "A small raised rack that lets air reach under a card.")
            clip (Entity "feature" "the small clip" #("clip")
                   "A small clip for holding a corner in place.")}
    :fixtures [board line card bottle strip tray lid rack clip]
    :open-holders {board "on" line "on" tray "on" rack "on"}
    :holder-covers {tray lid}
    :aliases {ava.id #("ava") beth.id #("beth")}
    :answers {"where is the card" card-place
              "where is the bottle" bottle-place
              "where is the test strip" strip-place
              "what made the edge wet" wet-cause
              "what does beth think" beth-mind
              "what is the plan" plan-state}
    :village v))

(setv common
  #("answer ava call"
    "where is the card"
    "point out the edge to beth"
    "ask beth about the rain"
    "set a test with ava"
    "where is the card"
    "touch the line with beth"
    "where is the card"
    "compare the ends with beth"
    "where is the card"
    "tilt the bottle with ava"
    "where is the card"
    "hear beth reconsider"
    "lift the card clear with ava"
    "where is the card"
    "weigh the choices with beth"))

(setv walkthroughs
  {"tray-end"
   (+ common #("where is the card"
               "choose the tray with ava"
               "where is the card"
               "slide the card onto the tray with ava"
               "where is the card"
               "cover the tray with beth"
               "where is the card"
               "settle the covered trip with ava"))
   "rack-end"
   (+ common #("where is the card"
               "choose the rack with beth"
               "where is the card"
               "set the card on the rack with beth"
               "where is the card"
               "clip the dry corner with ava"
               "where is the card"
               "settle the airing with beth"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common #("discuss the arrow with beth"
               "discuss the yard with ava"
               "discuss the ring with ava"
               "discuss the ink with beth"
               "what made the edge wet"
               "what does beth think"
               "where is the card"
               "choose the tray with ava"
               "what is the plan"
               "where is the card"
               "slide the card onto the tray with ava"
               "where is the card"
               "cover the tray with beth"
               "where is the card"
               "settle the covered trip with ava"))
   "rack-end"
   (+ common #("discuss the yard with ava"
               "discuss the arrow with beth"
               "discuss the ring with ava"
               "discuss the ink with beth"
               "where is the bottle"
               "where is the test strip"
               "where is the card"
               "choose the rack with beth"
               "what is the plan"
               "where is the card"
               "set the card on the rack with beth"
               "where is the card"
               "clip the dry corner with ava"
               "where is the card"
               "settle the airing with beth"))})
