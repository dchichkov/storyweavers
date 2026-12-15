"An outdoor welcome on Cress Lane."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "fernwick-31-cress-lane-doormat")
      home (v.fact "fernwick-31-cress-lane")
      lane (v.fact "cress-lane")
      joan (v.fact "joan-fox")
      ava (v.fact "ava-watt"))

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (not (mat.allowed? "shift" ava.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)
             (= (lane.attribute "access") "open")))
(assert (and (= (get joan.fields "pronouns") "she")
             (= (get ava.fields "pronouns") "she")))
(assert (in joan.id (ava.targets "neighbor")))

(setv entry-room lane.id
      anchor-facts #("fernwick-31-cress-lane-doormat"
                     "fernwick-31-cress-lane"
                     "cress-lane"
                     "joan-fox"
                     "ava-watt")
      sheet "cress-welcome-sheet"
      strip "cress-welcome-strip"
      crate "cress-welcome-crate"
      tray "cress-welcome-tray")

(defn sheet-place [w]
  (at-item w sheet))

(defn joan-place [w]
  (at-item w joan.id))

(defn mat-story [w]
  (if (.get w.story "doorway")
    "Ava found she could not see the mat from the lane. It is kept at 31 Cress Lane, and she left it there."
    "The tan coir mat is kept at 31 Cress Lane. Ava has no permission to shift it."))

(defn ava-plan [w]
  (cond
    (.get w.story "rethink")
      "Ava has given up stretching the sheet across the lane. The test showed her how readily it could slip into the path."
    (.get w.story "test-sheet")
      "Ava has seen the sheet slip. She has not yet decided what to do about her plan."
    (.get w.story "ask-ava")
      "Ava wants a surprise welcome with the sheet stretched across the lane."
    True
      "Ava has not yet explained her plan."))

(defn test-story [w]
  (cond
    (.get w.story "rescue")
      "The sheet slipped from the crate onto the paved strip during the test. You recovered it afterward."
    (.get w.story "test-sheet")
      "The sheet slipped from the crate onto the paved strip during the test."
    True
      "The sheet has not yet been tested on the crate."))

(defn sheet-marks [w]
  (cond
    (.get w.story "fold-sheet")
      "You drew a star on the sheet and folded it. The star is on the outside."
    (.get w.story "draw-star")
      "You drew a star on the sheet. It has not been folded."
    True
      "The sheet has no star yet."))

(defn welcome-plan [w]
  (cond
    (.get w.story "hand-over")
      "Joan has the sheet in her hand."
    (.get w.story "lift-sheet")
      "You have lifted the sheet for Joan, but have not handed it to her."
    (.get w.story "place-sheet")
      "The folded sheet rests on the shallow tray."
    (.get w.story "fold-sheet")
      "You have folded the sheet and are holding it; it is not on the tray yet."
    (.get w.story "choose-hand")
      "You offered to give Joan the sheet by hand. The offer did not move it."
    (.get w.story "choose-tray")
      "You offered to fold the sheet for the tray. The offer did not move it."
    (.get w.story "greet-joan")
      "Joan has invited you to choose a hand welcome or a folded welcome on the tray."
    True
      "Joan has not yet joined the welcome."))

(setv story-type
 (connected-story
  "Joan and the Runaway Welcome"
  lane.id
  "A sheet of paper slides across the paving outside 31 Cress Lane. Ava makes a grab and misses. A wooden crate and a shallow tray stand to one side, but the sheet has reached a strip of the public path. Joan is late coming out for their walk, and Ava's surprise welcome is at risk of getting away before Joan sees it."
  "Help Ava make a welcome for Joan without leaving it across the public path."
  {"hand-end" #("welcome-in-hand"
                 "Joan holds the welcome while she and Ava set off together.")
   "tray-end" #("welcome-on-tray"
                 "The folded welcome stays visible on the tray as Joan and Ava set off.")}
  #(
   (Beat "ask-ava" "ask-surprise" ava.id
    "Ava keeps one eye on the sheet. ‘I wanted Joan to come out and see a great big welcome,’ she says softly. ‘I thought I could stretch it across the lane while she was getting ready.’ She gives a quick, worried smile. ‘I didn't expect it to move before I even wrote on it. Can you catch that end?’"
    "Ava explained her first plan and asked for help with the sheet."
    :pattern "ask ?thing about the surprise")

   (Beat "catch-sheet" "catch-welcome" sheet
    "You catch the near edge before the sheet can travel any farther. It is wider than it looked from Ava's hand, and the paper makes a dry little sound as you lift it. You lay it flat on the wooden crate beside the path. Ava holds the far corner until it settles. The paved strip is clear again."
    "You moved the sheet from the paved strip to the crate."
    :after #("ask-ava") :reveal #(#(sheet crate))
    :pattern "catch ?thing before it blows")

   (Beat "mat-idea" "consider-mat" ava.id
    "Ava glances toward Joan's door. ‘Could the doormat hold one end? I thought it was outside, but I can't see it from here.’ She starts toward the front path, then stops. ‘It's Joan's home. I shouldn't go in and fetch things just because my paper won't stay still.’ She asks you to look from the lane with her."
    "Ava considered the mat but did not fetch or move it."
    :after #("catch-sheet")
    :pattern "consider the mat with ?thing")

   (Beat "doorway" "view-doorway" ava.id
    "From the public lane you and Ava can see the front path and the door, but not the mat. Ava admits that she only guessed it would be outside. ‘So much for my great idea for a weight,’ she says, with a small laugh at herself. She leaves the door alone. The crate and tray are still beside you, and the sheet remains on the crate."
    "Ava discovered that she could not see the mat from the lane."
    :after #("mat-idea")
    :pattern "view the doorway with ?thing")

   (Beat "test-sheet" "test-corner" sheet
    "You lift one corner of the sheet to show Ava how it might hang. A little air gets beneath it. Before either of you can catch the other side, the paper slides off the crate and lands on the paved strip. Ava reaches out too late. ‘Oh! I thought the crate would keep it still while we worked.’"
    "The sheet slipped from the crate onto the paved strip."
    :after #("doorway") :reveal #(#(sheet strip))
    :pattern "test the corner of ?thing")

   (Beat "rescue" "rescue-paper" sheet
    "You pick up the sheet by two corners and bring it back to the crate. Ava places her hands on the edges while you smooth the paper. A faint crease crosses one corner, but there is room for a large star in the middle. ‘I was watching the edge I held,’ she says. ‘I didn't see the other one go.’"
    "You recovered the sheet from the strip and returned it to the crate."
    :after #("test-sheet") :reveal #(#(sheet crate))
    :pattern "rescue ?thing from the strip")

   (Beat "rethink" "reconsider-welcome" ava.id
    "Ava looks from the crease to the open lane. ‘If a little lift sent it there, stretching it across the path is a bad idea. Someone could meet it before we did.’ She takes her hands off the edges slowly; the paper stays on the crate for now. ‘Let's make the welcome where it can stay to one side.’"
    "The slipping sheet made Ava change her mind about crossing the lane."
    :after #("rescue")
    :pattern "reconsider the welcome with ?thing")

   (Beat "arrival" "watch-arrival" ava.id
    "A door opens, and Joan comes down her front path in her boots. ‘Sorry I'm late,’ she calls. ‘I stopped to find my gloves and then found them in my pocket.’ Ava turns, too surprised to hide the sheet. Joan sees the crate and the blank paper. Her quick smile gives way to a curious look. ‘Is that for me?’"
    "Joan came out to the lane before the welcome was finished."
    :after #("rethink") :reveal #(#(joan.id lane.id))
    :pattern "watch for joan with ?thing")

   (Beat "greet-joan" "greet-quietly" joan.id
    "‘Welcome to our walk,’ Ava says. ‘There was meant to be more of a surprise.’ Joan laughs. ‘Finding you both here is plenty. Could we keep the welcome quiet? I like having something to look at, but I don't want a great shout in the lane.’ She suggests a star, then offers two places for the paper: her hand or the tray."
    "Joan asked for a quiet welcome and suggested a star."
    :after #("arrival")
    :pattern "greet ?thing quietly")

   (Beat "draw-star" "draw-star" sheet
    "You draw a large star in the middle of the sheet. One point is longer than the others. Joan leans close and says, ‘That one knows the way already.’ Ava laughs and carefully pats the paper on the crate. Joan says you can offer it to her by hand, or fold it with the star outside and leave it on the tray."
    "You drew Joan's star on the sheet."
    :after #("greet-joan")
    :pattern "draw a star on ?thing")

   (Beat "choose-hand" "choose-hand-welcome" ava.id
    "‘Let's give it to Joan by hand,’ you say. Ava asks Joan, who nods. ‘I'd like to carry it for the first part of our walk,’ Joan says. The sheet is still on the crate; nobody has lifted it yet. Ava moves back a little so you can reach both corners without leaning across her."
    "You chose to offer the sheet to Joan by hand."
    :after #("draw-star") :group "welcome-choice"
    :pattern "offer the hand welcome with ?thing")

   (Beat "lift-sheet" "lift-welcome" sheet
    "You lift the sheet from the crate, holding a corner in each hand. The long point of the star points toward Joan. The paper bends gently between your hands, but you keep it clear of the paving. Joan steps nearer and holds out her hands. ‘I can take it now,’ she says, ‘if you've finished showing me your fine star.’"
    "You lifted the sheet and hold it for Joan."
    :after #("choose-hand") :reveal #(#(sheet "pack"))
    :pattern "lift ?thing for joan")

   (Beat "hand-over" "hand-welcome" joan.id
    "You pass the sheet to Joan, who takes it by the two corners. She turns it a little to see the long point of the star. ‘I'll carry it this way,’ she says, holding it close rather than letting it spread across the path. Ava smiles at the picture. The crate is empty where the sheet had been."
    "You handed the sheet to Joan."
    :after #("lift-sheet") :carry #(sheet) :reveal #(#(sheet joan.id))
    :pattern "hand the welcome to ?thing")

   (Beat "hand-end" "begin-hand-walk" joan.id
    "Joan holds the paper close as Ava joins her on the clear side of the lane. ‘You both look as if you've been working hard,’ Joan says. Ava tells her about the paper's little trip, and Joan laughs at the thought of the long star taking a walk first. She thanks you and turns toward Ava, ready for their walk."
    "Joan kept the welcome in her hand for the walk."
    :after #("hand-over")
    :pattern "begin the hand welcome walk with ?thing")

   (Beat "choose-tray" "choose-tray-welcome" ava.id
    "‘Let's fold it for the tray,’ you say. Ava asks Joan, who nods. ‘Then I can see it before we go, and we don't have to carry a wide sheet,’ Joan says. The paper is still flat on the crate; your choice has not folded or moved it. Ava turns the empty tray so its open side faces you."
    "You chose to fold the sheet for the tray."
    :after #("draw-star") :group "welcome-choice"
    :pattern "offer the tray welcome with ?thing")

   (Beat "fold-sheet" "fold-welcome" sheet
    "You lift the sheet from the crate and fold its sides inward. Joan points out the long star point before it disappears, and you turn the paper so the star stays on the outside. The fold is a little uneven. ‘That's the side I like,’ Joan says. You hold the folded sheet while Ava steadies the tray."
    "You lifted and folded the sheet with the star outside."
    :after #("choose-tray") :reveal #(#(sheet "pack"))
    :pattern "fold ?thing for the tray")

   (Beat "place-sheet" "place-folded" ava.id
    "You set the folded sheet in the shallow tray. Ava releases the tray and the paper stays where you placed it, with Joan's star showing. Joan bends to see the long point, then straightens with a smile. The crate has room around the tray, and the paper is no longer in your hands or on the paved strip."
    "You placed the folded sheet on the tray."
    :after #("fold-sheet") :carry #(sheet) :reveal #(#(sheet tray))
    :pattern "settle the folded welcome with ?thing")

   (Beat "tray-end" "begin-tray-walk" joan.id
    "Joan gives the star one last look. ‘It can welcome us back, too,’ she says. Ava leaves the tray on the crate beside the path, and the two of them turn toward their walk. Joan asks whether the long star point was meant to be that way. ‘It is now,’ Ava says, and Joan's laugh follows them along the lane."
    "The folded welcome stayed visible on the tray."
    :after #("place-sheet")
    :pattern "begin the tray welcome walk with ?thing")

   (Beat "earlier-slip" "recall-slip" ava.id
    "‘I thought I had the sheet under control,’ Ava says. ‘I was holding one edge in my mind even when my hands weren't on it.’ She shows you with two fingers how the other edge rose during the test. ‘You caught it afterward. I'm glad you noticed where it went, because I was still looking at the crate.’"
    "Ava described what she saw during the earlier test."
    :after #("rescue")
    :pattern "recall the slipping paper with ?thing")

   (Beat "quiet-wish" "hear-quiet-wish" joan.id
    "Joan rubs a thumb over the edge of one glove. ‘A welcome doesn't have to be loud for me to know it's there,’ she says. ‘I like a chance to look before everyone starts talking.’ She smiles at Ava. ‘Though I do like hearing you laugh. I could hear that before I reached the end of my path.’"
    "Joan explained why she wanted a quiet welcome."
    :after #("greet-joan")
    :pattern "hear the quiet wish from ?thing")

   (Beat "mat-memory" "recall-mat" ava.id
    "Ava looks toward Joan's door, not toward the floor inside. ‘I was so sure about that mat, and I hadn't even seen it,’ she says. ‘I nearly based the whole welcome on a guess.’ Joan gives Ava a questioning look. Ava grins. ‘Don't be worried. We left your door alone, and we found another way to make the star stay.’"
    "Ava recalled her mistaken guess about the mat."
    :after #("greet-joan" "doorway")
    :pattern "recall the mat idea with ?thing")
   )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {ava.id lane.id joan.id home.id}
  :props {mat.id home.id
          sheet strip
          strip lane.id
          crate lane.id
          tray crate}
  :local {sheet (Entity "feature" "welcome sheet" #("sheet" "paper")
                        "A wide sheet of paper for Joan's welcome.")
          strip (Entity "feature" "paved strip" #("strip")
                        "A strip of the public path beside the crate.")
          crate (Entity "feature" "wooden crate" #("crate")
                        "A low wooden crate standing to one side of the path.")
          tray (Entity "feature" "shallow tray" #("tray")
                       "An open shallow tray on the crate.")}
  :fixtures [mat.id sheet strip crate tray]
  :open-holders {strip "on" crate "on" tray "in"}
  :aliases {ava.id #("ava") joan.id #("joan") mat.id #("doormat" "mat")}
  :answers {"where is the welcome sheet" sheet-place
            "where is joan" joan-place
            "what about the mat" mat-story
            "what did ava decide" ava-plan
            "what did the test show" test-story
            "what is on the sheet" sheet-marks
            "what is the welcome plan" welcome-plan}
  :village v))

(setv sheet-q "where is the welcome sheet"
      joan-q "where is joan"
      marks-q "what is on the sheet"
      plan-q "what is the welcome plan"
      common #("ask ava about the surprise"
               "where is the welcome sheet"
               "catch welcome sheet before it blows"
               "where is the welcome sheet"
               "consider the mat with ava"
               "view the doorway with ava"
               "what did the test show"
               "where is the welcome sheet"
               "test the corner of welcome sheet"
               "where is the welcome sheet"
               "what did the test show"
               "rescue welcome sheet from the strip"
               "where is the welcome sheet"
               "reconsider the welcome with ava"
               "where is joan"
               "watch for joan with ava"
               "where is joan"
               "greet joan quietly"
               "what is on the sheet"
               "draw a star on welcome sheet"
               "what is on the sheet")
      hand-route #("what is the welcome plan"
                   "offer the hand welcome with ava"
                   "what is the welcome plan"
                   "where is the welcome sheet"
                   "lift welcome sheet for joan"
                   "where is the welcome sheet"
                   "hand the welcome to joan"
                   "where is the welcome sheet"
                   "begin the hand welcome walk with joan")
      tray-route #("what is the welcome plan"
                   "offer the tray welcome with ava"
                   "what is the welcome plan"
                   "where is the welcome sheet"
                   "fold welcome sheet for the tray"
                   "where is the welcome sheet"
                   "what is on the sheet"
                   "settle the folded welcome with ava"
                   "where is the welcome sheet"
                   "begin the tray welcome walk with joan")
      extra #("recall the slipping paper with ava"
              "hear the quiet wish from joan"
              "recall the mat idea with ava"))

(setv walkthroughs
      {"hand-end" (+ common hand-route)
       "tray-end" (+ common tray-route)}
      optional-walkthroughs
      {"hand-end" (+ common extra hand-route)
       "tray-end" (+ common extra tray-route)})
