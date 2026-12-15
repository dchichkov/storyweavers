"Lou and Kit choose how to clear a table."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) lou (village.fact "lou-hart") kit (village.fact "kit-hart") ott (village.fact "ott-piper") gloves (village.fact "lou-hart-gloves") home (village.one lou.id "home") street (village.one home.id "street") table "lou-small-table" cloth "lou-clean-cloth" mark "lou-sticky-mark" paper "lou-drawing-paper" note "lou-table-note")
(assert (= (get lou.fields "role") "cleaner"))
(assert (in kit.id (lou.targets "child")))
(assert (= (gloves.one "owner") lou.id))
(assert (gloves.allowed? "lend" lou.id))
(assert (not (gloves.allowed? "take" kit.id)))
(setv entry-room street.id anchor-facts #("lou-hart" "kit-hart" "ott-piper" "lou-hart-gloves" "gorsewell-21-gorse-way" "gorse-way"))
(defn result [w] (cond (in "dry-end" w.story) "Lou cleared loose crumbs from one dry end. Kit and Ott drew there while the sticky mark remained for later." (in "wet-end" w.story) "Lou wiped the sticky mark with a damp cloth and waited for that spot to dry before Kit and Ott used it." True "Lou has not chosen how to clear the table."))
(defn observation [w] (if (in "checked" w.story) "The table has loose crumbs and a separate sticky mark. A dry touch can move the crumbs but does not establish that the mark is gone." "The crumbs and the mark have not yet been checked separately."))
(setv story-type
 (connected-story "A Place for the Paper" street.id
  "Lou has a small table on Gorse Way. Kit and Ott want to draw together, but the table has loose crumbs at one end and a sticky mark at the other. Lou can clear the dry end quickly and leave the mark for later, or wipe the mark with a little water and wait for that spot to dry before setting paper there. Kit and Ott need to agree where they will draw."
  "Check the two marks, choose a cleaning plan, and leave the paper in a usable place."
  {"dry-end" #("dry-end-drawing" "The children drew on the cleared dry end.") "wet-end" #("wiped-end-drawing" "The children waited for the wiped end to dry.")}
  #((Beat "heard" "ask-table" lou.id
      "Lou sets a clean cloth beside the table. ‘I can clear the crumbs from one end now. The other mark feels sticky and may need a damp wipe. If I wet that end, the paper must wait until the spot dries.’ Kit wants to start drawing. Ott asks if there is enough clean dry space for both of them."
      "Lou offered a quick dry clearing or a damp wipe with a wait." :pattern "ask ?thing about the table")
    (Beat "checked" "check-marks" kit.id
      "Kit points to the loose crumbs. Lou moves a few with the dry cloth. Ott points to the separate mark; Lou touches it with the cloth and it stays. ‘Those are different jobs,’ Lou says. The group has not yet wiped the mark with water or called it clean."
      "The crumbs move dry; the separate sticky mark remains." :after #("heard") :reveal #(#(table street.id) #(cloth lou.id) #(mark table)) :pattern "check the two marks with ?thing")
    (Beat "heard-ott" "ask-space" ott.id
      "Ott lays a blank sheet above the dry end without putting it down. It fits there if he and Kit sit close together. Kit says he would like more room, but does not want the paper on a wet spot. Lou can wipe the other end and wait, or clear the dry end while the sticky mark remains."
      "The sheet fits on one dry end if the children sit close." :after #("checked") :reveal #(#(paper lou.id)) :pattern "ask ?thing about the drawing space")
    (Beat "detail-work" "detail-work" lou.id
      "Lou works as a cleaner and says the two marks need separate attention. Loose crumbs moved under the dry cloth; the other spot still felt sticky. Lou does not want to call the whole table clean from one small check. Kit asks where their paper can go without touching the mark."
      "The group discussed work." :after #("heard-ott") :pattern "ask ?thing about the work")
    (Beat "detail-gloves" "detail-gloves" lou.id
      "Lou’s gloves belong to Lou, who can lend them but has not offered them for this job. Kit does not need to take them. Lou will handle the cloth and the water. Ott and Kit can point to the space they need and place the paper once Lou says the chosen spot is ready."
      "The group discussed gloves." :after #("heard-ott") :pattern "ask ?thing about the gloves")
    (Beat "detail-crumbs" "detail-crumbs" kit.id
      "Kit shows Ott that loose crumbs moved when Lou touched them with the dry cloth. A few remain at that end until Lou clears it. Kit asks if moving the crumbs also removes the sticky mark. Lou says the mark is a separate spot and has not been wiped with water yet."
      "The group discussed crumbs." :after #("heard-ott") :pattern "ask ?thing about the crumbs")
    (Beat "detail-mark" "detail-mark" ott.id
      "Ott points to the spot at the other end. Lou says it feels sticky and remained after the dry touch. They could use a damp cloth there, then check that the surface is dry before putting paper down. Ott does not assume the mark has gone before that work is done."
      "The group discussed mark." :after #("heard-ott") :pattern "ask ?thing about the sticky mark")
    (Beat "detail-paper" "detail-paper" kit.id
      "Kit holds the blank sheet over the cleared end without setting it down yet. He and Ott can fit if they sit close and keep their elbows in. The paper should not cover the sticky mark or a damp spot. Ott likes being able to start sooner but would also like more room."
      "The group discussed paper." :after #("heard-ott") :pattern "ask ?thing about the paper")
    (Beat "detail-space" "detail-space" ott.id
      "Ott asks Kit to show where each person could sit at the dry end. They try their hands on either side of the blank sheet. It is close but possible. If Lou wipes the other end and it dries, they can use that larger area after waiting. Kit agrees to either plan with Ott."
      "The group discussed space." :after #("heard-ott") :pattern "ask ?thing about sharing the space")
    (Beat "detail-water" "detail-water" lou.id
      "Lou has a little clean water available for the cloth. They will use it only on the sticky spot if the group chooses the damp plan. The paper stays out of the way while the surface is damp. Lou will check the spot before saying it is ready for drawing."
      "The group discussed water." :after #("heard-ott") :pattern "ask ?thing about the water")
    (Beat "detail-wait" "detail-wait" kit.id
      "Kit wants to begin now but would like the larger end of the table too. Lou says the damp plan includes time for the spot to dry. Ott asks how long; Lou says they will check rather than promise a number before seeing the surface. Kit can decide whether the space is worth the wait."
      "The group discussed wait." :after #("heard-ott") :pattern "ask ?thing about waiting")
    (Beat "detail-dry" "detail-dry" lou.id
      "Lou can clear the loose crumbs with the dry cloth and leave the sticky mark alone. The children can use the smaller cleared end straight away. The mark will still be another job, so Lou will keep a note rather than describe the entire table as finished."
      "The group discussed dry." :after #("heard-ott") :pattern "ask ?thing about the dry plan")
    (Beat "detail-wipe" "detail-wipe" lou.id
      "Lou can wet part of the cloth and wipe the sticky mark. After that, the wiped end is damp and cannot hold the drawing paper yet. Lou will wait and check it before the children use it. The plan takes more time but may make that end available."
      "The group discussed wipe." :after #("heard-ott") :pattern "ask ?thing about the damp plan")
    (Beat "detail-check" "detail-check" ott.id
      "Ott asks if looking is enough to know whether the spot is dry. Lou offers to use the back of the clean cloth after waiting and say how it feels. Kit will keep the paper in hand until that check. The answer will describe this spot at that time."
      "The group discussed check." :after #("heard-ott") :pattern "ask ?thing how to check the spot")
    (Beat "detail-choice" "detail-choice" kit.id
      "Kit says the dry plan gives them a smaller place now while leaving the sticky mark. The damp plan makes them wait before using the larger end. Ott says he can accept either. Lou asks them to agree before moving the paper onto the table."
      "The group discussed choice." :after #("heard-ott") :pattern "ask ?thing what each plan costs")
    (Beat "detail-note" "detail-note" lou.id
      "Lou offers a separate note for the result. It can say the crumbs were cleared and the mark remains, or that the mark was wiped and the spot checked dry. The note will not claim that a future job has already been done. Kit asks Lou to keep it."
      "The group discussed note." :after #("heard-ott") :pattern "ask ?thing about the care note")
    (Beat "detail-path" "detail-path" ott.id
      "Ott checks that their chairs can stay close to the table without blocking the way on Gorse Way. Kit moves his bag under the table rather than into the path. Lou says they can pause and make room if another person passes while they draw."
      "The group discussed path." :after #("heard-ott") :pattern "ask ?thing about the path")
    (Beat "detail-drawing" "detail-drawing" kit.id
      "Kit wants to draw a boat with Ott. Ott wants space to add the bank beside it. They can share one sheet at the dry end if they take care with their elbows. Waiting for the wiped end gives them more room but does not give back the time spent waiting."
      "The group discussed drawing." :after #("heard-ott") :pattern "ask ?thing about the drawing")
    (Beat "detail-later" "detail-later" lou.id
      "If the children choose the dry end, Lou will remember the sticky mark for a later wipe. They will not promise a time without knowing the rest of the day. Kit asks that the mark stay named on the note so a later person does not think it was already cleaned."
      "The group discussed later." :after #("heard-ott") :pattern "ask ?thing about the later job")
    (Beat "dry-choice" "choose-dry" kit.id
      "Kit chooses to clear the dry end and share the smaller space. Ott agrees. Lou sweeps the loose crumbs away with the dry cloth and keeps the sticky mark separate. The children place their sheet on the cleared end. They can begin now, but the other mark still needs attention."
      "Lou cleared the dry end while leaving the sticky mark." :after #("heard-ott") :group "clean" :reveal #(#(paper table)) :pattern "choose the dry end with ?thing")
    (Beat "dry-check" "check-dry" ott.id
      "Ott checks the paper lies on the cleared end and does not touch the sticky mark. Kit moves his elbow so they both have space. Lou writes ‘crumbs cleared; sticky mark still there’ on a separate note. The children have a small place now, not a claim that the whole table is clean."
      "The paper is on the cleared dry end; the mark remains." :after #("dry-choice") :reveal #(#(note table)) :pattern "check the dry end with ?thing")
    (Beat "dry-end" "finish-dry" lou.id
      "Kit and Ott begin their drawing together at the dry end. Lou keeps the note to remember the sticky mark and keeps their own gloves. The group gained an immediate place for the paper, but Lou still has another cleaning job."
      "The children began drawing while the mark remained." :after #("dry-check") :reveal #(#(note lou.id)) :pattern "finish the dry end plan with ?thing")
    (Beat "wet-choice" "choose-wet" kit.id
      "Kit chooses to wait for the other end. Ott agrees. Lou uses a little water on the cloth and wipes the sticky mark, keeping the drawing paper in hand. The mark no longer feels sticky to Lou's cloth, but that part of the table is damp. The paper cannot go there until it dries."
      "Lou wiped the sticky mark and the spot is damp." :after #("heard-ott") :group "clean" :pattern "choose the damp wipe with ?thing")
    (Beat "wet-check" "check-wet" ott.id
      "After a short wait, Lou checks the wiped spot with the back of the clean cloth. It feels dry, and the sticky mark is gone from this spot. Kit and Ott set their sheet there. Lou writes ‘mark wiped; spot checked dry’ on the note; the test says nothing about other tables."
      "The wiped spot was checked dry before the paper went down." :after #("wet-choice") :reveal #(#(paper table) #(note table)) :pattern "check the wiped spot with ?thing")
    (Beat "wet-end" "finish-wet" lou.id
      "Kit and Ott begin drawing at the wiped end after their wait. Lou keeps the note and their own gloves. The children have more room at that end, while the time spent waiting is gone. The observation applies to this wiped spot, not every mark or surface."
      "The children began drawing after the wiped spot dried." :after #("wet-check") :reveal #(#(note lou.id)) :pattern "finish the damp wipe plan with ?thing"))
  :rooms [street.id] :cast {lou.id street.id kit.id street.id ott.id street.id}
  :props {gloves.id lou.id table None cloth None mark None paper None note None}
  :local {table (Entity "feature" "the small drawing table" #("table") "A small table with loose crumbs at one end and a sticky mark at the other.") cloth (Entity "item" "Lou's clean cloth" #("cloth") "A clean cloth offered for the table.") mark (Entity "feature" "the sticky table mark" #("sticky mark" "mark") "A sticky mark separate from the loose crumbs.") paper (Entity "item" "the drawing paper" #("drawing paper" "paper") "A blank sheet Kit and Ott want to use together.") note (Entity "item" "the table care note" #("care note" "note") "A note recording what Lou did to the table.")}
  :fixtures [gloves.id table cloth mark paper note] :aliases {lou.id #("lou") kit.id #("kit") ott.id #("ott")}
  :answers {"what happened to the table" result "what did they find on the table" observation "where is the drawing paper" (fn [w] (at-item w paper)) "where is the care note" (fn [w] (at-item w note))} :village village))
(defclass TableChoice [story-type]
 (defn description [self item]
  (if (= item mark) (if (in "wet-check" self.story) "The sticky mark is gone from the wiped spot." "A sticky mark remains at one end of the table.")
   (if (= item table)
   (cond (in "wet-check" self.story) "The wiped end has been checked dry and no longer has the sticky mark; the paper is there." (in "wet-choice" self.story) "The sticky mark was wiped and the end is damp; the paper has not been put there." (in "dry-choice" self.story) "The dry end is clear of loose crumbs; the separate sticky mark remains at the other end." True (.description (super) item))
   (.description (super) item)))))
(setv story-type TableChoice)
(setv walkthroughs {"dry-end" #("ask lou about the table" "check the two marks with kit" "ask ott about the drawing space" "choose the dry end with kit" "check the dry end with ott" "finish the dry end plan with lou") "wet-end" #("ask lou about the table" "check the two marks with kit" "ask ott about the drawing space" "choose the damp wipe with kit" "check the wiped spot with ott" "finish the damp wipe plan with lou")})
(setv optional-walkthroughs {"wet-end" #("ask lou about the table" "check the two marks with kit" "ask ott about the drawing space" "ask lou about the work" "ask lou about the gloves" "ask kit about the crumbs" "ask ott about the sticky mark" "ask kit about the paper" "ask ott about sharing the space" "ask lou about the water" "ask kit about waiting" "ask lou about the dry plan" "ask lou about the damp plan" "ask ott how to check the spot" "ask kit what each plan costs" "ask lou about the care note" "ask ott about the path" "ask kit about the drawing" "ask lou about the later job" "choose the damp wipe with kit" "check the wiped spot with ott" "finish the damp wipe plan with lou")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
