"A gust gives Anna's bag two jobs on Pear Tree Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "anna-yu-cloth-bag")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      home (v.fact "dovecote-25-pear-tree-row")
      street (v.fact "pear-tree-row")
      road (v.fact "stone-arch")
      pantry (v.fact "dovecote-pantry")
      sheet "yu-gust-sheet"
      tray "yu-gust-tray"
      stand "yu-gust-stand"
      bread "yu-gust-bread")

(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (bag.one "owner") anna.id)
             (bag.allowed? "lend" anna.id)
             (bag.allowed? "shift" anna.id)))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (in anna.id (cora.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (get pantry.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("anna-yu-cloth-bag" "anna-yu" "cora-yu"
                     "dovecote-25-pear-tree-row" "pear-tree-row"
                     "stone-arch" "dovecote-pantry"))

(defn bag-place [w]
  (at-item w bag.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn bread-place [w]
  (at-item w bread))

(defn promise-state [w]
  (cond
    (.get w.story "return-bag")
    "Cora has carried her drawing and returned the bag. Anna still wants to use it for her bread."
    (.get w.story "lend-bag")
    "Anna has lent the bag to Cora first. You promised to help get it back for Anna's bread afterward."
    (.get w.story "make-promise")
    "You promised Cora a turn with the bag and Anna its return for her bread. Anna still holds the bag."
    True
    "You haven't made a promise about the bag yet."))

(defn prediction-state [w]
  (cond
    (.get w.story "test-fold")
    "You predicted that one fold would keep the sheet on the tray. The fold opened in the breeze, and Cora caught the sheet before it went over the edge."
    (.get w.story "predict-fold")
    "You predicted that one fold would keep the sheet on the tray. It hasn't been tested yet."
    True
    "You haven't made a prediction about the sheet."))

(defn plan-state [w]
  (cond
    (.get w.story "rest-bag")
    "The bag is on the stand with Anna's bread inside."
    (.get w.story "load-bread")
    "Anna has the bag with her bread inside."
    (.get w.story "choose-stand")
    "Anna chose to have the bag set on the stand while she gets ready. It hasn't been moved there yet."
    (.get w.story "choose-hand")
    "Anna chose to carry the bread in her bag. She hasn't put the bread in it yet."
    (.get w.story "return-bag")
    "Anna has the bag back and hasn't chosen where to put it while she gets ready."
    True
    "Anna hasn't yet had the bag back after Cora's turn."))

(setv story-type
  (connected-story
    "The Fold That Wouldn't Stay"
    street.id
    "A sheet slides across a tray on Pear Tree Row. Cora catches one corner, but a gust lifts another toward a puddle. Anna has a small gray cloth bag and a parcel of bread; Cora wants the bag for her drawing, while Anna needs it for the bread afterward. The tray rattles again before either of them can decide what to do."
    "Help Cora and Anna use the same bag in turn, and find out whether a fold will hold the drawing."
    {"hand-end" #("bread-in-hand" "Anna carries the bag with her bread inside; Cora's drawing rests on the tray.")
     "stand-end" #("bread-on-stand" "Anna's bag and bread rest on the stand; Cora's drawing is on the tray.")}
    #(
      (Beat "notice-corner" "notice-corner" cora.id
        "Cora keeps one finger on the sheet and points to the corner lifting beside it. ‘That's my drawing! I was going to carry it over to the dry side of the path.’ The breeze pushes the tray against the paving with a little clack. Anna shifts the bread parcel against her arm and looks for a way to help without letting it fall."
        "Cora pointed out the lifting corner."
        :pattern "spot the corner with ?thing")

      (Beat "catch-sheet" "catch-sheet" cora.id
        "You catch the lifting corner before it reaches the puddle. Cora takes the sheet from you with both hands, careful not to rub the pencil marks. ‘I thought the tray was heavy enough,’ she says. Anna steadies the empty tray with her boot. The drawing is no longer on it, and Cora holds the sheet close while the breeze drops."
        "Cora holds the sheet after you caught its corner."
        :after #("notice-corner")
        :reveal #(#(sheet cora.id))
        :pattern "catch the sheet with ?thing")

      (Beat "predict-fold" "predict-fold" cora.id
        "You point to the middle of the sheet. ‘I think one fold will keep it on the tray,’ you say. Cora looks doubtful. ‘Even if the wind gets under it?’ She holds the two edges together without making the fold yet. Anna smiles at the question. ‘Try it and see. We can catch it again if it starts to go.’"
        "You predicted that one fold would hold the sheet on the tray."
        :after #("catch-sheet")
        :pattern "predict the fold with ?thing")

      (Beat "test-fold" "test-fold" cora.id
        "Cora folds the sheet once and lays it on the tray. For a moment it stays. Then the fold opens, the upper edge rises, and the sheet slides toward the side. Cora catches it before it falls and smooths it back onto the tray. ‘It looked so small when it was folded,’ she says. ‘I didn't think it would open again.’"
        "The fold opened; Cora caught the sheet and left it on the tray."
        :after #("predict-fold")
        :reveal #(#(sheet tray))
        :pattern "test the fold with ?thing")

      (Beat "cora-request" "cora-request" cora.id
        "Cora points to Anna's gray bag. ‘Could my drawing go in there just for the little walk? I want to put it on the dry side, away from that puddle.’ She doesn't reach for the bag. Anna looks at the bread parcel under her arm. ‘I need it too, but not this very second,’ she says. Cora waits for her answer."
        "Cora asked to use the bag for her drawing."
        :after #("test-fold")
        :pattern "hear the drawing plan from ?thing")

      (Beat "make-promise" "make-promise" anna.id
        "Anna says, ‘It's my shopping bag. Cora may use it first if it comes back to me for the bread.’ You promise Cora you'll help with her drawing, and Anna that you'll help get the bag back to her afterward. ‘Good,’ Anna says. She keeps hold of the bag for now; Cora has a turn to take, not a bag to keep."
        "You promised to help Cora first and return the bag for Anna's bread."
        :after #("cora-request")
        :pattern "promise the two turns to ?thing")

      (Beat "lend-bag" "lend-bag" anna.id
        "Anna passes the gray cloth bag to Cora by its handles. Cora slips her hand through them and gives the bag a little swing, then stops before it can hit the tray. ‘No swinging with a drawing inside,’ she says. ‘I know.’ Anna keeps the bread against her arm. The bag is with Cora now, but the sheet is still on the tray."
        "Anna lent the bag to Cora."
        :after #("make-promise")
        :reveal #(#(bag.id cora.id))
        :pattern "ask ?thing to lend the bag")

      (Beat "pack-drawing" "pack-drawing" cora.id
        "You hold the tray steady while Cora lifts the sheet and slips it into the bag. She leaves the fold loose instead of pressing a sharp line through the drawing. The cloth hangs over the paper. ‘Now I can carry it,’ she says, and takes a few careful steps toward the dry side of the path, the handles held together in her hand."
        "Cora put the drawing in the bag and carried it to the dry side."
        :after #("lend-bag")
        :reveal #(#(sheet bag.id))
        :pattern "steady the tray for ?thing")

      (Beat "return-bag" "return-bag" cora.id
        "Cora takes the drawing out and lays it on the tray on the dry side. You keep a hand near the edge until she passes the empty bag back to Anna. ‘My turn's finished,’ Cora says. Anna takes the handles, then gives the bread parcel a gentle tap. Cora's drawing is visible on the tray again; Anna has not packed the bread yet."
        "Cora set down the drawing and returned the bag to Anna."
        :after #("pack-drawing")
        :reveal #(#(sheet tray) #(bag.id anna.id))
        :pattern "help ?thing return the bag")

      (Beat "choose-hand" "choose-hand" anna.id
        "Anna considers the bread and then takes a firmer hold of the bag handles. ‘I'll carry it myself. The bread can go in first, and I can keep the bag close while I walk.’ You agree to hold the parcel steady when she opens the bag. For now she still has both the parcel and the empty bag; choosing hasn't put one inside the other."
        "Anna chose to carry the bread in her bag."
        :after #("return-bag")
        :group "bread-plan"
        :pattern "choose the carried bag with ?thing")

      (Beat "load-bread" "load-bread" anna.id
        "You steady the bread parcel while Anna opens the bag. She lowers the parcel inside, draws the handles together, and lifts it clear of the paving. The cloth settles around the bread without crushing it. ‘That's the turn I was waiting for,’ she says. Cora can see the handles in Anna's hand; the parcel itself is inside the bag."
        "Anna put the bread in her bag and holds it."
        :after #("choose-hand")
        :reveal #(#(bread bag.id))
        :pattern "load the bread with ?thing")

      (Beat "hand-space" "hand-space" cora.id
        "Cora takes a step to the side and gives Anna a clear way along the dry paving. ‘I can carry the tray a little later,’ she says. She leaves her drawing where it is for now and watches Anna lift the bag handles. Anna thanks her, then lets the bag hang beside her leg instead of brushing it against the tray."
        "Cora made space for Anna to carry the bag."
        :after #("load-bread")
        :pattern "clear the path with ?thing")

      (Beat "hand-end" "hand-end" anna.id
        "Anna takes a small step with the bag in her hand. The bread stays inside, and the handles don't catch on the tray. ‘There we are,’ she says. ‘I wanted the bread close, and Cora got her drawing out of the wind first.’ Cora puts a finger on the corner of her sheet, ready to decide what to draw next."
        "Anna is ready to carry her bag and bread."
        :after #("hand-space")
        :pattern "finish the carried turn with ?thing")

      (Beat "choose-stand" "choose-stand" anna.id
        "Anna looks at the low stand beside the dry paving. ‘Please set the bag there with the bread in it. I want both hands free for a moment before I carry it home.’ You agree. Cora points out the clear top of the stand. Anna still holds the empty bag and the parcel; nothing has been placed on the stand yet."
        "Anna chose to rest the bag and bread on the stand."
        :after #("return-bag")
        :group "bread-plan"
        :pattern "choose the resting bag with ?thing")

      (Beat "rest-bag" "rest-bag" anna.id
        "Anna opens the bag, and you slide the bread parcel inside. With her permission, you set the bag on the low stand and let the handles fall to either side. The gray cloth settles around the parcel. Anna lifts her free hands and stretches her fingers. ‘That's better. I can pick it up when I'm ready to go,’ she says."
        "You set Anna's bag with the bread inside on the stand."
        :after #("choose-stand")
        :reveal #(#(bread bag.id) #(bag.id stand))
        :pattern "rest the bread bag for ?thing")

      (Beat "stand-space" "stand-space" cora.id
        "Cora moves her hands away from the stand and studies the space between it and the tray. ‘The drawing can stay here without touching the bag,’ she says. A small breeze moves the sheet, and she puts a finger on its edge. Anna watches the bag rest on the stand and smiles at the parcel showing between its handles."
        "Cora kept the drawing separate from the bag on the stand."
        :after #("rest-bag")
        :pattern "check the resting space with ?thing")

      (Beat "stand-end" "stand-end" anna.id
        "Anna bends her fingers once more and looks at the bag on the stand. The bread remains inside, ready for her to pick up when she leaves. ‘I like a moment with my hands free,’ she says. Cora keeps the drawing on the tray and asks whether there is room to add another pear tree. Anna leans over to see."
        "Anna's bag and bread remain on the stand."
        :after #("stand-space")
        :pattern "finish the resting turn with ?thing")

      (Beat "drawing-detail" "drawing-detail" cora.id
        "‘It's our row,’ Cora says, tracing a line in the air rather than touching the paper. ‘I made the trees too small, so I'm going to add a bigger one.’ She grins at Anna. ‘Not bigger than the houses, though.’ Anna says she likes the little trees too. Cora looks pleased but doesn't promise to leave them alone."
        "Cora described her drawing of the row."
        :after #("catch-sheet")
        :pattern "ask ?thing about the drawing")

      (Beat "fold-detail" "fold-detail" cora.id
        "Cora holds her hands like the two sides of a folded sheet, then lets her fingers open. ‘It did that when the air got in,’ she says. ‘I thought the fold would hold because I made it flat.’ She looks at you with a quick smile. ‘We both got a surprise.’ She is describing the test, not trying it again."
        "Cora described what she saw during the fold test."
        :after #("test-fold")
        :pattern "ask ?thing about the fold")

      (Beat "bag-detail" "bag-detail" anna.id
        "Anna rubs her thumb against her palm as if feeling the cloth. ‘The bag is mine, and I use it for shopping. It's light enough that I sometimes forget it until I need it.’ She laughs. ‘Cora asked instead of just taking it, which gave me a chance to think about the bread as well as the drawing.’"
        "Anna described her shopping bag and Cora's request."
        :after #("cora-request")
        :pattern "ask ?thing about the cloth bag")

      (Beat "time-detail" "time-detail" anna.id
        "‘The bread could wait a little,’ Anna says, ‘but I didn't want to forget it while we sorted the drawing.’ She glances toward Cora and lowers her voice for a moment. ‘A promise helped me know what you were going to do. I could let her have a turn without guessing whether I'd get the bag back in time.’"
        "Anna explained why the order of the two turns mattered."
        :after #("make-promise")
        :pattern "ask ?thing about the two turns")
    )
    :rooms [street.id road.id home.id pantry.id]
    :closed [home.id pantry.id]
    :cast {anna.id street.id cora.id street.id}
    :props {bag.id anna.id sheet tray tray street.id stand street.id bread anna.id}
    :local {
      sheet (Entity "feature" "the drawing" #("drawing" "sheet")
              "A sheet of paper with Cora's pencil drawing of the row.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray with room for a sheet of paper.")
      stand (Entity "feature" "the low stand" #("stand")
              "A low wooden stand with a clear, flat top.")
      bread (Entity "feature" "the bread parcel" #("bread" "parcel")
              "A loaf of bread wrapped in paper.")
    }
    :fixtures [bag.id sheet tray stand bread]
    :open-holders {tray "on" stand "on" bag.id "in"}
    :aliases {anna.id #("anna") cora.id #("cora") bag.id #("bag" "cloth bag")}
    :answers {
      "where is annas bag" bag-place
      "where is the drawing" sheet-place
      "where is the bread" bread-place
      "what was promised" promise-state
      "what happened to the prediction" prediction-state
      "what is annas plan" plan-state
    }
    :village v))

(setv common
  #("spot the corner with cora"
    "where is the drawing"
    "where is annas bag"
    "where is the bread"
    "catch the sheet with cora"
    "where is the drawing"
    "predict the fold with cora"
    "what happened to the prediction"
    "where is the drawing"
    "test the fold with cora"
    "where is the drawing"
    "what happened to the prediction"
    "hear the drawing plan from cora"
    "promise the two turns to anna"
    "what was promised"
    "where is annas bag"
    "ask anna to lend the bag"
    "where is annas bag"
    "what was promised"
    "where is the drawing"
    "steady the tray for cora"
    "where is the drawing"
    "where is annas bag"
    "help cora return the bag"
    "where is the drawing"
    "where is annas bag"
    "what was promised"))

(setv walkthroughs
  {"hand-end"
   (+ common
      #("choose the carried bag with anna"
        "what is annas plan"
        "where is the bread"
        "where is annas bag"
        "load the bread with anna"
        "where is the bread"
        "where is annas bag"
        "what is annas plan"
        "clear the path with cora"
        "finish the carried turn with anna"))
   "stand-end"
   (+ common
      #("choose the resting bag with anna"
        "what is annas plan"
        "where is the bread"
        "where is annas bag"
        "rest the bread bag for anna"
        "where is the bread"
        "where is annas bag"
        "what is annas plan"
        "check the resting space with cora"
        "finish the resting turn with anna"))})

(setv optional-common
  (+ common
     #("ask cora about the drawing"
       "ask cora about the fold"
       "ask anna about the cloth bag"
       "ask anna about the two turns")))

(setv optional-walkthroughs
  {"hand-end"
   (+ optional-common
      #("choose the carried bag with anna"
        "load the bread with anna"
        "clear the path with cora"
        "finish the carried turn with anna"))
   "stand-end"
   (+ optional-common
      #("choose the resting bag with anna"
        "rest the bread bag for anna"
        "check the resting space with cora"
        "finish the resting turn with anna"))})
