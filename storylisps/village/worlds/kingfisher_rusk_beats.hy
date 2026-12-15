"Liv and Mo change a sound game while Rusk is nearby."
(import sys)
(import storylisps.adventures.runtime [Beat Entity RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) cat (v.fact "kingfisher-rusk") brush (v.fact "kingfisher-rusk-brush") liv (v.fact "liv-aster") mo (v.fact "mo-aster") home (v.one cat.id "home") road (v.one home.id "street") table "rusk-beat-table" rest "rusk-rest-place" window "rusk-window-place" tin "rusk-beat-tin" cloth "rusk-soft-cloth" first "rusk-first-tap" second "rusk-second-tap" card "rusk-beat-card" note "rusk-beat-note" outside "rusk-outside-place" inside "rusk-inside-place")
(assert (= (get home.fields "access") "family"))
(assert (= (cat.one "owner") liv.id))
(assert (= (brush.one "owner") liv.id))
(assert (= (brush.one "used-with") cat.id))
(assert (= (brush.one "kept-at") home.id))
(assert (brush.allowed? "shift" liv.id))
(assert (in mo.id (liv.targets "child")))
(setv entry-room road.id anchor-facts #("kingfisher-rusk" "kingfisher-rusk-brush" "kingfisher-23-leat-road" "leat-road" "liv-aster" "mo-aster"))
(defn seen [w] (cond (in "quiet-watch" w.story) "Rusk moved from its rest place toward the window after the quiet cloth turn." (in "outside-return" w.story) "Liv returned from the outside turn and saw Rusk at its rest place; she did not watch it while outside." (in "cat-moves" w.story) "Rusk moved away from the table after the first tin sound and stopped at its rest place." True "The group has not yet watched Rusk during the sound game."))
(defn plan-answer [w] (cond (in "quiet-end" w.story) "Mo and Liv made a quiet two-tap turn on cloth inside; Rusk later moved toward the window." (in "outside-end" w.story) "Mo and Liv took the tin outside for their two-tap turn; Liv later checked Rusk inside." (in "quiet-choice" w.story) "Liv chose the cloth for a quieter turn inside." (in "outside-choice" w.story) "Liv chose to take the tin turn outside with Mo." True "Liv has not yet chosen how to continue the sound game."))
(setv story-type (connected-story "Two Taps for Mo" road.id
 "Liv invites you to her home, where Mo wants to practise two taps on a small tin. Rusk can move around the room on its own. Liv watches what happens and can change either the sound surface or the distance of the game. Mo can make a soft turn on cloth inside, or take the tin outside with Liv."
 "Watch Rusk, then follow Liv and Mo's choice for the next two taps."
 {"quiet-end" #("soft-turn-inside" "Mo makes two quiet taps on the cloth inside.") "outside-end" #("tin-turn-outside" "Mo makes the tin turn outside with Liv.")}
 #((Beat "invite" "invite" liv.id
 "On Leat Road, Liv says Mo wants to practise two taps. Rusk is inside the family home. 'You may come in with us for this visit,' Liv says. 'We will watch Rusk and give it room to move.' Mo carries a small tin and asks Liv to listen for two turns."
 "Liv invited you to a sound game with Rusk nearby." :reveal #(#(liv.id home.id) #(mo.id home.id) #(table home.id) #(rest home.id) #(window home.id) #(cat.id window) #(tin mo.id) #(cloth table) #(card table) #(inside table) #(outside road.id)) :pattern "ask ?thing about rusk")
 (Beat "hear-mo" "hear-mo" mo.id
 "Inside, Mo sets the tin on the table. Liv says the game is to make two separate taps and stop. Rusk is near the window. Mo wants Liv to hear the taps, and Liv asks everyone to let the cat move away if it wants."
 "Mo placed the tin for the first tap." :after #("invite") :reveal #(#(tin table)) :pattern "ask ?thing about the tapping game")
 (Beat "first-sound" "make-sound" mo.id
 "Mo taps the tin once. It makes a clear sound. Mo keeps a hand still above the tin; the second tap has not happened. Liv watches Rusk without calling or touching it. The tin stays on the table."
 "Mo made one tin tap and paused." :after #("hear-mo") :reveal #(#(first table)) :pattern "make the first tin tap with ?thing")
 (Beat "cat-moves" "watch-rusk" liv.id
 "After the tin tap, Rusk leaves the window and walks to its rest place away from the table. 'It went over there,' Mo says. Liv agrees they saw the movement, but says one look cannot tell them why. She asks Mo to pause the second tin tap while they decide what to do."
 "Rusk moved to its rest place after the first tap." :after #("first-sound") :reveal #(#(cat.id rest)) :pattern "watch rusk after the tap with ?thing")
 (Beat "ask-plans" "ask-plans" liv.id
 "Liv offers Mo two ways to continue. Mo can make two soft taps on a folded cloth at the table while Rusk remains free to move. Or Mo and Liv can take the tin outside and play there, leaving Rusk inside. Mo agrees to either. Neither plan asks the cat to approach or proves why it moved."
 "Liv compared a softer surface and a farther place." :after #("cat-moves") :pattern "ask ?thing about the sound plans")
 (Beat "quiet-choice" "choose-quiet" mo.id
 "Mo chooses the cloth at the indoor table. Liv folds the cloth and places it in the inside practice place. The tin stays on the table; Mo has not yet made the two soft taps. Rusk remains at its rest place."
 "Mo chose the soft cloth inside." :after #("ask-plans") :group "plan" :reveal #(#(cloth inside)) :pattern "choose the cloth turn with ?thing")
 (Beat "quiet-first" "tap-cloth-first" mo.id
 "Mo taps the folded cloth once. Liv hears a softer sound than the tin tap and marks one on the beat card. Mo pauses with a hand above the cloth. The second soft tap has not happened yet, and Rusk remains free to move."
 "Mo made the first soft tap." :after #("quiet-choice") :reveal #(#(first card)) :pattern "make the first cloth tap with ?thing")
 (Beat "quiet-second" "tap-cloth-second" mo.id
 "Mo taps the folded cloth a second time and stops. Liv points to two marks on the beat card. Mo says the two taps were quieter than the tin. Rusk is still at its rest place at this moment; the group has not yet watched for a later move."
 "Mo made the second soft tap." :after #("quiet-first") :reveal #(#(second card)) :pattern "make the second cloth tap with ?thing")
 (Beat "quiet-watch" "watch-quiet" liv.id
 "After the soft turn, Rusk walks from its rest place toward the window on its own. Liv and Mo stay by the table. Liv says the group saw the cat move, but cannot say the quiet taps caused it to do so. Mo points without following."
 "Rusk moved toward the window after the soft turn." :after #("quiet-second") :reveal #(#(cat.id window)) :pattern "watch after the cloth turn with ?thing")
 (Beat "quiet-end" "finish-quiet" liv.id
 "Liv writes that Mo made two soft taps on the folded cloth inside, and Rusk later moved toward the window. The beat card and cloth stay at the table; the tin stays unused after its first tap. Mo says the soft turn was a different way to play the same two-tap game."
 "The soft indoor turn is complete." :after #("quiet-watch") :reveal #(#(note table)) :pattern "finish the cloth turn with ?thing")
 (Beat "outside-choice" "choose-outside" mo.id
 "Mo chooses to take the tin outside with Liv. Liv agrees to go with Mo and leaves Rusk free inside. Mo lifts the tin from the table; the cloth remains there. The outside turn has not happened yet."
 "Mo chose the tin turn outside." :after #("ask-plans") :group "plan" :reveal #(#(tin mo.id)) :pattern "choose the outside turn with ?thing")
 (Beat "go-outside" "go-outside" liv.id
 "Liv and Mo take the tin and beat card to the outside place on Leat Road. Rusk stays in the family home at its rest place, free to move. The group cannot see the cat from this outside place, so Liv will check inside afterward rather than guess what Rusk does."
 "Liv and Mo went outside with the tin." :after #("outside-choice") :reveal #(#(liv.id outside) #(mo.id outside) #(card outside)) :pattern "go outside for the turn with ?thing")
 (Beat "outside-taps" "tap-outside" mo.id
 "Mo taps the tin twice outside and stops. Liv hears two clear taps and marks them on the separate card. They do not claim to see or hear Rusk from this place. Mo keeps the tin outside while Liv goes back to check the cat."
 "Mo made two tin taps outside." :after #("go-outside") :reveal #(#(first card) #(second card) #(card outside)) :pattern "make the outside taps with ?thing")
 (Beat "outside-return" "check-inside" liv.id
 "Liv goes back inside and sees Rusk at its rest place. She did not watch the cat while outside, so she cannot say whether it moved in between. Mo remains at the outside place with the tin and beat card. Liv reports only what she can see now."
 "Liv returned and saw Rusk at the rest place." :after #("outside-taps") :reveal #(#(liv.id home.id)) :pattern "check rusk inside with ?thing")
 (Beat "outside-end" "finish-outside" liv.id
 "Liv writes that Mo made the two tin taps outside and that she saw Rusk at its rest place when she came back. She does not claim to have watched the cat during the outside turn. Mo returns inside with the tin and card; Rusk remains free at its rest place."
 "The outside tin turn and later check are complete." :after #("outside-return") :reveal #(#(mo.id home.id) #(tin table) #(card table) #(note table)) :pattern "finish the outside turn with ?thing")
 (Beat "detail-rusk" "detail-rusk" liv.id "Liv says Rusk is her cat and lives at the family home. It can choose to stay at its rest place or move toward the window. The group saw it move after the first tin tap, but one observation does not tell them the cat's reason." "Liv described Rusk." :after #("ask-plans") :pattern "ask ?thing about the cat")
 (Beat "detail-brush" "detail-brush" liv.id "Rusk's brush belongs to Liv and is kept at home. Liv may shift or lend it, but has not offered it to the visitor. This is a sound game, so the brush stays where Liv keeps it and nobody needs to touch Rusk." "Liv described the brush." :after #("ask-plans") :pattern "ask ?thing about the brush")
 (Beat "detail-tin" "detail-tin" mo.id "Mo points to the small tin used for the first tap. It made a clear sound at the table. Mo can take it outside with Liv if they choose that plan. The tin is for Mo's game, not something to use on the cat." "Mo described the tin." :after #("ask-plans") :pattern "ask ?thing about the tin")
 (Beat "detail-cloth" "detail-cloth" mo.id "Mo shows the separate cloth. Liv can fold it at the table for a softer two-tap turn. Mo will make one tap, pause, and make the second. The cloth changes the surface used for the game without asking Rusk to do anything." "Mo described the cloth." :after #("ask-plans") :pattern "ask ?thing about the cloth")
 (Beat "detail-rest" "detail-rest" liv.id "Liv points to Rusk's rest place, away from the table. Rusk went there on its own after the first tin tap. Liv will not carry the cat back to the window or block its path. It can stay or move when it chooses." "Liv described the rest place." :after #("ask-plans") :pattern "ask ?thing about the rest place")
 (Beat "detail-window" "detail-window" mo.id "Mo remembers that Rusk was near the window before the first tap and went toward its rest place afterward. The window place remains available. Mo says the group should write what they see, not tell the cat where it must go." "Mo described the window place." :after #("ask-plans") :pattern "ask ?thing about the window")
 (Beat "detail-card" "detail-card" liv.id "Liv shows the beat card for Mo's two taps. She can mark each tap in order. A card with two marks records the human game; it does not say what Rusk felt or did while someone was outside." "Liv described the beat card." :after #("ask-plans") :pattern "ask ?thing about the beat card")
 (Beat "detail-outside" "detail-outside" liv.id "Liv says she can go outside with Mo and the tin. They cannot see Rusk from that outside place. If they use it, Liv can return and check where the cat is afterward, without claiming to have watched the whole outside turn." "Liv described the outside place." :after #("ask-plans") :pattern "ask ?thing about outside")
 (Beat "detail-sound" "detail-sound" mo.id "Mo wants two separate taps, then a stop. The folded cloth can make a softer turn inside. The tin can be used farther away outside with Liv. Mo gets a real turn in either plan, but the surface and place change." "Mo described the sound plans." :after #("ask-plans") :pattern "ask ?thing about the two taps")
 (Beat "detail-visit" "detail-visit" liv.id "Liv says this is the family home. She invited you for one visit, including the group's possible outside turn. Once that visit ends, another entry needs another invitation. Rusk and the brush stay Liv's responsibility." "Liv described the visit." :after #("ask-plans") :pattern "ask ?thing about the visit")
 (Beat "detail-note" "detail-note" liv.id "Liv can write what the group observed after the chosen turn. She can distinguish a later move seen indoors from a position checked only after returning. The note should not claim the cat's reason or a movement no one watched." "Liv described the note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" mo.id "Mo compares the plans. The cloth gives them a quiet turn at the indoor table while Liv can watch Rusk. The tin gives a clear turn outside, but the group cannot watch the cat from there. Both let Mo play and leave Rusk free to move." "Mo compared the sound plans." :after #("ask-plans") :pattern "ask ?thing what the sound plans change")
 ) :rooms [road.id home.id] :cast {liv.id road.id mo.id road.id cat.id home.id} :props {brush.id home.id table None rest None window None tin None cloth None first None second None card None note None outside None inside None}
 :local {table (Entity "feature" "the sound game table" #("game table" "table") "The family table for Mo's sound game.") rest (Entity "feature" "Rusk's rest place" #("rest place") "A place away from the game table.") window (Entity "feature" "Rusk's window place" #("window place") "A place Rusk can reach on its own.") tin (Entity "feature" "Mo's game tin" #("game tin" "tin") "A small tin for Mo's tapping game.") cloth (Entity "feature" "the game cloth" #("game cloth" "cloth") "A separate cloth Liv can fold for a softer tap.") first (Entity "feature" "the first tap mark" #("first tap mark") "A mark for the first tap.") second (Entity "feature" "the second tap mark" #("second tap mark") "A mark for the second tap.") card (Entity "feature" "the two-tap card" #("beat card" "tap card") "Liv's card for the two taps.") note (Entity "feature" "the sound visit note" #("visit note" "note") "Liv's note of the chosen turn and observed cat position.") outside (Entity "feature" "the outside sound place" #("outside place") "A place on Leat Road for the tin game.") inside (Entity "feature" "the indoor cloth place" #("cloth place") "The table place for the folded cloth.")}
 :fixtures [brush.id table rest window tin cloth first second card note outside inside] :open-holders {table "on" rest "on" window "on" card "on" outside "on" inside "on"} :aliases {liv.id #("liv") mo.id #("mo") cat.id #("rusk" "cat")}
 :answers {"what did rusk do during the game" seen "what did liv choose for the game" plan-answer "where is rusk" (fn [w] (at-item w cat.id)) "where is the game tin" (fn [w] (at-item w tin)) "where is the beat card" (fn [w] (at-item w card))} :village v))
(defclass RuskBeats [story-type]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Liv before entering.")))
  (when (and (= room home.id) (in home.id self.visited) (not (and (in "outside-return" self.story) (not (in "outside-end" self.story))))) (raise (RuleError "That visit ended when you left. Ask Liv for another invitation another day.")))
  (.before-travel (super) room))
 (defn description [self item] (cond (and (= item cloth) (in "quiet-choice" self.story)) "Liv folded the cloth for Mo's soft taps." (and (= item note) (in "quiet-end" self.story)) "Mo made two soft cloth taps inside; Rusk later moved toward the window." (and (= item note) (in "outside-end" self.story)) "Mo made two tin taps outside; Liv later saw Rusk at its rest place." True (.description (super) item))))
(setv story-type RuskBeats)
(setv walkthroughs {"quiet-end" #("ask liv about rusk" "go to 23 leat road" "ask mo about the tapping game" "make the first tin tap with mo" "watch rusk after the tap with liv" "ask liv about the sound plans" "choose the cloth turn with mo" "make the first cloth tap with mo" "make the second cloth tap with mo" "watch after the cloth turn with liv" "finish the cloth turn with liv") "outside-end" #("ask liv about rusk" "go to 23 leat road" "ask mo about the tapping game" "make the first tin tap with mo" "watch rusk after the tap with liv" "ask liv about the sound plans" "choose the outside turn with mo" "go outside for the turn with liv" "go to leat road" "make the outside taps with mo" "check rusk inside with liv" "go to 23 leat road" "finish the outside turn with liv")})
(setv optional-walkthroughs {"quiet-end" #("ask liv about rusk" "go to 23 leat road" "ask mo about the tapping game" "make the first tin tap with mo" "watch rusk after the tap with liv" "ask liv about the sound plans" "ask liv about the cat" "ask liv about the brush" "ask mo about the tin" "ask mo about the cloth" "ask liv about the rest place" "ask mo about the window" "ask liv about the beat card" "ask liv about outside" "ask mo about the two taps" "ask liv about the visit" "ask liv about the note" "ask mo what the sound plans change" "choose the cloth turn with mo" "make the first cloth tap with mo" "make the second cloth tap with mo" "watch after the cloth turn with liv" "finish the cloth turn with liv")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
