"A paper edge catches on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      road (v.fact "well-steps")
      usha (v.fact "usha-patel")
      kiran (v.fact "kiran-patel")
      lunch (v.fact "haw-lane-lunch-room")
      home (v.fact "gorsewell-23-well-steps")
      sheet "edge-local-sheet"
      patch "edge-local-patch"
      board "edge-local-board"
      tray "edge-local-tray"
      stone "edge-local-stone"
      shield "edge-local-shield"
      dry-strip "edge-local-dry-strip"
      damp-strip "edge-local-damp-strip"
      cup "edge-local-cup")

(assert (and (= (road.attribute "walk") "paved")
             (= (road.attribute "access") "open")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (in usha.id (kiran.targets "parent")))
(assert (and (= (get lunch.fields "access") "public")
             (= (lunch.one "street") road.id)))
(assert (= (get home.fields "access") "family"))

(setv entry-room road.id
      anchor-facts #("well-steps" "usha-patel" "kiran-patel"
                     "haw-lane-lunch-room" "gorsewell-23-well-steps"))

(defn test-state [w]
  (cond
    (in "damp-test" w.story)
    "The dry strip slid on the sheltered board; the damp strip caught. That test points to damp, not wind, as a reason the paper caught."
    (in "dry-test" w.story)
    "The dry strip slid on the sheltered board. The damp strip has not been tested yet."
    (in "shield-test" w.story)
    "The board is sheltered for a test, but neither strip has been tried yet."
    True
    "Usha guessed that wind made the paper catch. No test has been made yet."))

(defn permission-state [w]
  (if (in "permission" w.story)
    "Kiran has said the visitor may lift their sheet after a place for it is chosen."
    "Kiran has not yet said the visitor may lift their sheet."))

(defn plan-state [w]
  (cond
    (in "board-place" w.story)
    "Kiran chose the sloping board, and the visitor moved the sheet there."
    (in "tray-place" w.story)
    "Kiran chose the flat tray, and the visitor moved the sheet there."
    (in "board-choice" w.story)
    "Kiran chose the sloping board. The sheet has not been moved there yet."
    (in "tray-choice" w.story)
    "Kiran chose the flat tray. The sheet has not been moved there yet."
    True
    "Kiran has not chosen the board or the tray."))

(defn things-state [w]
  (+ (at-item w sheet) " "
     (at-item w shield) " "
     (at-item w dry-strip) " "
     (at-item w damp-strip) " "
     (at-item w stone)))

(defn promise-state [w]
  (if (in "permission" w.story)
    "Usha promised Kiran she would ask before lifting their sheet. Kiran later invited the visitor to lift it once a place was chosen."
    "Usha promised Kiran she would ask before lifting their sheet. Kiran has not yet invited the visitor to lift it."))

(setv story-type
 (connected-story
  "Kiran's Caught Corner"
  road.id
  "Kiran's blue sheet slips from their fingers onto the edge of Well Steps. They try to lift a corner, but it catches and bends. A cup has just tipped beside it, leaving a small wet patch on the paving. Usha reaches out, then stops. ‘I promised I'd ask you first,’ she tells Kiran. The paper stays where it is."
  "Find out why the paper catches, then help Kiran move it to a place they choose."
  {"board-end" #("sheet-on-board" "The sheet rests on the sloping board, with a stone at its corner.")
   "tray-end" #("sheet-in-tray" "The sheet rests flat in the tray, with a stone at its corner.")}
  #(
   (Beat "hear-kiran" "hear-kiran" kiran.id
    "Kiran crouches beside the blue sheet, keeping their hands in their lap. ‘It was a drawing for Usha. I wanted her to see the long line before I folded it.’ They point to the corner that bent when they tried to lift it. ‘Please don't pull it yet. I want to know why it stuck, and I want to choose where it goes.’"
    "Kiran wants to understand the caught corner and choose a new place."
    :pattern "ask ?thing about the paper")

   (Beat "hear-usha" "hear-usha" usha.id
    "Usha looks along the low curb. ‘Perhaps the wind pushed that corner against the paving,’ she says. Her voice is low, but she sounds sure. Kiran looks up at the wide sky, then at the cup on its side. ‘Perhaps,’ they say. ‘Can we try something that isn't my drawing?’ Usha brings a small board and two strips from her bag."
    "Usha guessed wind; Kiran asked for a test on other paper."
    :after #("hear-kiran")
    :pattern "ask ?thing what made it catch")

   (Beat "shield-test" "shield-test" board
    "You stand a stiff card against the side of the small sloping board, on the side from which the air is coming. The card stays there. Usha puts her hand near it and feels little air on the sheltered face. ‘Good,’ says Kiran. ‘Now we can see what the paper does without asking the drawing to do it again.’"
    "The visitor set a card against the board to block the wind."
    :after #("hear-usha")
    :reveal #(#(shield board))
    :pattern "shelter ?thing from the wind")

   (Beat "dry-test" "dry-test" board
    "You lay a dry strip near the high end of the sheltered board. It slides down to the lower end. Usha watches it go and puts her finger beside it, not on it. ‘The board slopes,’ she says. Kiran nods. ‘And it moved even with the card there. Now let's try the other strip with a little water.’"
    "A dry strip slid down the sheltered board."
    :after #("shield-test")
    :reveal #(#(dry-strip board))
    :pattern "try the dry strip on ?thing")

   (Beat "damp-test" "damp-test" board
    "You dampen the second strip with water from the cup and lay it beside the first. It stays near the high end instead of sliding down. Kiran touches its free end; the damp part catches against the board. Usha frowns, then smiles. ‘I was too quick to blame the wind. That wet patch could make the drawing catch, too.’"
    "The damp strip caught where the dry strip slid."
    :after #("dry-test")
    :reveal #(#(damp-strip board))
    :pattern "try the damp strip on ?thing")

   (Beat "permission" "permission" kiran.id
    "Kiran studies the two strips, then looks at the sheet. ‘I don't want to tug the wet corner. Would you lift the dry side slowly, once I've chosen where it can go?’ Usha keeps her hands at her sides. Kiran points out a sloping board and a flat tray nearby. ‘Please wait for my choice before you move it.’"
    "Kiran invited the visitor to lift the sheet after a choice of place."
    :after #("damp-test")
    :pattern "ask ?thing who may lift the sheet")

   (Beat "board-choice" "board-choice" kiran.id
    "Kiran points to the board. ‘I can see the line from here if the drawing rests at an angle. The dry side can lie above the wet corner.’ Usha glances at the strips still on the board. There is room beside them. Kiran has chosen the board, but the blue sheet remains on the wet patch until you lift it."
    "Kiran chose the board; the sheet remains on the patch."
    :after #("permission")
    :group "sheet-place"
    :pattern "choose the board with ?thing")

   (Beat "board-place" "board-place" sheet
    "You lift the dry side a little at a time. The damp corner comes free without another hard tug. You carry the sheet to the board and lay it beside the two strips, with the bent corner at the low end. Kiran leans close enough to see the dark line. ‘There! I can show you where it turns,’ they tell Usha."
    "The visitor moved Kiran's sheet from the patch onto the board."
    :after #("board-choice")
    :reveal #(#(sheet board))
    :pattern "lift ?thing onto the board")

   (Beat "board-weight" "board-weight" stone
    "You set the small stone on the dry upper corner of the sheet. It holds that corner against the slope without covering the line. Kiran points from one end of the line to the other, tracing its turn in the air. Usha follows with her eyes. The damp corner rests lower down, clear of the stone and the two test strips."
    "The visitor put a weight on the dry corner of the sheet on the board."
    :after #("board-place")
    :reveal #(#(stone board))
    :pattern "weight the board corner with ?thing")

   (Beat "board-end" "board-end" kiran.id
    "‘That's the bend I wanted you to see,’ Kiran says. ‘I thought it looked like the road from up high.’ Usha tilts her head and follows the line again. ‘I see the turn now.’ Kiran grins. The stone stays on the dry corner; the sheet remains on the sloping board while they talk about where the line might go next."
    "Kiran showed Usha the drawing on the board."
    :after #("board-weight")
    :pattern "show the board drawing to ?thing")

   (Beat "tray-choice" "tray-choice" kiran.id
    "Kiran points to the flat tray. ‘I'd rather have the whole sheet level. Then I can see the bent corner as well as the line.’ Usha turns the tray so its open side faces up. Kiran has chosen it, but the blue sheet remains on the wet patch. They wait for you to lift the dry side, as they asked."
    "Kiran chose the tray; the sheet remains on the patch."
    :after #("permission")
    :group "sheet-place"
    :pattern "choose the tray with ?thing")

   (Beat "tray-place" "tray-place" sheet
    "You lift the dry side a little at a time. The damp corner comes free without another hard tug. You carry the sheet to the tray and lay it flat inside, with the bent corner in view. Kiran bends over the tray. ‘I can see the crease,’ they say. Usha looks too, without trying to smooth it out."
    "The visitor moved Kiran's sheet from the patch into the tray."
    :after #("tray-choice")
    :reveal #(#(sheet tray))
    :pattern "lift ?thing into the tray")

   (Beat "tray-weight" "tray-weight" stone
    "You set the small stone on the dry corner of the sheet inside the tray. The bent corner remains uncovered. Kiran lowers their head until their eyes are level with the tray, then points to the little raised crease. ‘It didn't tear,’ they say. Usha looks from the crease to Kiran and lets them decide whether it needs any more attention."
    "The visitor put a weight on the dry corner of the sheet in the tray."
    :after #("tray-place")
    :reveal #(#(stone tray))
    :pattern "weight the tray corner with ?thing")

   (Beat "tray-end" "tray-end" kiran.id
    "Kiran looks at the crease once more. ‘I'll leave it alone for now. I can still see my line.’ Usha smiles and asks where the line was going. Kiran points along it, then makes a wide turn in the air with one finger. The sheet stays flat in the tray, its dry corner under the stone and its bent corner open to view."
    "Kiran showed Usha the drawing in the tray."
    :after #("tray-weight")
    :pattern "show the tray drawing to ?thing")

   (Beat "promise-detail" "promise-detail" usha.id
    "‘Kiran asked me to ask before I lift their drawings,’ Usha says. ‘I promised I would. I nearly forgot when I saw that corner bend.’ She rubs a thumb over her sleeve. ‘Reaching was quick. Stopping took a moment longer.’ Kiran gives her a small smile. The promise concerns their drawing, not the test strips from Usha's bag."
    "Usha explained her promise about Kiran's drawings."
    :after #("hear-kiran")
    :pattern "ask ?thing about the promise")

   (Beat "first-sight" "first-sight" kiran.id
    "‘When it fell, the dark line was still facing up,’ Kiran says. ‘I tried the corner nearest me. It bent, and I stopped.’ They hold up a finger to show how little they had lifted it. ‘I saw the cup tip too, but I didn't know if that was why the paper caught. I didn't try another corner.’"
    "Kiran described what they saw when the sheet fell."
    :after #("hear-kiran")
    :pattern "ask ?thing what they saw")

   (Beat "wind-detail" "wind-detail" usha.id
    "Usha holds her hand beside the stiff card. ‘I thought a little air might be enough to press a thin corner down. I said wind before I had tried anything.’ She turns her palm over. ‘A card won't stop every bit of air, but it gives us a quieter place to compare the strips on the same board.’"
    "Usha explained why the card helps compare the strips."
    :after #("shield-test")
    :pattern "ask ?thing about the shield")

   (Beat "slope-detail" "slope-detail" kiran.id
    "‘The board isn't flat,’ Kiran says, holding one hand at an angle. ‘The dry strip went down it. That tells us what this strip did here, not what every sheet will do on every bit of paving.’ They look at Usha. ‘That's why I wanted another strip. We can change one thing and see if it acts differently.’"
    "Kiran explained what the dry strip showed."
    :after #("dry-test")
    :pattern "ask ?thing about the slope")

   (Beat "water-detail" "water-detail" usha.id
    "‘The damp strip caught when the dry one slid,’ Usha says. ‘That gives us a good reason to pay attention to the wet corner. I can't see all the water under it, so I won't say exactly how much is there.’ She gives Kiran a quick smile. ‘Your idea to use other paper saved us from testing by pulling your drawing.’"
    "Usha described what the comparison suggests."
    :after #("damp-test")
    :pattern "ask ?thing about the water test")

   (Beat "line-detail" "line-detail" kiran.id
    "Kiran makes a long line in the air with one finger, then turns it sharply. ‘I started with the road, but I didn't draw all the houses. I wanted room to add something at the bend.’ They pause. ‘I haven't decided what yet. Usha can tell me what she sees there, but I get to choose what I draw.’"
    "Kiran described the line and the space at its bend."
    :after #("permission")
    :pattern "ask ?thing about the dark line")

   (Beat "cup-detail" "cup-detail" cup
    "The cup lies on its side beside the paving. A little water remains in it; some spread onto the patch when it tipped. Usha remembers hearing the small clink before Kiran's sheet came down. ‘I was watching the drawing, not the cup,’ she says. Kiran says the cup was theirs to carry and that the spill was an accident."
    "The cup tipped before the sheet fell onto the wet patch."
    :after #("hear-usha")
    :pattern "trace the spill from ?thing")
   )
  :rooms [road.id]
  :cast {usha.id road.id kiran.id road.id}
  :props {sheet patch
          patch road.id
          board road.id
          tray road.id
          stone road.id
          shield road.id
          dry-strip None
          damp-strip None
          cup road.id}
  :local {
    sheet (Entity "feature" "the blue sheet" #("sheet" "paper" "drawing")
                  "A thin blue sheet with a dark line and one bent corner.")
    patch (Entity "feature" "the wet patch" #("patch")
                  "A small patch of paving beside the curb, wet from the tipped cup.")
    board (Entity "feature" "the sloping board" #("board")
                  "A small board resting at an angle beside the curb.")
    tray (Entity "feature" "the flat tray" #("tray")
                 "A shallow tray with room for a sheet of paper.")
    stone (Entity "feature" "the small stone" #("stone")
                  "A smooth little stone, heavy enough to hold a paper corner.")
    shield (Entity "feature" "the stiff card" #("card" "shield")
                   "A stiff card, wide enough to shelter the small board.")
    dry-strip (Entity "feature" "the dry strip" #("dry strip")
                      "A narrow strip cut from dry paper.")
    damp-strip (Entity "feature" "the damp strip" #("damp strip")
                       "A narrow strip of paper with a damp end.")
    cup (Entity "feature" "the tipped cup" #("cup")
                "A small cup lying on its side, with a little water left inside.")}
  :fixtures [sheet patch board tray stone shield dry-strip damp-strip cup]
  :open-holders {patch "on" board "on" tray "in"}
  :aliases {usha.id #("usha") kiran.id #("kiran")}
  :answers {"where are the things" things-state
            "where is the sheet" (fn [w] (at-item w sheet))
            "where is the stone" (fn [w] (at-item w stone))
            "what did the test show" test-state
            "who may lift the sheet" permission-state
            "what is kirans choice" plan-state
            "what did usha promise" promise-state}
  :village v))

(setv q "where are the things"
      common #("ask kiran about the paper"
               "ask usha what made it catch"
               q
               "shelter board from the wind"
               q
               "try the dry strip on board"
               q
               "try the damp strip on board"
               q
               "ask kiran who may lift the sheet")
      walkthroughs
      {"board-end"
       (+ common #("choose the board with kiran"
                   q
                   "lift sheet onto the board"
                   q
                   "weight the board corner with stone"
                   q
                   "show the board drawing to kiran"))
       "tray-end"
       (+ common #("choose the tray with kiran"
                   q
                   "lift sheet into the tray"
                   q
                   "weight the tray corner with stone"
                   q
                   "show the tray drawing to kiran"))}
      optional-common
      #("ask kiran about the paper"
        "ask usha about the promise"
        "ask kiran what they saw"
        "ask usha what made it catch"
        "trace the spill from cup"
        q
        "shelter board from the wind"
        q
        "ask usha about the shield"
        "try the dry strip on board"
        q
        "ask kiran about the slope"
        "try the damp strip on board"
        q
        "ask usha about the water test"
        "ask kiran who may lift the sheet"
        "ask kiran about the dark line")
      optional-walkthroughs
      {"board-end"
       (+ optional-common #("choose the board with kiran"
                            q
                            "lift sheet onto the board"
                            q
                            "weight the board corner with stone"
                            q
                            "show the board drawing to kiran"))
       "tray-end"
       (+ optional-common #("choose the tray with kiran"
                            q
                            "lift sheet into the tray"
                            q
                            "weight the tray corner with stone"
                            q
                            "show the tray drawing to kiran"))})
