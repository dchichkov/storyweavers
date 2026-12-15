"A Start Ivy Can Catch"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) yard (v.fact "fernwick-school-annex-stone-yard") school (v.one yard.id "building") street (v.one school.id "street") hal (v.one school.id "stewards") mara (v.fact "mara-gill") tom (v.fact "tom-gill") ivy (v.fact "ivy-amin") lena (v.fact "lena-amin") marker (v.fact "fernwick-school-annex-stone-yard-location-marker") screen "yard-start-screen" far "yard-start-far" near "yard-start-near" shared "yard-start-shared" hidden "yard-start-ivy-place" visible "yard-start-lena-place" card "yard-start-card" ivy-piece "yard-start-ivy-piece" lena-piece "yard-start-lena-piece" ivy-start "yard-start-ivy-start" lena-start "yard-start-lena-start" ivy-end "yard-start-ivy-end" lena-end "yard-start-lena-end" note "yard-start-note")
(assert (= "public" (get yard.fields "access")))
(assert (= "staff" (get school.fields "access")))
(assert (school.allowed? "manage" hal.id))
(assert (in mara.id (school.targets "workers")))
(assert (= mara.id (tom.one "parent")))
(assert (= hal.id (ivy.one "parent") (lena.one "parent")))
(assert (= yard.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-visible" w.story) "Tom moved to the shared view and showed the start card; Ivy and Lena each moved their piece to its end." (and (in "finish-audible" w.story) (in "choose-cone" w.story)) "Tom stayed at the far place and used the visitor's tested speaking cone to call the start; Ivy and Lena each moved their piece to its end." (in "finish-audible" w.story) "Tom moved to the nearer place and called the start; Ivy and Lena each moved their piece to its end." True "The group has not finished its chosen game round."))
(defn first-test-answer [w] (if (in "test-first" w.story) "Lena saw the raised card from her place, but the separate screen blocked it from Ivy's place. Neither piece moved during that test." "The original start signal has not yet been tested."))
(defn rule-answer [w] (cond (in "choose-visible" w.story) "Tom shows the start card from the shared view after both players say they are ready." (in "choose-cone" w.story) "Tom calls the start through the tested cone from the far place after both players say they are ready." (in "choose-near" w.story) "Tom calls the start from the nearer place after both players say they are ready." True "The group has not yet chosen a start rule."))
(setv story-type (connected-story "A Start Ivy Can Catch" street.id
 "At the public Stone Yard outside Fernwick School Annex, Tom plans to start a counter game by raising a card. Lena can see him, but a separate screen hides the card from Ivy's waiting place. The group can move Tom to a shared view or agree on an audible start from nearer Ivy, then play a round only after both players are ready."
 "Test the hidden start, agree on a signal both players can catch, and play one round."
 {"finish-visible" #("finish-visible" "Tom shows the start card from a place both players can see.") "finish-audible" #("finish-audible" "Tom gives a checked audible start and both players move their pieces.")}
 #((Beat "ask-tom" "ask-tom" tom.id
   "Tom says the game is simple: each player moves a piece from its own start to its own end after Tom gives the signal. He planned to raise a red card from the far side of a small separate screen. ‘Lena saw it yesterday,’ he says. Ivy asks whether she will see it from the other side."
   "Tom proposed a raised-card start for a two-player counter game." :pattern "ask ?thing about the game" :reveal #(#(screen yard.id) #(far yard.id) #(near yard.id) #(shared yard.id) #(hidden yard.id) #(visible yard.id) #(card tom.id) #(ivy-start yard.id) #(lena-start yard.id) #(ivy-end yard.id) #(lena-end yard.id) #(ivy-piece ivy-start) #(lena-piece lena-start) #(note yard.id)))
   (Beat "ask-ivy" "ask-ivy" ivy.id
   "Ivy says the separate screen sits between her waiting place and Tom's far place. She cannot see the card there. She can point to her own counter and say when she is ready. She asks that nobody move her counter for her just because the signal was hidden."
   "Ivy said the screen hides the proposed start card from her place." :pattern "ask ?thing about her place" :after #("ask-tom"))
   (Beat "ask-lena" "ask-lena" lena.id
   "Lena says she can see the raised card from her side of the screen, but a game is not a fair start if Ivy has to guess when to move. She offers to test the shared view with Ivy or listen for a spoken start. Both children can ask to pause before moving their own pieces."
   "Lena wants both players to receive the start and control their own pieces." :pattern "ask ?thing about starting" :after #("ask-ivy"))
   (Beat "ask-hal" "ask-hal" hal.id
   "Hal manages the School Annex, which is for staff; the Stone Yard outside is public. He asks the children to keep the walking way clear and use a separate screen and game pieces rather than moving the yard location marker. Mara can watch the first test while each player stays at her own place."
   "Hal welcomed a separate game in the public yard and kept staff access unchanged." :pattern "ask ?thing about the yard" :after #("ask-lena"))
   (Beat "visit-yard" "visit-yard" hal.id
   "Hal, Mara, Tom, Lena and Ivy go to the public Stone Yard with you. Tom stands at the far place, Lena at the visible place, and Ivy at the hidden place on the other side of the separate screen. Each counter is at its own start; the two end places are clear. The yard location marker stays where it belongs."
   "The players reached their actual yard places with both pieces at their starts." :pattern "visit the stone yard with ?thing" :after #("ask-hal") :reveal #(#(hal.id yard.id) #(mara.id yard.id) #(tom.id far) #(lena.id visible) #(ivy.id hidden)))
   (Beat "test-first" "test-first" tom.id
   "Tom raises the red card at the far place as a practice signal. Lena sees it. Ivy says she cannot see it from behind the screen. Both leave their counters at the starts because this is only a test. Tom lowers the card and asks the group to change something before the actual round."
   "The far card was visible to Lena but hidden from Ivy; neither counter moved." :pattern "test the far card with ?thing" :after #("visit-yard"))
   (Beat "agree-ready" "agree-ready" ivy.id
   "Ivy says each player should say ‘ready’ before the start, and either may ask for a pause. Lena repeats that she will move only her own counter after a signal she actually catches. Tom agrees that a practice test is not a game start and that the two players need not guess."
   "Ivy and Lena agreed to say ready and to move their own pieces only after a caught start." :pattern "agree the ready rule with ?thing" :after #("test-first"))
   (Beat "test-shared" "test-shared" tom.id
   "Tom walks to the shared view beside the end of the screen and raises the red card for a practice test. Ivy and Lena each say they can see it from their own places. He lowers the card and walks back to the far place. Their counters remain at the starts."
   "Both players saw the practice card from Tom's shared view." :pattern "test the shared view with ?thing" :after #("agree-ready"))
   (Beat "test-near" "test-near" tom.id
   "Tom walks to the nearer calling place and says the practice word ‘ready’ in his ordinary voice. Ivy and Lena each repeat it from their own places. It is not the start word, so neither counter moves. Tom returns to the far place. The group has checked this near call here, not every sound across the yard."
   "Both players heard the ordinary practice word from the nearer calling place." :pattern "test the near call with ?thing" :after #("test-shared"))
   (Beat "compare" "compare" mara.id
   "Mara compares the two checked plans. Tom can stand at the shared view and raise the card, or move to the nearer calling place and say ‘go’ after both players are ready. Ivy chooses a rule; either way, each child moves her own counter. The original far card alone did not reach Ivy's view."
   "Mara compared the shared visual start with a nearer spoken start." :pattern "compare the start plans with ?thing" :after #("test-near"))
   (Beat "choose-visible" "choose-visible" ivy.id
   "Ivy chooses the card from the shared view. Tom carries the red card to that place beside the end of the screen. Ivy and Lena remain at their own starts. He will wait for each to say ready before raising the card."
   "Ivy chose the shared-view card and Tom moved to that place." :pattern "choose the shared card with ?thing" :after #("compare") :group "plan" :reveal #(#(tom.id shared)))
   (Beat "ready-visible" "ready-visible" lena.id
   "Lena says ‘ready’ and Ivy says ‘ready’ from their own places. Tom holds the card down while checking both answers. Mara asks whether Ivy can still see the shared view; Ivy says yes. The practice round has not moved either piece, and either player can still request a pause."
   "Both players gave ready from their own places before the shared card." :pattern "check ready for the card with ?thing" :after #("choose-visible"))
   (Beat "play-visible" "play-visible" tom.id
   "Tom raises the red card from the shared view. Ivy and Lena each see it, then each moves her own counter from its start to its end. Tom lowers the card and asks whether either player missed the signal. Both say they saw it. Mara writes the shared-card rule on the separate note and leaves it beside the game."
   "Both players saw the shared card and moved their own pieces to their ends." :pattern "play the shared-card round with ?thing" :after #("ready-visible") :reveal #(#(ivy-piece ivy-end) #(lena-piece lena-end) #(note yard.id)))
   (Beat "finish-visible" "finish-visible" ivy.id
   "Ivy and Lena leave their two counters at the end places after the checked round. Tom remains at the shared view with the red card. The note of the ready rule and shared-card start remains beside the game. The separate screen stays in place, and the yard marker remains untouched."
   "Both counters reached their ends after the shared-view card start." :pattern "finish the shared-card game with ?thing" :after #("play-visible") :group "ending")
   (Beat "choose-near" "choose-near" ivy.id
   "Ivy chooses a spoken start from the nearer place. Tom moves there and agrees to say ‘go’ only after both players say ready. The card stays down in his hand; it will not be the start for this round. The screen and both players remain at their places."
   "Ivy chose the nearer spoken start and Tom moved to that place." :pattern "choose the near call with ?thing" :after #("compare") :group "plan" :reveal #(#(tom.id near)))
   (Beat "ready-audible" "ready-audible" lena.id
   "Lena says ‘ready’ and Ivy says ‘ready’ from their own places. Tom holds the card down while checking both answers. Mara reminds him to use the chosen audible start word only after both are ready. Neither counter has moved."
   "Both players gave ready before the chosen audible start." :pattern "check ready for the call with ?thing" :after #("compare"))
   (Beat "play-audible" "play-audible" tom.id
   "From the nearer calling place, Tom says ‘go’ in his ordinary voice. Ivy and Lena each hear it and move their own counters from start to end. Tom keeps the red card down. Mara writes the ready rule and nearer spoken start on the separate note and leaves it beside the game."
   "Both players heard the near call and moved their own pieces to their ends." :pattern "play the called round with ?thing" :after #("ready-audible") :reveal #(#(ivy-piece ivy-end) #(lena-piece lena-end) #(note yard.id)))
   (Beat "finish-audible" "finish-audible" ivy.id
   "Ivy and Lena leave their counters at the end places after the checked round. Tom remains at the nearer calling place with the card down. The note of the ready rule and spoken start remains beside the game. The separate screen stays in place, and the yard location marker remains untouched."
   "Both counters reached their ends after the nearer spoken start." :pattern "finish the called game with ?thing" :after #("play-audible") :group "ending")
   (Beat "ask-access" "ask-access" hal.id
   "Hal manages the staff School Annex, but Stone Yard is a public place outside it. The visitor can enter the yard without entering the school. The separate screen belongs to the game setup; the yard location marker belongs at its own place and stays there."
   "Hal distinguished the public yard from the staff school." :pattern "ask ?thing about the school" :after #("ask-hal"))
   (Beat "ask-screen" "ask-screen" ivy.id
   "Ivy points to the separate screen between her place and Tom's far place. It blocks her view of the card in the first test; it is not a wall of the school. The group can choose a different start without moving Ivy or claiming she cannot see other things."
   "Ivy identified the local screen that hides the far card." :pattern "ask ?thing about the screen" :after #("visit-yard"))
   (Beat "ask-pieces" "ask-pieces" lena.id
   "Lena points to her counter and Ivy points to hers. Each has its own start and end place. A practice signal does not move either one; after the agreed real start, each player will move her own piece. The counters are separate from the yard marker."
   "Lena identified the two players' separate counters and end places." :pattern "ask ?thing about the pieces" :after #("visit-yard"))
   (Beat "ask-pause" "ask-pause" ivy.id
   "Ivy says she can say ‘wait’ if she is not ready or misses the signal. Lena agrees she can do the same. Tom will lower the card or stop before calling again, then ask both players for ready. A missed signal is a reason to pause, not a lost turn."
   "Ivy and Lena can pause and ask for another start." :pattern "ask ?thing about a pause" :after #("agree-ready"))
   (Beat "ask-first" "ask-first" lena.id
   "Lena says she saw the far card but Ivy reported that the screen blocked it. Lena does not speak for Ivy's view. Their two reports show why Tom needs a changed setup; the untouched counters show they did not treat the practice signal as the round."
   "Lena distinguished her own view from Ivy's report." :pattern "ask ?thing about the first test" :after #("test-first"))
   (Beat "ask-shared" "ask-shared" tom.id
   "Tom points to the shared view beside the screen. Both players saw the card there in the practice test. He would have to move from his far place to use it, but the card rule itself can stay the same. He will wait for both ready answers before any real start."
   "Tom described the movement needed for the shared-card plan." :pattern "ask ?thing about the shared view" :after #("test-shared"))
   (Beat "ask-call" "ask-call" tom.id
   "Tom says the nearer call changes the signal from a raised card to the word ‘go.’ He will move to the tested nearer place and keep the card down. The practice word showed that these two players heard him there at that moment; it is not proof of hearing in every place."
   "Tom described the nearer spoken rule and its local test." :pattern "ask ?thing about the near call" :after #("test-near"))
   (Beat "ask-choice" "ask-choice" mara.id
   "Mara asks Ivy which start she wants today. Tom can move to the shared view so both see the card, or to the nearer place so both hear the call. In both plans the screen stays and each player acts on her own piece. If either needs to pause, the group can stop."
   "Mara compared the two local start arrangements." :pattern "ask ?thing about the choice" :after #("compare")))
 :rooms [street.id yard.id school.id] :cast {hal.id street.id mara.id street.id tom.id street.id ivy.id street.id lena.id street.id}
 :props {marker.id None screen None far None near None shared None hidden None visible None card None ivy-piece None lena-piece None ivy-start None lena-start None ivy-end None lena-end None note None}
 :local {screen (Entity "feature" "the separate game screen" #("screen") "A separate screen that hides Tom's far card from Ivy's place.") far (Entity "feature" "the far starting place" #("far place") "Tom's first place on one side of the screen.") near (Entity "feature" "the nearer calling place" #("near place") "A place where both players heard Tom's practice word.") shared (Entity "feature" "the shared viewing place" #("shared place") "A place beside the screen where both players saw the card.") hidden (Entity "feature" "Ivy's waiting place" #("ivy place") "Ivy's place on the far side of the separate screen.") visible (Entity "feature" "Lena's waiting place" #("lena place") "Lena's place with a view of Tom's first card.") card (Entity "feature" "Tom's red start card" #("start card" "card") "A red card for a visible start.") ivy-piece (Entity "feature" "Ivy's game counter" #("ivy counter") "The counter Ivy moves herself after a start she catches.") lena-piece (Entity "feature" "Lena's game counter" #("lena counter") "The counter Lena moves herself after a start she catches.") ivy-start (Entity "feature" "Ivy's counter start" #("ivy start") "The starting place of Ivy's counter.") lena-start (Entity "feature" "Lena's counter start" #("lena start") "The starting place of Lena's counter.") ivy-end (Entity "feature" "Ivy's counter end" #("ivy end") "The ending place of Ivy's counter.") lena-end (Entity "feature" "Lena's counter end" #("lena end") "The ending place of Lena's counter.") note (Entity "feature" "Mara's start-rule note" #("note") "A note of the chosen start rule and checked round.")}
 :fixtures [marker.id screen far near shared hidden visible card ivy-piece lena-piece ivy-start lena-start ivy-end lena-end note] :closed [school.id] :open-holders {far "on" near "on" shared "on" hidden "on" visible "on" ivy-start "on" lena-start "on" ivy-end "on" lena-end "on"} :aliases {hal.id #("hal") mara.id #("mara") tom.id #("tom") ivy.id #("ivy") lena.id #("lena")}
 :answers {"how did the game round finish" result-answer "what happened to the first start" first-test-answer "what start rule did the group choose" rule-answer} :village v))
(defclass YardStart [story-type]
 (setv import-views {#("fernwick-ramp-cone" "sam-spare-speaking-cone") (ItemView "borrowed-speaking-cone" (Entity "item" "Sam's spare speaking cone" #("speaking cone" "spare cone") "A separate paper cone Sam and Ivy tested at the library ramp; this yard and these players need their own test."))}
       beats (+ story-type.beats #((Beat "test-import" "test-import" tom.id
         "You hold Sam's spare speaking cone with its narrow end by Tom and its wide end toward Ivy and Lena. Tom stays at the actual far place and says the practice word ‘ready’ through it. Both players repeat the word from their own places; neither moves a counter during the test. The ramp result alone did not establish that this yard setup would work. You keep the cone."
         "Tom tested the visitor's cone from the far yard place and both players heard the practice word." :pattern "test the speaking cone with ?thing" :after #("compare") :carry #("borrowed-speaking-cone"))
        (Beat "choose-cone" "choose-cone" ivy.id
         "Ivy chooses the tested speaking cone for the real start. You agree to hold it for Tom, who stays at the far place, with the wide end toward both players. Tom will say ‘go’ only after both players say ready. Each still controls her own counter, and you keep the cone afterward."
         "Ivy chose the tested cone start with Tom at the far place." :pattern "choose the cone start with ?thing" :after #("test-import") :carry #("borrowed-speaking-cone") :group "plan")))
       answers (| story-type.answers {"how did sam's cone help" (fn [w] (if (in "choose-cone" w.story) "After a yard test with both players, the visitor held Sam's cone so Tom could call the start from the far place; the cone remains with the visitor." "Sam's cone has not been chosen for the yard start."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "test-import") (!= (.get self.positions tom.id) far)) "Tom must be at the far place for this cone test.")
      (when (and (= beat.id "ready-audible") (not (or (in "choose-near" self.story) (in "choose-cone" self.story)))) "Choose an audible start before checking ready.")
      (when (and (in beat.id #("play-audible" "finish-audible")) (in "choose-cone" self.story) (not (self.carried? "borrowed-speaking-cone"))) "Bring the tested speaking cone for this start.")))
 (defn description [self item]
  (if (= item note)
      (cond (and (in "play-audible" self.story) (in "choose-cone" self.story)) "The note says both players said ready; Tom called go through Sam's tested cone from the far place, and each moved her own counter."
            (in "play-audible" self.story) "The note says both players said ready; Tom called go from the nearer place, and each moved her own counter."
            (in "play-visible" self.story) "The note says both players said ready; Tom showed the card from the shared view, and each moved her own counter."
            True "A note ready for the chosen start rule and checked round.")
      (.description (super) item)))
 (defn toward-beat [self id]
  (if (and (= id "ready-audible") (in "compare" self.story) (not (or (in "choose-near" self.story) (in "choose-cone" self.story))))
      (self.toward-beat "choose-near") (.toward-beat (super) id)))
 (defn play-beat [self beat]
  (if (and (in "choose-cone" self.story) (= beat.id "play-audible"))
      (.play-beat (super) (beat._replace :reply "At the far place, Tom says ‘go’ through Sam's tested cone while you hold it aimed toward the players. Ivy and Lena each hear the start and move their own counters from start to end. Tom keeps the red card down. Mara writes the ready rule and far-place cone start on the note and leaves it beside the game; you keep the cone." :reason "Both players heard the tested cone start and moved their own pieces to their ends."))
      (if (and (in "choose-cone" self.story) (= beat.id "finish-audible"))
          (.play-beat (super) (beat._replace :reply "Ivy and Lena leave their counters at the end places after the checked round. Tom remains at the far place with the card down. The note of the ready rule and tested cone start remains beside the game; you keep Sam's cone. The screen and yard marker remain in place." :reason "Both counters reached their ends after the tested cone start."))
          (.play-beat (super) beat)))))
(setv story-type YardStart entry-room street.id anchor-facts #("fernwick-school-annex-stone-yard" "fernwick-school-annex-stone-yard-location-marker" "fernwick-school-annex" "fern-road" "hal-amin" "mara-gill" "tom-gill" "ivy-amin" "lena-amin")
 walkthroughs {"finish-visible" #("ask tom about the game" "ask ivy about her place" "ask lena about starting" "ask hal about the yard" "visit the stone yard with hal" "go to stone yard" "test the far card with tom" "agree the ready rule with ivy" "test the shared view with tom" "test the near call with tom" "compare the start plans with mara" "choose the shared card with ivy" "check ready for the card with lena" "play the shared-card round with tom" "finish the shared-card game with ivy") "finish-audible" #("ask tom about the game" "ask ivy about her place" "ask lena about starting" "ask hal about the yard" "visit the stone yard with hal" "go to stone yard" "test the far card with tom" "agree the ready rule with ivy" "test the shared view with tom" "test the near call with tom" "compare the start plans with mara" "choose the near call with ivy" "check ready for the call with lena" "play the called round with tom" "finish the called game with ivy")})
(setv optional-walkthroughs {"finish-visible" #("ask tom about the game" "ask ivy about her place" "ask lena about starting" "ask hal about the yard" "ask hal about the school" "visit the stone yard with hal" "go to stone yard" "ask ivy about the screen" "ask lena about the pieces" "test the far card with tom" "ask lena about the first test" "agree the ready rule with ivy" "ask ivy about a pause" "test the shared view with tom" "ask tom about the shared view" "test the near call with tom" "ask tom about the near call" "compare the start plans with mara" "ask mara about the choice" "choose the shared card with ivy" "check ready for the card with lena" "play the shared-card round with tom" "finish the shared-card game with ivy")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
