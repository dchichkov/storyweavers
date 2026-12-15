"Rosa's Reply on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazelcross-31-clock-lane-doormat")
      home (v.fact "hazelcross-31-clock-lane")
      lane (v.fact "clock-lane")
      crescent (v.fact "hazel-crescent")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      ground "reply-ground"
      bench "reply-bench"
      stand "reply-stand"
      ledge "reply-ledge"
      board "reply-board"
      tray "reply-tray"
      card "reply-card"
      writing "reply-writing"
      pencil "reply-pencil"
      post "reply-post")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (< (get femi.fields "age") (get rosa.fields "age"))
             (= (get femi.fields "pronouns") "he")
             (= (get rosa.fields "pronouns") "she")))
(assert (not (mat.allowed? "shift" rosa.id)))
(assert (in crescent.id (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("hazelcross-31-clock-lane-doormat"
                     "hazelcross-31-clock-lane"
                     "clock-lane"
                     "hazel-crescent"
                     "rosa-dale"
                     "femi-blake"))

(defn mat-place [w]
  (at-item w mat.id))

(defn tray-place [w]
  (at-item w tray))

(defn board-place [w]
  (at-item w board))

(defn card-place [w]
  (at-item w card))

(defn heard-state [w]
  (cond
    (in "answer-called" w.story)
      "Femi called that the tray fits, but the noise covered his reply. Rosa has not heard that call."
    (in "measure" w.story)
      "Femi has seen the tray on the board, but he has not yet called his answer."
    (in "first-call" w.story)
      "Femi heard mat, not Rosa's question about the tray. His first attempt to help went wrong."
    True "Rosa has called across the lane, but you have not yet found out what Femi heard."))

(defn reply-state [w]
  (cond
    (in "read-card" w.story)
      "Rosa read that the tray fits on the board."
    (in "place-tray" w.story)
      "Rosa can see the tray on the board; Femi's answer is that it fits."
    (in "card-written" w.story)
      "Femi's answer is written on the card, but Rosa has not read it."
    (in "answer-called" w.story)
      "Femi called that it fits. Rosa did not hear him."
    (in "measure" w.story)
      "Femi knows the tray fits, but Rosa has not received his answer."
    True "Rosa has not received an answer about the tray."))

(defn writing-state [w]
  (if (in "card-written" w.story)
    "The card says the tray fits on the board."
    "The card has no answer written on it."))

(setv story-type
  (connected-story
    "Rosa's Reply on Clock Lane"
    lane.id
    "A cart rattles along Clock Lane just as Rosa calls to Femi. He takes a step toward her home, then stops. ‘The mat?’ he calls back. Rosa shakes her head, but the wheels cover what she says next. A shallow tray waits on the ground beside Femi's board. Rosa wants an answer before she sets her seedlings in the tray."
    "Help Rosa get Femi's answer about the tray and the board."
    {"card-end" #("answer-on-card" "The written answer stays where Rosa can read it.")
     "board-end" #("answer-on-board" "The tray stays on the board where Rosa can see it.")}
    #(
      (Beat "first-call" "hear-first-call" femi.id
        "Femi points toward Rosa's door. ‘I thought she asked me to bring her mat. I started that way, but I couldn't make out the rest.’ He has not entered the house or moved the mat. The cart gives another loud clatter. Femi waits, one hand raised, while Rosa tries again from farther along the lane."
        "Femi's first attempt failed because he heard Rosa wrong."
        :pattern "ask ?thing what he heard")

      (Beat "correct-call" "correct-first-call" rosa.id
        "You tell Rosa what Femi heard. She laughs, then cups a hand by her mouth. ‘Not the mat! Will the tray fit on his board?’ The cart is still passing, and Femi cannot catch her words. Rosa wants the board as a dry place for her seed tray, but she doesn't want to bring the seedlings out until she knows there's room."
        "Rosa corrected the question for the visitor."
        :after #("first-call")
        :pattern "tell ?thing about the mistake")

      (Beat "mat-memory" "compare-mat-memory" femi.id
        "Rosa calls, ‘Anyway, the mat has a stripe. You couldn't miss it!’ Femi smiles. ‘I saw it when I visited. It was plain, Rosa, not striped.’ She pauses, then laughs. ‘You're right. I'm thinking of my cloth bag.’ The younger Femi has corrected her. Neither of them needs the mat for the tray."
        "Femi corrected Rosa's memory of her plain mat."
        :after #("correct-call")
        :pattern "compare the mat with ?thing")

      (Beat "line-up" "line-up-tray" femi.id
        "You lift the empty tray from the clear patch and set it on Femi's board. Its long sides lie inside the edges, with a little wood showing at each end. Femi steadies the board on the low bench while you let go. ‘That's much easier to judge than a call across the lane,’ he says."
        "The visitor placed the tray on the board."
        :after #("mat-memory")
        :reveal #(#(tray board))
        :pattern "line up the tray with ?thing")

      (Beat "measure" "judge-tray-width" femi.id
        "Femi bends to sight along the board. He touches the empty space beside the tray with one finger, then checks the other side. ‘Yes, it fits. There's a little room all round.’ He wants Rosa to have a clear answer, not a guess about the size. He leaves the tray where you set it."
        "Femi confirmed that the tray fits on the board."
        :after #("line-up")
        :pattern "judge the width with ?thing")

      (Beat "answer-called" "call-across-lane" femi.id
        "Femi calls, ‘Yes, it fits!’ A loose wheel on the cart rattles against the road at the same moment. Rosa raises both hands: she has heard a voice, not the words. Femi lowers his hand and grins at you. ‘That was a fine answer to give the cart. Let's find a way to give it to Rosa.’"
        "Femi's useful answer was lost in the noise."
        :after #("measure")
        :pattern "call the answer with ?thing")

      (Beat "discuss" "find-reply-method" rosa.id
        "You go close enough to tell Rosa that Femi has an answer. She looks from the little card on the stand to the board across the lane. ‘Write it, and I'll read it here. Or bring the board nearer and show me.’ Femi nods. The tray is still on the board; nobody has moved the card."
        "Rosa offered a written answer or a view of the board."
        :after #("answer-called")
        :pattern "find a way with ?thing")

      (Beat "choose-card" "choose-written-reply" rosa.id
        "Rosa taps the ledge beside her. ‘A card there would be good. I can read it while I get the seedlings ready.’ You agree to write Femi's answer and bring it over. Femi points to the pencil on the stand. The card remains on the stand for now, and the tray remains on the board."
        "The visitor chose a written reply without moving the card."
        :after #("discuss")
        :group "reply-choice"
        :pattern "choose a written reply with ?thing")

      (Beat "card-written" "write-tray-answer" femi.id
        "You write ‘The tray fits on the board’ on the small card. Femi reads it over your shoulder. ‘That's what I meant,’ he says. The pencil makes a dark line against the pale card. You leave the card on the stand for a moment so the writing can be read before you carry it over."
        "The visitor wrote Femi's answer on the card."
        :after #("choose-card")
        :reveal #(#(writing card))
        :pattern "write the answer with ?thing")

      (Beat "card-moved" "carry-reply-card" rosa.id
        "You bring the card along the lane and set it on the ledge beside Rosa. It lies face up, with the words turned toward her. She holds her hand over one edge while the last of the cart goes by. Femi stays by the bench; the board and tray haven't come along with the card."
        "The visitor moved the written card to Rosa's ledge."
        :after #("card-written")
        :reveal #(#(card ledge))
        :pattern "carry the card to ?thing")

      (Beat "read-card" "read-reply-card" rosa.id
        "Rosa reads the card, then looks up at Femi. ‘It fits! Thank you. I can bring the seedlings out in their tray.’ She taps the words once. ‘I like having it here where I can read it again.’ Femi waves from the bench. The card stays on the ledge, and Rosa has not yet brought out the seedlings."
        "Rosa read and understood Femi's written answer."
        :after #("card-moved")
        :pattern "read the card with ?thing")

      (Beat "card-end" "finish-written-reply" femi.id
        "Femi calls, ‘I'll keep the board here for you.’ This time the cart is farther away, and Rosa hears him. She gives him a broad wave. The tray is still on the board at the bench; the little written answer is on her ledge. Femi smiles at the card. ‘Short enough for even my writing,’ he says."
        "The written reply remains on the ledge."
        :after #("read-card")
        :pattern "finish the written reply with ?thing")

      (Beat "choose-board" "choose-board-reply" rosa.id
        "Rosa points to the clear patch near the ledge. ‘I'd rather see the tray on the board myself. Can Femi bring it here?’ Femi says he can. You agree to help him clear the tray off first. The choice has not moved either object yet; the card is still blank on the stand."
        "The visitor chose to show Rosa the board without moving it yet."
        :after #("discuss")
        :group "reply-choice"
        :pattern "choose to show the board with ?thing")

      (Beat "clear-tray" "clear-board-tray" femi.id
        "You lift the empty tray off the board and set it on the clear patch. Femi keeps a hand on the board so it doesn't tip as the weight comes away. ‘Now I can bring it over without the tray sliding,’ he says. The card and pencil remain on their stand, untouched."
        "The visitor moved the tray from the board to the ground."
        :after #("choose-board")
        :reveal #(#(tray ground))
        :pattern "clear the tray with ?thing")

      (Beat "move-board" "bring-board-near" femi.id
        "Femi lifts the board from the bench. You walk beside him as he carries it to the clear patch near Rosa, then help him lower it flat. The board makes a soft sound against the ground. Rosa steps closer to look. The empty tray is still beside the board, not on it."
        "Femi and the visitor moved the board to the clear patch."
        :after #("clear-tray")
        :reveal #(#(board ground))
        :pattern "bring the board with ?thing")

      (Beat "place-tray" "show-tray-fit" rosa.id
        "You lift the tray and set it on the board again, this time where Rosa can see. She bends, looking at the wood showing around its edges. ‘Oh, yes. There's room for the whole tray.’ Femi points out the space at the ends. Rosa smiles at him; the answer has reached her without another shout."
        "The visitor placed the tray on the board for Rosa to see."
        :after #("move-board")
        :reveal #(#(tray board))
        :pattern "show the tray to ?thing")

      (Beat "board-end" "finish-board-reply" rosa.id
        "Rosa leaves the empty tray on the board while she gets ready to bring out the seedlings. ‘I thought I'd have to guess from your hands waving,’ she tells Femi. He laughs. ‘You'd have got a very odd size that way.’ The board and tray remain together on the clear patch; the card stays blank on the stand."
        "The tray remains on the board near Rosa."
        :after #("place-tray")
        :pattern "finish the board reply with ?thing")

      (Beat "heard-rosa" "recall-rosa-call" rosa.id
        "Rosa tells you what she called before the cart came between her voice and Femi. ‘I asked if the tray would fit on his board. I didn't ask him to fetch the mat.’ She gives a small shake of her head. ‘The wheels were louder than I thought. I could see his hand, but not what he'd heard.’"
        "Rosa recalled her first call."
        :after #("correct-call")
        :pattern "ask ?thing what she called")

      (Beat "board-detail" "recall-board-fit" femi.id
        "Femi holds his hands apart to show the space he saw beside the tray when you lined it up. ‘A little on each side, and more at the ends. I wouldn't have known that from looking at the tray alone.’ He smiles. ‘I like a real edge to look at better than a guess in the air.’"
        "Femi described the fit he saw earlier."
        :after #("measure")
        :pattern "ask ?thing about the fit")

      (Beat "mat-detail" "recall-mat-detail" rosa.id
        "Rosa rubs a finger over her sleeve. ‘The mat is tan coir, with a gray edge. Femi was right about the plain face. I mixed it up with my bag.’ She smiles at the mistake. The mat is kept at her home, and it wasn't brought out for this job. She wants the seedlings in their tray instead."
        "Rosa recalled the mat and accepted Femi's correction."
        :after #("mat-memory")
        :pattern "ask ?thing about the plain mat")

      (Beat "noise-detail" "recall-noisy-answer" femi.id
        "Femi makes a little rattling sound with his tongue. ‘That wheel came along just as I said yes. I saw Rosa's hands go up, so I knew she hadn't caught the words.’ He doesn't claim to know what she heard after that. ‘I should have waited for the cart, or found another way to show her.’"
        "Femi recalled the answer lost under the noise of the cart."
        :after #("answer-called")
        :pattern "ask ?thing about the noise")

      (Beat "corner-listen" "listen-at-corner" post
        "From the corner you can hear the cart grow quieter along the road. A bird calls once above the last clatter, and footsteps take its place. The turn joins Hazel Crescent to Clock Lane; it doesn't lead through Rosa's house. You can return along the lane to Rosa and Femi without carrying anything from the corner."
        "The visitor listened at the joining of the two streets."
        :after #("discuss")
        :pattern "listen beside ?thing")
    )
    :rooms [lane.id crescent.id home.id]
    :closed [home.id]
    :cast {rosa.id lane.id femi.id lane.id}
    :props {mat.id home.id
            ground lane.id
            bench lane.id
            stand lane.id
            ledge lane.id
            board bench
            tray ground
            card stand
            pencil stand
            writing None
            post crescent.id}
    :local {
      ground (Entity "feature" "the clear patch" #("patch")
        "A clear patch of ground beside the lane.")
      bench (Entity "feature" "the low bench" #("bench")
        "A low bench with a flat top.")
      stand (Entity "feature" "the card stand" #("stand")
        "A small stand beside Femi's bench.")
      ledge (Entity "feature" "Rosa's ledge" #("ledge")
        "A low ledge beside Rosa on the public lane.")
      board (Entity "feature" "Femi's board" #("board")
        "A broad, plain wooden board.")
      tray (Entity "feature" "the seed tray" #("tray")
        "A shallow, empty tray for Rosa's seedlings.")
      card (Entity "feature" "the small card" #("card")
        "A pale card with room for a short answer.")
      pencil (Entity "feature" "the pencil" #("pencil")
        "A pencil for writing on the card.")
      writing (Entity "feature" "the written answer" #("writing" "answer")
        "Dark pencil words: The tray fits on the board.")
      post (Entity "feature" "the corner post" #("post")
        "A post at the turn between the two streets.")}
    :fixtures [mat.id ground bench stand ledge board tray card pencil writing post]
    :open-holders {ground "on" bench "on" stand "on" ledge "on"
                   board "on" card "on"}
    :aliases {rosa.id #("rosa") femi.id #("femi") mat.id #("doormat" "mat")}
    :answers {"where is the mat" mat-place
              "where is the tray" tray-place
              "where is the board" board-place
              "where is the card" card-place
              "what did femi hear" heard-state
              "what does rosa know" reply-state
              "what is written on the card" writing-state}
    :village v))

(setv common
  #("ask femi what he heard"
    "what did femi hear"
    "tell rosa about the mistake"
    "compare the mat with femi"
    "where is the tray"
    "line up the tray with femi"
    "where is the tray"
    "judge the width with femi"
    "call the answer with femi"
    "find a way with rosa"))

(setv card-route
  #("choose a written reply with rosa"
    "where is the card"
    "what is written on the card"
    "write the answer with femi"
    "what is written on the card"
    "where is the card"
    "carry the card to rosa"
    "where is the card"
    "read the card with rosa"
    "what does rosa know"
    "finish the written reply with femi"))

(setv board-route
  #("choose to show the board with rosa"
    "where is the tray"
    "clear the tray with femi"
    "where is the tray"
    "where is the board"
    "bring the board with femi"
    "where is the board"
    "where is the tray"
    "show the tray to rosa"
    "where is the tray"
    "what does rosa know"
    "finish the board reply with rosa"))

(setv walkthroughs
  {"card-end" (+ common card-route)
   "board-end" (+ common board-route)})

(setv optional-walkthroughs
  {"card-end"
    (+ common
       #("ask rosa what she called"
         "ask femi about the fit"
         "ask rosa about the plain mat"
         "ask femi about the noise"
         "go to hazel crescent"
         "listen beside the corner post"
         "go to clock lane")
       card-route)
   "board-end"
    (+ common
       #("ask rosa what she called"
         "ask femi about the fit"
         "ask rosa about the plain mat"
         "ask femi about the noise"
         "go to hazel crescent"
         "listen beside the corner post"
         "go to clock lane")
       board-route)})
