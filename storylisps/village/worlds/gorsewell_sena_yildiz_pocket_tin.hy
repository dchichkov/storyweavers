"An order slip and a small tin on Haw Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "sena-yildiz-pocket-tin")
      sena (v.fact "sena-yildiz")
      usha (v.fact "usha-patel")
      osman (v.fact "osman-yildiz")
      home (v.fact "gorsewell-25-haw-lane")
      lane (v.fact "haw-lane")
      board "sena-slip-board"
      patch "sena-slip-patch"
      slip "sena-slip-order")

(assert (and (= (tin.one "owner") sena.id)
             (tin.allowed? "lend" sena.id)
             (tin.allowed? "shift" sena.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (tin.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")))
(assert (and (= (get sena.fields "pronouns") "she")
             (= (get usha.fields "pronouns") "she")))
(assert (and (in usha.id (osman.targets "neighbor"))
             (in sena.id (osman.targets "child"))
             (= (tin.one "kept-at") home.id)))

(setv entry-room lane.id
      anchor-facts #("sena-yildiz-pocket-tin" "sena-yildiz" "usha-patel"
                     "osman-yildiz" "gorsewell-25-haw-lane" "haw-lane"))

(defn tin-place [w]
  (at-item w tin.id))

(defn slip-place [w]
  (at-item w slip))

(defn slip-history [w]
  (cond
    (in "rescue-slip" w.story)
      "Usha's slip slid onto the dry patch. You brought it back to the board."
    (in "test-edge" w.story)
      "Usha's slip slid off the board onto the dry patch."
    True
      "Usha's slip is on the board. She hasn't tried the edge yet."))

(defn tin-agreement [w]
  (cond
    (in "hand-tin" w.story)
      "Sena lent you the tin for the slip, and you passed it to Usha. Sena wants it back afterward."
    (in "anchor-slip" w.story)
      "Sena lent you the tin for the slip. You set it on the board, and she wants it back afterward."
    (in "lend-tin" w.story)
      "Sena lent you the tin for the slip. She wants it back afterward."
    (in "fetch-tin" w.story)
      "Sena brought her tin out. She hasn't lent it yet."
    True
      "Sena hasn't brought out or lent her tin."))

(defn protection [w]
  (cond
    (in "hand-tin" w.story)
      "The folded slip is inside the tin in Usha's hand."
    (in "fold-slip" w.story)
      "The folded slip is inside the tin you are carrying."
    (in "anchor-slip" w.story)
      "The tin holds the slip on the board, with one end of the writing visible."
    (in "choose-pocket" w.story)
      "You chose the pocket plan, but the slip has not been folded into the tin yet."
    (in "choose-weight" w.story)
      "You chose to use the tin as a weight, but it has not been set on the slip yet."
    (in "rescue-slip" w.story)
      "The slip is back on the board, under Usha's finger."
    (in "test-edge" w.story)
      "The slip is on the dry patch, away from the board."
    True
      "The slip is on the board. Usha is trying to keep it there."))

(defn order-line [w]
  (cond
    (in "read-pocket" w.story)
      "Usha opened the tin in her hand and read the order: two brown loaves."
    (in "read-weight" w.story)
      "You read the exposed end of the slip: two brown loaves."
    True
      "The order has not yet been read during this visit."))

(defn edge-memory [w]
  (if (in "test-edge" w.story)
    "Usha saw the slip slide away when she pressed its curled edge. That was before you brought it back."
    "Usha hasn't tested the curled edge yet."))

(setv story-type
  (connected-story
    "Sena's Tin and the Two Brown Loaves"
    lane.id
    "A paper slip lifts from a board on Haw Lane. Usha catches one corner with a floury finger, but the other corner curls toward the kerb. ‘That's an order, not a bird,’ she says. Sena, outside nearby, watches the paper bend. The board is dry; the air has just enough movement to make a small piece of paper hard to handle."
    "Help Usha keep her order slip while keeping Sena's choice about her tin in mind."
    {"weight-end" #("slip-under-tin"
                    "The slip stays on the board under Sena's tin, with its order visible.")
     "pocket-end" #("slip-in-tin"
                    "Usha holds Sena's tin with the folded order slip inside.")}

    #((Beat "spot-trouble" "spot-trouble" usha.id
       "Usha keeps one finger on the slip and turns the board toward you. A line of writing runs along the paper, but the end has curled under. ‘I wrote the order in a hurry, and now I want to read it before I go on,’ she says. Her other hand is full of the board. Sena watches the corner rise and settle."
       "Usha wants to read and keep her order."
       :pattern "spot the trouble with ?thing")

      (Beat "test-edge" "test-edge" usha.id
       "You suggest pressing the curled edge flat. Usha shifts her finger, expecting the paper to stay where it is. Instead, the slip slides off the smooth board and lands on the dry patch beside the path. ‘Oh. I helped it along,’ she says. The writing is face up, but the corner starts to lift again before she can reach it."
       "Usha's attempt sent the slip onto the patch."
       :after #("spot-trouble")
       :reveal #(#(slip patch))
       :pattern "test the edge with ?thing")

      (Beat "rescue-slip" "rescue-slip" usha.id
       "You reach the slip before its corner lifts any farther and bring it back to the board. Usha catches it with one finger. A little flour marks the paper, but the writing is still there. ‘Thank you. I thought pressing harder would do it,’ she says. Sena bends to see the curled end without putting her hand over the words."
       "You returned the slip to Usha's board."
       :after #("test-edge")
       :reveal #(#(slip board))
       :pattern "rescue the slip with ?thing")

      (Beat "offer-pause" "offer-pause" usha.id
       "You offer to stay while Usha finds a way to hold the paper. She lets out a breath. ‘I'd like to read it without holding the board and the slip at the same time.’ Sena touches her own empty pocket. ‘I have a little tin at home,’ she says. ‘It might hold the paper, or it might hold the paper down.’"
       "Usha accepted a pause; Sena suggested her tin."
       :after #("rescue-slip")
       :pattern "offer a pause to ?thing")

      (Beat "fetch-tin" "fetch-tin" sena.id
       "Sena slips home and comes back with her small gray tin in her hand. Its rounded edge catches a little light. ‘It was on my shelf,’ she says. She shows it to Usha without giving it away. Usha measures the slip against the air with her free hand. ‘Small enough to carry. Not quite long enough for the paper flat.’"
       "Sena brought her own tin outside."
       :after #("offer-pause")
       :reveal #(#(tin.id sena.id))
       :pattern "ask ?thing to fetch her tin")

      (Beat "lend-tin" "lend-tin" sena.id
       "‘May I use it for the slip?’ you ask. Sena nods and places the tin in your hand. ‘Yes. Please keep the paper dry, and let me have the tin back when Usha is done.’ Usha smiles at the plain gray box. She keeps her finger on the order while you feel the light tin and its firm edge."
       "Sena lent you the tin for the order and wants it returned afterward."
       :after #("fetch-tin")
       :reveal #(#(tin.id "pack"))
       :pattern "ask ?thing to lend the tin")

      (Beat "weigh-choices" "weigh-choices" usha.id
       "You hold the tin beside the board. Usha points to the long slip. ‘We can set the tin on it and leave the end showing. Or fold it into the tin, and I can carry it in my pocket.’ Sena likes the second idea because the paper would be covered; Usha likes being able to read the first. Neither has moved the slip."
       "Usha and Sena considered a visible weight and a folded pocket."
       :after #("lend-tin")
       :pattern "weigh the choices with ?thing")

      (Beat "choose-weight" "choose-weight" usha.id
       "You suggest using the tin as a weight. Usha smiles. ‘Then I can read the end without opening anything.’ Sena agrees to stay beside the board until Usha has finished with it. The tin is still in your hand, and Usha's finger is still on the slip. She points to a place that will leave the last line showing."
       "You chose the weight; neither object has moved."
       :after #("weigh-choices")
       :group "slip-plan"
       :pattern "choose the weight with ?thing")

      (Beat "anchor-slip" "anchor-slip" usha.id
       "You set the tin across the slip where Usha points. She lifts her finger slowly; the paper stays on the board, with the end of the writing clear of the tin. The board gives a small wooden knock against her hand. Sena leans close, ready to steady it, but the tin and paper remain where you put them."
       "You set Sena's tin on the slip on the board."
       :after #("choose-weight")
       :carry #(tin.id)
       :reveal #(#(tin.id board))
       :pattern "anchor the slip with ?thing")

      (Beat "read-weight" "read-weight" usha.id
       "You read the end aloud: ‘Two brown loaves.’ Usha's face clears. ‘That was the bit I wanted. I could remember the person, but not whether it was one loaf or two.’ She looks at the small flour mark and laughs. Sena points out that the writing is still clear, even though Usha's finger has left a pale print beside it."
       "You read two brown loaves from the exposed end."
       :after #("anchor-slip")
       :pattern "read the exposed line with ?thing")

      (Beat "hold-the-board" "hold-the-board" usha.id
       "Usha takes the board in both hands and turns it a little toward herself. The tin stays across the paper. She reads the line once more, this time without having to keep a finger on it. ‘I can wait here with Sena until I'm ready to take the order,’ she says. Sena watches the tin rather than reaching for it yet."
       "Usha can read the line while holding the board."
       :after #("read-weight")
       :pattern "steady the board with ?thing")

      (Beat "weight-end" "weight-end" sena.id
       "Sena stands beside Usha, watching the tin rest across the slip. Usha has the board in her hands and the order in view; when she has finished, she can lift the tin and give it back to Sena. The two look down at the little gray shape. Sena says quietly, ‘It has never had a bottom this important.’"
       "The tin remains on the board while Sena waits for it."
       :after #("hold-the-board")
       :pattern "finish the weight with ?thing")

      (Beat "choose-pocket" "choose-pocket" usha.id
       "You suggest folding the order into the tin. Sena's face lights up. Usha looks at the writing and then at her pocket. ‘I'll have to open it to read, but I won't need three hands on the way.’ She agrees to carry the tin only until she has used the order. For now, the slip and tin are still apart."
       "You chose the pocket; neither object has moved."
       :after #("weigh-choices")
       :group "slip-plan"
       :pattern "choose the pocket with ?thing")

      (Beat "fold-slip" "fold-slip" usha.id
       "Usha lifts her finger and you fold the slip once, then again, taking care not to tear the curled end. It fits inside the small tin. You close the lid and hold the tin level in your hand. Usha watches the last pale edge disappear. ‘Now the words can't fly away while I'm finding a free hand,’ she says."
       "You folded the slip into Sena's tin."
       :after #("choose-pocket")
       :carry #(tin.id)
       :reveal #(#(slip tin.id))
       :pattern "fold the slip with ?thing")

      (Beat "hand-tin" "hand-tin" usha.id
       "You pass the closed tin to Usha. She takes it in her free hand and lets the board rest against her side. The slip is no longer visible from outside the tin. ‘I'll read it before I go,’ she says. Sena stays close enough to see where her tin has gone, and Usha promises to return it to her afterward."
       "You handed Usha the tin containing the slip."
       :after #("fold-slip")
       :carry #(tin.id)
       :reveal #(#(tin.id usha.id))
       :pattern "hand the tin to ?thing")

      (Beat "read-pocket" "read-pocket" usha.id
       "Usha opens the tin in her hand and lifts a fold just enough to read. ‘Two brown loaves,’ she says. ‘I'd forgotten whether it was one or two.’ She tucks the fold back inside and closes the lid again. Sena sees her do it; the slip stays in the tin, and Usha keeps the little box in her hand."
       "Usha read two brown loaves and closed the tin again."
       :after #("hand-tin")
       :pattern "read the folded order with ?thing")

      (Beat "pocket-end" "pocket-end" sena.id
       "Usha slips the tin into her pocket, with the folded order still inside. She pats the pocket once and tells Sena she will give the tin back when she has used the slip. Sena nods, looking pleased that the little box has found a new job. Then she says quietly, ‘It has never carried quite so much bread before.’"
       "Usha carries the tin and folded slip until she has used the order."
       :after #("read-pocket")
       :pattern "finish the pocket with ?thing")

      (Beat "edge-story" "edge-story" usha.id
       "Usha shows you how she had pressed the curled end before the slip slid away. This time she only moves her finger through the air. ‘I thought the curl was the trouble. I didn't notice I was pushing the whole thing.’ She grins at her own hand. ‘It was a very small journey, but the paper was quicker than me.’"
       "Usha described the mistake that sent the slip away."
       :after #("rescue-slip")
       :pattern "ask ?thing about the curl")

      (Beat "tin-story" "tin-story" sena.id
       "Sena describes the tin with a small oval drawn in the air. ‘It's light, and the edge is round. I like that it fits in my hand.’ She pauses, then adds, ‘I hadn't thought of using it on somebody else's paper before today.’ She doesn't ask for it back yet; she knows Usha still needs time with the order."
       "Sena described her tin and its new use."
       :after #("lend-tin")
       :pattern "ask ?thing about the tin")

      (Beat "order-story" "order-story" usha.id
       "‘I wrote the order because I didn't want to trust my head,’ Usha says. ‘Then I nearly trusted my finger too much.’ She would rather take a moment than guess how many loaves are wanted. Her low voice turns lighter. ‘The paper and I don't have to hurry at the same speed, do we?’ Sena shakes her head."
       "Usha explained why the written order matters to her."
       :after #("rescue-slip")
       :pattern "ask ?thing why the order matters")

      (Beat "board-story" "board-story" sena.id
       "Sena points to the dry board and the patch beside it. ‘The slip only went that far,’ she says, holding her hands a little apart. ‘But it was enough to make Usha reach.’ She keeps her hands clear now. ‘I'm glad you were nearer to it.’ A little flour is still on Usha's finger, and Sena offers her a smile."
       "Sena recalled the short slide onto the patch."
       :after #("rescue-slip")
       :pattern "ask ?thing what she noticed"))

    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {sena.id lane.id
           usha.id lane.id}
    :props {tin.id home.id
            board lane.id
            patch lane.id
            slip board}
    :local {board (Entity "feature" "the dry board" #("board")
                    "A small wooden board with a smooth, dry face.")
            patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch beside the paved path.")
            slip (Entity "feature" "the order slip" #("slip" "order")
                   "A narrow paper slip with writing along it and a curled end.")}
    :fixtures [tin.id board patch slip]
    :open-holders {board "on" patch "on" tin.id "in"}
    :aliases {sena.id #("sena")
              usha.id #("usha")
              tin.id #("tin" "pocket tin")}
    :answers {"where is senas pocket tin" tin-place
              "where is the slip" slip-place
              "what happened to the slip" slip-history
              "what did sena agree" tin-agreement
              "how is the slip protected" protection
              "what is the order" order-line
              "what did usha see" edge-memory}
    :village v))

(setv questions #("where is the slip" "where is senas pocket tin")
      common (+ #("spot the trouble with usha")
                questions
                #("test the edge with usha")
                questions
                #("rescue the slip with usha")
                questions
                #("offer a pause to usha"
                  "ask sena to fetch her tin")
                questions
                #("ask sena to lend the tin")
                questions
                #("weigh the choices with usha")
                questions)
      weight-route (+ #("choose the weight with usha")
                      questions
                      #("anchor the slip with usha")
                      questions
                      #("read the exposed line with usha"
                        "steady the board with usha"
                        "finish the weight with sena")
                      questions)
      pocket-route (+ #("choose the pocket with usha")
                      questions
                      #("fold the slip with usha")
                      questions
                      #("hand the tin to usha")
                      questions
                      #("read the folded order with usha"
                        "finish the pocket with sena")
                      questions)
      extras #("ask usha about the curl"
               "ask sena about the tin"
               "ask usha why the order matters"
               "ask sena what she noticed"))

(setv walkthroughs
  {"weight-end" (+ common weight-route)
   "pocket-end" (+ common pocket-route)})

(setv optional-walkthroughs
  {"weight-end" (+ common extras weight-route)
   "pocket-end" (+ common extras pocket-route)})
