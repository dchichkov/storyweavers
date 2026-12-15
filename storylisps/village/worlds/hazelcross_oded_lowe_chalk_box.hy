"An edge of brown card sends a story around Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "oded-lowe-chalk-box")
      oded (v.fact "oded-lowe")
      deniz (v.fact "deniz-lowe")
      pio (v.fact "pio-kish")
      home (v.fact "hazelcross-27-cross-piece")
      road (v.fact "cross-piece")
      board "chalk-rumor-board"
      paper "chalk-rumor-paper")

(assert (= (box.one "owner") oded.id))
(assert (and (= (box.attribute "base") "card")
             (= (get box.fields "slot") "shelf")
             (= (box.one "kept-at") home.id)))
(assert (and (box.allowed? "take" oded.id)
             (box.allowed? "lend" oded.id)
             (box.allowed? "shift" oded.id)))
(assert (and (= (get oded.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (= (get pio.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in "long-paddock" (road.targets "joins"))
             (in deniz.id (pio.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("oded-lowe-chalk-box" "oded-lowe" "deniz-lowe"
                     "pio-kish" "hazelcross-27-cross-piece" "cross-piece"))

(defn box-place [w]
  (at-item w box.id))

(defn paper-place [w]
  (at-item w paper))

(defn pio-correction [w]
  (cond
    (in "correct-rumor" w.story)
    "Pio told Oded that he had not seen Deniz give the box away."
    (in "compare-edges" w.story)
    "Pio has seen how the paper edge could have led him to a mistake, but he has not yet corrected what he told Oded."
    (in "hear-rumor" w.story)
    "Pio repeated his story about the box. He has not corrected it yet."
    True
    "Pio has just called out that Deniz gave Oded's box away. He has not corrected it."))

(defn pio-sight [w]
  (+ "Earlier, Pio saw a brown edge in Deniz's hand and heard them say it went to the curb. He did not see a box given away. "
     (if (in "show-box" w.story)
       (+ (at-item w box.id) " " (at-item w paper))
       (if (in "show-paper" w.story)
         (+ "Deniz has shown the paper. " (at-item w paper))
         "Deniz has not yet shown him the folded paper."))))

(defn deniz-meaning [w]
  (if (in "show-paper" w.story)
    (+ "Deniz meant the folded paper had gone to the curb, not that the chalk box had been given away. "
       (at-item w paper))
    "Deniz has not yet explained which brown thing they meant."))

(defn permission-state [w]
  (cond
    (in "pass-pio" w.story)
    "Oded agreed to lend his box to Pio for the drawing, and the visitor has passed it to Pio."
    (in "pass-oded" w.story)
    "Oded agreed to have his box back, and the visitor has passed it to him."
    (in "choose-loan" w.story)
    "Oded agreed to lend the box to Pio for the drawing. The choice has not itself moved the box."
    (in "choose-return" w.story)
    "Oded agreed to have the box back. The choice has not itself moved the box."
    (in "offer-choice" w.story)
    "Oded has offered two ways to move his box: back to him, or to Pio for the drawing."
    True
    "Oded has not yet offered the visitor a choice about passing his box."))

(setv story-type
 (connected-story
  "Oded and the Brown Edge"
  road.id
  "‘Deniz gave Oded's chalk box away!’ Pio calls across the paving. Oded pulls his hands behind his back. Deniz stops beside a small board and says, ‘Pio, you said that once already.’ The wind lifts a corner of the folded paper in their hand. Oded wants to draw, but first he wants to know why Pio is so sure about his box."
  "Find out what Pio saw, then help Oded decide whose hands should hold his chalk box."
  {"return-end" #("box-with-oded" "Oded has his box in his own hand; the folded paper remains on the board.")
   "loan-end" #("box-with-pio" "Pio holds Oded's box for the drawing; the folded paper remains on the board.")}
  #((Beat "hear-rumor" "hear-rumor" pio.id
     "Pio's face goes red. ‘I heard Deniz say the brown thing went to the curb. I saw a brown edge in their hand, too. I told Oded the box had been given away, and then I said it again just now.’ He looks at Oded rather than at you. ‘I thought I was telling you something you needed to know.’"
     "Pio repeated his account and named what he heard and saw."
     :pattern "hear the rumor from ?thing")

    (Beat "show-paper" "show-paper" deniz.id
     "Deniz unfolds a little of the brown paper and lays it on the board. ‘This is what I brought to the curb. I said the brown thing had gone there because Oded asked where the paper was.’ A breeze lifts one corner; they smooth it with a palm. ‘I didn't say I had given his box to anybody.’"
     "Deniz showed the paper they meant."
     :after #("hear-rumor") :reveal #(#(paper board))
     :pattern "ask ?thing about the brown thing")

    (Beat "show-box" "show-box" oded.id
     "Oded brings his chalk box from behind his back and sets it beside the paper on the board. The box is small and oval, with a gray edge; the paper is folded to a narrow brown strip. ‘I had it all the time,’ he says quietly. ‘I didn't want to hand it over while everyone was talking about it.’"
     "Oded set his box on the board beside the paper."
     :after #("show-paper") :reveal #(#(box.id board))
     :pattern "invite ?thing to show the box")

    (Beat "compare-edges" "compare-edges" board
     "You lift the paper's folded edge beside the box, then lay it back on the board. From Pio's place the two edges look much alike, until you turn the paper and it opens with a soft crackle. ‘Oh,’ Pio says. ‘I saw the edge, not the whole thing. I made the rest up in my head.’"
     "The comparison showed Pio how he could have mistaken the paper."
     :after #("show-box") :pattern "compare the edges on ?thing")

    (Beat "correct-rumor" "correct-rumor" pio.id
     "Pio crouches so Oded can see his face. ‘I told you Deniz gave your box away. I didn't see that happen. I saw the edge of something brown and guessed it was the box. I'm sorry.’ Oded rubs one boot against the paving. ‘You sounded very sure,’ he says. ‘I was sure,’ Pio answers, ‘and I was wrong.’"
     "Pio corrected what he had told Oded."
     :after #("compare-edges") :pattern "ask ?thing to correct the story")

    (Beat "offer-choice" "offer-choice" oded.id
     "The board tips a little on the uneven paving. Oded steadies it with his boot. ‘I want to draw a big circle,’ he says. ‘You can pass my box back to me, or lend it to Pio for me while I choose a place to draw.’ Pio holds out an empty hand, then waits. The box stays on the board."
     "Oded offered to have his box returned or lent to Pio."
     :after #("correct-rumor") :pattern "ask ?thing how to move the box")

    (Beat "choose-return" "choose-return" oded.id
     "‘Back to you,’ you suggest. Oded nods and puts out his hand, palm up. ‘Then I can choose my chalk myself,’ he says. Pio moves his own hand away from the board without touching the box. Deniz keeps the paper from lifting in the breeze. For the moment the box is still beside it."
     "Oded agreed to have the box passed back to him."
     :after #("offer-choice") :group "box-destination"
     :pattern "choose to return the box to ?thing")

    (Beat "return-wish" "return-wish" oded.id
     "Oded points to a clear patch of paving. ‘I want the circle there, not right by the curb. I can carry my box over and choose a color when I get there.’ He curls his fingers, then opens them again. ‘It's light,’ he tells you. ‘You don't have to hold it with both hands.’"
     "Oded explained why he wants the box in his own hand."
     :after #("choose-return") :pattern "hear the drawing plan from ?thing")

    (Beat "pass-oded" "pass-oded" oded.id
     "You lift the small card box from the board and place it in Oded's waiting hand. His fingers close around the gray edge. He holds it close while he steps away from the tipping board; the folded paper stays where Deniz laid it. ‘Thank you,’ he says. ‘Now I can find the spot I wanted.’"
     "The visitor passed Oded's box to Oded."
     :after #("return-wish") :reveal #(#(box.id oded.id))
     :pattern "hand the box back to ?thing")

    (Beat "oded-voice" "oded-voice" oded.id
     "Oded looks up at Pio. ‘You can still watch me draw,’ he says. ‘I just want to hold my box.’ Pio smiles, a little carefully. ‘I'd like that. You can tell me where the circle goes, too.’ Oded takes a slow step toward the clear patch and checks that Pio can see it from there."
     "Oded invited Pio to watch while he holds his own box."
     :after #("pass-oded") :pattern "hear who can watch with ?thing")

    (Beat "return-end" "finish-return" oded.id
     "Oded stops at the edge of his chosen patch, his box in his hand. ‘A circle this big,’ he says, stretching both arms for a moment before holding the box close again. Pio steps back to make room. Deniz laughs softly at the size of the circle and asks whether it will have a door."
     "Oded is ready to draw with his box in hand."
     :after #("oded-voice") :pattern "start the circle with ?thing")

    (Beat "choose-loan" "choose-loan" oded.id
     "‘Pio could hold it while you find the place,’ you suggest. Oded thinks for a moment. ‘All right. Just for my drawing, Pio.’ Pio nods, but leaves his hands at his sides. The box is still on the board; Oded points at it and then at Pio, making the intended handoff plain."
     "Oded agreed to lend the box to Pio for the drawing."
     :after #("offer-choice") :group "box-destination"
     :pattern "choose to lend the box with ?thing")

    (Beat "loan-wish" "loan-wish" pio.id
     "‘I'll hold it until you ask for it,’ Pio tells Oded. ‘I won't open it to pick the colors for you.’ Oded points to a stretch of paving and begins to measure a circle with long steps. Pio keeps his hand ready, well clear of the paper. ‘It's your drawing,’ he adds."
     "Pio agreed to hold the closed box for Oded's drawing."
     :after #("choose-loan") :pattern "settle the loan with ?thing")

    (Beat "pass-pio" "pass-pio" pio.id
     "You lift Oded's box from the board and pass it to Pio. He receives it in both hands, then rests it in one palm. Oded watches the handoff from beside the clear patch and gives a quick nod. The folded paper remains on the board. ‘Ready when you want it,’ Pio says."
     "The visitor passed Oded's box to Pio with Oded's agreement."
     :after #("loan-wish") :reveal #(#(box.id pio.id))
     :pattern "hand the box across to ?thing")

    (Beat "loan-instruction" "loan-instruction" oded.id
     "Oded walks around the patch once more, holding his arms out to judge the width. ‘Here, please, Pio. And when I ask, let me choose the chalk.’ Pio comes to the edge of the patch with the box still in his hand. ‘I'll wait for you to ask,’ he says. Oded puts one boot where the circle should begin."
     "Oded showed Pio where he wants to draw."
     :after #("pass-pio") :pattern "mark the drawing place with ?thing")

    (Beat "loan-end" "finish-loan" pio.id
     "Pio stands at the edge of Oded's circle with the closed box in his palm. Oded stretches his arms wide to show Deniz how large he wants it. ‘Will it have a door?’ Deniz asks. ‘A very big one,’ Oded says. Pio moves back a step, leaving the clear patch for the drawing."
     "Pio holds Oded's box while Oded prepares to draw."
     :after #("loan-instruction") :pattern "wait for the drawing with ?thing")

    (Beat "edge-view" "edge-view" pio.id
     "Pio shows you where he stood when he saw the brown edge earlier: near the curb, with Deniz turned partly away from him. He holds two fingers a little way apart. ‘That's about all I could see. I didn't see a lid, or any chalk.’ He looks at his fingers and lets his hand fall."
     "Pio described the limited view he had earlier."
     :after #("hear-rumor") :pattern "ask ?thing about his view")

    (Beat "paper-purpose" "paper-purpose" deniz.id
     "‘Oded wanted a piece of paper to plan his circle,’ Deniz says. ‘The wind caught it, and I went after it. When I said it had gone to the curb, I meant where I'd found it.’ They smile at Oded. ‘The paper made a much shorter trip than Pio's story did.’"
     "Deniz explained why they had the paper."
     :after #("show-paper") :pattern "ask ?thing about the paper")

    (Beat "box-detail" "box-detail" oded.id
     "Oded traces an oval in the air with one finger. ‘My box is round at the edge, not square like that fold. It smells a bit like wood, too.’ He gives his nose a wrinkle. ‘You can't tell that from across the street.’ Deniz bends close enough to hear him and nods, without reaching for the box."
     "Oded described his box and the limits of a distant view."
     :after #("show-box") :pattern "ask ?thing about the box shape")

    (Beat "quiet-word" "quiet-word" deniz.id
     "Deniz speaks softly, so Oded need not speak over Pio's much louder voice. ‘When I heard the story, I wanted to say no straight away. But I also wanted to know what Pio thought he'd seen.’ They give Pio a small smile. ‘An edge was a real thing to see. A whole handoff was another matter.’"
     "Deniz distinguished Pio's view from his guess."
     :after #("compare-edges") :pattern "hear a quiet word from ?thing")

    (Beat "try-again" "try-again" pio.id
     "Pio tries his account again. ‘I saw a brown edge in Deniz's hand. I heard them say the brown thing went to the curb. I thought it was Oded's box, but I didn't know.’ He pauses. ‘That's not as exciting as saying a box was given away.’ Oded gives him a quick smile. ‘It's better,’ he says."
     "Pio told the account again without making his guess a fact."
     :after #("correct-rumor") :pattern "hear the account again from ?thing"))
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {oded.id road.id deniz.id road.id pio.id road.id}
  :props {box.id oded.id board road.id paper deniz.id}
  :local {board (Entity "feature" "the small board" #("board")
                  "A small board rests on the paving. There is room on it for the paper and the chalk box.")
          paper (Entity "feature" "the folded paper" #("paper")
                  "A piece of brown paper, folded to a narrow strip.")}
  :details {box.id "Oded's small oval box is made of brown card, with gray trim and a rounded edge."
            road.id "Cross Piece has pale paving, a low curb and an open view along the street."
            home.id "A brick home with blue trim stands by Cross Piece."}
  :aliases {oded.id #("oded") deniz.id #("deniz") pio.id #("pio")
            box.id #("chalk box" "box")}
  :fixtures [box.id board paper]
  :open-holders {board "on"}
  :answers {"where is odeds chalk box" box-place
            "where is the folded paper" paper-place
            "what has pio corrected" pio-correction
            "what did pio see" pio-sight
            "what did deniz mean" deniz-meaning
            "what has oded allowed" permission-state}
  :village v))

(setv common
 #("hear the rumor from pio"
   "where is the folded paper"
   "ask deniz about the brown thing"
   "where is the folded paper"
   "where is odeds chalk box"
   "invite oded to show the box"
   "where is odeds chalk box"
   "compare the edges on board"
   "ask pio to correct the story"
   "ask oded how to move the box"))

(setv walkthroughs
 {"return-end"
  (+ common #("choose to return the box to oded"
              "hear the drawing plan from oded"
              "where is odeds chalk box"
              "hand the box back to oded"
              "where is odeds chalk box"
              "hear who can watch with oded"
              "start the circle with oded"))
  "loan-end"
  (+ common #("choose to lend the box with oded"
              "settle the loan with pio"
              "where is odeds chalk box"
              "hand the box across to pio"
              "where is odeds chalk box"
              "mark the drawing place with oded"
              "wait for the drawing with pio"))})

(setv optional-walkthroughs
 {"return-end"
  (+ common #("ask pio about his view"
              "ask deniz about the paper"
              "ask oded about the box shape"
              "hear a quiet word from deniz"
              "hear the account again from pio"
              "choose to return the box to oded"
              "hear the drawing plan from oded"
              "where is odeds chalk box"
              "hand the box back to oded"
              "where is odeds chalk box"
              "hear who can watch with oded"
              "start the circle with oded"))
  "loan-end"
  (+ common #("ask pio about his view"
              "ask deniz about the paper"
              "ask oded about the box shape"
              "hear a quiet word from deniz"
              "hear the account again from pio"
              "choose to lend the box with oded"
              "settle the loan with pio"
              "where is odeds chalk box"
              "hand the box across to pio"
              "where is odeds chalk box"
              "mark the drawing place with oded"
              "wait for the drawing with pio"))})
