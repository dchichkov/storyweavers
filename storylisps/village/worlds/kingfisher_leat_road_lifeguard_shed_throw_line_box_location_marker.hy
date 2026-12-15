"Zora and Eli test a wet edge beside the lifeguard shed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "leat-road-lifeguard-shed-throw-line-box-location-marker")
      shed (v.fact "leat-road-lifeguard-shed")
      box (v.fact "leat-road-lifeguard-shed-throw-line-box")
      street (v.fact "kingfisher-way")
      step (v.fact "leat-road-lifeguard-shed-practice-step")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      board "fay-edge-board"
      tray "fay-edge-tray"
      card "fay-edge-card"
      dry-strip "fay-edge-dry-strip"
      wet-strip "fay-edge-wet-strip"
      screen "fay-edge-screen"
      ribbon "fay-edge-ribbon")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (marker.allowed? "shift" zora.id)))
(assert (and (= (marker.one "owner") shed.id)
             (= (marker.one "kept-at") box.id)))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (in zora.id (eli.targets "parent"))))
(assert (and (= (get shed.fields "access") "staff")
             (= (get box.fields "access") "staff")
             (= (get step.fields "access") "public")))
(assert (and (= (street.attribute "access") "open")
             (in shed.id (street.targets "buildings"))
             (= (step.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("leat-road-lifeguard-shed-throw-line-box-location-marker"
                     "leat-road-lifeguard-shed"
                     "leat-road-lifeguard-shed-throw-line-box"
                     "kingfisher-way"
                     "leat-road-lifeguard-shed-practice-step"
                     "zora-fay"
                     "eli-fay"))

(defn marker-place [w]
  (at-item w marker.id))

(defn card-place [w]
  (at-item w card))

(defn strip-place [w]
  (+ (at-item w dry-strip) " " (at-item w wet-strip)))

(defn wind-result [w]
  (cond
    (in "edge-end" w.story)
      "The card stayed on the board when you began to fan it. Its wet edge helped hold it, and Zora's marker rested on its dry corner."
    (in "tray-end" w.story)
      "The card lifted at one corner but stayed on the tray behind the screen. Zora's marker was beside it."
    (in "damp-test" w.story)
      "The dry strip moved in the first test. On the damp patch it stayed when you began to fan it again."
    (in "fan-strips" w.story)
      "The dry strip blew onto the tray; the strip on the damp patch stayed on the board."
    (in "prepare-strips" w.story)
      "The strips are ready, but you haven't begun to fan them yet."
    True
      "Eli saw the card lift earlier. No one has tested the strips yet."))

(defn plan-state [w]
  (cond
    (in "edge-end" w.story)
      "The card is on the board with its edge at the damp patch. The marker rests on its dry corner."
    (in "edge-marker" w.story)
      "Zora has set the marker on the dry corner of the card. You haven't begun to fan the card yet."
    (in "edge-card" w.story)
      "The card is on the board with an edge at the damp patch. Zora still has the marker."
    (in "choose-edge" w.story)
      "Eli chose the board edge. The card is still on the tray, and Zora has the marker."
    (in "tray-end" w.story)
      "The marker and card are on the tray behind the small screen."
    (in "tray-marker" w.story)
      "The marker is on the tray beside the card. You haven't begun to fan the card behind the screen yet."
    (in "tray-screen" w.story)
      "The screen is on the tray. Zora still has the marker."
    (in "choose-tray" w.story)
      "Zora chose the tray and screen. The card is on the tray, but the screen and marker aren't there yet."
    (in "compare-plans" w.story)
      "The tray and the board edge are both possible. No one has chosen either."
    True
      "There isn't a plan for placing the marker yet."))

(defn eli-result [w]
  (cond
    (in "recognize" w.story)
      "Eli first said the wind was to blame. After the strip tests, he said the wet edge had helped hold the card."
    (in "damp-test" w.story)
      "The second test is complete, but Eli hasn't yet said what he makes of it."
    True
      "Eli first thought the wind was the whole problem. The tests aren't finished."))

(setv story-type
  (connected-story
    "Eli and the Edge That Held"
    street.id
    "A card snaps up beside the Practice Step, then stops with one corner stuck to a dark, wet edge. Eli reaches for it. ‘The wind is taking it!’ he says. Zora catches his sleeve before he pulls. A small board and a dry tray stand outside the shed; the rest of the card is still lifting in the breeze."
    "Test what held the card, then help Zora and Eli make a place for the Throw Line Box marker."
    {"tray-end" #("marker-on-tray" "The marker stays on the dry tray beside the card, behind a little screen.")
     "edge-end" #("marker-on-board" "The marker stays on the card's dry corner; the card's other edge rests at the damp patch.")}
    #(
      (Beat "steady-card" "steady-card" card
        "You press the lifting corner before Eli can pull. The paper comes away slowly from the dark edge, leaving a damp line on its back. You carry it the short distance to the dry tray. Eli watches the board. ‘It was going to fly away,’ he says. Zora runs a finger beside the wet patch and says, ‘Perhaps. Let's find out what stopped it.’"
        "The card came off the wet edge and went onto the tray."
        :reveal #(#(card tray))
        :pattern "steady ?thing before it sticks")

      (Beat "prepare-strips" "prepare-strips" zora.id
        "Zora brings out two small paper strips. She lays one on a dry part of the board and presses the other onto the damp patch. ‘Same paper,’ she says softly. ‘Let's give them the same breeze.’ Eli bends close, keeping his hands behind his back. The strips lie flat for now, one beside the dark edge and one on it."
        "Zora placed one strip on the dry board and one on the damp patch."
        :after #("steady-card")
        :reveal #(#(dry-strip board) #(wet-strip board))
        :pattern "ask ?thing to set the strips")

      (Beat "fan-strips" "fan-strips" dry-strip
        "You fan both strips with one sweep of your hand. The dry strip lifts, skips over the edge of the board and lands on the tray. The other stays on the dark patch. Eli gives a short laugh. ‘I was right about the wind!’ Zora points to the strip that hasn't moved. ‘And what held that one? Let's try the first strip on the wet place too.’"
        "When you began to fan the strips, the dry strip moved to the tray; the strip on the damp patch stayed."
        :after #("prepare-strips")
        :reveal #(#(dry-strip tray))
        :pattern "fan ?thing across the board")

      (Beat "damp-test" "damp-test" dry-strip
        "You return the dry strip to the board, this time touching it to the damp patch. When you fan again, its free end lifts, but the end on the wet place stays. Eli tries the same sweep and gets the same result. The first strip hasn't become too heavy to lift; a little of it is caught. Zora lets him point to the line of water."
        "The strip that moved before stayed at the damp patch in the second test."
        :after #("fan-strips")
        :reveal #(#(dry-strip board))
        :pattern "test ?thing on the damp patch")

      (Beat "recognize" "recognize" eli.id
        "Eli presses his lips together. ‘I thought the wind did all of it. The wet bit held the card, didn't it?’ Zora nods. ‘It held this paper here. We saw the dry strip move and then stay when it touched the wet patch.’ Eli points at the tray. ‘The card's drier there. But the dark edge is easy to see from where I stand.’"
        "Eli recognized that the damp patch helped hold the paper."
        :after #("damp-test")
        :pattern "hear ?thing change his mind")

      (Beat "fetch-marker" "fetch-marker" zora.id
        "Zora wants to try a temporary place for the shed's Throw Line Box marker while they work outside. She goes into the shed alone and returns with the small green wooden tag in her hand. Its face is plain, with no arrow or writing. ‘I can shift it,’ she says. ‘We'll keep it with us, not use it as a direction for anyone passing.’"
        "Zora brought the shed's marker outside and holds it."
        :after #("recognize")
        :reveal #(#(marker.id zora.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "compare-plans" "compare-plans" eli.id
        "Eli points first to the tray, then to the dark edge of the board. ‘A screen by the tray could keep the breeze off. Or the wet place could hold the card, with the tag on its dry corner.’ Zora considers both. The tray would keep the paper dry; the board edge would make the card easy to see against the dark patch. She lets you help them choose."
        "Eli compared the sheltered tray with the visible board edge."
        :after #("fetch-marker")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-tray" "choose-tray" zora.id
        "‘Let's use the dry tray,’ you say. Zora likes keeping the paper away from the water. Eli still looks at the dark edge, but he agrees to try a little screen beside the card. Zora holds the marker while you make room. Nothing has been placed for this plan yet; the card remains where you set it after lifting it from the board."
        "The tray was chosen; the marker is still in Zora's hand."
        :after #("compare-plans")
        :group "surface-choice"
        :pattern "choose the sheltered tray with ?thing")

      (Beat "tray-screen" "tray-screen" zora.id
        "Zora brings a small folded screen from beside her and sets it on the tray, on the side the breeze comes from. You hold it while she spreads its feet. The card lies beside it, clear of the folds. ‘It doesn't have to be tall,’ she says. Eli lowers his head to the level of the tray and finds he can still see the card."
        "Zora set the screen on the tray beside the card."
        :after #("choose-tray")
        :reveal #(#(screen tray))
        :pattern "set the little screen with ?thing")

      (Beat "tray-marker" "tray-marker" zora.id
        "Zora opens her hand and sets the green tag on the tray beside the card. It is small enough to leave the paper's folded corner clear. You can see the plain face now; there is no mark to read from the road. Eli moves to the other side of the screen and finds the tag again. ‘There it is,’ he says."
        "Zora placed the actual marker on the tray beside the card."
        :after #("tray-screen")
        :reveal #(#(marker.id tray))
        :pattern "settle the marker on the tray with ?thing")

      (Beat "tray-end" "tray-end" eli.id
        "You fan toward the screen with Eli. The card's near corner lifts a little, then settles on the tray without crossing its edge. The tag stays beside it. Eli walks around to see past the screen. ‘I have to come closer,’ he says, ‘but I can see both.’ Zora smiles. The paper has stayed away from the damp board."
        "The tray kept the card and marker together behind the screen."
        :after #("tray-marker")
        :pattern "try the sheltered breeze with ?thing")

      (Beat "choose-edge" "choose-edge" eli.id
        "‘Let's try the board edge,’ you say. Eli points to the dark patch again. He likes how clearly the pale card shows against it, even from a little way back. Zora agrees to place the marker only on the card's dry corner. She still holds the tag; the card remains on the tray until someone moves it."
        "The board edge was chosen; the card and marker have not moved."
        :after #("compare-plans")
        :group "surface-choice"
        :pattern "choose the visible edge with ?thing")

      (Beat "edge-card" "edge-card" card
        "You lift the card from the tray and slide one edge onto the board's damp patch. The paper darkens where it touches. Its other corner is dry and lies on a clear part of the board. Eli steps back and points without bending down. ‘I can see that edge from here.’ Zora holds the marker above the dry corner, waiting for the card to settle."
        "The card moved from the tray to the board, with one edge at the damp patch."
        :after #("choose-edge")
        :reveal #(#(card board))
        :pattern "slide ?thing to the dark edge")

      (Beat "edge-marker" "edge-marker" zora.id
        "Zora lowers the green tag onto the card's dry corner. She leaves the damp line uncovered so Eli can still see it. ‘The paper may need drying afterward,’ she says. ‘For now, the marker can hold this corner while the other edge rests at the wet place.’ The tag is in the open, not in her hand, and the tray is free."
        "Zora placed the actual marker on the dry corner of the card on the board."
        :after #("edge-card")
        :reveal #(#(marker.id board))
        :pattern "settle the marker on the card with ?thing")

      (Beat "edge-end" "edge-end" eli.id
        "You and Eli fan toward the card. Its middle lifts, but the corner under the tag and the edge at the damp patch stay in place. Eli walks back to his first spot. ‘That dark line tells me where to look,’ he says. The paper is wet and would have been drier on the tray, but the difference makes its edge easy to find."
        "The card stayed on the board, with the marker on its dry corner."
        :after #("edge-marker")
        :pattern "try the open breeze with ?thing")

      (Beat "eli-first" "eli-first" eli.id
        "Eli shows you how the card lifted when he first saw it. He raises one hand quickly and stops it at the height of his chin. ‘I thought it would go right over the board. I didn't see the wet place until Zora stopped me pulling.’ He is pleased to show you the movement again, even though his first guess was only a guess."
        "Eli described the lift he saw before the test."
        :pattern "ask ?thing about the first lift")

      (Beat "shed-story" "shed-story" zora.id
        "Zora points toward the shed. ‘The Throw Line Box is inside, and its marker is kept at the box, on a high shelf. The tag belongs to the shed, not to me.’ She explains that she can shift it herself. Eli asks whether the green face has a picture. ‘No picture,’ she says. ‘It is plain on both sides.’"
        "Zora described the usual place and plain face of the marker."
        :pattern "ask ?thing about the box marker")

      (Beat "ribbon-breeze" "ribbon-breeze" ribbon
        "You hold a hand beside the little ribbon tied to the board's stand. It lifts and falls against the wood. Eli cups his hands around it; for a moment the loose end hangs more quietly. When he opens his hands, it moves again. ‘A tiny screen,’ he says. The ribbon stays tied to the stand throughout the test."
        "The ribbon moved in the breeze and hung more quietly behind Eli's hands."
        :pattern "feel the breeze beside ?thing")

      (Beat "eli-distance" "eli-distance" eli.id
        "Eli takes a few steps back from the board, then comes close again. ‘From back there I notice the dark patch first,’ he says. ‘Up close I can see the paper's little fold.’ He doesn't say that either view is best. He asks you to stand where he stood and see how the light and dark parts of the board differ."
        "Eli compared what he could see from near and farther back."
        :pattern "compare the view with ?thing")

      (Beat "marker-details" "marker-details" zora.id
        "‘The tag is light,’ Zora says. ‘I could feel the round edge when I brought it out. Its green face is plain, so we have to know what it is rather than read a name on it.’ Eli draws an oval in the air with one finger. Zora makes a smaller oval and he laughs; hers is closer to the size of the tag."
        "Zora described the marker she brought outside."
        :after #("fetch-marker")
        :pattern "ask ?thing what the tag is like")

      (Beat "test-details" "test-details" zora.id
        "Zora points out where the first strip landed during the breeze test. ‘Then you put that same strip on the damp patch and began to fan it again. That gave us something to compare.’ Eli says he would like to try the test with a leaf another day. ‘It might behave differently,’ Zora says. ‘We'd have to watch the leaf, too.’"
        "Zora explained what made the two strip tests useful to compare."
        :after #("damp-test")
        :pattern "ask ?thing about the strip test")
      )
    :rooms [street.id shed.id box.id step.id]
    :closed [shed.id box.id]
    :cast {zora.id street.id eli.id street.id}
    :props {marker.id box.id
            board street.id tray street.id card board
            dry-strip None wet-strip None screen None ribbon street.id}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small board beside the Practice Step. One edge has a dark, damp patch.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A shallow tray with room for paper and the small tag.")
            card (Entity "feature" "the folded card" #("card")
                   "A pale card with one folded corner.")
            dry-strip (Entity "feature" "the first strip" #("first strip" "dry strip")
                        "A small strip of paper for the breeze test.")
            wet-strip (Entity "feature" "the second strip" #("second strip" "wet strip")
                        "A small strip of paper for comparison.")
            screen (Entity "feature" "the little screen" #("screen")
                     "A folded screen with small feet.")
            ribbon (Entity "feature" "the breeze ribbon" #("ribbon")
                     "A ribbon tied to the stand beside the board.")}
    :details {marker.id "A small, light green wooden tag with a plain face and a round edge."
              street.id "The paved street passes the shed and its outdoor Practice Step."
              step.id "The Practice Step is outside the shed, beside Kingfisher Way."
              shed.id "The lifeguard shed stands beside Kingfisher Way."
              box.id "The Throw Line Box is inside the shed."}
    :aliases {zora.id #("zora")
              eli.id #("eli")
              marker.id #("marker" "tag")}
    :fixtures [marker.id board tray card dry-strip wet-strip screen ribbon]
    :open-holders {board "on" tray "on"}
    :answers {"where is the marker" marker-place
              "where is the card" card-place
              "where are the strips" strip-place
              "what did the wind do" wind-result
              "what is the plan" plan-state
              "what did eli learn" eli-result}
    :village v))

(setv common
  #("steady card before it sticks"
    "where is the marker"
    "ask zora to set the strips"
    "where is the marker"
    "fan first strip across the board"
    "where is the marker"
    "test first strip on the damp patch"
    "where is the marker"
    "hear eli change his mind"
    "where is the marker"
    "ask zora to bring the marker"
    "where is the marker"
    "weigh the two places with eli"
    "where is the marker"))

(setv walkthroughs
  {"tray-end"
   (+ common
      #("choose the sheltered tray with zora"
        "where is the marker"
        "set the little screen with zora"
        "where is the marker"
        "settle the marker on the tray with zora"
        "where is the marker"
        "try the sheltered breeze with eli"
        "where is the marker"))
   "edge-end"
   (+ common
      #("choose the visible edge with eli"
        "where is the marker"
        "slide card to the dark edge"
        "where is the marker"
        "settle the marker on the card with zora"
        "where is the marker"
        "try the open breeze with eli"
        "where is the marker"))})

(setv optional-common
  #("steady card before it sticks"
    "where is the marker"
    "ask eli about the first lift"
    "where is the marker"
    "ask zora about the box marker"
    "where is the marker"
    "feel the breeze beside ribbon"
    "where is the marker"
    "compare the view with eli"
    "where is the marker"
    "ask zora to set the strips"
    "where is the marker"
    "fan first strip across the board"
    "where is the marker"
    "test first strip on the damp patch"
    "where is the marker"
    "ask zora about the strip test"
    "where is the marker"
    "hear eli change his mind"
    "where is the marker"
    "ask zora to bring the marker"
    "where is the marker"
    "ask zora what the tag is like"
    "where is the marker"
    "weigh the two places with eli"
    "where is the marker"))

(setv optional-walkthroughs
  {"tray-end"
   (+ optional-common
      #("choose the sheltered tray with zora"
        "where is the marker"
        "set the little screen with zora"
        "where is the marker"
        "settle the marker on the tray with zora"
        "where is the marker"
        "try the sheltered breeze with eli"
        "where is the marker"))
   "edge-end"
   (+ optional-common
      #("choose the visible edge with eli"
        "where is the marker"
        "slide card to the dark edge"
        "where is the marker"
        "settle the marker on the card with zora"
        "where is the marker"
        "try the open breeze with eli"
        "where is the marker"))})
