"Two Rustles for Soot"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) soot (v.fact "alderbank-soot") nora (v.one soot.id "owner") home (v.one soot.id "home") road (v.one home.id "street") bowl (v.fact "alderbank-soot-hay-bowl") kit (v.fact "kit-vale") mei (v.fact "mei-vale") pen "soot-sound-home" rest "soot-sound-rest" near-bowl "soot-sound-bowl-place" table "soot-sound-table" sound-place "soot-paper-sound-place" paper "soot-separate-paper" hay "soot-bowl-hay" tray "soot-record-tray" display "soot-record-display" first-card "soot-first-source-card" second-card "soot-second-source-card" current-card "soot-current-place-card" note "soot-sound-note")
(assert (= "guinea" (get soot.fields "species")))
(assert (= nora.id (bowl.one "owner")))
(assert (= soot.id (bowl.one "used-with")))
(assert (= home.id (get (v.initial-placement bowl.id) 0)))
(assert (bowl.allowed? "shift" nora.id))
(assert (in kit.id (nora.targets "child")))
(assert (in mei.id (nora.targets "child")))
(defn sound-answer [w] (cond (in "paper-sound" w.story) "The first rustle came while Soot moved hay at the bowl; the second came from Nora's separate paper while Soot was at rest. Neither sound by itself proves eating." (in "soot-sound" w.story) "The first rustle came while Soot moved hay at the bowl; it does not by itself prove eating. The paper comparison has not happened yet." True "Neither rustle has yet been checked with the group.") )
(defn place-answer [w] (cond (= (.get w.positions soot.id) near-bowl) "Soot is beside the hay bowl in the closed home." (= (.get w.positions soot.id) rest) "Soot is at the rest place in the closed home." True "Soot is at the family home; the group has not yet checked its place.") )
(defn result-answer [w] (cond (in "display-sources" w.story) "Two source cards show the observed hay and paper rustles; neither says Soot ate." (in "display-current" w.story) "The display says Nora checked Soot at the rest place after both sounds; the source cards remain on the tray." True "The family has not yet placed a final record on the display."))
(setv story-type (connected-story "Two Rustles for Soot" road.id
 "Kit hears a rustle and thinks Soot must be eating. Nora, who cares for the guinea pig, asks what they can actually observe. In Soot's closed home the family can watch one rustle made while Soot moves hay, then compare a similar sound made by a separate sheet of paper. They can record where each sound came from or make a fresh check of Soot's current place."
 "Watch the two sounds with Nora, then choose a record that does not guess whether Soot ate."
 {"finish-sources" #("finish-sources" "Two cards record the observed hay and paper rustles.") "finish-current" #("finish-current" "A fresh card records Soot's current rest place after the comparison.")}
 #((Beat "ask-nora" "ask-nora" nora.id
  "Nora meets the visitor on public Wren Lane. ‘Soot is my guinea pig and lives in our family home,’ she says. ‘I can invite you in for one supervised visit. Soot's home will stay closed, and I will handle the hay bowl. We can observe sounds without assuming the animal has eaten.’"
  "Nora offered one supervised sound check with Soot's home closed." :pattern "ask ?thing about soot")
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit says he heard a rustle and guessed that Soot was eating. He did not see the mouth of Soot or the bowl at that moment. ‘I may have turned a sound into a whole story,’ he says. Nora suggests checking what actually makes two separate rustles before writing anything about food."
  "Kit reported a rustle and a guess, without claiming he saw eating." :pattern "ask ?thing about the rustle" :after #("ask-nora"))
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei offers a separate clean sheet of paper. She says it can make a rustle too, even when Soot is elsewhere. She would like Kit to compare where each sound came from rather than guess from sound alone. Nora agrees to keep the paper outside Soot's closed home."
  "Mei offered a separate paper sound for comparison." :pattern "ask ?thing about the paper" :after #("ask-kit"))
 (Beat "invite" "invite" nora.id
  "Nora invites Kit, Mei and the visitor inside for one supervised sound check. Soot remains in its closed home. Nora will handle the hay bowl; the visitor and children can watch from outside the pen. After leaving the family home, the same invitation does not allow another entry."
  "Nora invited the group for one supervised visit to observe Soot." :pattern "ask ?thing to invite us inside" :after #("ask-mei") :reveal #(#(nora.id home.id) #(kit.id home.id) #(mei.id home.id)))
 (Beat "prepare" "prepare" nora.id
  "Inside, Nora points to Soot at the rest place in its closed home and to the hay bowl at a separate place. Hay is already in the bowl; nobody adds a portion. Mei puts her paper on a table outside the pen, and Kit sets out a tray, a display place and three blank cards. The visitor can see the two places through the closed clear side of the home."
  "Soot is at rest; the hay bowl and separate paper are ready for observation." :pattern "prepare the sound check with ?thing" :after #("invite") :reveal #(#(pen home.id) #(rest pen) #(near-bowl pen) #(soot.id rest) #(bowl.id near-bowl) #(hay bowl.id) #(table home.id) #(paper table) #(sound-place table) #(tray table) #(display table) #(first-card tray) #(second-card tray) #(current-card tray) #(note table)))
 (Beat "check-home" "check-home" mei.id
  "Mei points to the closed home, Soot's rest place and the bowl place. The hay is already in the bowl and the paper is outside the pen. Nora says the family may watch through the clear side without opening the home or picking Soot up. The hay and the paper are physically separate."
  "Mei identified the closed home, hay bowl and separate paper." :pattern "check the sound places with ?thing" :after #("prepare"))
 (Beat "soot-sound" "soot-sound" nora.id
  "Soot moves from the rest place to the bowl side and noses the hay. The family hears a rustle while watching the hay move. Nora can say the rustle came from hay in this observed moment, but neither Kit nor Mei saw enough to say Soot ate. The paper stays on the outside table."
  "Soot moved beside the bowl and rustled hay; eating was not shown." :pattern "watch soots hay rustle with ?thing" :after #("check-home") :reveal #(#(soot.id near-bowl)))
 (Beat "soot-returns" "soot-returns" nora.id
  "Soot moves back from the bowl side to the rest place on its own. Nora points out the change, and the hay bowl stays at its place. Kit says the first sound is no longer happening. They will not treat Soot's return as proof of what happened to the food."
  "Soot returned to the rest place while the hay bowl stayed put." :pattern "watch soot return with ?thing" :after #("soot-sound") :reveal #(#(soot.id rest)))
 (Beat "paper-sound" "paper-sound" nora.id
  "With Soot at the rest place, Nora moves Mei's separate paper to the sound place outside the pen and gently rubs it. The family hears another rustle. Mei sees the paper move while Soot stays at rest; this second sound is from the paper, not from a new hay movement. The home stays closed."
  "Nora made a paper rustle while Soot remained at rest." :pattern "make the paper rustle with ?thing" :after #("soot-returns") :reveal #(#(paper sound-place)))
 (Beat "compare-sounds" "compare-sounds" kit.id
  "Kit compares the two observed moments. The first sound came while Soot moved hay at the bowl; the second came from Nora's paper while Soot was at rest. Similar rustles can come from different things. He changes his first guess: hearing a rustle alone did not prove that Soot was eating."
  "Kit compared where both sounds came from and changed the unsupported eating claim." :pattern "compare the two rustles with ?thing" :after #("paper-sound"))
 (Beat "compare-records" "compare-records" mei.id
  "Mei compares two useful records. Kit can put two cards on the display naming the actual hay and paper sounds, or Nora can make one new view check and Kit can display Soot's current place. The three blank cards are separate; neither choice needs to mark Soot as fed or not."
  "Mei compared a two-source record with a fresh current-place check." :pattern "compare the records with ?thing" :after #("compare-sounds"))
 (Beat "choose-sources" "choose-sources" kit.id
  "Kit chooses to display where both sounds came from. Mei agrees the cards should say what the family actually saw: hay moved while Soot was beside the bowl, and Nora rubbed paper while Soot was at rest. The cards are still on the tray until Kit writes and places them."
  "Kit chose a two-source record without a feeding claim." :pattern "choose the sound cards with ?thing" :after #("compare-records") :group "choice")
 (Beat "display-sources" "display-sources" kit.id
  "Kit writes the first source on one card and the second on another, then places both at the display. Nora reads them aloud: ‘Soot moved hay at the bowl; Nora rubbed the separate paper while Soot rested.’ Mei adds that neither card says Soot ate. The current-place card remains blank on the tray."
  "Kit placed two separate source cards on the display." :pattern "display the sound cards with ?thing" :after #("choose-sources") :reveal #(#(first-card display) #(second-card display)))
 (Beat "finish-sources" "finish-sources" mei.id
  "Mei reads the two source cards beside Soot's closed home. Soot remains at the rest place, the hay bowl stays in its own place, and the paper remains at the outside sound place. The display records what the family saw, not whether a meal was completed. Nora retains care of Soot and the bowl."
  "The display holds the two observed source cards without a feeding claim." :pattern "finish the source record with ?thing" :after #("display-sources") :group "ending")
 (Beat "choose-current" "choose-current" kit.id
  "Kit chooses a fresh view check of where Soot is now. Nora agrees to look through the closed side and say only what she sees. Mei keeps the two source cards on the tray; the new card will not claim that the earlier sounds proved eating."
  "Kit chose a new view check before making a current-place card." :pattern "choose the current check with ?thing" :after #("compare-records") :group "choice")
 (Beat "check-current" "check-current" nora.id
  "Nora looks through the clear closed side and sees Soot at the rest place. She tells Kit the actual current position, not a prediction about where Soot will go next. The two earlier source cards remain on the tray and the current-place card is still blank until Kit writes it."
  "Nora just checked Soot at the rest place." :pattern "check soot now with ?thing" :after #("choose-current"))
 (Beat "display-current" "display-current" kit.id
  "Kit writes ‘Nora checked Soot at the rest place after the two rustles’ on the current-place card and puts it on the display. Nora confirms the words match her fresh view. The hay and paper source cards remain on the tray, and the new card does not say Soot ate."
  "Kit displayed the checked current-place card." :pattern "display the current place with ?thing" :after #("check-current") :reveal #(#(current-card display)))
 (Beat "finish-current" "finish-current" mei.id
  "Mei reads the current-place card beside Soot's closed home. Soot remains at rest, the hay bowl stays in its own place, and the paper remains at the outside sound place. The source cards are still on the tray. The new card records a particular check, not a promise about Soot's later movements."
  "The display holds a fresh checked rest-place card." :pattern "finish the current record with ?thing" :after #("display-current") :group "ending")
 (Beat "ask-bowl" "ask-bowl" nora.id
  "Nora says the hay bowl belongs to her and is kept at the family home for Soot. She handles the bowl herself. Hay was already there before this exercise; the visitor is not offered the bowl, and the family does not add another portion during the comparison."
  "Nora retained the hay bowl and did not add food for the sound test." :pattern "ask ?thing about the bowl" :after #("prepare"))
 (Beat "ask-guess" "ask-guess" kit.id
  "Kit says his first guess was that the sound meant Soot was eating, but he had not seen the mouth of Soot. Hearing a rustle is an observation; saying what caused it or whether Soot ate requires more evidence. Nora asks him to describe where each sound came from before settling on words."
  "Kit distinguished the heard sound from his first eating guess." :pattern "ask ?thing about the guess" :after #("soot-sound"))
 (Beat "ask-paper" "ask-paper" mei.id
  "Mei points to her separate paper outside Soot's closed home. Nora can move it without opening the pen or offering it as food. A sound made by this paper cannot itself say where Soot is; the family can check the actual place of the animal separately."
  "Mei distinguished the outside paper from Soot and the hay bowl." :pattern "ask ?thing about the separate paper" :after #("check-home"))
 (Beat "ask-rest" "ask-rest" nora.id
  "Nora points to the rest place and says Soot may move in its own time. The family should report where the animal is during a check, not promise it will remain there forever. The pen stays closed and no one needs to pick Soot up."
  "Nora limited a position report to the moment observed." :pattern "ask ?thing about the rest place" :after #("soot-returns"))
 (Beat "ask-record" "ask-record" mei.id
  "Mei says the two source cards and the current-place card answer different questions. The first pair names what made two observed sounds; the third would name where Nora sees Soot on a fresh check. None is a feeding receipt. She will read whichever record Kit chooses."
  "Mei distinguished source records from a fresh position check." :pattern "ask ?thing about the cards" :after #("compare-records")))
 :rooms [road.id home.id] :cast {nora.id road.id kit.id road.id mei.id road.id soot.id home.id}
 :props {bowl.id home.id pen None rest None near-bowl None table None sound-place None paper None hay None tray None display None first-card None second-card None current-card None note None}
 :local {pen (Entity "feature" "Soot's closed home" #("soot home" "pen") "Soot's closed home with a clear viewing side.") rest (Entity "feature" "Soot's rest place" #("rest place") "The rest place inside Soot's closed home.") near-bowl (Entity "feature" "the bowl-side place" #("bowl place") "The place beside Soot's hay bowl inside the closed home.") table (Entity "feature" "the outside sound table" #("table") "A table outside Soot's closed home.") sound-place (Entity "feature" "the paper sound place" #("sound place") "A place on the outside table for the paper comparison.") paper (Entity "feature" "Mei's separate paper" #("paper") "A clean sheet used outside Soot's closed home.") hay (Entity "feature" "the hay in Soot's bowl" #("hay") "Hay already in Nora's bowl before the sound check.") tray (Entity "feature" "the record tray" #("tray") "A tray for the separate record cards.") display (Entity "feature" "the record display" #("display") "A place for the record Kit chooses.") first-card (Entity "feature" "the hay source card" #("hay card") "A card for the observed hay rustle.") second-card (Entity "feature" "the paper source card" #("paper card") "A card for the observed paper rustle.") current-card (Entity "feature" "the current-place card" #("current card") "A card for a fresh check of Soot's place.") note (Entity "feature" "Nora's sound note" #("note") "A note for the checked sounds and their limits.")}
 :fixtures [bowl.id pen rest near-bowl table sound-place paper hay tray display first-card second-card current-card note] :open-holders {pen "in" rest "on" near-bowl "on" bowl.id "in" table "on" sound-place "on" tray "on" display "on"} :aliases {nora.id #("nora") kit.id #("kit") mei.id #("mei") soot.id #("soot") bowl.id #("hay bowl")}
 :answers {"what caused the rustles" sound-answer "where is soot" place-answer "what record is displayed" result-answer} :village v))
(defclass SootSounds [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when (not (in "invite" self.story)) (raise (RuleError "Nora must invite you for the supervised sound check first.")))
   (when (in home.id self.visited) (raise (RuleError "That supervised visit has ended; the family home is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "paper-sound") (not (in "soot-returns" self.story))) "First watch Soot return to the rest place with Nora before comparing the paper sound.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-guess") (in "compare-sounds" self.story)) (.play-beat (super) (beat._replace :reply "Kit says the two rustles came from different observed things. He no longer claims that a rustle alone proves Soot was eating." :reason "Kit described his updated answer after both sound checks."))
        (and (= beat.id "ask-rest") (in "check-current" self.story)) (.play-beat (super) (beat._replace :reply "Nora says she has just checked Soot at the rest place. That reports this moment, not where Soot must remain later." :reason "Nora described the completed current-place check."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item display) (cond (in "display-sources" self.story) "The display holds the hay and paper source cards." (in "display-current" self.story) "The display holds the fresh current-place card." True "The display has no final record yet.")
        (= item first-card) (if (in "display-sources" self.story) "The card says Soot moved hay at the bowl; it does not say Soot ate." "The hay source card is blank on the tray.")
        (= item second-card) (if (in "display-sources" self.story) "The card says Nora rubbed separate paper while Soot rested." "The paper source card is blank on the tray.")
        (= item current-card) (if (in "display-current" self.story) "The card says Nora checked Soot at the rest place after the two rustles." "The current-place card is blank on the tray.")
        (= item paper) (if (= (.get self.positions paper) sound-place) "Mei's paper is at the outside sound place after Nora rubbed it." "Mei's paper is on the table outside Soot's home.")
        True (.description (super) item))))
(setv story-type SootSounds entry-room road.id anchor-facts #("alderbank-soot" "alderbank-soot-hay-bowl" "four-wren-lane" "wren-lane" "nora-vale" "kit-vale" "mei-vale")
 walkthroughs {"finish-sources" #("ask nora about soot" "ask kit about the rustle" "ask mei about the paper" "ask nora to invite us inside" "go to 4 wren lane" "prepare the sound check with nora" "check the sound places with mei" "watch soots hay rustle with nora" "watch soot return with nora" "make the paper rustle with nora" "compare the two rustles with kit" "compare the records with mei" "choose the sound cards with kit" "display the sound cards with kit" "finish the source record with mei")
 "finish-current" #("ask nora about soot" "ask kit about the rustle" "ask mei about the paper" "ask nora to invite us inside" "go to 4 wren lane" "prepare the sound check with nora" "check the sound places with mei" "watch soots hay rustle with nora" "watch soot return with nora" "make the paper rustle with nora" "compare the two rustles with kit" "compare the records with mei" "choose the current check with kit" "check soot now with nora" "display the current place with kit" "finish the current record with mei")})
(setv optional-walkthroughs {"finish-sources" #("ask nora about soot" "ask kit about the rustle" "ask mei about the paper" "ask nora to invite us inside" "go to 4 wren lane" "prepare the sound check with nora" "ask nora about the bowl" "check the sound places with mei" "ask mei about the separate paper" "watch soots hay rustle with nora" "ask kit about the guess" "watch soot return with nora" "ask nora about the rest place" "make the paper rustle with nora" "compare the two rustles with kit" "compare the records with mei" "ask mei about the cards" "choose the sound cards with kit" "display the sound cards with kit" "finish the source record with mei")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
