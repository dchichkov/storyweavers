"A Leaf With Room"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) lane (village.fact "northmere-lane") greenhouse (village.fact "northmere-greenhouse") stand (village.fact "northmere-greenhouse-plant-stand") marker (village.fact "northmere-greenhouse-plant-stand-location-marker") pavel (village.fact "pavel-cruz") bea (village.fact "bea-cruz") celia (village.fact "celia-cruz") pot "stand-leaf-pot" plant "stand-live-plant" leaf "stand-long-leaf" neighbor "stand-neighbor-card" table "stand-leaf-table" touch "stand-leaf-touch" turned "stand-leaf-turned" support "stand-leaf-support" note-turn "stand-turn-note" note-support "stand-support-note")
(assert (= lane.id (greenhouse.one "street")))
(assert (= greenhouse.id (stand.one "building")))
(assert (= "staff" (get greenhouse.fields "access") (get stand.fields "access")))
(assert (greenhouse.allowed? "manage" pavel.id))
(assert (= stand.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" pavel.id))
(assert (in bea.id (pavel.targets "child")))
(assert (in bea.id (celia.targets "child")))
(defn leaf-answer [w] (cond (in "finish-turn" w.story) "Pavel returned the real plant to the stand with the pot turned so the long leaf has space." (in "finish-support" w.story) "Pavel returned the real plant with a loose support holding the long leaf away from its neighbor." (in "check-leaf" w.story) "The long leaf touches the neighboring card in the starting arrangement." True "The long leaf of the plant has not yet been checked."))
(defn follow-answer [w] (cond (in "finish-turn" w.story) "Bea will remind Pavel to check the turned leaf at the stand later; the note describes its new direction." (in "finish-support" w.story) "Bea will remind Pavel to check the loose support later; the note says not to tighten it." True "The later check has not yet been agreed."))
(defn access-answer [w] "Pavel manages the staff greenhouse and plant stand. He moves the actual pot outside for the check and returns it himself; the stand marker stays inside.")
(setv story-type (connected-story "A Leaf With Room" lane.id
 "On Northmere Lane, Pavel has noticed that a long leaf on a real plant in a pot touches the card beside it on the greenhouse plant stand. He brings the plant outside for Bea and Celia to inspect. They can give the leaf room by turning the pot or by adding a loose support, then agree who will check it later."
 "Inspect the actual leaf, try two ways to give it room, and leave a check plan."
 {"finish-turn" #("finish-turn" "The pot is returned turned, with a later leaf check.") "finish-support" #("finish-support" "The pot is returned with a loose support and a later check.")}
 #(
 (Beat "ask-pavel" "ask-pavel" pavel.id
 "Pavel explains that he manages the staff greenhouse and its plant stand. ‘A long leaf on this real plant touches the card beside its pot,’ he says. ‘I will bring the pot outside so we can look without entering the staff space.’ Bea asks whether the leaf needs to be cut. Pavel says no: they can see if turning the pot or adding a loose support gives it room without cutting it."
 "Pavel offers to inspect the actual real plant outside rather than cut its leaf." :pattern "ask ?thing about the plant")
 (Beat "bring-pot" "bring-pot" pavel.id
 "Pavel carries the actual plant in its pot from the stand to a table outside Northmere Lane. He brings a separate card showing where the neighboring card sits on the stand. The location marker of the stand stays inside; it belongs to the greenhouse. Bea and Celia can see the long leaf resting against the card in the starting arrangement. Pavel steadies the pot while they look."
 "Pavel brings the actual plant outside and leaves the stand marker inside." :pattern "bring the pot with ?thing" :after #("ask-pavel") :reveal #(#(pot table) #(neighbor table) #(touch leaf)))
 (Beat "ask-bea" "ask-bea" bea.id
 "Bea points to the long leaf and the card it touches. ‘The card is not part of the plant,’ she says. Celia asks whether the leaf is broken. Pavel says the group can see contact but should not say it is broken without seeing a break. Bea asks to give it room without cutting it or pulling it. Pavel agrees to handle the pot and any support himself."
 "Bea identifies the leaf touching a neighboring card and asks for a gentle change." :pattern "ask ?thing about the leaf" :after #("bring-pot"))
 (Beat "check-leaf" "check-leaf" pavel.id
 "Pavel holds the actual pot steady while Bea looks from the side. The long leaf rests against the neighboring card; the rest of the plant remains in the pot. Celia asks whether the group can simply move the card. Pavel says the card marks a neighboring place of the plant, so he wants to preserve that place and give this leaf room. The separate card outside shows the position without moving the staff stand marker."
 "The actual long leaf touches the neighboring card in the starting arrangement." :pattern "check the leaf with ?thing" :after #("ask-bea"))
 (Beat "try-turn" "try-turn" pavel.id
 "Pavel turns the pot a little on the table while keeping the neighboring card in the same place. The long leaf points away from the card and no longer touches it. Bea can see a clear gap. Pavel turns the pot back to its starting direction so they can try the support separately. Celia says this test changed the pot's direction, not the position of the neighboring card."
 "Turning the pot gave the leaf a gap without moving the neighboring card." :pattern "try turning the pot with ?thing" :after #("check-leaf"))
 (Beat "try-support" "try-support" pavel.id
 "Pavel places a soft support beside the leaf and loosely holds it away from the neighboring card without pulling the leaf tight. Bea points to the gap and asks whether the support can be removed. Pavel lifts it away again; the leaf returns to its starting position. Celia says the support can make room while the pot keeps its direction, but someone must check that the support stays loose."
 "A loose support made room while the pot kept its direction; it needs a later check." :pattern "try the loose support with ?thing" :after #("try-turn"))
 (Beat "ask-choice" "ask-choice" bea.id
 "Bea compares the tests. Turning changes the direction of the whole pot; the support leaves the pot facing as before but adds something that must be checked. Pavel says either can give the actual leaf room today. Celia asks who will check later rather than assuming either change is permanent. Bea offers to remind Pavel, and he agrees to examine the leaf at the stand."
 "Both tests gave the leaf room; Bea will remind Pavel to check the chosen change." :pattern "ask ?thing about the two changes" :after #("try-support"))
 (Beat "choose-turn" "choose-turn" pavel.id
 "Pavel turns the actual pot to the tested direction. Bea checks the long leaf no longer touches the neighboring card. Celia writes a note naming the direction and the later check; Bea will remind Pavel. The leaf has not been cut or tied, and the neighboring card has not moved. Pavel keeps the pot on the table until the group has checked the result."
 "Pavel turns the pot and Bea checks a gap beside the actual leaf." :pattern "choose the turn with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(touch table) #(turned leaf) #(note-turn table)))
 (Beat "choose-support" "choose-support" pavel.id
 "Pavel puts the loose support beside the actual leaf, leaving the pot in its starting direction. Bea checks that the support does not pull the leaf tight and that the leaf is clear of the neighboring card. Celia writes a note to check that the support stays loose; Bea will remind Pavel. The leaf has not been cut, and the neighboring card has not moved."
 "Pavel adds a loose support and Bea checks the actual leaf has room." :pattern "choose the support with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(touch table) #(support leaf) #(note-support table)))
 (Beat "finish-turn" "finish-turn" pavel.id
 "Pavel returns the actual pot to its place at the staff plant stand in the chosen direction. Bea reads the note and agrees to remind him to check the leaf there later. The neighboring card and stand marker remain where they were. Celia says the gap was observed today; the reminder is for a later check, not a claim that the plant cannot grow or move."
 "The actual plant returns turned to the staff stand with a later check agreed." :pattern "finish the turn plan with ?thing" :after #("choose-turn") :group "ending" :reveal #(#(pot stand.id)))
 (Beat "finish-support" "finish-support" pavel.id
 "Pavel returns the actual pot to its place at the staff plant stand with the loose support. Bea reads the note and agrees to remind him to check that it remains loose. The neighboring card and stand marker remain where they were. Celia says the gap was observed today; the reminder is for a later check, not a claim that the plant cannot grow or move."
 "The actual plant returns supported to the staff stand with a later check agreed." :pattern "finish the support plan with ?thing" :after #("choose-support") :group "ending" :reveal #(#(pot stand.id)))
 (Beat "ask-access" "ask-access" pavel.id
 "You ask to inspect the plant stand inside. Pavel says the greenhouse and stand are staff spaces. He manages them and can move the location marker, but it stays at the stand today. He has brought the actual pot outside, not a paper plant, so Bea and Celia can examine the leaf without entering. He will return the pot himself after the choice."
 "Pavel handles the staff stand and brings the actual pot outside for inspection." :pattern "ask ?thing about the stand" :after #("ask-pavel"))
 (Beat "ask-neighbor" "ask-neighbor" celia.id
 "Celia points to the separate card Pavel brought out. It represents the neighboring card's fixed position on the stand, not the neighboring plant itself. Moving this paper during the test would hide whether the leaf had gained space. Bea agrees to leave it still while Pavel tries the two changes. Pavel says the actual stand marker will also stay inside."
 "The outside card preserves the neighboring position during both trials." :pattern "ask ?thing about the neighboring card" :after #("ask-bea"))
 (Beat "ask-gap" "ask-gap" bea.id
 "Bea looks between the long leaf and the card after the turning trial. She can see a gap without pressing the leaf. Pavel asks whether that guarantees the gap will remain forever. Bea says no; the pot or plant may move or grow, so a later check matters. Celia suggests writing which way Pavel turned it rather than merely writing ‘fixed.’"
 "The turn made a visible gap today, and its direction should be recorded for a later check." :pattern "ask ?thing about the gap" :after #("try-turn"))
 (Beat "ask-pot" "ask-pot" pavel.id
 "Pavel shows Bea how he holds the pot from below while turning it on the table. He does not pull the leaf. Bea asks whether the neighboring card will stay at the same place. Pavel says yes; otherwise the group could make a gap by moving the reference rather than the plant. Celia watches the leaf while Pavel returns the pot to its starting direction for the second trial."
 "Pavel turns the pot without pulling the leaf or moving the neighboring card." :pattern "ask ?thing about the pot" :after #("try-turn"))
 (Beat "ask-checker" "ask-checker" celia.id
 "Celia asks who will remember the later check. Bea offers to remind Pavel, and Pavel agrees to look at the actual plant on its staff stand. If the pot is turned, he will compare its direction and the gap; if supported, he will check the support is still loose. Bea says the note should name the chosen change so neither has to guess what to look for."
 "Bea will remind Pavel, who will inspect the chosen change at the stand." :pattern "ask ?thing about the later check" :after #("ask-choice"))
 (Beat "ask-loose" "ask-loose" celia.id
 "Celia asks how tight the support should be. Pavel says it should not pull the leaf or bind it tightly; it is only holding the leaf away from the neighboring card for this trial. He removes it without pulling the plant. Bea asks to check it later if that plan is chosen. Pavel agrees to inspect it himself and adjust or remove it if it no longer leaves room."
 "The support must remain loose and be checked later if chosen." :pattern "ask ?thing about the support" :after #("try-support")))
 :rooms [lane.id greenhouse.id stand.id] :closed [greenhouse.id stand.id] :cast {pavel.id lane.id bea.id lane.id celia.id lane.id} :props {marker.id stand.id table lane.id pot stand.id plant pot leaf plant neighbor None touch None turned None support None note-turn None note-support None}
 :local {table (Entity "feature" "outside plant table" #("table") "A steady table for examining the actual plant in its pot.") pot (Entity "feature" "plant pot" #("pot") "The actual pot Pavel brought from the greenhouse plant stand.") plant (Entity "feature" "real plant" #("plant") "The real plant with a long leaf that touched the neighboring card.") leaf (Entity "feature" "long leaf" #("leaf") "The actual leaf being given room without cutting it.") neighbor (Entity "feature" "neighbor position card" #("card") "A separate card showing the neighboring card's position on the stand.") touch (Entity "item" "leaf contact" #("contact") "The leaf touches the neighboring card in the starting arrangement.") turned (Entity "item" "turned leaf position" #("turn") "The pot is turned so the long leaf is clear of the neighboring card.") support (Entity "item" "loose leaf support" #("support") "A loose support holds the leaf clear without pulling it tight.") note-turn (Entity "item" "turn check note" #("note") "Pavel turned the pot; Bea will remind him to check the leaf's direction later.") note-support (Entity "item" "support check note" #("note") "Pavel used a loose support; Bea will remind him to check that it stays loose.")}
 :fixtures [marker.id table pot plant leaf neighbor touch turned support note-turn note-support] :open-holders {table "on" pot "in" plant "on" leaf "on"} :aliases {pavel.id #("pavel") bea.id #("bea") celia.id #("celia")}
 :answers {"leaf" leaf-answer "follow" follow-answer "access" access-answer} :village village))
(setv entry-room lane.id anchor-facts #("northmere-lane" "northmere-greenhouse" "northmere-greenhouse-plant-stand" "northmere-greenhouse-plant-stand-location-marker" "pavel-cruz" "bea-cruz" "celia-cruz") walkthroughs {"finish-turn" #("ask pavel about the plant" "bring the pot with pavel" "ask bea about the leaf" "check the leaf with pavel" "try turning the pot with pavel" "try the loose support with pavel" "ask bea about the two changes" "choose the turn with pavel" "finish the turn plan with pavel") "finish-support" #("ask pavel about the plant" "bring the pot with pavel" "ask bea about the leaf" "check the leaf with pavel" "try turning the pot with pavel" "try the loose support with pavel" "ask bea about the two changes" "ask celia about the later check" "choose the support with pavel" "finish the support plan with pavel")})
(setv optional-walkthroughs {"finish-support" #("ask pavel about the plant" "ask pavel about the stand" "bring the pot with pavel" "ask bea about the leaf" "ask celia about the neighboring card" "check the leaf with pavel" "try turning the pot with pavel" "ask bea about the gap" "ask pavel about the pot" "try the loose support with pavel" "ask celia about the support" "ask bea about the two changes" "ask celia about the later check" "choose the support with pavel" "finish the support plan with pavel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
