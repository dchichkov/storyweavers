"An unexpected quiet on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "fernwick-27-bracken-hill-doormat")
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      beth (v.fact "beth-knox")
      miles (v.fact "miles-knox")
      ewan (v.fact "ewan-knox")
      board "knox-cue-board"
      stand "knox-cue-stand"
      tray "knox-cue-tray"
      curb "knox-cue-curb"
      card "knox-cue-card"
      tin "knox-cue-tin"
      paper "knox-cue-paper")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "owner") home.id))
(assert (not (mat.allowed? "shift" beth.id)))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (and (= (get beth.fields "pronouns") "she")
             (= (get miles.fields "pronouns") "he")
             (= (get ewan.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("fernwick-27-bracken-hill-doormat"
                     "fernwick-27-bracken-hill"
                     "bracken-hill"
                     "beth-knox"
                     "miles-knox"
                     "ewan-knox"))

(defn cue-choice [w]
  (cond
    (in "choose-sight" w.story) "Beth and Ewan chose to try the card as a sight cue."
    (in "choose-sound" w.story) "Miles and Ewan chose to try the tin as a sound cue."
    True "They haven't chosen a cue yet."))

(defn card-test [w]
  (cond
    (in "sight-test" w.story)
      "Ewan saw the red face when he tried the card on the stand."
    (in "first-test" w.story)
      "On the first try Ewan couldn't see the red face; it was against the board."
    (in "lay-card" w.story)
      "The card is on the board, but Ewan hasn't tried to spot its red face yet."
    True "The card hasn't been set out for a test."))

(defn sound-test [w]
  (cond
    (in "tap-tin" w.story)
      "The two taps sounded again off the stone. Ewan first thought someone else had tapped too."
    (in "set-tin" w.story)
      "The tin is on the tray. The new taps haven't been tried yet."
    (in "listen-miles" w.story)
      "Miles said the tin was wrapped in cloth when he tried the familiar shake."
    True "Ewan missed the familiar sound; Miles hasn't yet explained why it was so quiet."))

(defn paper-state [w]
  (cond
    (in "recover-paper" w.story)
      "You picked up Ewan's folded paper and gave it back to him."
    (in "tap-tin" w.story)
      "Ewan let go of his folded paper at the unexpected echo; it landed by the curb."
    True "Ewan has his folded paper."))

(defn mat-state [w]
  (+ (at-item w mat.id)
     " Beth says she saw its red coir face inside earlier. It isn't a sound cue."))

(setv story-type
  (connected-story
    "The Quiet Tin on Bracken Hill"
    road.id
    "Ewan is looking down Bracken Hill for Miles, though Miles is already beside him. ‘I didn't hear you,’ Ewan says. Miles opens his hand a little; a small tin is tucked in cloth there. Beth has brought a board, a little stand and a tray onto the pavement. She wants to help them find a cue Ewan can notice before they start their walk."
    "Help Ewan and Miles try a cue for starting their walk."
    {"sight-end" #("red-card-cue" "The red card stays on the stand for their walk to begin.")
     "sound-end" #("tin-tap-cue" "The tin stays on the tray while Miles and Ewan get ready.")}
    #(
      (Beat "notice" "notice-step" beth.id
        "Beth gives a quick smile, then points at Ewan, who is still looking the wrong way. ‘Miles usually gives his tin two shakes when he's ready to go. Today Ewan didn't hear them.’ Ewan turns, surprised to find Miles so close. He has a folded paper in his hand. ‘I was listening,’ he says, ‘but I didn't hear the tin at all.’"
        "Ewan missed Miles's familiar signal."
        :pattern "notice ?thing at the step")
      (Beat "listen-miles" "hear-miles" miles.id
        "Miles eases the cloth back from the tin in his hand. ‘I wrapped it so it wouldn't rattle all the way here,’ he says softly. ‘Then I forgot it was wrapped when I shook it.’ He tries a small shake in the cloth; there is hardly a sound. Ewan leans closer. ‘I thought you hadn't come out yet.’"
        "The cloth made Miles's familiar shake hard to hear."
        :after #("notice") :pattern "hear the quiet tin from ?thing")
      (Beat "lay-card" "lay-card" beth.id
        "Beth offers a small card with one red face and one white face. At your suggestion she lays it on the board, red side down. ‘That should show up from the road,’ she says. The board lies flat on the pavement. Ewan walks a few paces away while Beth stays beside the board, watching his face rather than the card."
        "Beth laid the card red side down on the board."
        :after #("listen-miles") :reveal #(#(card board))
        :pattern "try the card with ?thing")
      (Beat "first-test" "test-first" ewan.id
        "Ewan squints back at the board. ‘I can see something white, but not the red.’ Beth bends and lifts one edge of the card just enough to see her mistake, then leaves it as it was. ‘I put the red face against the board,’ she says. Ewan laughs. ‘You said red, so I kept looking for red.’"
        "Ewan could not see the red face on the first try."
        :after #("lay-card") :pattern "test the first view with ?thing")
      (Beat "compare" "compare-cues" beth.id
        "Beth sets the edge of the card flat again. ‘We could put it on the little stand, red face toward Ewan. Or Miles could tap the tin on the tray, where it won't be wrapped in cloth.’ Miles looks at the tray and then at Ewan. ‘That might be louder than my shake. I don't know how much louder.’"
        "Beth proposed a visible card or a louder tin."
        :after #("first-test") :pattern "compare the cues with ?thing")
      (Beat "direction" "ask-direction" ewan.id
        "Ewan points along the pavement. ‘I look this way when I'm waiting. I don't want to keep turning round to check the door.’ He moves back beside you, still holding his folded paper. ‘I can try looking for the card, or I can listen for the tin. Please let me try one properly, not both at once.’"
        "Ewan described where he looks and asked to try one cue."
        :after #("compare") :pattern "ask ?thing about his view")

      (Beat "choose-sight" "choose-sight" beth.id
        "‘Let's try the red card,’ Beth says when you suggest it. Ewan nods. He likes the thought of seeing something without having to listen for a small sound among the steps on the street. Beth points to the stand, but doesn't touch the card. It is still flat on the board, with the red face against the wood."
        "They chose the card; it remains on the board."
        :after #("direction") :group "cue-choice"
        :pattern "choose the card with ?thing")
      (Beat "angle-card" "angle-card" card
        "You lift the card from the board and set it on the small stand, with its red face toward the road. The stand holds it at an angle instead of flat. Beth crouches to see it from Ewan's side and shifts her own feet out of the way. ‘That's the face I meant him to see,’ she says."
        "You moved the card onto the stand, red face outward."
        :after #("choose-sight") :reveal #(#(card stand))
        :pattern "angle ?thing toward the road")
      (Beat "sight-test" "test-sight" ewan.id
        "Ewan walks a few paces along the pavement and looks back. ‘Red. I can see it now.’ He takes another step, then comes back to see how the card is resting. ‘The flat board made it look white from where I was. This is much better for me here.’ Miles smiles and keeps the tin wrapped in his hand."
        "Ewan saw the red face from his waiting place."
        :after #("angle-card") :pattern "test the red view with ?thing")
      (Beat "sight-space" "check-sight-space" beth.id
        "Beth stands where she had been standing before, and the red face disappears behind her coat. She moves aside again. ‘Oh. I can be in the way even when the card is in the right place.’ Ewan nods from his few paces down the pavement. She leaves a clear view between him and the stand for this try."
        "Beth found and cleared a blocked view."
        :after #("sight-test") :pattern "check the view with ?thing")
      (Beat "sight-end" "finish-sight" ewan.id
        "Ewan looks along the pavement, then back at the red card. ‘I can look for that when we're ready,’ he says. Miles gives him a small wave from beside Beth. Ewan waves back, and the three of them make room to start walking. The card remains on the stand; the quiet tin is still with Miles."
        "Ewan accepted the visible card for this start."
        :after #("sight-space") :pattern "start by the red card with ?thing")

      (Beat "choose-sound" "choose-sound" miles.id
        "Miles nods when you suggest trying the tin on the tray. ‘I like the old sound, and I can make it on purpose this time.’ Ewan wants to hear whether it reaches his waiting place. Miles hasn't set the tin down yet; it is still in the cloth in his hand. Beth moves the empty tray into his reach."
        "They chose the tin; Miles still holds it."
        :after #("direction") :group "cue-choice"
        :pattern "choose the tin with ?thing")
      (Beat "set-tin" "set-tin" miles.id
        "Miles takes the wrapping off the tin and sets it on the tray. It makes a small metal click as it lands. ‘There,’ he says. ‘No cloth between the tin and the tray now.’ Ewan goes a few paces along the pavement with his folded paper still in hand. Miles leaves the tin where you can reach it for the test."
        "Miles moved the tin from his hand onto the tray."
        :after #("choose-sound") :reveal #(#(tin tray))
        :pattern "set out the tin with ?thing")
      (Beat "tap-tin" "tap-tin" tin
        "You tap the tin twice against the tray. The sharp notes come back from the stone, and Ewan turns so quickly that his folded paper slips from his hand. A breeze carries it to the curb. ‘I thought someone else had tapped too!’ he says. Miles had hoped for a clear sound; the echo has made the first try confusing."
        "The taps made an echo and Ewan's paper fell by the curb."
        :after #("set-tin") :reveal #(#(paper curb))
        :pattern "tap ?thing twice")
      (Beat "recover-paper" "recover-paper" paper
        "You pick up the folded paper from the curb and hand it back to Ewan. He checks the fold and holds it more firmly. ‘It's only my puzzle,’ he says, no longer worried. ‘I heard the two taps, but the sound after them made me turn again.’ Miles listens to the last bit of the echo and smiles as if to apologize."
        "You returned the fallen paper to Ewan."
        :after #("tap-tin") :reveal #(#(paper ewan.id))
        :pattern "recover ?thing from the curb")
      (Beat "sound-end" "finish-sound" miles.id
        "Miles points to himself, then to the tin. ‘Two taps from me. If you're unsure, look for my wave as well.’ Ewan folds his paper into his hand and nods. He wants to keep the sound, even with its echo. Miles leaves the tin on the tray for the moment and raises his hand to begin their walk."
        "Miles and Ewan kept the tap cue and added a wave."
        :after #("recover-paper") :pattern "start by the tin with ?thing")

      (Beat "mat-story" "ask-mat" beth.id
        "Beth remembers wiping her boots on the mat inside before she came out. ‘It's red coir, with a gray edge. I thought of its colour when I picked the card.’ The mat stays at home; it isn't on the pavement with the test things. ‘It doesn't make the sound Ewan was waiting for,’ she adds."
        "Beth explained where her idea for the red card came from."
        :pattern "ask ?thing about the mat")
      (Beat "old-sound" "ask-old-sound" miles.id
        "‘The tin has two little metal bits in it,’ Miles says. ‘I started shaking it twice when I was ready, and Ewan got used to that.’ He rubs a thumb over the cloth. ‘I wanted it quiet while I carried it today. I didn't think about what that would do to the sound he was listening for.’"
        "Miles described the familiar two shakes."
        :after #("listen-miles") :pattern "ask ?thing about the old sound")
      (Beat "paper-story" "ask-paper" ewan.id
        "Ewan tells you the folded paper is a puzzle he wants to show Miles on the walk. ‘I've nearly got it,’ he says, ‘but there's one bit I keep getting wrong.’ He doesn't open it for you. He would rather show Miles when they have time to stop and look at it together."
        "Ewan described his folded puzzle."
        :pattern "ask ?thing about his paper")
      (Beat "board-story" "ask-board" beth.id
        "Beth runs a finger along the edge of the board. ‘I brought this out because it gives us somewhere flat to try the card. The stand holds it at an angle instead.’ She looks at the board, thinking. ‘Flat can be useful for working on something. It isn't always useful for showing a face to someone down the pavement.’"
        "Beth explained the board and the stand."
        :after #("first-test") :pattern "ask ?thing about the board")
      (Beat "waiting-story" "ask-waiting" ewan.id
        "‘I don't mind waiting,’ Ewan says. ‘I just don't want everyone to think I'm choosing not to notice them when I miss something.’ He glances toward Miles and smiles. ‘I'd rather say what I noticed than pretend I noticed the right thing.’ Miles says that's useful to him too; otherwise he can't tell whether his signal reached Ewan."
        "Ewan explained why he reports what he notices."
        :after #("notice") :pattern "ask ?thing about waiting")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {beth.id road.id miles.id road.id ewan.id road.id}
    :props {mat.id home.id
            board road.id stand road.id tray road.id curb road.id
            card beth.id tin miles.id paper ewan.id}
    :local {
      board (Entity "feature" "the flat board" #("board")
        "A small flat board Beth brought out for the card.")
      stand (Entity "feature" "the angled stand" #("stand")
        "A small stand that can hold a card at an angle.")
      tray (Entity "feature" "the metal tray" #("tray")
        "A shallow metal tray with a flat bottom.")
      curb (Entity "feature" "the curb" #("curb")
        "The low curb beside the paved street.")
      card (Entity "feature" "the cue card" #("card")
        "A small card with one red face and one white face.")
      tin (Entity "feature" "the cue tin" #("tin")
        "A small tin with two metal bits inside.")
      paper (Entity "feature" "the folded paper" #("paper")
        "Ewan's folded puzzle paper.")}
    :fixtures [mat.id board stand tray curb card tin paper]
    :open-holders {board "on" stand "on" tray "on" curb "on"}
    :aliases {beth.id #("beth") miles.id #("miles") ewan.id #("ewan")
              mat.id #("doormat" "mat")}
    :details {road.id "The paved street runs past the stone house. Steps sound on the pavement."
              home.id "The Knox home stands by Bracken Hill. Its front door is shut."}
    :answers {
      "where is the card" (fn [w] (at-item w card))
      "where is the tin" (fn [w] (at-item w tin))
      "where is the paper" (fn [w] (at-item w paper))
      "where is the doormat" mat-state
      "what cue did they choose" cue-choice
      "what did ewan see" card-test
      "what happened to the sound" sound-test
      "what happened to the paper" paper-state}
    :village v))

(setv common
  #("notice beth at the step"
    "hear the quiet tin from miles"
    "where is the card"
    "try the card with beth"
    "where is the card"
    "test the first view with ewan"
    "compare the cues with beth"
    "ask ewan about his view"))

(setv sight-route
  #("choose the card with beth"
    "where is the card"
    "angle card toward the road"
    "where is the card"
    "test the red view with ewan"
    "check the view with beth"
    "start by the red card with ewan"))

(setv sound-route
  #("choose the tin with miles"
    "where is the tin"
    "set out the tin with miles"
    "where is the tin"
    "where is the paper"
    "tap tin twice"
    "where is the paper"
    "where is the paper"
    "recover paper from the curb"
    "where is the paper"
    "start by the tin with miles"))

(setv optional-talk
  #("ask beth about the mat"
    "ask miles about the old sound"
    "ask ewan about his paper"
    "ask beth about the board"
    "ask ewan about waiting"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end" (+ common optional-talk sight-route)
   "sound-end" (+ common optional-talk sound-route)})
