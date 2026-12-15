"Enzo clears a practice strip so Ned can decide whether to use its line now."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) brush (v.fact "market-repair-shed-clamp-bench-bench-brush") bench (v.fact "market-repair-shed-clamp-bench") shed (v.one bench.id "building") road (v.one shed.id "street") enzo (v.fact "enzo-lane") ciro (v.fact "ciro-lane") ned (v.fact "ned-lloyd"))
(assert (= (brush.one "owner") shed.id))
(assert (= (brush.one "kept-at") bench.id))
(assert (brush.allowed? "shift" enzo.id))
(assert (brush.allowed? "take" enzo.id))
(assert (not (brush.allowed? "take" ned.id)))
(assert (shed.allowed? "manage" enzo.id))
(assert (= (get shed.fields "access") "staff"))
(assert (= (get bench.fields "access") "staff"))
(assert (= (ciro.one "parent") enzo.id))
(setv entry-room road.id anchor-facts #("market-repair-shed-clamp-bench-bench-brush" "market-repair-shed-clamp-bench" "market-repair-shed" "market-walk" "enzo-lane" "ciro-lane" "ned-lloyd"))
(setv table "brush-line-table" sample "brush-line-sample" grit "brush-line-shavings" mark "brush-line-mark" tray "brush-line-tray" rest "brush-line-rest" paper "brush-line-paper" guide "brush-line-guide" waiting "brush-line-waiting" cover "brush-line-covered-face" fold "brush-line-paper-fold")
(defn sample-answer [w] (cond (in "store-sample" w.story) "Ned's practice strip rests face down at the waiting place; its line is covered." (in "fold-paper" w.story) "The practice strip is face up at the guide and Ciro's paper has been folded along the checked line." (in "set-guide" w.story) "The strip is face up at the guide; Ciro has not yet folded his paper." (in "sweep" w.story) "The strip is face up on the public table, with its line visible after the shavings were brushed aside." (in "bring" w.story) "Ned's practice strip is on the public table, and loose shavings cover its face." True "Ned has not yet set out his practice strip."))
(defn plan-answer [w] (cond (in "store-sample" w.story) "Ned chose to wait; the strip is face down, the paper remains flat, and Enzo returned the brush." (in "return-brush" w.story) "Ned chose the folding test; the folded paper is with Ciro and Enzo returned the brush." (in "fold-paper" w.story) "Ned chose the folding test; the paper is folded, while Enzo has yet to return the brush." (in "set-guide" w.story) "Ned chose the folding test; the strip is at the guide, but the paper is still flat." (in "choose-fold" w.story) "Ned chose the folding test; the strip and paper have not yet moved to the guide." (in "choose-wait" w.story) "Ned chose to wait; the strip remains face up until he turns it over." True "Ned has not yet chosen what to do with the strip."))
(defn line-answer [w] (cond (in "store-sample" w.story) "The line was visible after the sweep, but the strip is now face down; Ciro did not fold the paper." (in "check-line" w.story) "Ciro checked one straight line on the cleaned strip. It is a guide for this practice, not proof of any other measurement." (in "sweep" w.story) "A line is visible on the strip; the group has not yet checked how it can guide the paper." True "The strip's face has not yet been cleared, so the line has not been checked."))
(setv story-type (connected-story "The Line Under the Shavings" road.id
 "Ned has a small practice strip whose face is covered in loose shavings. Ciro wonders whether the strip could guide a fold in a separate paper sheet, but Ned wants to see its face first. Enzo manages the staff Market Repair Shed and can bring its Clamp Bench brush to a public table for a supervised sweep. Ned can then choose a checked folding test or put the strip face down for later."
 "Clear and inspect the strip, then carry out Ned's choice for Ciro's paper."
 {"finish-fold" #("paper-folded" "Ciro folded his paper along the checked line and Enzo returned the shed brush.") "finish-wait" #("strip-waits" "Ned left his strip face down for later and Ciro's paper stayed flat.")}
 #((Beat "ask" "ask-strip" enzo.id
 "On Market Walk, Ned holds a small wooden practice strip with loose shavings on its face. Ciro has a separate paper sheet and wonders whether a line on the strip could guide a fold. Ned asks to see the strip first: he does not want the paper pressed against material they have not checked. Enzo, who manages the staff Market Repair Shed and is Ciro's father, offers a public table and the shed's bench brush."
 "Enzo offered a public check before anyone folds the paper." :pattern "ask ?thing about the practice strip")
 (Beat "bring" "bring-brush" enzo.id
 "Enzo goes into the staff shed himself and brings out the actual Clamp Bench brush. He sets it at a rest on a public table; Ned sets his strip on the table with the shavings still covering its face. Ciro puts his own paper nearby, flat. Enzo says the brush belongs to the shed and he will move it himself. The staff shed and bench remain closed to the visitor."
 "The actual brush, covered strip and flat paper are on the public table." :after #("ask") :pattern "bring the bench brush with ?thing" :reveal #(#(table road.id) #(rest table) #(brush.id rest) #(sample table) #(grit sample) #(mark grit) #(tray table) #(paper table) #(guide table) #(waiting table) #(cover sample)))
 (Beat "ask-owner" "ask-owner" ned.id
 "Ned points to the loose shavings on his strip. ‘Please move them into the tray, not onto Ciro's paper,’ he says. Enzo agrees to use a few gentle strokes and stop so Ned can inspect the face. Ciro waits with his paper flat. Nobody claims to know exactly what the covered part shows before it is cleared."
 "Ned agreed to a careful sweep into the separate tray." :after #("bring") :pattern "agree the sweep with ?thing")
 (Beat "sweep" "sweep-strip" enzo.id
 "Enzo uses the actual shed brush to move the loose shavings from Ned's strip into the separate tray. A single straight pencil line is visible on the cleared face. He sets the brush back at the public rest. Ciro leaves his paper flat; the group has not yet checked the line as a folding guide."
 "The shavings are in the tray and one line is visible on the strip." :after #("ask-owner") :pattern "sweep the practice strip with ?thing" :reveal #(#(grit tray) #(mark sample) #(brush.id rest)))
 (Beat "check-line" "check-line" ciro.id
 "Ciro follows the visible straight line with his finger without marking the strip. Ned sees the same line and says it can be used for a small practice fold if the paper is placed against it carefully. Enzo points out that one line on this strip does not measure every piece of paper or repair anything by itself. Ciro's sheet remains flat and separate during the check."
 "Ciro and Ned checked the single line on the actual strip." :after #("sweep") :pattern "check the cleared line with ?thing")
 (Beat "offer" "offer-plans" enzo.id
 "Enzo offers two ways to finish. Ned can set the strip face up at the public guide and let Ciro make a practice fold along the checked line, or turn the strip face down at the waiting place and leave Ciro's paper flat for another day. Enzo will return the shed brush to the staff bench in either case. Ned asks for a moment to choose."
 "Ned can choose a folding test or a wait with the strip face down." :after #("check-line") :pattern "ask ?thing about the strip plans")
 (Beat "choose-fold" "choose-fold" ned.id
 "Ned chooses to let Ciro try the fold. ‘I have seen the line, and I am happy for this one sheet to be used with it,’ he says. Ciro thanks him and waits while Ned sets the strip at the guide. The strip is still on the public table and the paper is still flat; choosing the test has not moved or folded either one yet."
 "Ned chose the folding test; the placement and fold have not happened." :after #("offer") :group "plan" :pattern "choose the folding test with ?thing")
 (Beat "set-guide" "set-guide" ned.id
 "Ned moves his own strip face up to the marked guide place on the public table. The cleared line stays visible. Ciro holds his still-flat paper beside it and asks whether the edge is ready for the test. Ned checks the actual placement and says yes. Enzo leaves the brush at its rest until the group is finished with it."
 "The strip is face up at the guide; the paper remains flat." :after #("choose-fold") :pattern "set the strip at the guide with ?thing" :reveal #(#(sample guide)))
 (Beat "fold-paper" "fold-paper" ciro.id
 "Ciro places the edge of his paper against the checked line and makes one fold there. He lifts the folded sheet for Ned to see. Ned says this is the practice he agreed to, not a repair to the strip. The strip stays face up at the guide and the shed brush stays at the public rest until Enzo returns it."
 "Ciro folded his own paper using the checked line." :after #("set-guide") :pattern "fold the paper with ?thing" :reveal #(#(paper ciro.id) #(fold paper)))
 (Beat "return-brush" "return-brush" enzo.id
 "Enzo takes the shed's actual brush back into the staff repair shed and returns it to the Clamp Bench. He comes outside again. Ned keeps the strip face up at the public guide and Ciro holds his folded paper. The shavings remain in the separate tray rather than on the paper."
 "The brush is back at the staff bench; the folded paper is with Ciro." :after #("fold-paper") :pattern "return the brush after the fold with ?thing" :reveal #(#(brush.id bench.id)))
 (Beat "finish-fold" "finish-fold" ned.id
 "Ned checks the visible line at the guide and Ciro shows him the fold. Ciro says he knows which line he used because he saw it after Enzo cleared the shavings. Enzo has his brush back at the staff bench. Ned's decision allowed this one small test; it did not promise any further work."
 "The checked line guided Ciro's fold and the brush is back inside." :after #("return-brush") :pattern "finish the folding test with ?thing")
 (Beat "choose-wait" "choose-wait" ned.id
 "Ned chooses to wait. ‘I am glad we found the line, but I want to keep the strip for a later practice,’ he says. Ciro agrees not to fold his sheet today. The strip is still face up and the paper remains flat; Ned has not yet turned the strip over or put it at the waiting place."
 "Ned chose to wait; the visible strip and flat paper have not moved." :after #("offer") :group "plan" :pattern "choose to wait with ?thing")
 (Beat "store-sample" "store-sample" enzo.id
 "Ned turns his strip face down at the public waiting place, covering the line. Ciro leaves his paper flat on the table. Enzo carries the shed brush back inside and returns it to the staff Clamp Bench, then comes out again. The shavings remain in the separate tray; no one has folded Ciro's paper or changed the line."
 "The strip is face down at the waiting place, and the brush is back at the bench." :after #("choose-wait") :pattern "put the strip aside with ?thing" :reveal #(#(sample waiting) #(mark cover) #(brush.id bench.id)))
 (Beat "finish-wait" "finish-wait" ned.id
 "Ned points to the back of his face-down strip and says he can look at its line again when he is ready. Ciro keeps his paper flat. They remember seeing a straight line after the sweep, but do not say it is visible through the strip now. Enzo has returned the shed's brush to the staff bench."
 "The strip waits face down and the separate paper stays flat." :after #("store-sample") :pattern "finish the waiting plan with ?thing")
 (Beat "detail-shed" "detail-shed" enzo.id
 "Enzo manages the staff Market Repair Shed and its staff Clamp Bench. The bench brush belongs to the shed and normally stays at the bench. Enzo may take or shift it, while Ned, Ciro and the visitor cannot simply take it. He brought it to the public table himself; doing a check outside does not open the staff shed to visitors."
 "Enzo explained the staff boundary and the bench brush." :after #("bring") :pattern "ask ?thing about the staff bench")
 (Beat "detail-sweep" "detail-sweep" ned.id
 "Ned asked Enzo to move the loose shavings into the tray and keep them away from Ciro's paper. Enzo agreed and used the shed brush on the strip at the public table. Afterward Ned could see a single straight line. That observation concerns this strip after this sweep; it does not claim what might be under other shavings."
 "Ned described the agreed sweep." :after #("sweep") :pattern "ask ?thing about the sweep")
 (Beat "detail-line" "detail-line" ciro.id
 "Ciro says he saw and followed one straight line after Enzo cleared the face. He and Ned checked it before choosing what to do with it. The line can serve as a guide for this small practice fold if Ned agrees, but does not by itself fix the strip or measure a different paper. Ciro can remember the check even when Ned puts the strip face down."
 "Ciro described the cleared line." :after #("check-line") :pattern "ask ?thing about the line")
 (Beat "detail-choice" "detail-choice" ned.id
 "Ned says the folding test uses the actual line and Ciro's paper, while waiting keeps the paper flat and puts the strip face down. Both begin with the same sweep and check. He wanted to see the line before deciding. Enzo agreed to return the shed brush himself either way, and Ciro accepted that Ned could choose to stop."
 "Ned compared the folding test and the wait." :after #("offer") :pattern "ask ?thing about choosing the strip")
 (Beat "detail-brush" "detail-brush" enzo.id
 "Enzo says the Clamp Bench brush is shed equipment. He brought it outside for a supervised sweep, moved the loose material to a separate tray, and kept control of the brush. He can return it to the staff bench without asking Ned or Ciro to enter. The brush does not belong to a visitor just because the practice table is public."
 "Enzo described the supervised brush use." :after #("sweep") :pattern "ask ?thing about the bench brush")
 (Beat "detail-paper" "detail-paper" ciro.id
 "Ciro says the paper is his separate sheet. It was flat while the line was covered and while the group checked the cleared strip. A decision to fold is not itself a fold: the strip has to be placed and Ciro must make the action. If Ned chooses to wait, the paper can stay flat. Ciro is happy to follow Ned's choice about the strip."
 "Ciro described the separate paper and the action needed for a fold." :after #("check-line") :pattern "ask ?thing about the paper")
 (Beat "detail-tray" "detail-tray" enzo.id
 "Enzo points to the separate tray for the loose shavings. Ned asked for them to be kept off Ciro's paper. Sweeping into the tray clears the practice strip for the line check without pretending the material disappeared. Enzo says the tray can be emptied later after the group finishes; no one has put the shavings back on the strip during this practice."
 "Enzo described the separate shavings tray." :after #("sweep") :pattern "ask ?thing about the shavings tray")
 (Beat "detail-wait" "detail-wait" ned.id
 "Ned says a face-down strip keeps its line covered while it waits. He can turn it over again when he is ready; the group can remember what they saw without claiming to see through the wood. Waiting also leaves Ciro's paper flat. The decision is about this practice, not a claim that the line was not there before the sweep."
 "Ned described waiting with the strip face down." :after #("offer") :pattern "ask ?thing about waiting")
 (Beat "detail-guide" "detail-guide" ciro.id
 "Ciro shows the guide place on the public table. Ned can put the strip there face up if he chooses the folding test. Placing the strip at the guide does not itself fold the paper; Ciro must make the fold as a separate action. The guide belongs to this small demonstration and does not establish a measurement for other work."
 "Ciro described the guide place." :after #("offer") :pattern "ask ?thing about the guide place")
 (Beat "detail-public" "detail-public" ned.id
 "Ned says he can decide about his own practice strip while Enzo looks after the shed brush and Ciro keeps his own paper. The table is on Market Walk, outside the staff shed. The three can inspect and talk there without a visitor entering the repair room or taking the shed equipment. Their separate things stay separate throughout the check."
 "Ned described the separate jobs at the public table." :after #("bring") :pattern "ask ?thing about the public table")
 ) :rooms [road.id shed.id] :closed [shed.id] :cast {enzo.id road.id ciro.id road.id ned.id road.id}
 :props {bench.id shed.id brush.id bench.id table None sample None grit None mark None tray None rest None paper None guide None waiting None cover None fold None}
 :local {bench.id (Entity "feature" "the staff Clamp Bench" #("clamp bench" "bench") "The staff bench inside Market Repair Shed.") table (Entity "feature" "the public work table" #("work table" "table") "A table on Market Walk for the supervised check.") sample (Entity "feature" "Ned's practice strip" #("practice strip" "strip") "Ned's small wooden practice strip.") grit (Entity "feature" "the loose shavings" #("loose shavings" "shavings") "Loose shavings from the work table.") mark (Entity "feature" "the practice mark" #("practice mark" "mark") "One straight pencil line on Ned's strip.") tray (Entity "feature" "the shavings tray" #("shavings tray" "tray") "A separate tray for the loose shavings.") rest (Entity "feature" "the brush rest" #("brush rest" "rest") "A place for the shed brush at the public table.") paper (Entity "feature" "Ciro's paper" #("ciro paper" "paper") "Ciro's separate paper sheet.") guide (Entity "feature" "the public guide place" #("guide place") "A place on the table for Ned's strip during the folding test.") waiting (Entity "feature" "the strip waiting place" #("waiting place") "A place for Ned's strip to wait face down.") cover (Entity "feature" "the covered strip face" #("covered face") "The face of the strip while it is turned down.") fold (Entity "feature" "the paper fold" #("paper fold" "fold") "The fold Ciro made in his paper.")}
 :fixtures [bench.id brush.id table sample grit mark tray rest paper guide waiting cover fold] :open-holders {table "on" sample "on" tray "in" rest "on" guide "on" waiting "on" paper "on"} :aliases {brush.id #("bench brush" "shed brush") enzo.id #("enzo") ciro.id #("ciro") ned.id #("ned")}
 :answers {"what is visible on the strip" sample-answer "what did ned choose" plan-answer "what did ciro find" line-answer "where is the bench brush" (fn [w] (at-item w brush.id)) "where is ciros paper" (fn [w] (at-item w paper))} :village v))
(defclass BrushLine [story-type]
 (defn here? [self id] (cond (and (= id mark) (in (.get self.positions mark) [grit cover])) False (and (= id cover) (not (in "store-sample" self.story))) False True (.here? (super) id)))
 (defn description [self id] (cond (and (= id sample) (in "store-sample" self.story)) "Ned's practice strip is face down; its marked face is covered." (and (= id sample) (in "sweep" self.story)) "Ned's practice strip is face up with a straight line visible." (and (= id sample) (in "bring" self.story)) "Ned's practice strip has loose shavings covering its face." (and (= id paper) (in "fold-paper" self.story)) "Ciro's paper has one fold." (and (= id paper) (in "bring" self.story)) "Ciro's paper is flat." True (.description (super) id))))
(setv story-type BrushLine)
(setv common #("ask enzo about the practice strip" "bring the bench brush with enzo" "agree the sweep with ned" "sweep the practice strip with enzo" "check the cleared line with ciro" "ask enzo about the strip plans"))
(setv walkthroughs {"finish-fold" (+ common #("choose the folding test with ned" "set the strip at the guide with ned" "fold the paper with ciro" "return the brush after the fold with enzo" "finish the folding test with ned")) "finish-wait" (+ common #("choose to wait with ned" "put the strip aside with enzo" "finish the waiting plan with ned"))})
(setv optional-walkthroughs {"finish-fold" (+ common #("ask enzo about the staff bench" "ask ned about the sweep" "ask ciro about the line" "ask ned about choosing the strip" "ask enzo about the bench brush" "ask ciro about the paper" "ask enzo about the shavings tray" "ask ned about waiting" "ask ciro about the guide place" "ask ned about the public table" "choose the folding test with ned" "set the strip at the guide with ned" "fold the paper with ciro" "return the brush after the fold with enzo" "finish the folding test with ned"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
