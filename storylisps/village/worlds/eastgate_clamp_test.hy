"The Hold Before the Fix"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "market-walk") shed (village.fact "market-repair-shed") bench (village.fact "market-repair-shed-clamp-bench") brush (village.fact "market-repair-shed-clamp-bench-bench-brush") enzo (village.fact "enzo-lane") ciro (village.fact "ciro-lane") ned (village.fact "ned-lloyd") board "clamp-test-board" stand "clamp-test-stand" loose "clamp-test-loose-joint" held "clamp-test-held-joint" fixed "clamp-test-fixed-joint" tie "clamp-test-tie" weight "clamp-test-counter" tray "clamp-test-tray" fixed-note "clamp-test-fixed-note" tied-note "clamp-test-tied-note")
(assert (= road.id (shed.one "street")))
(assert (= shed.id (bench.one "building")))
(assert (= "staff" (get shed.fields "access") (get bench.fields "access")))
(assert (shed.allowed? "manage" enzo.id))
(assert (= bench.id (brush.one "kept-at")))
(assert (brush.allowed? "shift" enzo.id))
(assert (= enzo.id (ciro.one "parent")))
(defn fix-answer [w]
  (cond (in "finish-fix" w.story) "Enzo fixed the stand joint at the clamp bench. The counter stayed on during the repeat test."
        (in "finish-tie" w.story) "Ned chose a removable tie. The counter stayed on during the repeat test while the joint remains loose."
        (in "choose-fix" w.story) "Enzo fixed the stand joint. Ned can now repeat the test."
        (in "choose-tie" w.story) "The tie is on the stand. Ned can now repeat the test."
        True "Ned has not chosen a fix for the loose stand."))
(defn test-answer [w] (cond (in "test-tie" w.story) "Holding the joint and using a removable tie each kept the counter on the stand during a gentle test." (in "test-hold" w.story) "Enzo held the joint together; the counter stayed on during a gentle test." (in "test-loose" w.story) "The loose joint let the top tilt and the counter fell into the tray." True "The loose stand has not yet been tested."))
(defn access-answer [w] "Enzo manages the staff repair shed and clamp bench. He keeps its brush inside and brings the agreed stand outside for checks.")
(setv story-type (connected-story "The Hold Before the Fix" road.id
 "Outside the Market Repair Shed, Ned has a small wooden display stand with a loose joint. Ciro offers a counter to test whether the top stays level. Enzo can fix the joint at the staff clamp bench or offer a removable tie, but Ned wants to see what each actually holds first."
 "Test the loose joint and two holds, then let Ned choose the work."
 {"finish-fix" #("finish-fix" "Enzo fixes the joint and the counter stays on in a repeat test.") "finish-tie" #("finish-tie" "A removable tie holds the stand while the joint remains loose.")}
 #(
 (Beat "ask-enzo" "ask-enzo" enzo.id
 "Enzo meets Ned and Ciro outside the staff repair shed. Ned's small wooden display stand has a loose joint where the top meets its support. ‘I can hold it together to see what changes before fixing anything,’ Enzo says. ‘Or we can try a removable tie.’ Ciro offers one counter as a test load and asks that a tray catch it if the top tips. Ned agrees to a gentle test before choosing work."
 "Enzo offers a held-together test and a removable tie before any repair." :pattern "ask ?thing about the stand")
 (Beat "ask-ned" "ask-ned" ned.id
 "Ned shows where the top shifts at the joint. He wants the stand to hold Ciro's counter for a small display, but does not want Enzo to change the wood until he understands the options. A fixed joint would keep the pieces together; a removable tie could be taken off and would leave the joint loose. Enzo agrees to bring the stand inside only if Ned chooses the bench work."
 "Ned wants to compare a fixed joint with a removable tie before agreeing." :pattern "ask ?thing about the joint" :after #("ask-enzo"))
 (Beat "set-tray" "set-tray" ciro.id
 "Ciro puts a tray on a separate board at the side of Market Walk, clear of the shed door and public path. Enzo places Ned's stand above it. Ciro puts his single counter on the top while Ned watches. If the stand tilts, the counter can fall into the tray rather than onto the path. The test uses only this counter and a gentle movement."
 "Ciro sets a tray to catch the single counter during the test." :pattern "set the tray with ?thing" :after #("ask-ned") :reveal #(#(stand tray) #(weight stand) #(loose stand)))
 (Beat "test-loose" "test-loose" ned.id
 "Ned gently touches the loose stand. Its top tilts at the joint and Ciro's counter slides into the tray. Ciro leaves it there and points to the joint as the source of the tilt. Enzo asks him to use the same counter after each hold. The result concerns this counter and this gentle movement."
 "The loose joint allowed the top to tilt and the counter fell into the tray." :pattern "test the loose stand with ?thing" :after #("set-tray") :reveal #(#(weight tray)))
 (Beat "test-hold" "test-hold" enzo.id
 "Enzo presses the two sides of the joint together by hand while Ciro replaces the same counter on top. Ned gives the stand the same gentle touch. The counter stays on while Enzo holds the joint. Enzo releases it and returns the counter to Ciro. ‘That suggests holding this joint can help,’ he says. ‘It does not prove a finished repair until we test it again after the work.’"
 "Holding the joint kept the counter on in the gentle test; no repair has happened." :pattern "test the held joint with ?thing" :after #("test-loose") :reveal #(#(held board) #(weight ciro.id)))
 (Beat "test-tie" "test-tie" ned.id
 "Enzo removes the hand hold and places a removable tie around the joint. Ciro puts the same counter on top and Ned gives the same gentle touch. The counter stays on. Ned asks whether the joint is fixed now. ‘No,’ Enzo says. ‘The tie holds it while it is in place; take it away and the joint is still loose.’ They remove the tie for the choice."
 "A removable tie held the counter during the same gentle test; the joint remains loose." :pattern "test the tie with ?thing" :after #("test-hold") :reveal #(#(held board) #(tie board) #(weight ciro.id)))
 (Beat "ask-choice" "ask-choice" ned.id
 "Ned compares the results. Enzo can take the stand to the staff clamp bench and fix the joint, then bring it out for the same counter test. Or Ned can use the removable tie, keeping the wood unchanged while accepting that the tie must stay in place. Ciro asks to use the same counter and gentle touch either way. Enzo agrees and will not claim a heavy load has been tested."
 "Ned can choose a fixed joint or a removable tie and repeat the same limited test." :pattern "ask ?thing about the two holds" :after #("test-tie"))
 (Beat "choose-fix" "choose-fix" ned.id
 "Ned chooses the joint fix and gives Enzo permission to take the stand to the clamp bench. Enzo carries it inside alone; the shed and bench are staff spaces. He keeps the bench brush at its place and brings the stand back after fixing the joint. Ciro holds the counter outside until Ned is ready to repeat the test."
 "Ned permits Enzo to fix the joint at the staff bench." :pattern "choose the joint fix with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(stand enzo.id) #(loose board) #(fixed stand)))
 (Beat "choose-tie" "choose-tie" ned.id
 "Ned chooses the removable tie. Enzo puts it around the joint and shows Ned how to remove it without changing the wood. The loose joint remains underneath, so Ned will keep the tie in place when using the stand. Ciro holds the counter ready for the repeat test. Nobody needs to enter the staff shed for this option."
 "Ned chooses the removable tie; the original joint remains loose." :pattern "choose the tie with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(tie stand)))
 (Beat "finish-fix" "finish-fix" ned.id
 "Enzo sets the fixed stand over the tray. Ciro places the same counter on top, and Ned gives the same gentle touch. The counter stays on. Ned checks the joint and accepts the stand, while Ciro takes his counter back. Enzo says the repeat supports this small test, not a claim about every possible load. The note says the joint was fixed, and the bench brush remains inside."
 "The fixed joint kept the counter on in the repeat test; Ned receives the stand." :pattern "finish the joint fix with ?thing" :after #("choose-fix") :group "ending" :reveal #(#(stand ned.id) #(weight ciro.id) #(fixed-note board)))
 (Beat "finish-tie" "finish-tie" ned.id
 "Enzo sets the tied stand over the tray. Ciro places the same counter on top, and Ned gives the same gentle touch. The counter stays on. Ned checks the removable tie and accepts the stand, while Ciro takes his counter back. Enzo says the joint remains loose under the tie and this one counter is the tested load. The note says to keep the tie in place for this use."
 "The removable tie held the counter in the repeat test; Ned receives the stand." :pattern "finish the tied stand with ?thing" :after #("choose-tie") :group "ending" :reveal #(#(stand ned.id) #(weight ciro.id) #(tied-note board)))
 (Beat "ask-access" "ask-access" enzo.id
 "You ask to use the clamp bench. Enzo says the shed and bench are for staff; he manages them and will do any agreed work inside. The bench brush belongs to the shed and stays at the bench, though Enzo may move it to sweep. Ned can inspect and test the returned stand outside. Ciro agrees that the tray and counter are separate practice things, not permission to use the staff tools."
 "Enzo handles the staff bench and keeps its brush inside." :pattern "ask ?thing about the bench" :after #("ask-enzo"))
 (Beat "ask-counter" "ask-counter" ciro.id
 "Ciro shows the single counter he offered. It is light enough for this demonstration and will fall only into the tray during the test. Ned asks whether it represents a full display. ‘No,’ Ciro says. ‘It is the one thing we can repeat in the same way.’ Enzo agrees that neither a hand hold nor a tie has been proved for other loads."
 "Ciro offers one counter for a repeatable, limited test." :pattern "ask ?thing about the counter" :after #("ask-ned"))
 (Beat "ask-hold" "ask-hold" enzo.id
 "Enzo points to where he held the two sides together. Ned recalls seeing the counter stay on top, with the tray underneath. Ciro asks what the hand hold showed. ‘Holding the joint helped in that test,’ Enzo says. ‘A finished joint needs its own test.’ Ned asks Ciro to use the same counter again."
 "The hand hold is a trial, not a completed repair." :pattern "ask ?thing about the hand hold" :after #("test-hold"))
 (Beat "ask-touch" "ask-touch" ned.id
 "Ned shows how he will give the stand the same gentle touch each time: one finger against the side of the top. Ciro asks him not to push until the stand falls. Ned agrees; the tray is there to catch the counter if the loose joint tilts, not to make a fall happen. Enzo says repeating the same small movement makes the three observations easier to compare."
 "Ned will use the same gentle touch for the loose, held, and tied tests." :pattern "ask ?thing about the gentle touch" :after #("set-tray"))
 (Beat "ask-repeat" "ask-repeat" ciro.id
 "Ciro points to the counter and asks to use it again after the work. Enzo agrees. The same counter, the same tray, and Ned's same gentle touch will let them compare the repeat with the first test. Ned asks whether that proves a heavy object is safe on the stand. ‘It tells us what happened with this counter today,’ Ciro says."
 "The repeat uses the same counter and touch; it does not test a heavier load." :pattern "ask ?thing about the repeat" :after #("test-loose"))
 (Beat "ask-choice-limit" "ask-choice-limit" ned.id
 "Ned points to the two trial results. Both kept the counter on during the gentle touch, but only the bench work would change the loose joint. The tie can be removed, which also means Ned must remember to keep it in place for this use. Enzo says he can do either without promising that the stand will support every object. Ned asks for a moment to choose."
 "The fix changes the joint; the tie remains removable and must stay in place for the tested use." :pattern "ask ?thing about the difference" :after #("ask-choice"))
 (Beat "ask-remove" "ask-remove" ned.id
 "Ned asks what happens when the tie comes off. Enzo releases it and shows that the joint can move again. The tie can be replaced, but it has not changed the wood. Ciro asks whether the counter should be left on while the tie is removed. Ned says no; Ciro takes it first and the tray stays underneath. The group can compare that limit with a fixed joint."
 "Removing the tie leaves the original joint loose again." :pattern "ask ?thing about removing the tie" :after #("test-tie")))
 :rooms [road.id] :cast {enzo.id road.id ciro.id road.id ned.id road.id} :props {board road.id tray board stand None loose None held None fixed None tie board weight ciro.id fixed-note None tied-note None}
 :local {board (Entity "feature" "repair test board" #("board") "A board outside the staff shed for the stand and tray.") tray (Entity "feature" "catch tray" #("tray") "A tray beneath the stand for the offered counter.") stand (Entity "feature" "Ned's display stand" #("stand") "A small wooden display stand with a joint to test.") loose (Entity "item" "loose joint" #("loose joint") "The joint can move unless held or tied.") held (Entity "item" "hand hold record" #("hold") "The counter stayed on while Enzo held the two sides together.") fixed (Entity "item" "fixed joint" #("fixed joint") "Enzo fixed the joint at the staff clamp bench.") tie (Entity "item" "removable tie" #("tie") "A tie that holds the joint while it remains in place.") weight (Entity "item" "test counter" #("counter") "Ciro's single counter for the repeated gentle test.") fixed-note (Entity "item" "fixed joint note" #("note") "The joint was fixed and the single counter stayed on during a gentle repeat.") tied-note (Entity "item" "tie note" #("note") "The joint remains loose; keep the tie in place for the tested use.")}
 :fixtures [board tray stand loose held fixed tie weight fixed-note tied-note] :open-holders {board "on" tray "on" stand "on"} :aliases {enzo.id #("enzo") ciro.id #("ciro") ned.id #("ned")}
 :answers {"fix" fix-answer "test" test-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("market-walk" "market-repair-shed" "market-repair-shed-clamp-bench" "market-repair-shed-clamp-bench-bench-brush" "enzo-lane" "ciro-lane" "ned-lloyd") walkthroughs {"finish-fix" #("ask enzo about the stand" "ask ned about the joint" "set the tray with ciro" "test the loose stand with ned" "test the held joint with enzo" "test the tie with ned" "ask ned about the two holds" "choose the joint fix with ned" "finish the joint fix with ned") "finish-tie" #("ask enzo about the stand" "ask ned about the joint" "set the tray with ciro" "test the loose stand with ned" "test the held joint with enzo" "test the tie with ned" "ask ned about the two holds" "ask ned about the difference" "choose the tie with ned" "finish the tied stand with ned")})
(setv optional-walkthroughs {"finish-tie" #("ask enzo about the stand" "ask enzo about the bench" "ask ned about the joint" "ask ciro about the counter" "set the tray with ciro" "ask ned about the gentle touch" "test the loose stand with ned" "ask ciro about the repeat" "test the held joint with enzo" "ask enzo about the hand hold" "test the tie with ned" "ask ned about removing the tie" "ask ned about the two holds" "ask ned about the difference" "choose the tie with ned" "finish the tied stand with ned")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
