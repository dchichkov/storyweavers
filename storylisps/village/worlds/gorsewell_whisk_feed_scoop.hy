"An answer nearly lost on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "gorsewell-whisk-feed-scoop")
      usha (v.fact "usha-patel")
      kiran (v.fact "kiran-patel")
      whisk (v.fact "gorsewell-whisk")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      road (v.fact "gorse-way")
      patch "whisk-reply-patch"
      tray "whisk-reply-tray"
      mat "whisk-reply-mat"
      sheet "whisk-reply-sheet")

(assert (and (= (scoop.one "owner") usha.id)
             (scoop.allowed? "shift" usha.id)
             (scoop.allowed? "lend" usha.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "hue") "red")
             (= (scoop.one "used-with") whisk.id)))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")
             (in usha.id (kiran.targets "parent"))))
(assert (and (= (get whisk.fields "species") "hen")
             (= (whisk.one "owner") usha.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("gorsewell-whisk-feed-scoop" "usha-patel" "kiran-patel"
                     "gorsewell-whisk" "gorsewell-23-well-steps"
                     "well-steps" "gorse-way"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn heard-by-usha [w]
  (cond
    (in "correct-usha" w.story)
      "Usha heard the promise clearly when you repeated it: the feed scoop isn't for chalk."
    (in "hear-usha" w.story)
      "Usha thought Kiran wanted to use the scoop for chalk. You haven't corrected her yet."
    True
      "You haven't asked Usha what she heard."))

(defn heard-by-kiran [w]
  (if (in "carry-reply" w.story)
    "You told Kiran that Usha remembers the promise and won't lend the feed scoop for chalk."
    "You haven't carried Usha's reply to Kiran yet."))

(defn scoop-permission [w]
  (cond
    (in "tray-scoop" w.story)
      "Usha lent you the scoop for the move to the tray. You have set it there; it is still hers."
    (in "lend-scoop" w.story)
      "Usha lent you the scoop to set on the tray. You're holding it for that move."
    (in "mat-scoop" w.story)
      "Usha moved her scoop to the mat herself. She hasn't lent it to you."
    (in "choose-mat" w.story)
      "Usha has agreed to move her scoop herself, but hasn't moved it yet."
    (in "choose-tray" w.story)
      "Usha is willing to lend you her scoop for the tray, but hasn't handed it over yet."
    True
      "The scoop is Usha's. She hasn't lent it to you."))

(defn sheet-story [w]
  (cond
    (in "lift-sheet" w.story)
      "Kiran took the sheet from the tray after Usha set the scoop on the mat."
    (in "save-sheet" w.story)
      "The sheet blew onto the patch. You rescued it and tucked an edge under the tray."
    (in "test-sheet" w.story)
      "Kiran tried the sheet on the tray, but the breeze carried it onto the patch."
    True
      "Kiran has a blank sheet. They haven't tried it on the tray."))

(defn promise-story [w]
  (if (in "hear-kiran" w.story)
    "Kiran remembers promising Usha not to use Whisk's feed scoop for chalk."
    "Kiran hasn't told you the promise yet."))

(setv story-type
 (connected-story
  "Kiran's Answer Through the Rattle"
  street.id
  "A cart rattles along Well Steps just as Kiran calls, ‘Not the scoop!’ Usha, a little way off, raises her hand as if she heard something else. She has brought Whisk's red feed scoop outside; Kiran has a blank sheet and a plan for a chalk drawing. Before Usha can answer, the cart makes a clatter so loud that neither of them can make out the other's words."
  "Find out what Kiran meant, carry a clear reply, and help make a place for the scoop."
  {"tray-end" #("scoop-on-tray"
                 "The scoop rests on the tray, and Kiran has a hand free to keep the sheet from blowing away.")
   "mat-end" #("scoop-on-mat"
                "The scoop rests on the mat. Kiran holds the sheet and has the tray free for a drawing.")}
  #(
   (Beat "hear-kiran" "hear-kiran" kiran.id
    "Kiran cups a hand round their mouth, then gives up shouting as the cart goes past. ‘I promised Usha I wouldn't use Whisk's feed scoop for chalk,’ they tell you. ‘I said not the scoop. I only wanted a place for my paper.’ Their blank sheet snaps in the breeze. They look toward Usha, who is waiting for an answer."
    "Kiran told you the promise and what they wanted."
    :pattern "catch ?thing at the curb")

   (Beat "hear-usha" "hear-usha" usha.id
    "Usha leans nearer to hear you over the last rattle of the cart. ‘I thought Kiran said they wanted the scoop for chalk,’ she says. ‘I was about to ask why, after our promise.’ She has the small red scoop in her hand. She hasn't offered it to anyone, but her answer will be wrong if she goes by what she thought she heard."
    "Usha described what she thought Kiran said."
    :after #("hear-kiran") :pattern "ask ?thing what she heard")

   (Beat "correct-usha" "correct-usha" usha.id
    "You repeat Kiran's words, including the small but important ‘not.’ Usha's face clears. ‘Oh! A place for paper, not a scoop for chalk. I did promise to keep Whisk's feed things separate.’ She glances toward Kiran. ‘Please tell them I remember. They may use the tray for paper; I won't lend the scoop for chalk.’"
    "Usha understood the promise and gave you a reply."
    :after #("hear-usha") :pattern "repeat the promise to ?thing")

   (Beat "carry-reply" "carry-reply" kiran.id
    "You carry Usha's answer along the pavement. Kiran listens without trying to shout across the road. ‘Good. I thought she'd forgotten, and she thought I had!’ They laugh, then hold up the blank sheet. ‘I'll try the tray. I haven't put any chalk on the paper yet, so it can still be kept clean for the scoop if Usha needs it.’"
    "Kiran heard Usha's reply and offered to try the tray."
    :after #("correct-usha") :pattern "carry the reply to ?thing")

   (Beat "test-sheet" "test-sheet" kiran.id
    "Kiran lays the sheet on the little tray, expecting its raised edge to hold the paper. A breeze lifts one corner at once. Before they can catch it, the sheet slides over the rim and lands on a clear patch beside the pavement. ‘I thought the edge was high enough,’ Kiran says. They crouch, watching the paper twitch again."
    "Kiran's first try left the sheet on the patch."
    :after #("carry-reply") :reveal #(#(sheet patch))
    :pattern "try the paper with ?thing")

   (Beat "save-sheet" "save-sheet" patch
    "You reach the sheet before the next breeze can carry it farther. The paper is dry, with a little grit on one edge. You brush that edge clean, lay the sheet on the tray, and tuck a corner under its rim. Kiran presses the other corner for a moment. When they let go, the paper stays. ‘That was quicker than chasing it,’ they say."
    "You rescued the sheet and secured it on the tray."
    :after #("test-sheet") :reveal #(#(sheet tray))
    :pattern "rescue the paper beside ?thing")

   (Beat "compare-rests" "compare-rests" kiran.id
    "Kiran points out Usha's dry mat beside the tray. Both are off the walking space. ‘The tray would hold the scoop on my clean paper, but then I can't draw there just yet,’ they say. ‘Or Usha could use the mat, and I could lift the paper again.’ They ask you to take the two ideas to Usha, who owns the scoop."
    "Kiran compared the tray and the mat."
    :after #("save-sheet") :pattern "compare the resting places with ?thing")

   (Beat "choose-tray" "choose-tray" usha.id
    "You suggest that Usha lend you the scoop so you can set it on the tray. Kiran is willing to wait before drawing. Usha considers the paper tucked under the rim and nods. ‘For that move, yes. The paper is still clean, and the scoop can rest there.’ She keeps the scoop in her hand while you make sure you understand her offer."
    "Usha chose to lend the scoop for a move to the tray."
    :after #("compare-rests") :group "rest-choice"
    :pattern "suggest the tray to ?thing")

   (Beat "lend-scoop" "lend-scoop" usha.id
    "You ask for the scoop, and Usha places its firm handle in your hand. The little tin scoop is light; its dull red surface is cool against your fingers. ‘Please set it on the clean paper,’ she says. ‘I still need it for Whisk's grain later.’ Kiran watches the paper rather than reaching for the scoop."
    "Usha lent you the actual feed scoop for the tray."
    :after #("choose-tray") :reveal #(#(scoop.id "pack"))
    :pattern "ask ?thing to lend the scoop")

   (Beat "tray-scoop" "tray-scoop" tray
    "You lower the scoop onto the blank sheet inside the tray. Its round edge settles without catching the paper, and the sheet stays under the rim. Usha releases a breath. Kiran puts a finger on the free corner, then removes it to test the hold. The paper stays where it is, with the red scoop resting in the middle."
    "You set Usha's scoop on the tray."
    :after #("lend-scoop") :carry #(scoop.id)
    :reveal #(#(scoop.id tray)) :pattern "settle the scoop on ?thing")

   (Beat "tray-kiran" "tray-kiran" kiran.id
    "Kiran bends to see the scoop on the paper. ‘I can wait to draw,’ they say. ‘The blank sheet helped after all, even if the tray didn't hold it by itself.’ They point to the tucked corner, not the scoop. Usha says she will take the scoop for Whisk when she is ready; Kiran doesn't need to move it."
    "Kiran saw the scoop on the secured paper."
    :after #("tray-scoop") :pattern "show the tray result to ?thing")

   (Beat "tray-end" "tray-end" usha.id
    "Usha looks at the tray and smiles at Kiran. ‘You kept your promise. I nearly answered the wrong question.’ Kiran grins. ‘And I nearly lost my paper.’ You step back from the tray. The scoop is still on the clean sheet, ready for Usha to collect, while Kiran waits beside it with a drawing in mind."
    "The scoop remains on the tray for Usha."
    :after #("tray-kiran") :pattern "finish the tray plan with ?thing")

   (Beat "choose-mat" "choose-mat" usha.id
    "You suggest that Usha set the scoop on her dry mat instead. Kiran could then lift the sheet and have the tray free for a drawing. ‘I'll move the scoop myself,’ Usha says. Kiran likes the sound of that, but waits for her to make the move. The scoop is still in Usha's hand; the mat is clear."
    "Usha chose to move the scoop herself to the mat."
    :after #("compare-rests") :group "rest-choice"
    :pattern "suggest the mat to ?thing")

   (Beat "mat-scoop" "mat-scoop" usha.id
    "Usha carries the scoop the short distance to the mat and sets it down with the handle toward her. The dry fabric gives under its rounded edge. ‘There,’ she says. ‘I can pick it up when I go back to Whisk.’ Kiran looks from the scoop to the tray, then waits for Usha to take her hand away."
    "Usha set her scoop on the mat."
    :after #("choose-mat") :reveal #(#(scoop.id mat))
    :pattern "ask ?thing to lay the scoop on the mat")

   (Beat "lift-sheet" "lift-sheet" kiran.id
    "Kiran eases the corner of the sheet from under the tray rim and lifts the paper with both hands. They keep a good grip this time. The tray is empty, and the scoop remains on Usha's mat. ‘Now I can use the tray for my drawing,’ Kiran says. They hold the paper against their coat while they find a place to stand."
    "Kiran lifted and holds the sheet."
    :after #("mat-scoop") :reveal #(#(sheet kiran.id))
    :pattern "free the paper with ?thing")

   (Beat "mat-usha" "mat-usha" usha.id
    "You point out the clear tray and the scoop on the mat. Usha checks them with a glance. ‘That gives Kiran the space they wanted, and I know where I left the scoop.’ She tells Kiran she is glad they asked before starting with the chalk. Kiran taps the sheet against their coat, keeping its corners together in the breeze."
    "Usha saw the separate places for scoop and paper."
    :after #("lift-sheet") :pattern "show the mat result to ?thing")

   (Beat "mat-end" "mat-end" kiran.id
    "Kiran turns the tray so its raised edge faces the breeze. ‘I'll hold the paper while I start,’ they say. Usha leaves the scoop on the dry mat for now and stands beside them. The cart has gone, and Kiran can speak without calling across its rattle. ‘Next time I'll wait until you can hear the not,’ they tell her."
    "The scoop remains on the mat; Kiran has the sheet."
    :after #("mat-usha") :pattern "finish the mat plan with ?thing")

   (Beat "about-whisk" "about-whisk" kiran.id
    "‘Whisk is our hen,’ Kiran says. ‘It likes grain, and Usha uses that little scoop for its feed.’ They spread their hands to show how small the scoop is. ‘I wanted something about that size for chalk once. Usha and I agreed to keep this one for Whisk instead, so I found another way to make my marks.’"
    "Kiran explained why the promise matters."
    :after #("hear-kiran") :pattern "ask ?thing about whisk")

   (Beat "about-scoop" "about-scoop" usha.id
    "Usha describes the scoop with the quick eye of a baker for a useful tool. ‘Tin, small, and light. The edge is round, and the handle sits firmly in my hand.’ She likes to wipe it after use. ‘The red makes it easy to pick out. I want it ready for Whisk's feed, not mixed up with drawing things.’"
    "Usha described her feed scoop and how she cares for it."
    :after #("hear-usha") :pattern "ask ?thing about the feed tool")

   (Beat "about-rattle" "about-rattle" usha.id
    "‘That cart made the word sound like its opposite,’ Usha says. She gives a low laugh, though she still looks a little surprised. ‘I caught scoop and chalk. I didn't catch not. If you'd only brought me half the sentence, I might have gone on thinking Kiran wanted to break our promise.’ She thanks you for bringing the whole thing."
    "Usha explained how she heard Kiran wrong."
    :after #("correct-usha") :pattern "ask ?thing about the rattle")

   (Beat "about-paper" "about-paper" kiran.id
    "Kiran says the sheet was blank when they tried it in the tray. ‘I wanted a flat place before I started. I thought the rim would do the holding for me.’ They show you a finger and thumb close together. ‘It only needed a little more hold. I didn't think of tucking a corner under until you did it.’"
    "Kiran explained the paper test."
    :after #("save-sheet") :pattern "ask ?thing about the paper test")
  )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {usha.id street.id kiran.id street.id}
  :props {scoop.id usha.id patch street.id tray street.id mat street.id sheet kiran.id}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                        "A clear patch beside the pavement.")
          tray (Entity "feature" "the small tray" #("tray")
                       "A little tray with a raised rim, set beside the walking space.")
          mat (Entity "feature" "the dry mat" #("mat")
                      "Usha's dry mat lies beside the tray.")
          sheet (Entity "feature" "the blank sheet" #("sheet" "paper")
                        "A blank sheet of paper for Kiran's drawing.")}
  :fixtures [scoop.id patch tray mat sheet]
  :open-holders {patch "on" tray "on" mat "on"}
  :aliases {usha.id #("usha") kiran.id #("kiran") scoop.id #("scoop" "feed scoop")}
  :answers {"where is the scoop" scoop-place
            "where is the sheet" sheet-place
            "what did usha hear" heard-by-usha
            "what did kiran hear" heard-by-kiran
            "who may handle the scoop" scoop-permission
            "what happened to the sheet" sheet-story
            "what was the promise" promise-story}
  :village v))

(setv common
  #("catch kiran at the curb"
    "what was the promise"
    "ask usha what she heard"
    "what did usha hear"
    "repeat the promise to usha"
    "what did usha hear"
    "what did kiran hear"
    "carry the reply to kiran"
    "what did kiran hear"
    "where is the sheet"
    "try the paper with kiran"
    "where is the sheet"
    "what happened to the sheet"
    "rescue the paper beside patch"
    "where is the sheet"
    "compare the resting places with kiran"))

(setv tray-route
  #("where is the scoop"
    "who may handle the scoop"
    "suggest the tray to usha"
    "where is the scoop"
    "who may handle the scoop"
    "ask usha to lend the scoop"
    "where is the scoop"
    "who may handle the scoop"
    "settle the scoop on tray"
    "where is the scoop"
    "who may handle the scoop"
    "show the tray result to kiran"
    "finish the tray plan with usha"))

(setv mat-route
  #("where is the scoop"
    "who may handle the scoop"
    "suggest the mat to usha"
    "where is the scoop"
    "who may handle the scoop"
    "ask usha to lay the scoop on the mat"
    "where is the scoop"
    "who may handle the scoop"
    "where is the sheet"
    "free the paper with kiran"
    "where is the sheet"
    "show the mat result to usha"
    "finish the mat plan with kiran"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "mat-end" (+ common mat-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common
                  #("ask kiran about whisk"
                    "ask usha about the feed tool"
                    "ask usha about the rattle"
                    "ask kiran about the paper test")
                  tray-route)
   "mat-end" (+ common
                 #("ask kiran about whisk"
                   "ask usha about the feed tool"
                   "ask usha about the rattle"
                   "ask kiran about the paper test")
                 mat-route)})
