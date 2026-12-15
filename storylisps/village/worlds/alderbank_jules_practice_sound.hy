"Jules and the Practice Sound"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) jules (v.fact "jules-penn") home (v.one jules.id "home") road (v.one home.id "street") rafi (v.fact "rafi-penn") ada (v.fact "ada-firth") spanner (v.fact "jules-penn-pedal-spanner") bench "jules-sound-bench" wheel "jules-sound-wheel" strip "jules-sound-strip" touching "jules-sound-touching" clear "jules-sound-clear" mark "jules-sound-arrow" note "jules-sound-note")
(assert (= "mechanic" (get jules.fields "role")))
(assert (= jules.id (spanner.one "owner")))
(assert (= home.id (get (v.initial-placement spanner.id) 0)))
(assert (spanner.allowed? "shift" jules.id))
(assert (in rafi.id (jules.targets "child")))
(assert (in jules.id (ada.targets "neighbor")))
(defn test-answer [w] (cond (in "test-again" w.story) "The practice wheel made a rubbing sound with the strip touching, went quiet with it clear, and made the sound again when it touched." (in "test-clear" w.story) "The practice wheel made a rubbing sound with the strip touching and went quiet when the strip was clear. The return test remains." (in "test-touch" w.story) "The practice wheel made a rubbing sound with the strip touching; the clear position has not yet been tested." True "The practice wheel has not yet been turned for this check."))
(defn result-answer [w] (cond (= (.get w.positions strip) clear) "The strip is at the clear mark, away from the stopped practice wheel." (= (.get w.positions strip) touching) "The strip is at the touching mark against the stopped practice wheel." True "The practice strip has not yet been set out."))
(defn scope-answer [w] "The comparison concerns this separate practice wheel and strip. It does not explain or certify a bicycle.")
(setv story-type (connected-story "Jules and the Practice Sound" road.id
 "On public Brook Turn, mechanic Jules has brought out a small practice wheel and a movable paper strip. Turning the wheel sometimes makes a rubbing sound. Rafi wants to know what the family can actually infer, and Ada wants the display left clear for the next visitor. They can compare the same wheel with the strip touching, clear, and touching again, then decide where to leave it."
 "Test one change at a time and leave an honest record of the practice result."
 {"finish-clear" #("finish-clear" "The practice strip stays clear of the stopped wheel.") "finish-touch" #("finish-touch" "The practice strip stays touching the stopped wheel for a later demonstration.")}
 #((Beat "ask-jules" "ask-jules" jules.id
  "Jules, a mechanic, has placed a separate practice wheel on a small bench outside his family home on Brook Turn. ‘This is a model for listening, not someone's bicycle,’ he says. ‘A paper strip can touch the edge or sit clear. We can turn the same wheel by hand and change only the strip's position.’"
  "Jules showed a separate practice wheel and movable paper strip." :pattern "ask ?thing about the sound")
 (Beat "ask-rafi" "ask-rafi" rafi.id
  "Rafi says he heard a rubbing sound once and thought the wheel itself must be broken. Jules asks what else touched the wheel during that turn. Rafi notices the paper strip by its edge. He agrees that a single sound cannot tell them which part caused it, and offers to watch the strip during each turn."
  "Rafi noticed the strip and agreed one sound does not identify its source." :pattern "ask ?thing about the first sound" :after #("ask-jules"))
 (Beat "ask-ada" "ask-ada" ada.id
  "Ada says a later visitor might enjoy trying the same practice, but the group should not leave a claim about a real bicycle. She suggests recording exactly which setup made a sound. Jules says they can either leave the strip clear or restore contact for a demonstration, as long as they label what they have done."
  "Ada asked for a limited record of the practice setup and sound." :pattern "ask ?thing about the display" :after #("ask-rafi"))
 (Beat "prepare" "prepare" jules.id
  "Jules sets the small practice wheel on the public-side bench and places the paper strip at a marked touching place. A second marked place keeps the strip clear of the wheel. He puts a small arrow and a note beside the model. His own pedal spanner remains at the family home; this hand-turned model needs no tool."
  "Jules prepared one wheel, a movable strip and two marked positions." :pattern "prepare the sound model with ?thing" :after #("ask-ada") :reveal #(#(bench road.id) #(wheel bench) #(touching bench) #(clear bench) #(strip touching) #(mark touching) #(note bench) #(spanner.id home.id)))
 (Beat "check-model" "check-model" rafi.id
  "Rafi points to the stopped practice wheel and the paper strip touching its edge. He can see that the strip is a separate piece. Jules checks that the other marked place holds it clear. They will turn the wheel the same gentle way each time and wait for it to stop before changing the strip."
  "Rafi identified the touching and clear positions before any turn." :pattern "check the sound model with ?thing" :after #("prepare"))
 (Beat "agree-method" "agree-method" ada.id
  "Ada repeats the method: turn with the strip touching, stop and move the strip clear, turn again, then stop and restore contact for a third turn. Rafi will say what he hears; Jules will move the strip only when the wheel is stopped. The comparison changes the strip position, not the wheel or the way it is turned."
  "Ada agreed three gentle turns with one changed position." :pattern "agree the sound test with ?thing" :after #("check-model"))
 (Beat "test-touch" "test-touch" jules.id
  "Jules gently turns the practice wheel while the strip touches its edge. Rafi hears a rubbing sound. Jules lets the wheel stop and leaves the strip touching for the moment. One turn shows what happened in this position; it does not yet show what happens with the strip clear."
  "The practice wheel made a rubbing sound with the strip touching." :pattern "turn the wheel with the strip with ?thing" :after #("agree-method"))
 (Beat "move-clear" "move-clear" jules.id
  "With the practice wheel stopped, Jules moves the paper strip to the marked clear place. Rafi checks that it no longer touches the wheel. He moves the separate arrow to that place as a reminder of the setup. They have changed the strip's position but have not yet turned the wheel again."
  "Jules moved the strip clear while the practice wheel was stopped." :pattern "move the strip clear with ?thing" :after #("test-touch") :reveal #(#(strip clear) #(mark clear)))
 (Beat "test-clear" "test-clear" jules.id
  "Jules turns the same practice wheel the same gentle way with the strip clear. Rafi reports that the rubbing sound is not heard this time. The wheel stops. Ada says the comparison is useful but asks them to put the strip back and repeat, so a single quiet turn is not their only evidence."
  "The same practice wheel turned quietly with the strip clear." :pattern "turn the wheel with the strip clear with ?thing" :after #("move-clear"))
 (Beat "restore-touch" "restore-touch" jules.id
  "Jules returns the strip to the touching place only after the wheel stops. Rafi moves the arrow back beside that place. The edge of the strip meets the practice wheel again; the separate quiet turn has not changed the wheel into a different object."
  "Jules restored contact before the repeat turn." :pattern "return the strip to touch with ?thing" :after #("test-clear") :reveal #(#(strip touching) #(mark touching)))
 (Beat "test-again" "test-again" jules.id
  "Jules turns the same wheel again with the strip touching. Rafi hears the rubbing sound return. Jules stops the wheel. Ada sums up what they saw and heard: sound with contact, no rubbing sound when clear, and sound again with contact. That supports an explanation for this model in this check, not a finding of a bicycle."
  "The rubbing sound returned when contact was restored." :pattern "repeat the touching turn with ?thing" :after #("restore-touch"))
 (Beat "compare" "compare" rafi.id
  "Rafi compares the three turns and changes his first guess. The changing strip contact explains the sound they just produced on the practice model better than a claim that the wheel is broken. Jules says they can leave the stopped model with the strip clear, or leave it touching for a later demonstration with a clear note."
  "Rafi compared the three turns and limited his conclusion to the model." :pattern "compare the three turns with ?thing" :after #("test-again"))
 (Beat "choose-clear" "choose-clear" jules.id
  "Jules chooses to leave the stopped practice model with the strip clear. He tells Ada the next visitor will see the quiet setup first and can ask before moving the strip. The group has agreed where to leave the piece but has not yet moved it from its current touching position."
  "Jules chose to leave the practice strip clear." :pattern "choose the clear setup with ?thing" :after #("compare") :group "choice")
 (Beat "set-clear" "set-clear" jules.id
  "Jules moves the strip and arrow to the marked clear place while the practice wheel is stopped. Rafi checks a visible gap at the edge. Ada writes the three observed turns on the separate note and adds that the model is now clear. The model stays on the bench."
  "Jules left the strip clear and Ada recorded the three turns." :pattern "set the strip clear with ?thing" :after #("choose-clear") :reveal #(#(strip clear) #(mark clear)))
 (Beat "finish-clear" "finish-clear" ada.id
  "Ada checks the stopped wheel, the visible gap, and the note beside it. The strip is at the clear mark; the next person can see the quiet setup without assuming it represents every wheel. Jules keeps his own spanner at home. Rafi says his changed answer is based on the three practice turns."
  "The model remains clear with a note of the checked comparison." :pattern "finish the clear display with ?thing" :after #("set-clear") :group "ending")
 (Beat "choose-touch" "choose-touch" jules.id
  "Jules chooses to leave the stopped practice model with the strip touching for a later demonstration. Ada agrees if the note says this is the contact setup and records the quiet comparison too. The strip is already at the touching place, but no later visitor has turned the wheel yet."
  "Jules chose to leave the practice strip touching." :pattern "choose the touching setup with ?thing" :after #("compare") :group "choice")
 (Beat "set-touch" "set-touch" jules.id
  "Jules checks the stopped strip remains against the practice wheel at the touching mark. Rafi leaves the arrow beside it. Ada writes the three observed turns on the separate note and adds that the model now touches. The model stays on the bench; no later demonstration is claimed."
  "Jules left the strip touching and Ada recorded the three turns." :pattern "set the strip touching with ?thing" :after #("choose-touch"))
 (Beat "finish-touch" "finish-touch" ada.id
  "Ada checks the stopped wheel, the touching strip, and the note beside it. The strip is at the contact mark; a later visitor may ask to try the comparison. Jules keeps his own spanner at home. Rafi says his changed answer is based on the three practice turns, not a test of a bicycle."
  "The model remains touching with a note of the checked comparison." :pattern "finish the touching display with ?thing" :after #("set-touch") :group "ending")
 (Beat "ask-tool" "ask-tool" jules.id
  "Jules says his pedal spanner belongs to him and is kept at his family home on Brook Turn. This separate practice wheel turns by hand and needs no spanner. He has not offered the tool to the visitor or claimed that a real pedal needs work."
  "Jules kept his own spanner at home during the hand-turned practice." :pattern "ask ?thing about the spanner" :after #("prepare"))
 (Beat "ask-first" "ask-first" rafi.id
  "Rafi says his first guess was that the wheel itself was broken, but the first sound alone did not establish that. The strip touched the edge on that turn. He wants to see what happens when the strip is clear before deciding what the evidence supports."
  "Rafi distinguished a first guess from a checked explanation." :pattern "ask ?thing about the guess" :after #("test-touch"))
 (Beat "ask-gap" "ask-gap" ada.id
  "Ada points to the marked clear place. A visible gap there means the strip does not touch the stopped practice wheel. Moving the strip does not fix or inspect a bicycle; it gives the group a different setup for the same hand-turned model."
  "Ada identified the visible gap at the clear place." :pattern "ask ?thing about the gap" :after #("move-clear"))
 (Beat "ask-repeat" "ask-repeat" rafi.id
  "Rafi says the third turn is a repeat of contact after the quiet clear turn. If the rubbing sound returns, the group can compare it with both earlier turns. The result remains a report about this setup and these turns, not about every possible sound."
  "Rafi explained why they restore contact for a third turn." :pattern "ask ?thing about the repeat" :after #("test-clear"))
 (Beat "ask-note" "ask-note" ada.id
  "Ada says the note should include all three results and the final position of the strip. A note that only said ‘wheel quiet’ would leave out the two sounds under contact. She will write after Jules chooses which setup to leave for the next visitor."
  "Ada will record all three results and the chosen final setup." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id home.id] :closed [home.id] :cast {jules.id road.id rafi.id road.id ada.id road.id}
 :props {spanner.id home.id bench None wheel None strip None touching None clear None mark None note None}
 :local {bench (Entity "feature" "the practice bench" #("bench") "A small public-side bench for the separate practice model.") wheel (Entity "feature" "the practice wheel" #("practice wheel" "wheel") "A small hand-turned model wheel, not a bicycle.") strip (Entity "feature" "the paper contact strip" #("strip") "A separate strip that can touch the practice wheel or sit clear.") touching (Entity "feature" "the touching mark" #("touching mark") "The position where the strip meets the wheel edge.") clear (Entity "feature" "the clear mark" #("clear mark") "The position where the strip is clear of the wheel.") mark (Entity "feature" "Rafi's setup arrow" #("arrow") "A paper arrow showing the strip's current marked place.") note (Entity "feature" "Ada's sound note" #("note") "A note for the observed turns and final strip position.")}
 :fixtures [spanner.id bench wheel strip touching clear mark note] :open-holders {bench "on" touching "on" clear "on"} :aliases {jules.id #("jules") rafi.id #("rafi") ada.id #("ada")}
 :answers {"what happened in the sound tests" test-answer "where is the strip" result-answer "what does the test prove" scope-answer} :village v))
(defclass JulesSound [story-type]
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-note") (in "set-clear" self.story)) (.play-beat (super) (beat._replace :reply "Ada says her note now records all three results and the final clear position of the strip." :reason "Ada described the completed note and the clear setup."))
        (and (= beat.id "ask-note") (in "set-touch" self.story)) (.play-beat (super) (beat._replace :reply "Ada says her note now records all three results and the final touching position of the strip." :reason "Ada described the completed note and the touching setup."))
        (and (= beat.id "ask-repeat") (in "test-again" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says the sound returned on the third turn after Jules restored contact. The three turns concern this practice model." :reason "Rafi described the completed repeat turn."))
        (and (= beat.id "ask-first") (in "test-clear" self.story) (not (in "test-again" self.story))) (.play-beat (super) (beat._replace :reply "Rafi says the first sound alone did not show the wheel was broken. The same wheel was quiet when the strip was clear; the contact repeat remains to be tested." :reason "Rafi distinguished the first two observations from the pending repeat."))
        (and (= beat.id "ask-first") (in "test-again" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says his first guess was that the wheel was broken. After sound with contact, quiet with the strip clear, and sound on restored contact, he now describes the strip as the cause in this practice setup." :reason "Rafi updated his first guess after the three turns."))
        (and (= beat.id "ask-gap") (in "restore-touch" self.story)) (.play-beat (super) (beat._replace :reply "Ada says the strip was clear for the quiet turn, then Jules restored contact for the repeat. Check its current marked position before describing the setup now." :reason "Ada distinguished the earlier gap from the later contact setup."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item note) (cond (in "set-clear" self.story) "Ada's note records sound with contact, quiet when clear, sound on restored contact; the stopped strip is now clear."
                           (in "set-touch" self.story) "Ada's note records sound with contact, quiet when clear, sound on restored contact; the stopped strip now touches."
                           True "Ada's note is ready for the observed turns and final position.")
        (= item strip) (if (= (.get self.positions strip) clear) "The paper strip is at the clear mark, away from the stopped practice wheel." "The paper strip is at the touching mark against the stopped practice wheel.")
        True (.description (super) item))))
(setv story-type JulesSound entry-room road.id anchor-facts #("jules-penn" "jules-penn-pedal-spanner" "alderbank-23-brook-turn" "brook-turn" "rafi-penn" "ada-firth")
 walkthroughs {"finish-clear" #("ask jules about the sound" "ask rafi about the first sound" "ask ada about the display" "prepare the sound model with jules" "check the sound model with rafi" "agree the sound test with ada" "turn the wheel with the strip with jules" "move the strip clear with jules" "turn the wheel with the strip clear with jules" "return the strip to touch with jules" "repeat the touching turn with jules" "compare the three turns with rafi" "choose the clear setup with jules" "set the strip clear with jules" "finish the clear display with ada")
 "finish-touch" #("ask jules about the sound" "ask rafi about the first sound" "ask ada about the display" "prepare the sound model with jules" "check the sound model with rafi" "agree the sound test with ada" "turn the wheel with the strip with jules" "move the strip clear with jules" "turn the wheel with the strip clear with jules" "return the strip to touch with jules" "repeat the touching turn with jules" "compare the three turns with rafi" "choose the touching setup with jules" "set the strip touching with jules" "finish the touching display with ada")})
(setv optional-walkthroughs {"finish-clear" #("ask jules about the sound" "ask rafi about the first sound" "ask ada about the display" "prepare the sound model with jules" "ask jules about the spanner" "check the sound model with rafi" "agree the sound test with ada" "turn the wheel with the strip with jules" "ask rafi about the guess" "move the strip clear with jules" "ask ada about the gap" "turn the wheel with the strip clear with jules" "ask rafi about the repeat" "return the strip to touch with jules" "repeat the touching turn with jules" "compare the three turns with rafi" "ask ada about the note" "choose the clear setup with jules" "set the strip clear with jules" "finish the clear display with ada")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
