"A rehearsal cue at the public loading step."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shop (v.fact "hazel-stage-store") road (v.one shop.id "street") step (v.fact "hazel-stage-store-loading-step") mat (v.fact "hazel-stage-store-loading-step-grip-mat") femi (v.fact "femi-blake") deniz (v.fact "deniz-lowe") oded (v.fact "oded-lowe")
 card "step-cue-card" board "step-cue-board" stage "step-cue-speaking-place" listen "step-cue-listening-place" box "step-cue-box" spoken-note "step-cue-spoken-note" hand-note "step-cue-hand-note" stand-note "step-cue-stand-note" practice "step-cue-practice")
(setv rehearsal "step-borrowed-bird-lines" bird "step-paper-bird"
      gate "step-paper-gate" far-rest "step-bird-far-rest" ready-note "step-bird-ready-note"
      wait-note "step-bird-wait-note" cross-note "step-bird-cross-note")
(assert (= "staff" (get shop.fields "access")))
(assert (= "public" (get step.fields "access")))
(assert (shop.allowed? "manage" femi.id))
(assert (in deniz.id (shop.targets "workers")))
(assert (= deniz.id (oded.one "parent")))
(assert (= shop.id (mat.one "owner")))
(assert (mat.allowed? "shift" femi.id))
(assert (not (mat.allowed? "take" oded.id)))
(defn cue-answer [w] (cond (in "read-permission" w.story) "Nell's line leaves the choice to Oded." (in "finish-stand" w.story) "Oded read the actual cue in Lena's tested stand and began his line while Deniz kept both hands free." (in "finish-hand" w.story) "Deniz held the actual cue card for Oded, who read it and began his line." (in "finish-spoken" w.story) "Deniz spoke the agreed word and Oded began his line after hearing it." True "The group has not completed the chosen cue."))
(defn bird-answer [w]
 (cond
  (in "finish-bird-cross" w.story) "Oded heard both lines and chose to move the bird across the gate."
  (in "finish-bird-wait" w.story) "Oded heard both lines and chose to leave the bird at the gate."
  (in "choose-bird-cross" w.story) "Oded is ready. The bird is still at the gate."
  (in "read-permission" w.story) "Deniz read Nell's words. The bird waits and Oded has yet to choose."
  (in "read-opening" w.story) "Oded read the opening. The bird waits for the second line."
  (in "choose-bird" w.story) "The bird is at the gate. Both lines are still to come."
  True "They have yet to set out the paper bird."))
(defn test-answer [w] (cond (in "test-hand" w.story) "Oded heard the spoken word and read the held card from his speaking place; the two tests used the actual positions." (in "test-voice" w.story) "Oded heard the spoken word from his speaking place; the held card has not yet been tested." True "The group has not yet tested a cue from both positions."))
(defn stand-answer [w] (if (in "test-spare" w.story) "Lena's spare stand held the actual cue card on the checked step surface, and Oded read it from his speaking place." "The spare stand has not been tested with this card and step."))
(setv base (connected-story "When the Cue Arrives" road.id
 "Femi and Deniz are helping Oded rehearse a short line outside the Hazel Stage Store. Oded wants a clear signal for when to begin. The Loading Step is public, but the store is staff space. They will test a spoken word and a held card from their actual positions before Oded chooses how to start."
 "Try two cues from the actual places, agree a signal, and perform the short line."
 {"finish-spoken" #("finish-spoken" "Oded begins after Deniz says the agreed word.") "finish-hand" #("finish-hand" "Oded begins after reading the card held by Deniz.")}
 #(
 (Beat "ask-femi" "ask-femi" femi.id
 (+ "Femi manages the stage store at " (get shop.fields "address") ". He can bring their rehearsal items to the public Loading Step while the staff store remains closed. ‘The line is Oded's,’ he says. ‘We need a signal he can actually hear or see from the place where he will stand.’ Deniz agrees to try the signal rather than assuming it will reach him.")
 "Femi offers the public step for an actual cue test; the store stays closed." :pattern "ask ?thing about the rehearsal")
 (Beat "ask-oded" "ask-oded" oded.id
 "Oded says he knows the short line but is unsure when the others want him to begin. ‘If someone says a word while I am looking away, I might think it was part of their talking,’ he says. Deniz offers either a particular spoken word or a card with START written clearly. Oded asks to test both before choosing, and Femi says they can use the same line each time."
 "Oded wants an agreed cue and will test a spoken word and a card." :after #("ask-femi") :pattern "ask ?thing about the cue")
 (Beat "visit-step" "visit-step" femi.id
 "Femi takes Deniz and Oded to the public Loading Step. The store's grip mat remains at its shelf; Femi may shift it for the store, but Oded cannot take it. Femi checks the clear stone step and sets two small marks: one for Oded to speak from and one for Deniz to give a cue. A visitor can watch from the side without blocking the staff doorway."
 "The public step has two rehearsal positions; the staff grip mat stays on its shelf." :after #("ask-oded") :pattern "visit the step with ?thing" :reveal #(#(femi.id step.id) #(deniz.id step.id) #(oded.id step.id) #(stage step.id) #(listen step.id) #(board step.id)))
 (Beat "check-path" "check-path" femi.id
 "Femi walks the route past the two marks while Deniz stands at the cue place. The path and the staff door remain clear. Oded moves to his speaking place and turns to face the cue place. He can see Deniz without leaning across the doorway. Femi says any later chair, card, or stand must stay on the checked side of the path, and the actual arrangement needs another look before they begin."
 "The speaking and cue places leave the path and door clear." :after #("visit-step") :pattern "check the rehearsal path with ?thing" :reveal #(#(oded.id stage) #(deniz.id listen)))
 (Beat "agree-word" "agree-word" deniz.id
 "Deniz asks Oded to choose a word that will not be confused with their ordinary talk. Oded chooses READY. Deniz agrees to say it once, then wait for Oded's line rather than say the line for him. They practice the order without using the actual positions: READY, a pause, then Oded begins. Femi asks them to test the sound from their marks before relying on it."
 "Oded and Deniz agree on READY followed by a pause for Oded's line." :after #("check-path") :pattern "agree the word with ?thing")
 (Beat "test-voice" "test-voice" deniz.id
 "Deniz stands at the cue mark and says READY once. Oded, at the speaking mark, repeats the word and then says his short line. Femi listens from the side and checks they did not have to move into the path. Oded says he heard this particular call from these two places; he does not claim every word would carry from anywhere on the step."
 "Oded heard READY from the actual cue place and began his line." :after #("agree-word") :pattern "test the spoken cue with ?thing" :reveal #(#(practice stage)))
 (Beat "make-card" "make-card" femi.id
 "Femi writes START in large letters on a separate card. Oded reads the word from close up before they test it at a distance. The card is their rehearsal item, not the store's grip mat or a staff marker. Deniz will hold it at the cue place, and Oded will say exactly what he can read from his speaking place. The card does not promise that a signal is visible until that check happens."
 "The separate cue card says START and is ready for a position test." :after #("test-voice") :pattern "make the cue card with ?thing" :reveal #(#(card femi.id)))
 (Beat "test-hand" "test-hand" deniz.id
 "Deniz holds the actual START card at the cue place, facing Oded. From his speaking mark he reads START and begins his line. Femi checks Deniz's arm and the card stay clear of the path. Deniz says this method works, but it uses one hand during the cue. Oded points out that they might prefer their hand free for a later rehearsal; for this short test, holding it is possible."
 "Oded read the held actual card and began his line from the speaking place." :after #("make-card") :pattern "test the held card with ?thing" :reveal #(#(card deniz.id)))
 (Beat "discuss-cue" "discuss-cue" oded.id
 "Oded compares the tested signals. He heard READY when Deniz spoke from the cue mark; he read START when Deniz held the card at that same place. Deniz can hold the card for this short line, or keep both hands free and say the word. Femi says either method needs the same pause for Oded to begin. Oded chooses which signal he wants the others to use."
 "Both local cues were tested, and Oded can choose which starts his line." :after #("test-hand") :pattern "discuss the cues with ?thing")
 (Beat "choose-spoken" "choose-spoken" oded.id
 "Oded chooses the spoken word. Deniz puts the card on the side board and agrees to say READY once from the checked cue place. Femi writes the word and the pause on a note, so no one starts the line in Oded's place. Oded remains at the speaking mark and says he is ready to try the agreed signal."
 "The card is on the side board and Deniz will use the spoken word." :after #("discuss-cue") :group "choice" :pattern "choose the spoken cue with ?thing" :reveal #(#(card board) #(spoken-note board)))
 (Beat "finish-spoken" "finish-spoken" deniz.id
 "Deniz says READY once and waits. Oded hears it from the speaking mark and says his line. Femi confirms the cue came before the line and that the path remained clear. The START card stays on the side board; it was tested but was not used as the final signal. Oded can point to the note and repeat the agreed order later."
 "Deniz spoke the chosen word and Oded gave his line." :after #("choose-spoken") :group "ending" :pattern "finish the spoken cue with ?thing")
 (Beat "choose-hand" "choose-hand" oded.id
 "Oded chooses the held card. Deniz takes the actual START card and stands at the checked cue place. Femi writes HOLD THE CARD, THEN WAIT on a note beside the board; the spoken READY is not part of this plan. Deniz agrees to keep the card facing Oded until he begins and to lower it afterward. The path remains clear of the raised arm."
 "Deniz holds the actual cue card at the checked place." :after #("discuss-cue") :group "choice" :pattern "choose the held cue with ?thing" :reveal #(#(card deniz.id) #(hand-note board)))
 (Beat "finish-hand" "finish-hand" deniz.id
 "Deniz holds the START card toward Oded and waits. Oded reads it from his speaking mark and gives his line. Deniz lowers the card after he begins, while Femi confirms the checked path is still clear. The card stays with Deniz, and the note records that the signal was the held card rather than a spoken word."
 "Oded read the held card and gave his line; Deniz keeps the card." :after #("choose-hand") :group "ending" :pattern "finish the held cue with ?thing")
 (Beat "ask-mat" "ask-mat" femi.id
 "Oded asks whether the shop's grip mat could hold the cue card. Femi explains that the mat belongs to the store and is kept on the Loading Step shelf for its own use. He may move it for store work, but Oded may not take it. They leave it in place and use a separate card and board. No one needs to remove a safety item to rehearse a line."
 "The store mat stays on its shelf and is not used as a card holder." :after #("visit-step") :pattern "ask ?thing about the mat")
 (Beat "ask-word" "ask-word" oded.id
 "Oded repeats why he chose READY: it is a separate word before his line, and Deniz will say it once and then wait. He asks whether anyone will correct him if he takes a moment. Deniz says the pause is part of the plan; they will not begin his line for him. Femi says an agreed signal can be short while still leaving room for the person receiving it."
 "The spoken cue includes a pause so Oded can begin his own line." :after #("agree-word") :pattern "ask ?thing about the word")
 (Beat "ask-sound" "ask-sound" femi.id
 "Femi describes the spoken test: Deniz said READY from the cue mark, Oded repeated it from the speaking mark, and then he said the line. They did not try every place on Hazel Crescent or measure every possible sound. Oded says the call was clear to him here. Femi agrees that another arrangement would need another check, if people move their marks."
 "The sound test applies to these places and this particular call." :after #("test-voice") :pattern "ask ?thing about the sound")
 (Beat "ask-card" "ask-card" oded.id
 "Oded reads START on the actual card again and points to its large letters. He says he can tell it from the blank back when Deniz faces it toward him. Femi asks Deniz to keep the card steady long enough for Oded to read before lowering it. The card is a signal, not the line itself; Oded still chooses when to begin after seeing it."
 "The card shows START and must face Oded long enough to be read." :after #("test-hand") :pattern "ask ?thing about the card")
 (Beat "ask-path" "ask-path" femi.id
 "Femi checks the side board and both marks against the clear route. The cue card can be held or placed on the board without blocking the staff door. If someone brings a separate stand, he will check its base on the actual step rather than moving the store's grip mat. Deniz agrees that any new arrangement must also let Oded see the actual cue."
 "Any new stand would need a local surface and sight check." :after #("test-hand") :pattern "ask ?thing about the path")
 (Beat "ask-choice" "ask-choice" deniz.id
 "Deniz asks Oded which signal he prefers for this rehearsal. Oded says hearing and seeing both worked in their tests, but they are different actions for Deniz: one uses a spoken word, the other a hand. Deniz agrees to follow his choice and wait for him to start. Femi keeps the rehearsal places unchanged while the group decides."
 "The choice changes how Deniz gives the cue while preserving Oded's turn." :after #("discuss-cue") :pattern "ask ?thing about the choice")
 ) :rooms [road.id shop.id step.id] :closed [shop.id] :cast {femi.id road.id deniz.id road.id oded.id road.id}
 :props {mat.id step.id card None board None stage None listen None box None spoken-note None hand-note None stand-note None practice None
         bird None gate None far-rest None ready-note None wait-note None cross-note None}
  :local {bird (Entity "feature" "the paper bird" #("paper bird") "Oded's paper bird for the two lines.")
         gate (Entity "feature" "the paper gate" #("paper gate") "The gate where the bird waits at the start.")
         far-rest (Entity "feature" "the rest across the gate" #("far rest") "A place across the paper gate.")
         ready-note (Entity "feature" "Oded's ready mark" #("ready mark") "Oded said he is ready to move the bird.")
         wait-note (Entity "feature" "the bird wait note" #("bird note") "BOTH LINES READ. ODED LEFT THE BIRD WAITING AT THE GATE.")
         cross-note (Entity "feature" "the bird move note" #("bird note") "BOTH LINES READ. ODED MOVED THE BIRD ACROSS THE GATE.")
         card (Entity "item" "START cue card" #("cue card" "card") "A separate card with START in large letters.") board (Entity "feature" "side rehearsal board" #("board") "A small board clear of the loading path for rehearsal items.") stage (Entity "feature" "speaking mark" #("speaking mark") "Oded's checked place for receiving a cue and saying his line.") listen (Entity "feature" "cue mark" #("cue mark") "Deniz's checked place for giving a spoken or visual cue.") box (Entity "feature" "cue support box" #("support box") "A separate small support for the visual cue.") spoken-note (Entity "item" "spoken cue note" #("spoken note") "Deniz says READY once and waits for Oded's line.") hand-note (Entity "item" "held cue note" #("held note") "Deniz holds the START card and waits for Oded's line.") stand-note (Entity "item" "stand cue note" #("stand note") "The tested spare holds START on the step while Deniz keeps both hands free.") practice (Entity "item" "spoken test note" #("test note") "Oded heard READY from the checked cue place.")}
 :fixtures [mat.id card board stage listen box spoken-note hand-note stand-note practice bird gate far-rest ready-note wait-note cross-note] :open-holders {board "on" stage "on" listen "on" box "on" gate "on" far-rest "on"} :aliases {femi.id #("femi") deniz.id #("deniz") oded.id #("oded") mat.id #("grip mat")} :answers {"cue" cue-answer "tests" test-answer "stand test" stand-answer "what did the paper bird do" bird-answer "where is the card" (fn [w] (at-item w card)) "where is the mat" (fn [w] (at-item w mat.id))} :village v))
(defclass StepCue [base]
 (setv open-holders (| base.open-holders {"lena-card-stand-here" "in"})
 import-views {#("hazelcross-delivery-wrap" "lena-spare-card-stand") (ItemView "lena-card-stand-here" (Entity "item" "Lena's spare card stand" #("spare stand") "A separate folded stand with a narrow slot; the actual card and step need their own test."))}
 linked-outcomes {"story" {"finish-stand" #("finish-stand" "Oded reads the cue on Lena's stand tested on this step while Deniz keeps both hands free.")}}
 beats (+ base.beats #(
 (Beat "test-spare" "test-spare" femi.id
 "You offer Lena's spare card stand. Femi puts it on the actual side board at the checked step and fits the actual START card into its slot. It stands without blocking the path. Oded reads START from his speaking mark while Deniz keeps both hands free. Femi turns the stand around to hide the word, then turns it back; it stays on the board. He removes the card and returns the spare stand to you before Oded chooses."
 "The spare fits the actual cue card and board; the word is readable from Oded's mark, and the stand is returned pending choice." :after #("test-hand") :carry #("lena-card-stand-here") :pattern "test the spare stand with ?thing" :reveal #(#("lena-card-stand-here" "pack") #(card deniz.id)))
 (Beat "choose-stand" "choose-stand" oded.id
 "Oded chooses the tested spare stand for a hands-free visual cue. You lend it for this rehearsal. Femi places it on the checked side board with the actual card in its slot, blank back toward Oded. Deniz will turn the stand to show START when the line should begin, then wait. Femi writes that the stand will be returned to you after the rehearsal; that return has not yet happened."
 "The cue card sits in the borrowed stand with its blank side facing Oded until the signal." :after #("discuss-cue" "test-spare") :carry #("lena-card-stand-here") :group "choice" :pattern "choose the spare stand with ?thing" :reveal #(#("lena-card-stand-here" board) #(card "lena-card-stand-here") #(stand-note board)))
 (Beat "finish-stand" "finish-stand" deniz.id
 "Deniz turns the tested stand to show START and releases it. Oded reads the actual card from his speaking mark and begins his line while Deniz's hands are free. Femi checks that the stand and board are still clear of the path. The borrowed stand and card remain together on the board for the rehearsal; Femi will return the stand to the visitor afterward."
 "Oded reads the turned cue on the tested borrowed stand and gives his line." :after #("choose-stand") :group "ending" :pattern "finish the stand cue with ?thing"))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "test-spare") (or (in "choose-spoken" self.story) (in "choose-hand" self.story) (in "choose-stand" self.story) (in "choose-bird" self.story))) "The cue is already chosen; test the spare stand before deciding."))))
(defclass StepBird [StepCue]
 (setv import-views (| StepCue.import-views
        {#("dovecote-emmett-story-end" "emmett-two-line-rehearsal-card")
         (ItemView rehearsal (Entity "item" "Emmett's rehearsal card" #("rehearsal card" "two line rehearsal card")
          "The bird waits by the gate. It may leave when ready. Opening by Emmett Reed. Ending suggested by Nell Reed. They agreed to a practice at the public Loading Step."))})
       linked-outcomes {"story" (| (get StepCue.linked-outcomes "story")
         {"finish-bird-wait" #("the-bird-waits-at-the-gate" "Oded leaves the rehearsed bird waiting after both lines.")
          "finish-bird-cross" #("the-bird-crosses-when-ready" "Oded moves the rehearsed bird across the gate when ready.")})}
       beats (+ StepCue.beats #(
        (Beat "choose-bird" "choose-bird" oded.id
         "You lend Emmett's card. Femi puts it on the side board. Oded sets a paper bird by the gate. Deniz puts START aside and names Emmett and Nell."
         "Emmett's card is on the side board and Oded's paper bird is at the gate."
         :after #("discuss-cue") :carry #(rehearsal) :group "choice" :pattern "choose the bird rehearsal with ?thing"
         :reveal #(#(rehearsal board) #(card board) #(gate board) #(far-rest board) #(bird gate)))
        (Beat "read-opening" "read-opening" oded.id
         "Oded points to Emmett's name on the card and reads, ‘The bird waits by the gate.’ He leaves the bird there and looks to Deniz for the second line."
         "Oded read Emmett's opening while the paper bird stayed at the gate."
         :after #("choose-bird") :pattern "say the opening bird line with ?thing")
        (Beat "read-permission" "read-permission" deniz.id
         "Deniz names Nell and reads her line, ‘It may leave when ready.’ Oded keeps his hand beside the board. ‘She said it may,’ he says. ‘I still get to decide whether it goes.’ Femi leaves the bird where it is."
         "Deniz read Nell's line. No move happened when the words were spoken."
         :after #("read-opening") :pattern "say the second bird line with ?thing")
        (Beat "finish-bird-wait" "finish-bird-wait" oded.id
         "Oded says, ‘It can wait.’ He leaves the paper bird at the gate and sets down a note. Femi gives back Emmett's card."
         "Oded chose to leave the paper bird waiting after both lines."
         :after #("read-permission") :group "bird-choice" :pattern "leave the paper bird waiting with ?thing"
         :reveal #(#(wait-note board) #(rehearsal "pack")))
        (Beat "choose-bird-cross" "choose-bird-cross" oded.id
         "Oded says, ‘Now I'm ready to move it.’ He puts his ready mark next to the gate. The paper bird is still on its first side."
         "Oded is ready to move the bird. The move has yet to happen."
         :after #("read-permission") :group "bird-choice" :pattern "choose to move the paper bird with ?thing"
         :reveal #(#(ready-note board)))
        (Beat "finish-bird-cross" "finish-bird-cross" oded.id
         "Oded lifts the paper bird across the gate and sets it at the far rest. Deniz writes that Oded moved it after saying he was ready. Femi returns Emmett's card, with both lines still as written."
         "Oded moved the paper bird after his own ready mark and the borrowed card went back."
         :after #("choose-bird-cross") :pattern "move the paper bird across with ?thing"
         :reveal #(#(bird far-rest) #(cross-note board) #(rehearsal "pack"))))))
 (defn take [self item]
  (when (and (= item rehearsal) (= (.get self.positions item) board))
   (raise (RuleError "Femi will return Emmett's card when the bird rehearsal is over.")))
  (.take (super) item)))
(setv story-type StepBird entry-room road.id anchor-facts #("hazel-stage-store" "hazel-stage-store-loading-step" "hazel-stage-store-loading-step-grip-mat" "femi-blake" "deniz-lowe" "oded-lowe" "hazel-crescent"))
(setv walkthroughs {"finish-spoken" #("ask femi about the rehearsal" "ask oded about the cue" "visit the step with femi" "go to loading step" "check the rehearsal path with femi" "agree the word with deniz" "test the spoken cue with deniz" "make the cue card with femi" "test the held card with deniz" "discuss the cues with oded" "choose the spoken cue with oded" "finish the spoken cue with deniz") "finish-hand" #("ask femi about the rehearsal" "ask oded about the cue" "visit the step with femi" "go to loading step" "check the rehearsal path with femi" "agree the word with deniz" "test the spoken cue with deniz" "make the cue card with femi" "test the held card with deniz" "discuss the cues with oded" "choose the held cue with oded" "finish the held cue with deniz")})
(setv optional-walkthroughs {"finish-hand" #("ask femi about the rehearsal" "ask oded about the cue" "visit the step with femi" "go to loading step" "ask femi about the mat" "check the rehearsal path with femi" "agree the word with deniz" "ask oded about the word" "test the spoken cue with deniz" "ask femi about the sound" "make the cue card with femi" "test the held card with deniz" "ask oded about the card" "ask femi about the path" "discuss the cues with oded" "ask deniz about the choice" "choose the held cue with oded" "finish the held cue with deniz")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
