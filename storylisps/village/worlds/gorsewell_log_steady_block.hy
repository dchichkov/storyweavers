"A wedge and a flat face offer two checked ways to keep a practice block still."
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) log (v.fact "haw-garden-hut-outside-log") hut (v.one log.id "building") road (v.one hut.id "street") wedge (v.fact "haw-garden-hut-outside-log-log-wedge") jemal (v.one hut.id "stewards") kiran (v.fact "kiran-patel") meera (v.fact "meera-patel") board "log-steady-board" start "log-steady-start" stop "log-steady-stop" flat-place "log-steady-flat-place" brace "log-steady-brace" block "log-steady-block" flat "log-steady-flat-face" sheet "log-steady-sheet" rolled-note "log-steady-roll-note" wedge-note "log-steady-wedge-note" flat-note "log-steady-flat-note" wedge-result "log-steady-wedge-result" flat-result "log-steady-flat-result")
(assert (= "public" (get hut.fields "access")))
(assert (= "public" (get log.fields "access")))
(assert (hut.allowed? "manage" jemal.id))
(assert (= hut.id (wedge.one "owner")))
(assert (= log.id (wedge.one "kept-at")))
(assert (wedge.allowed? "shift" jemal.id))
(assert (not (wedge.allowed? "take" kiran.id)))
(assert (= kiran.id (meera.one "sibling")))
(setv flag "log-borrowed-paper-flag" flag-stand "log-flag-stand" flag-rest "log-flag-rest"
      flag-note "log-flag-check-note")
(defn flag-answer [w]
 (cond
  (in "finish-flag" w.story) "The block came back to the same mark after moving. The fallen flag kept that sign. In the wedged test the block stayed and the flag stood."
  (in "test-wedged-flag" w.story) "The block stayed at the start during the wedged push. The flag is still standing."
  (in "set-wedged-flag" w.story) "The block is wedged and the flag stands again. Meera has yet to push."
  (in "return-after-flag" w.story) "The block is back at the start. The fallen flag still shows that it rolled past."
  (in "push-past-flag" w.story) "The block rolled to the stop and the flag fell onto the lower rest."
  (in "set-flag" w.story) "The flag stands in the path of the rounded block. Meera has yet to push."
  True "They have yet to set out Huw's paper flag."))
(defn motion-answer [w] (cond (in "test-flat" w.story) "A gentle push moved the unbraced round block; the hut wedge held it for a separate push, and its checked flat face also held it for a separate push." (in "test-wedge" w.story) "A gentle push moved the unbraced round block; the hut wedge held it in place for a separate push. The flat face has not yet been tested." (in "test-round" w.story) "The unbraced round block moved from the start to the stop under a gentle push. Neither the wedge nor flat face has yet been tested." True "The practice block has not yet been pushed on the board."))
(defn placement-answer [w] (cond (= (.get w.positions block) flat-place) (if (in "test-flat" w.story) "The practice block is on its checked flat face, and the hut wedge is at the log." "The practice block is on its flat face, and the hut wedge is at the log; the push check remains.") (= (.get w.positions block) stop) "The round practice block is at the stop after the unbraced push." (= (.get w.positions block) start) (if (= (.get w.positions wedge.id) brace) "The round practice block is at the start with the hut wedge at the brace place." "The round practice block is at the start without the wedge beside it.") True "The practice block has not yet been set on the test board."))
(defn plan-answer [w]
 (cond
  (in "finish-flag" w.story) "Kiran set his sheet on the wedged block after the two flag checks. The paper flag is back in your pack."
  (in "set-flag" w.story) "Kiran is checking what the flag shows before placing his sheet."
  (in "finish-wedge" w.story) "The hut wedge holds the round block at the start while Kiran's sheet rests on it."
  (in "finish-flat" w.story) "The block rests on its checked flat face with Kiran's sheet on it; the hut wedge stays at the log."
  (in "set-wedge-final" w.story) "Jemal has put the wedge beside the round block; Kiran's sheet is not yet placed."
  (in "choose-wedge" w.story) "Kiran chose the wedge setup; the block is still on its flat face and the wedge remains at the log."
  (in "choose-flat" w.story) "Kiran chose the checked flat face; his sheet is not yet placed."
  True "Kiran has not yet chosen a way to keep the block still for his sheet."))
(setv story-type (connected-story "What Holds the Practice Block" road.id
 "Jemal brings a small practice block to the public Outside Log at Haw Garden Hut. A gentle push rolls its rounded side; the hut's own wedge can brace it, and a separate flat face can also keep this block still. Kiran chooses one tested setup for his sheet, leaving either the wedge in use or the flat face down with the wedge back at the log."
 "Test the round block, the hut wedge and the flat face, then set up the chosen plan."
 {"finish-wedge" #("finish-wedge" "The hut wedge braces the round block under Kiran's sheet.") "finish-flat" #("finish-flat" "The block rests on its flat face and the wedge remains at the log.")}
 #(
 (Beat "ask-jemal" "ask-jemal" jemal.id
 "Jemal manages the public Haw Garden Hut at 50 Well Steps. Kiran wants to rest a small paper sheet on a practice block during a lesson, but the block has a rounded side that can roll. The Outside Log is a public place in the hut; its name does not invite anyone to move a real log. Jemal offers a small separate block and a controlled check at the work board at the log."
 "Jemal offers a small practice block at the public Outside Log." :pattern "ask ?thing about the log")
 (Beat "ask-kiran" "ask-kiran" kiran.id
 "Kiran says his paper sheet is light, but he does not want it to move while he points to a picture on it. ‘Can we keep the block still without my hand on it?’ he asks. He is willing to use the hut's wedge if Jemal agrees, or a different face of the block if that works. He does not want to move the real log or take hut equipment away."
 "Kiran wants his sheet supported without holding the block." :after #("ask-jemal") :pattern "ask ?thing about the sheet")
 (Beat "ask-meera" "ask-meera" meera.id
 "Kiran's sibling Meera offers to make the same gentle push during each short check. She asks for a stop at the end of the board so the practice block cannot roll away. Jemal agrees and says a test of this little block on this board does not prove that a real log or a different object is safe to move. The group will keep hands clear and work slowly."
 "Meera will use the same gentle push at each checked setup." :after #("ask-kiran") :pattern "ask ?thing about the push")
 (Beat "visit" "visit" jemal.id
 "Jemal brings Kiran and Meera into the public hut and to the Outside Log place. The hut's log wedge is kept at this place and belongs to the hut; Jemal may shift or lend it, but Kiran may not take it. Jemal sets a separate short board with a start and a stop. He puts a small practice block and Kiran's sheet nearby, while the actual wedge remains at the log."
 "The public log place has a separate practice board, block and hut wedge." :after #("ask-meera") :pattern "visit the log with ?thing" :reveal #(#(jemal.id log.id) #(kiran.id log.id) #(meera.id log.id) #(board log.id) #(start board) #(stop board) #(flat-place board) #(brace board) #(block log.id) #(sheet log.id)))
 (Beat "inspect-block" "inspect-block" kiran.id
 "Kiran looks at the small practice block in Jemal's hand. Its visible side is round. Jemal says one other face is flat, but that face is against his hand and the group has not yet put it down or tested it. Meera points to the stop on the board. Kiran leaves his sheet nearby until they know which arrangement he wants to use."
 "The rounded side is visible; the flat face has not yet been checked." :after #("visit") :pattern "inspect the practice block with ?thing")
 (Beat "set-round" "set-round" jemal.id
 "Jemal sets the actual practice block on its rounded side at the start of the short board. The hut wedge stays at the log, away from the block. The stop is at the other end, and Kiran's sheet remains separate. Meera has not yet pushed; the flat face of the block is turned away from the group and is not visible from this position."
 "The round block is at the start without a brace, before the push." :after #("inspect-block") :pattern "set the round block with ?thing" :reveal #(#(block start)))
 (Beat "test-round" "test-round" meera.id
 "Meera gives the actual unbraced block one gentle push. It rolls along the short board from the start to the stop. Kiran watches the change of position and leaves his sheet aside. Jemal writes ROUND WITHOUT BRACE: MOVED on a separate note. They leave the block at the stop for inspection before returning it to the start."
 "The unbraced round block moved to the stop under a gentle push." :after #("set-round") :pattern "push the unbraced block with ?thing" :reveal #(#(block stop) #(rolled-note board)))
 (Beat "reset-round" "reset-round" jemal.id
 "Jemal returns the actual block on its rounded side to the start. Meera points to the stop it reached during the first push. The hut wedge remains at its place at the log and has not yet been fitted. Kiran says he has not put his sheet on the moving block."
 "The round block is back at the start without the wedge." :after #("test-round") :pattern "return the block to the start with ?thing" :reveal #(#(block start)))
 (Beat "fit-wedge" "fit-wedge" jemal.id
 "Jemal shifts the hut's actual wedge from its place at the log to the separate brace place beside the round block. The wedge touches the block on the side toward the stop. He leaves both pieces in position for inspection before Meera pushes. Kiran is not taking the wedge; Jemal retains control of the hut's equipment."
 "The hut wedge is beside the block, before its push test." :after #("reset-round") :pattern "fit the hut wedge with ?thing" :reveal #(#(wedge.id brace)))
 (Beat "test-wedge" "test-wedge" meera.id
 "Meera makes the same gentle push toward the stop. The actual round block stays at the start against the fitted wedge. Jemal checks that the wedge is still at the brace place and writes WEDGE: BLOCK STAYED on a separate note. The test concerns this block, board and small push; no one claims the wedge would hold a real log under any force."
 "The actual wedge held the practice block during the gentle push." :after #("fit-wedge") :pattern "push the wedged block with ?thing" :reveal #(#(wedge-note board)))
 (Beat "remove-wedge" "remove-wedge" jemal.id
 "Jemal lifts the hut wedge away from the practice block and returns it to its place at the public log. The block remains at the start on its rounded side. The wedge note stays on the board as a record of the earlier test. Kiran says removing the wedge does not mean the flat face has already been checked."
 "The hut wedge is back at the log; the flat face remains to be tested." :after #("test-wedge") :pattern "return the hut wedge with ?thing" :reveal #(#(wedge.id log.id)))
 (Beat "turn-flat" "turn-flat" jemal.id
 "Jemal turns the actual practice block to show its separate flat face, then places that face down on the marked flat place on the board. He points out the face before setting it down; a small separate face marker remains visible beside the block to show which side is against the board. Meera has not yet pushed it in this position. The wedge remains at the log."
 "The block is on its flat face, before the second way is tested." :after #("remove-wedge") :pattern "set the block on its flat face with ?thing" :reveal #(#(block flat-place) #(flat block)))
 (Beat "test-flat" "test-flat" meera.id
 "Meera gives the block the same gentle push while it rests on its flat face. The actual block stays at the flat place. Jemal writes FLAT FACE: BLOCK STAYED on another note. Kiran can now compare two actual checked ways to keep this block still for a small sheet. The hut wedge remains at its place at the log."
 "The actual flat face held the block during the gentle push." :after #("turn-flat") :pattern "push the flat block with ?thing" :reveal #(#(flat-note board)))
 (Beat "compare" "compare" kiran.id
 "Kiran compares the three checks. The rounded block moved when unbraced; it stayed against the hut wedge during one push and on its own flat face during another. He can keep the wedge beside the rounded block, or leave the wedge at the log and use the checked flat face. Meera says neither check tells them what would happen under a bigger push or with a real log."
 "Kiran has two checked ways to keep the practice block still." :after #("test-flat") :pattern "compare the steady setups with ?thing")
 (Beat "choose-wedge" "choose-wedge" kiran.id
 "Kiran chooses the round block with the hut wedge. The practice block is still on its flat face and the wedge is still at the log. Jemal agrees to shift the wedge for this use, and Meera offers to watch the sheet after it is placed. Kiran knows he must wait for the actual pieces to be set before calling the arrangement ready."
 "Kiran chose the wedge; the pieces have not yet been reset." :after #("compare") :group "choice" :pattern "choose the hut wedge with ?thing")
 (Beat "set-wedge-final" "set-wedge-final" jemal.id
 "Jemal turns the block back onto its rounded side at the start and fits the actual hut wedge at the checked brace place. The flat face is turned away from the group and its face marker is no longer visible. The sheet is still separate. Kiran checks the round block and wedge in their actual places before he puts the sheet on top."
 "The round block and wedge are set, but the sheet is not yet placed." :after #("choose-wedge") :pattern "set the final wedge with ?thing" :reveal #(#(block start) #(flat None) #(wedge.id brace)))
 (Beat "finish-wedge" "finish-wedge" kiran.id
 "Kiran rests his actual paper sheet on the round practice block while Jemal's fitted wedge braces it. He points to his picture without holding the block, and Meera sees the block stay at the start during this short look. Jemal writes SHEET ON ROUND BLOCK; WEDGE IN USE on a separate note. The hut wedge remains at the brace place for this lesson, under Jemal's care."
 "The sheet rests on the round block with the hut wedge in use." :after #("set-wedge-final") :group "ending" :pattern "finish the wedged sheet with ?thing" :reveal #(#(sheet block) #(wedge-result board)))
 (Beat "choose-flat" "choose-flat" kiran.id
 "Kiran chooses the checked flat face of the block. The practice block remains at the flat place, and the hut wedge remains at its place at the log. His sheet is still separate until he puts it on the block. Meera says she will watch that the chosen arrangement remains as it was during the gentle test."
 "Kiran chose the flat face; the sheet is still separate." :after #("compare") :group "choice" :pattern "choose the flat face with ?thing")
 (Beat "finish-flat" "finish-flat" kiran.id
 "Kiran rests his actual paper sheet on the block while its checked flat face stays down at the flat place. He points to his picture without holding the block, and Meera sees it remain there during the short look. Jemal writes SHEET ON FLAT BLOCK; WEDGE AT LOG on a separate note. The hut wedge has not moved from its place at the log for this arrangement."
 "The sheet rests on the flat block and the hut wedge remains at the log." :after #("choose-flat") :group "ending" :pattern "finish the flat sheet with ?thing" :reveal #(#(sheet block) #(flat-result board)))
 (Beat "ask-wedge" "ask-wedge" kiran.id
 "Kiran identifies the actual log wedge as belonging to Haw Garden Hut and normally kept at the Outside Log. Jemal may shift or lend it, while Kiran may not take it. Its permission is separate from Kiran's paper sheet and the small practice block. If Jemal uses it, the group can inspect its actual holder."
 "Jemal controls the hut's wedge." :after #("visit") :pattern "ask ?thing about the wedge")
 (Beat "ask-first" "ask-first" meera.id
 "Meera recalls gently pushing the rounded practice block without a brace; it moved from the start to the stop. Jemal returned it for the other checks. Later arrangements do not change the first result, and the test used a small block on this short board, not a real log."
 "The first push moved the unbraced practice block." :after #("reset-round") :pattern "ask ?thing about the first push")
 (Beat "ask-flat" "ask-flat" jemal.id
 "Jemal recalls turning the small block to its flat face and testing it with Meera's gentle push. It stayed at the flat place during that check. The flat face is a feature of this practice piece; the hut wedge is a separate piece with its own place and rules."
 "The flat-face result belongs to the practice block." :after #("test-flat") :pattern "ask ?thing about the flat test")
 ) :rooms [road.id hut.id log.id] :cast {jemal.id road.id kiran.id road.id meera.id road.id} :props {wedge.id log.id board None start None stop None flat-place None brace None block None flat None sheet None rolled-note None wedge-note None flat-note None wedge-result None flat-result None flag-stand None flag-rest None flag-note None}
  :local {flag-stand (Entity "feature" "the standing flag place" #("standing flag place") "A small place for a light flag in the path of the round block.")
  flag-rest (Entity "feature" "the fallen flag rest" #("fallen flag rest") "The rest beside the path where the flag can fall.")
  flag-note (Entity "feature" "the two flag checks" #("flag check note") "ROUND WITHOUT WEDGE: FLAG FELL. ROUND WITH WEDGE: FLAG STOOD.")
  board (Entity "feature" "short practice board" #("practice board" "board") "The separate short board with a start and a stop.") start (Entity "feature" "round block start" #("start place") "The start place for the block on its rounded side.") stop (Entity "feature" "practice block stop" #("stop place") "The stop at the far end of the short board.") flat-place (Entity "feature" "flat block place" #("flat place") "The checked place for the block with its flat face down.") brace (Entity "feature" "wedge brace place" #("brace place") "The checked place beside the round block for the hut wedge.") block (Entity "feature" "small practice block" #("practice block" "block") "The small separate block used for the gentle checks.") flat (Entity "item" "flat face marker" #("flat face") "The marker beside the block shows that its flat face is against the board.") sheet (Entity "item" "Kiran's picture sheet" #("picture sheet" "sheet") "Kiran's own small sheet for the lesson.") rolled-note (Entity "item" "unbraced push note" #("first note") "ROUND WITHOUT BRACE: MOVED.") wedge-note (Entity "item" "wedge push note" #("wedge note") "WEDGE: BLOCK STAYED.") flat-note (Entity "item" "flat face push note" #("flat note") "FLAT FACE: BLOCK STAYED.") wedge-result (Entity "item" "wedged sheet note" #("result note") "SHEET ON ROUND BLOCK; WEDGE IN USE.") flat-result (Entity "item" "flat sheet note" #("result note") "SHEET ON FLAT BLOCK; WEDGE AT LOG.")}
 :fixtures [wedge.id board start stop flat-place brace block flat sheet rolled-note wedge-note flat-note wedge-result flat-result flag-stand flag-rest flag-note] :open-holders {board "on" start "on" stop "on" flat-place "on" brace "on" block "on" flag-stand "on" flag-rest "on"} :aliases {jemal.id #("jemal") kiran.id #("kiran") meera.id #("meera") wedge.id #("log wedge" "wedge")} :answers {"what does the flag show" flag-answer "motion" motion-answer "placement" placement-answer "plan" plan-answer "where is wedge" (fn [w] (at-item w wedge.id))} :village v))
(defclass LogFlagCheck [story-type]
 (setv import-views {#("hazelcross-pendulum-same-place" "pendulum-spare-paper-flag")
        (ItemView flag (Entity "item" "Huw's spare paper flag" #("spare paper flag" "paper flag")
         "Huw's small folded paper flag. It can stand on one edge and tip over if something passes against it."))}
       linked-outcomes {"story" {"finish-flag" #("the-flag-keeps-a-sign" "Kiran checks both pushes with the flag and uses the wedged block for his sheet.")}}
       beats (+ story-type.beats #(
        (Beat "set-flag" "set-flag" jemal.id
         "You lend Huw's paper flag to Jemal. He sets the round block at the start and stands the flag in its path. A passing block can tip it onto the rest beside the path."
         "The rounded block is at the start, and the borrowed flag stands in its path."
         :after #("compare") :group "choice" :carry #(flag) :pattern "set the paper flag with ?thing"
         :reveal #(#(block start) #(flat None) #(flag-stand board) #(flag-rest board) #(flag flag-stand)))
        (Beat "push-past-flag" "push-past-flag" meera.id
         "Meera makes the same gentle push. The round block rolls from the start to the stop. Its side tips the light paper flag onto the rest beside the path. Kiran points to the two changes, then asks Jemal to put just the block back."
         "The unbraced block rolled to the stop and tipped the flag."
         :after #("set-flag") :pattern "roll the block past the flag with ?thing"
         :reveal #(#(block stop) #(flag flag-rest)))
        (Beat "return-after-flag" "return-after-flag" jemal.id
         "Jemal lifts the block back to its start mark and leaves the flag where it fell. Kiran looks at the block again. Its place matches what he saw before the push. The fallen flag still shows that it passed along this path."
         "The block returned to its start, and the flag kept the sign of its passage."
         :after #("push-past-flag") :pattern "return the block and leave the flag with ?thing" :reveal #(#(block start)))
        (Beat "set-wedged-flag" "set-wedged-flag" jemal.id
         "Jemal fits the hut wedge against the block and stands the flag again. Kiran asks Meera to repeat the same push."
         "The wedge is fitted and the flag stands again, before the second push."
         :after #("return-after-flag") :pattern "brace the block for the flag check with ?thing"
         :reveal #(#(wedge.id brace) #(flag flag-stand)))
        (Beat "test-wedged-flag" "test-wedged-flag" meera.id
         "Meera presses the rounded block gently toward the stop. The wedge holds it at the start. The light flag stays upright in the same place. Kiran can now compare the first fallen flag with the second flag that stayed up."
         "The wedged block and the standing flag stayed in place for this push."
         :after #("set-wedged-flag") :pattern "test the braced flag with ?thing")
        (Beat "finish-flag" "finish-flag" kiran.id
         "Kiran puts his sheet on the wedged block. Jemal writes both flag checks on a fresh note and hands you back Huw's flag. The wedge remains at the brace, holding the block at the start for Kiran's sheet."
         "The sheet stays on the wedged block, and the paper flag is back with the visitor."
         :after #("test-wedged-flag") :pattern "finish the two flag checks with ?thing"
         :reveal #(#(sheet block) #(flag-note board) #(flag "pack"))))))
 (defn take [self item]
  (when (and (= item flag) (in (.get self.positions item) #(flag-stand flag-rest)))
   (raise (RuleError "Jemal is using Huw's flag. He will return it after both checks.")))
  (.take (super) item))
 (defn description [self item]
  (cond
   (and (= item flag) (= (.get self.positions flag) flag-stand)) "The paper flag stands in the path of the block."
   (and (= item flag) (= (.get self.positions flag) flag-rest)) "The paper flag lies on the rest beside the path."
   True (.description (super) item))))
(setv story-type LogFlagCheck)
(setv entry-room road.id anchor-facts #("haw-garden-hut-outside-log" "haw-garden-hut-outside-log-log-wedge" "haw-garden-hut" "well-steps" "jemal-kade" "kiran-patel" "meera-patel"))
(setv common #("ask jemal about the log" "ask kiran about the sheet" "ask meera about the push" "visit the log with jemal" "go to haw garden hut" "go to outside log" "inspect the practice block with kiran" "set the round block with jemal" "push the unbraced block with meera" "return the block to the start with jemal" "fit the hut wedge with jemal" "push the wedged block with meera" "return the hut wedge with jemal" "set the block on its flat face with jemal" "push the flat block with meera" "compare the steady setups with kiran"))
(setv walkthroughs {"finish-wedge" (+ common #("choose the hut wedge with kiran" "set the final wedge with jemal" "finish the wedged sheet with kiran")) "finish-flat" (+ common #("choose the flat face with kiran" "finish the flat sheet with kiran"))})
(setv optional-walkthroughs {"finish-wedge" (+ common #("ask kiran about the wedge" "ask meera about the first push" "ask jemal about the flat test" "choose the hut wedge with kiran" "set the final wedge with jemal" "finish the wedged sheet with kiran"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
