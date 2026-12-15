"A Sound for the Small Stage"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) store (village.fact "hazel-stage-store") femi (village.one store.id "stewards") deniz (village.fact "deniz-lowe") oded (village.fact "oded-lowe") street (village.one store.id "street") rail (village.fact "hazel-stage-store-costume-rail") clip (village.fact "hazel-stage-store-costume-rail-spring-clip") board "stage-sound-board" cloth "stage-sound-cloth" striker "stage-sound-stick" note "stage-sound-note")
(assert (= "staff" (get store.fields "access")))
(assert (store.allowed? "manage" femi.id))
(assert (in deniz.id (store.targets "workers")))
(assert (in deniz.id (oded.targets "parent")))
(assert (= rail.id (get (village.initial-placement clip.id) 0)))
(defn result-answer [w] (cond (in "finish-clear" w.story) "Femi kept the board uncovered for a clear tap; Deniz has the cloth and Oded has the note." (in "finish-soft" w.story) "Femi left the cloth on the board for a softer tap; Oded has the note." True "The group has not chosen the stage sound."))
(defn test-answer [w] (if (in "try-soft" w.story) "Oded heard both a clear tap on the board and a softer tap with cloth, from the chosen listening place." "Oded has not heard both stage sound tests."))
(defn access-answer [w] "Hazel Stage Store is for staff; Femi and Deniz bring offered sound pieces outside and keep the costume rail clip inside.")
(setv story-type
 (connected-story "A Sound for the Small Stage" street.id
 "Outside the staff Hazel Stage Store, Femi and Deniz are preparing a small sound for a story. Oded will listen from a place across the open space. A tap on a loose board can be clear or made softer with cloth; the group wants to test what Oded actually hears before choosing."
 "Try both sounds and choose one for the story."
 {"finish-clear" #("finish-clear" "The board stays uncovered for a clear tap.") "finish-soft" #("finish-soft" "The cloth stays on the board for a softer tap.")}
 #((Beat "ask-femi" "ask-femi" femi.id
    "Femi brings a loose board and a small stick outside Hazel Stage Store. ‘We need one sound for a story,’ he says. ‘The store is for staff, so Deniz and I brought these pieces out. We can tap the board as it is or put a cloth over the tapping place.’ He asks Oded to listen from the place the audience will use for their small test."
    "Femi offered an uncovered board or cloth-covered board for a sound test." :pattern "ask ?thing about the stage sound" :reveal #(#(board street.id) #(striker femi.id)))
   (Beat "ask-deniz" "ask-deniz" deniz.id
    "Deniz brings a separate cloth from the offered materials. ‘I want the sound to mark the boat reaching the bank, not cover Oded's next line,’ they say. Oded says he can listen from the far side of the open space and report what he hears. Femi agrees to make one tap each way, with a pause before Oded speaks."
    "Deniz wants a boat-arrival sound that leaves room for Oded's line." :pattern "ask ?thing about the story" :after #("ask-femi") :reveal #(#(cloth deniz.id)))
   (Beat "check-space" "check-space" femi.id
    "Femi puts the board on a low support beside Hazel Crescent and checks that the walking path is clear. Oded stands at the chosen listening place across the open space. Deniz remains by the board. Femi says the store's Costume Rail and spring clip stay inside; the loose board and cloth are the things offered for this outside test."
    "Femi set a clear path and kept the staff costume rail clip inside." :pattern "check the test space with ?thing" :after #("ask-deniz"))
   (Beat "try-clear" "try-clear" femi.id
    "Femi gives the uncovered board one tap, then waits. Oded hears a clear sound from his listening place and gives his next line. Deniz can hear both the tap and the line. Oded says the tap was easy to notice, but asks to hear the softer option before deciding whether it fits the story. The board remains uncovered for the moment."
    "Oded heard one clear board tap and then spoke his line." :pattern "try the clear tap with ?thing" :after #("check-space"))
   (Beat "try-soft" "try-soft" deniz.id
    "Deniz lays the offered cloth over the tapping place. Femi gives one tap with the same stick while Oded stays at the same listening place. Oded hears a softer sound and then says his line. He can distinguish the two trials from here. Deniz lifts the cloth away while they decide; this test does not say what a larger audience would hear."
    "Oded heard the cloth-covered tap as softer from the same place." :pattern "try the soft tap with ?thing" :after #("try-clear"))
   (Beat "compare" "compare" oded.id
    "Oded says the clear tap was easy to notice; the soft one left more room around his next line. Deniz says either can mark the boat's arrival, but they prefer not to promise that the result will sound the same from every seat. Femi agrees to leave the setup they choose ready for one practice telling."
    "Oded compared a clear cue with a softer cue from his tested place." :pattern "compare the sounds with ?thing" :after #("try-soft"))
   (Beat "practice-order" "practice-order" deniz.id
    "Deniz says the line just before the boat arrives. Femi waits for the end of the line, taps once, and leaves a pause. Oded then gives his next line. They repeat the order without making the sound louder. The test is about a cue between lines, not a claim that a louder tap is always easier to hear."
    "Deniz, Femi, and Oded practiced a line, one tap, a pause, and the next line." :pattern "practice the cue order with ?thing" :after #("compare"))
   (Beat "agree-choice" "agree-choice" femi.id
    "Femi asks whether the cloth should stay on the board or be kept separately. Deniz and Oded are willing to use either sound for the practice. Oded will keep a note of the chosen setup and the place from which he listened. Femi asks the visitor to choose the sound to leave ready."
    "The group will keep the chosen setup and a note of the listening place." :pattern "agree what to keep with ?thing" :after #("practice-order") :reveal #(#(note oded.id)))
   (Beat "choose-clear" "choose-clear" femi.id
    "You choose the clear tap. Femi leaves the tapping place uncovered and gives Deniz the separate cloth. Oded writes ‘clear board, this listening place’ on the note. Femi keeps the stick ready for the story; the store's spring clip remains inside on the Costume Rail."
    "Femi left the board uncovered and Deniz kept the cloth." :pattern "choose the clear sound with ?thing" :after #("agree-choice") :group "plan" :reveal #(#(cloth deniz.id)))
   (Beat "finish-clear" "finish-clear" oded.id
    "Deniz speaks the line, Femi taps the uncovered board once, and Oded gives his next line after the pause. He keeps the note of the clear setup and listening place. Deniz holds the unused cloth; the board stays uncovered for this practice."
    "The group used the clear board tap between the two lines." :pattern "finish the clear sound with ?thing" :after #("choose-clear") :group "ending")
   (Beat "choose-soft" "choose-soft" femi.id
    "You choose the softer tap. Deniz lays the cloth over the board's tapping place and Femi leaves it there. Oded writes ‘cloth on board, this listening place’ on the note. Femi keeps the stick ready; the store's spring clip remains inside, and the cloth is not fastened to it."
    "Deniz left the offered cloth on the board for the softer tap." :pattern "choose the soft sound with ?thing" :after #("agree-choice") :group "plan" :reveal #(#(cloth board)))
   (Beat "finish-soft" "finish-soft" oded.id
    "Deniz speaks the line, Femi taps the cloth-covered board once, and Oded gives his next line after the pause. He keeps the note of the soft setup and listening place. The cloth stays on the board for this practice; the sound is not claimed to be audible from every seat."
    "The group used the softer cloth-covered tap between the two lines." :pattern "finish the soft sound with ?thing" :after #("choose-soft") :group "ending")
   (Beat "ask-path" "ask-path" femi.id
    "Femi walks along the edge of the open space and moves the low support away from the walking path. Oded can stand across from it without asking a passer to go around the board. Deniz puts the loose cloth beside the support. If someone needs the path, the group can pause the sound test."
    "Femi kept the board and listeners clear of the public path." :pattern "ask ?thing about the path" :after #("check-space"))
   (Beat "ask-place" "ask-place" oded.id
    "Oded points to the place from which he will listen. Deniz asks him to stay there for both taps, so a change in distance will not be confused with a change in the cloth. Oded agrees. He can still ask for a break, and afterward they may try another place if they want to know what is heard there."
    "Oded kept the same listening place for both sound tests." :pattern "ask ?thing about the listening place" :after #("check-space"))
   (Beat "ask-stick" "ask-stick" femi.id
    "Femi holds up the small stick. He will use it for one tap in each trial, rather than change the tool as well as the board covering. Oded asks whether Femi can promise that both taps are exactly alike. Femi says no: he can try to make them similar and report what Oded hears, but this is a small practical comparison."
    "Femi kept the same stick for both trials without claiming exact force." :pattern "ask ?thing about the stick" :after #("check-space"))
   (Beat "ask-clear" "ask-clear" oded.id
    "Oded describes the first sound as clear from his place. Deniz asks whether clear means it would be heard at the far end of a crowded room. Oded says he only listened here, in this quiet space. He can report that he heard the tap before his line, not promise what another listener or setting would produce."
    "Oded limited his clear-sound report to this quiet listening place." :pattern "ask ?thing about the clear tap" :after #("try-clear"))
   (Beat "ask-cloth" "ask-cloth" deniz.id
    "Deniz shows the loose cloth before putting it on the board. It covers the place Femi taps but does not belong to the staff Costume Rail. Oded asks whether the cloth must be fixed permanently. Deniz says no: they can lift it away after the test or leave it loose for one practice. The store's spring clip stays inside."
    "Deniz offered a removable cloth without taking the staff rail clip." :pattern "ask ?thing about the sound cloth" :after #("try-clear"))
   (Beat "ask-soft" "ask-soft" oded.id
    "Oded describes the second sound as softer than the first from the same place. Femi asks whether softer means silent. Oded shakes his head: he did hear it. Deniz notes both facts, so the group does not mistake a quieter cue for no cue. Another listening place would need its own check."
    "Oded heard the softer tap and did not call it silent." :pattern "ask ?thing about the soft tap" :after #("try-soft"))
   (Beat "ask-repeat" "ask-repeat" femi.id
    "Femi gives one more tap with the cloth, waits, and then one without it. Oded hears both from the same place and again calls the cloth tap softer. Deniz reminds everyone that Femi is trying to make similar taps, not measuring exact sound. The repeated trial supports Oded's comparison here without proving a result elsewhere."
    "Femi repeated the two ways and Oded again heard the cloth tap as softer." :pattern "ask ?thing to repeat the taps" :after #("try-soft"))
   (Beat "ask-line" "ask-line" deniz.id
    "Deniz says the line before the boat arrives. Oded asks Femi to wait until the last word is finished before tapping. They try it, and Oded hears the line and then the cue. Deniz agrees that the place of the cue in the story matters as well as its sound. The group has not yet chosen the final covering."
    "Deniz and Oded placed the tap after the first line." :pattern "ask ?thing about the first line" :after #("compare"))
   (Beat "ask-pause" "ask-pause" oded.id
    "Oded asks for a short pause after the tap so he can start his next line without speaking over it. Femi taps once and waits for Oded to begin. Deniz listens and says the order is clear. They can use the same pause with either board setup; it is not evidence that the sound will suit every room."
    "Oded practiced beginning his next line after a pause." :pattern "ask ?thing about the pause" :after #("practice-order"))
   (Beat "ask-note" "ask-note" oded.id
    "Oded shows the note with spaces for the chosen setup and where he listened. He leaves the choice blank for now. Deniz asks if the note should say ‘everyone heard it.’ Oded says no: he can say what he heard from this place. He will write that limited result after the group chooses."
    "Oded will record his own listening place and the chosen setup." :pattern "ask ?thing about the note" :after #("agree-choice"))
   (Beat "ask-store" "ask-store" deniz.id
    "Deniz explains that the board and cloth were brought outside for this test by the people working with the Stage Store. The store itself remains for staff. Femi manages it, and the Costume Rail clip stays there. Oded can listen and help choose without going inside or moving the shop fixture."
    "Deniz explained the outside test and the staff-only store." :pattern "ask ?thing about the store" :after #("agree-choice"))
   (Beat "ask-change" "ask-change" femi.id
    "Femi says the cloth can be lifted off the board later if the group wants to test again. Choosing the soft sound leaves it in place for this practice; choosing the clear sound leaves it with Deniz. Neither choice changes the board permanently or establishes the sound in a different room."
    "Femi explained the two ways for this practice." :pattern "ask ?thing about changing the setup" :after #("agree-choice"))
   (Beat "ask-choice" "ask-choice" oded.id
    "Oded names the choices: a clear tap on the uncovered board or a softer tap through the cloth. Deniz agrees that either can mark the boat's arrival. Femi will wait for the first line and Oded will begin after a pause. They ask the visitor to choose which setup stays ready."
    "Oded accepted either sound with the same line and pause order." :pattern "ask ?thing which sound to use" :after #("agree-choice"))
   (Beat "ask-clip" "ask-clip" femi.id
    "You ask to take the spring clip from the Costume Rail. Femi says the Stage Store and its rail are for staff. He may shift the clip as the person managing the store, but the group has a separate cloth and does not need that fixture for this test. He keeps it inside and leaves the public path clear."
    "Femi kept the staff Costume Rail clip inside and offered a separate cloth." :pattern "ask ?thing about the costume clip" :after #("ask-femi")))
 :rooms [street.id store.id rail.id] :cast {femi.id street.id deniz.id street.id oded.id street.id}
 :props {clip.id None board None cloth None striker None note None}
 :local {board (Entity "feature" "the sound board" #("board") "A loose board for one clear or cloth-covered tap.") cloth (Entity "feature" "the sound cloth" #("cloth") "A loose cloth that can soften the tap.") striker (Entity "feature" "the small stick" #("stick") "Femi uses the same stick for both tests.") note (Entity "feature" "Oded's sound note" #("note") "A note of the chosen setup and listening place.")}
 :fixtures [clip.id board cloth striker note] :closed [store.id rail.id] :open-holders {board "on"} :aliases {femi.id #("femi") deniz.id #("deniz") oded.id #("oded")}
 :answers {"which sound was chosen" result-answer "what did oded hear" test-answer "who can use the stage store" access-answer} :village village))
(setv entry-room street.id anchor-facts #("hazel-stage-store" "hazel-stage-store-costume-rail" "hazel-stage-store-costume-rail-spring-clip" "femi-blake" "deniz-lowe" "oded-lowe" "hazel-crescent")
 walkthroughs {"finish-clear" #("ask femi about the stage sound" "ask deniz about the story" "check the test space with femi" "try the clear tap with femi" "try the soft tap with deniz" "compare the sounds with oded" "practice the cue order with deniz" "agree what to keep with femi" "choose the clear sound with femi" "finish the clear sound with oded") "finish-soft" #("ask femi about the stage sound" "ask deniz about the story" "check the test space with femi" "try the clear tap with femi" "try the soft tap with deniz" "compare the sounds with oded" "practice the cue order with deniz" "agree what to keep with femi" "choose the soft sound with femi" "finish the soft sound with oded")})
(setv optional-walkthroughs {"finish-clear" #("ask femi about the stage sound" "ask femi about the costume clip" "ask deniz about the story" "check the test space with femi" "ask femi about the path" "ask oded about the listening place" "ask femi about the stick" "try the clear tap with femi" "ask oded about the clear tap" "ask deniz about the sound cloth" "try the soft tap with deniz" "ask oded about the soft tap" "ask femi to repeat the taps" "compare the sounds with oded" "ask deniz about the first line" "practice the cue order with deniz" "ask oded about the pause" "agree what to keep with femi" "ask oded about the note" "ask deniz about the store" "ask femi about changing the setup" "ask oded which sound to use" "choose the clear sound with femi" "finish the clear sound with oded")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
