"A borrowed scoop and a little seed on Cress Lane."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "fernwick-toot-seed-scoop")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      hal (v.fact "hal-amin")
      toot (v.fact "fernwick-toot")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane"))

(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.one "owner") sam.id)))
(assert (and (scoop.allowed? "lend" sam.id)
             (scoop.allowed? "shift" sam.id)))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")))
(assert (and (= (toot.one "owner") sam.id)
             (in sam.id (hal.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("fernwick-toot-seed-scoop" "sam-flint" "lake-flint"
                     "hal-amin" "fernwick-toot" "fernwick-23-cress-lane"
                     "cress-lane")
      tray "scoop-loan-tray"
      sheet "scoop-loan-sheet"
      seed "scoop-loan-seed"
      mat "scoop-loan-mat"
      packet "scoop-loan-packet"
      tin "scoop-loan-tin"
      landing "scoop-loan-landing"
      stone "scoop-loan-stone")

(defn scoop-place [w]
  (at-item w scoop.id))

(defn seed-place [w]
  (at-item w seed))

(defn prediction [w]
  (cond
    (in "test-paper" w.story)
      "You thought the paper would hold all the seed when Lake tipped it. The seed slid onto the mat instead."
    (in "predict-paper" w.story)
      "You think the paper will hold all the seed when Lake tips it. The test is still to come."
    True
      "You haven't made a prediction about the paper yet."))

(defn loan-state [w]
  (cond
    (in "return-scoop" w.story)
      "Sam has the scoop back. Hal's loan ended before the seed was packed."
    (in "borrow-end" w.story)
      "Sam let the loan run a little longer, then set the returned scoop on the landing place."
    (in "extend-loan" w.story)
      "Sam has agreed to a little more time with the scoop, until the seed is in the tin."
    (in "choose-extension" w.story)
      "You chose to ask for more time. Sam hasn't agreed yet."
    (in "choose-return" w.story)
      "You chose to return the scoop now. It hasn't been handed back yet."
    True
      "Hal borrowed the scoop from Sam. Sam wants it back now, before the seed is packed."))

(defn paper-state [w]
  (cond
    (in "fill-packet" w.story)
      "The folded paper carried the seed into the packet."
    (in "slide-seed" w.story)
      "The seed is on the folded paper, ready for the packet."
    (in "fold-paper" w.story)
      "The paper is folded into a shallow trough; the seed is still on the mat."
    (in "test-paper" w.story)
      "The flat paper let the seed slide onto the mat."
    True
      "The paper is flat, with the seed resting on it."))

(defn sam-plan [w]
  (cond
    (in "borrow-end" w.story)
      "Sam has the scoop back on the landing place and plans to take it home for Toot."
    (in "return-scoop" w.story)
      "Sam has the scoop back and plans to take it home for Toot."
    (in "extend-loan" w.story)
      "Sam will wait until the seed is in the tin, then take the scoop back for Toot."
    True
      "Sam wants the scoop back now so they can take it home for Toot."))

(setv story-type
 (connected-story
  "Lake Tips the Paper"
  lane.id
  "A little pile of seed runs toward the edge of a sheet of paper. Lake catches the sheet just in time. On the tray beside it is Toot's red seed scoop. Hal borrowed it from Sam for this job, but Sam has come for it before the seed is packed. A mat lies below the tray; a packet and a tin wait beside the scoop. Toot is at home."
  "Help with the seed and settle when Sam gets the borrowed scoop back."
  {"paper-end" #("seed-in-packet" "The seed stays visible in its packet while Sam holds the scoop.")
   "borrow-end" #("seed-in-tin" "The seed stays visible in the tin, and the scoop rests on the landing place.")}
  #(
    (Beat "notice" "notice-split" lake.id
     "Lake holds the paper by two corners. The seed makes a dry little hiss as it shifts. ‘I thought this would be easy,’ they say. ‘Hal wants the seed packed for planting, and I want to see it all go in.’ A small split has opened at one edge of the paper, but the seed hasn't fallen through it."
     "Lake noticed the split before the seed fell."
     :pattern "spot the split with ?thing")

    (Beat "predict-paper" "predict-paper" lake.id
     "You point to the flat paper and predict that it will hold all the seed when Lake tips it. Lake looks at the split, then at the low edge nearest the mat. ‘All of it? Even that little bit?’ They don't sound sure. Hal watches too, with his hand beside the tray rather than under the paper."
     "You predicted that the flat paper would hold the seed."
     :after #("notice")
     :pattern "predict the paper with ?thing")

    (Beat "test-paper" "test-paper" lake.id
     "Lake tips the paper just a little. The seed doesn't go through the split; it runs straight off the low edge and falls with a patter onto the mat. ‘Oh! I was watching the wrong place,’ Lake says. Your prediction was wrong too. The paper stays on the tray, and the little pile is now on the mat below."
     "The seed slid off the flat paper onto the mat."
     :after #("predict-paper")
     :reveal #(#(seed mat))
     :pattern "test the paper with ?thing")

    (Beat "call-sam" "call-sam" sam.id
     "You call Sam's attention to the seed. They crouch beside the mat, their voice warm but quick. ‘I lent Hal Toot's scoop for this. I need it back now so I can take it home for Toot.’ Hal glances at the red tin scoop. ‘I haven't finished. I thought the paper would do the last bit.’"
     "Sam asked for the borrowed scoop back before Hal finished."
     :after #("test-paper")
     :pattern "call ?thing to the mat")

    (Beat "compare" "compare-ways" lake.id
     "Lake points first at the paper, then at the scoop. ‘Could we fold the paper so the seed has sides? Or could we ask Sam for a little more time?’ Hal likes the scoop; Lake wants to try the fold. Sam waits for your choice. Neither the seed nor the scoop moves while you consider it."
     "Lake proposed a folded paper or a longer loan."
     :after #("call-sam")
     :pattern "compare the ways with ?thing")

    (Beat "choose-return" "choose-return" sam.id
     "You tell Sam you would rather return the scoop now and try the folded paper. ‘All right,’ they say. Lake presses the paper with a fingertip, already thinking about the fold. Hal looks at the seed on the mat. The scoop is still on the tray; choosing to return it hasn't put it in Sam's hand."
     "You chose to return the scoop and try paper."
     :after #("compare") :group "scoop-choice"
     :pattern "choose the paper with ?thing")

    (Beat "return-scoop" "return-scoop" sam.id
     "You lift the red scoop from the tray and give it to Sam. They curl their hand around its firm grip. ‘Thanks. I'll take it home for Toot.’ Hal watches the scoop leave the tray, then looks at the flat paper. Lake makes a small line in the air with a finger. ‘A fold here, I think.’"
     "You returned the actual scoop to Sam."
     :after #("choose-return")
     :reveal #(#(scoop.id sam.id))
     :pattern "return the scoop to ?thing")

    (Beat "fold-paper" "fold-paper" lake.id
     "You bring the paper down beside the seed and fold its long sides up. Lake holds one end while you press the lines with your thumbs. The split stays near the top of one side, away from the shallow middle. ‘It looks like a little boat,’ Lake says. The seed remains on the mat for now."
     "You folded the paper into a shallow trough beside the seed."
     :after #("return-scoop")
     :reveal #(#(sheet mat))
     :pattern "fold the paper with ?thing")

    (Beat "slide-seed" "slide-seed" lake.id
     "You hold the folded paper against the mat. Lake gently pushes the seed into its shallow middle with the side of their hand. This time the raised sides keep the little pile together. A few seeds tap against the paper, but none leave it. Hal brings the packet closer with his eyes fixed on the open end."
     "You and Lake moved the seed onto the folded paper."
     :after #("fold-paper")
     :reveal #(#(seed sheet))
     :pattern "slide the seed with ?thing")

    (Beat "fill-packet" "fill-packet" lake.id
     "You lift the folded paper and guide its end over the open packet on the tray. Lake steadies the packet. The seed runs down the middle and into it with a soft patter. Lake peers inside. ‘There! The sides did it.’ Hal smiles, though he keeps the packet open so everyone can see the seed."
     "You tipped the seed from the folded paper into the packet."
     :after #("slide-seed")
     :reveal #(#(seed packet))
     :pattern "fill the packet with ?thing")

    (Beat "paper-end" "finish-paper" lake.id
     "Lake draws a tiny boat in the air again. ‘It didn't need to float,’ they say, pleased. Hal leaves the open packet on the tray for a moment and looks inside with them. Sam holds the scoop, ready to take it home. You lay the folded paper beside the mat, its split still plain to see."
     "The seed is in the packet and Sam holds the scoop."
     :after #("fill-packet")
     :reveal #(#(sheet lane.id))
     :pattern "finish the paper job with ?thing")

    (Beat "choose-extension" "choose-extension" sam.id
     "You tell Sam you want to ask for a little more time with the scoop. Hal looks up at once. ‘Just long enough to get the seed into the tin,’ he says. Sam looks from the mat to the scoop but doesn't answer yet. The scoop remains on the tray; your choice alone hasn't changed the loan."
     "You chose to ask Sam for a longer loan."
     :after #("compare") :group "scoop-choice"
     :pattern "choose more time with ?thing")

    (Beat "extend-loan" "extend-loan" sam.id
     "You ask Sam whether the loan can last until the seed is in the tin. They consider it, then nod. ‘Yes, a little longer. I'll wait here and take it back when you're done.’ Hal lets out a breath. Lake taps the rim of the tin and asks to see the seed go in. The scoop is still on the tray."
     "Sam agreed to wait until the seed is in the tin."
     :after #("choose-extension")
     :pattern "request the longer loan from ?thing")

    (Beat "scoop-seed" "scoop-seed" hal.id
     "With Sam's agreement, you lift the scoop and draw its round edge along the mat. Hal holds the mat flat while the seed runs into the red tin. ‘A smaller movement than I thought,’ he says. You set the scoop back on the tray with the seed inside it. Lake bends close enough to see the whole little pile."
     "You moved the seed from the mat into the borrowed scoop."
     :after #("extend-loan")
     :reveal #(#(seed scoop.id))
     :pattern "gather the seed with ?thing")

    (Beat "fill-tin" "fill-tin" hal.id
     "You tip the scoop over the open tin. The seed rattles in, and Hal turns the tin so Lake can see the bottom. ‘That's the lot,’ he says. You set the empty scoop back on the tray. Sam reaches toward it, then waits for you to finish showing Lake the seed before taking it back."
     "You tipped the seed from the scoop into the tin."
     :after #("scoop-seed")
     :reveal #(#(seed tin))
     :pattern "fill the tin with ?thing")

    (Beat "borrow-end" "finish-loan" sam.id
     "Sam takes the empty scoop from the tray and sets it on the little landing place beside them. ‘Back in my care,’ they say. ‘I'll take it home in a moment.’ Hal leaves the seed in the open tin. Lake looks from the red scoop to the tin and grins. ‘That was a very short longer time.’"
     "Sam took the scoop back and set it on the landing place."
     :after #("fill-tin")
     :reveal #(#(scoop.id landing))
     :pattern "finish the loan with ?thing")

    (Beat "toot-talk" "toot-talk" sam.id
     "Sam smiles at the name Toot. ‘It's a finch. The scoop is for its feed, and I want it at home when I need it.’ They point toward home, not toward the tray. ‘Toot isn't out here watching us.’ Lake gives a small chirp, and Sam answers with one that makes Hal laugh."
     "Sam spoke about Toot and the scoop's use."
     :after #("notice")
     :pattern "ask ?thing about toot")

    (Beat "scoop-talk" "scoop-talk" sam.id
     "Sam describes the scoop with a quick turn of their hand. ‘Red tin, a round edge, and a good grip. It belongs to me, so ask me about a loan.’ Hal says he did ask before borrowing it. Sam nods. ‘You did. I just came back before you thought you would be finished.’"
     "Sam described the scoop and the earlier loan."
     :after #("notice")
     :pattern "ask ?thing about the red scoop")

    (Beat "mat-talk" "mat-talk" lake.id
     "Lake points to the mat. ‘When the seed fell, it made a sound like rain on a roof. I thought the split would be the trouble, but it went over the edge.’ They run a finger along the edge of the mat without touching the seed. ‘I want to remember which way the paper was tipped.’"
     "Lake recalled the seed falling over the paper's edge."
     :after #("test-paper")
     :pattern "ask ?thing about the fall")

    (Beat "steady-mat" "steady-mat" lake.id
     "The corner of the mat lifts in a little breeze. You set the small stone from the tray on that corner, and Lake presses the other side flat. ‘Now it won't turn up while we're looking at it,’ they say. The stone stays on the mat. Hal moves his hand away and watches the corner settle."
     "You weighted the corner of the mat with the stone."
     :after #("test-paper")
     :reveal #(#(stone mat))
     :pattern "steady the mat with ?thing")

    (Beat "seed-talk" "seed-talk" hal.id
     "Hal rubs a little dust from his hands. ‘The seed is for planting. I borrowed the scoop to help get it into a container, and I thought the flat paper would hold it for a moment.’ He gives Lake a smile of apology. ‘You caught the paper first. I should have looked at that low edge too.’"
     "Hal explained the seed and admitted his mistake."
     :after #("test-paper")
     :pattern "ask ?thing about the seed")
   )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {sam.id lane.id lake.id lane.id hal.id lane.id}
  :props {scoop.id tray
          tray lane.id sheet tray seed sheet mat lane.id
          packet tray tin tray landing lane.id stone tray}
  :local {tray (Entity "feature" "the seed tray" #("tray")
                 "A small tray beside the mat.")
          sheet (Entity "feature" "the paper" #("paper" "sheet")
                  "A sheet of paper with a small split near one edge.")
          seed (Entity "feature" "the seed" #("seed" "seeds")
                 "A little pile of dry seed for planting.")
          mat (Entity "feature" "the mat" #("mat")
                "A mat spread beside the tray.")
          packet (Entity "feature" "the packet" #("packet")
                   "An open paper packet for the seed.")
          tin (Entity "feature" "the tin" #("tin" "seed tin")
                "An open tin for the seed.")
          landing (Entity "feature" "the landing place" #("landing place")
                    "A small clear place beside Sam.")
          stone (Entity "feature" "the small stone" #("stone")
                  "A small stone, heavy enough to hold a mat corner.")}
  :fixtures [scoop.id tray sheet seed mat packet tin landing stone]
  :open-holders {tray "on" sheet "on" mat "on" packet "in"
                 tin "in" scoop.id "in" landing "on"}
  :aliases {sam.id #("sam") lake.id #("lake") hal.id #("hal")
            scoop.id #("scoop" "red scoop")}
  :answers {"where is the scoop" scoop-place
            "where is the seed" seed-place
            "what did i predict" prediction
            "what happened to the paper" paper-state
            "what is the loan agreement" loan-state
            "what does sam need" sam-plan}
  :village v))

(setv common #("spot the split with lake"
               "predict the paper with lake"
               "test the paper with lake"
               "call sam to the mat"
               "compare the ways with lake")
      paper-route #("choose the paper with sam"
                    "return the scoop to sam"
                    "fold the paper with lake"
                    "slide the seed with lake"
                    "fill the packet with lake"
                    "finish the paper job with lake")
      loan-route #("choose more time with sam"
                   "request the longer loan from sam"
                   "gather the seed with hal"
                   "fill the tin with hal"
                   "finish the loan with sam")
      long-common #("spot the split with lake"
                    "ask sam about toot"
                    "ask sam about the red scoop"
                    "predict the paper with lake"
                    "what did i predict"
                    "test the paper with lake"
                    "where is the seed"
                    "ask lake about the fall"
                    "steady the mat with lake"
                    "ask hal about the seed"
                    "call sam to the mat"
                    "compare the ways with lake"))

(setv walkthroughs
  {"paper-end" (+ common paper-route)
   "borrow-end" (+ common loan-route)}
      optional-walkthroughs
  {"paper-end" (+ long-common paper-route)
   "borrow-end" (+ long-common loan-route)})
