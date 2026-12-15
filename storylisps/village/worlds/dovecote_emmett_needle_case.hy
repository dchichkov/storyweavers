"Emmett's Needle Case"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) case (v.fact "emmett-reed-needle-case") emmett (v.one case.id "owner") home (v.one case.id "kept-at") road (v.one home.id "street") tari (v.fact "tari-okoro") nell (v.fact "nell-reed") table "emmett-case-table" needle "emmett-case-needle" tray "emmett-case-tray" bag "emmett-case-tari-bag" stitch "emmett-case-stitch" thread "emmett-case-thread" note "emmett-case-note")
(assert (= "family" (get home.fields "access"))) (assert (case.allowed? "lend" emmett.id)) (assert (case.allowed? "shift" emmett.id)) (assert (not (case.allowed? "take" tari.id))) (assert (= #(home.id "shelf") (v.initial-placement case.id))) (assert (in tari.id (emmett.targets "neighbor")))
(defn seam-answer [w] (if (in "sew" w.story) "Emmett stitched the one loose place on Tari's bag." "The one loose place on Tari's bag has not been stitched."))
(defn case-answer [w] (cond (in "give" w.story) "Tari holds Emmett's closed case under an agreed loan; the needle is inside." (in "record-sew" w.story) "Emmett holds his own closed case with the needle inside." (in "pack-loan" w.story) "Emmett packed the needle in the closed case; the handoff to Tari has not happened." (in "store" w.story) "Emmett returned the needle to his closed case; the case is on the table." (in "open" w.story) "Emmett's open case is on the table and its needle is on the tray." (in "bring" w.story) "Emmett's closed case is on the table with its needle inside." True "Emmett's needle case is at his family home."))
(defn note-answer [w] (cond (in "record-loan" w.story) "The note says CASE LENT TO TARI; SEAM STILL LOOSE." (in "record-sew" w.story) "The note says ONE SEAM STITCHED; CASE WITH EMMETT." (in "bring" w.story) "The note is blank." True "The note has not been set out."))
(setv base (connected-story "Emmett's Needle Case" road.id
 "Tari has a loose seam. Her neighbor Emmett brings his own closed needle case outside, and they decide whether he will make one stitch now or lend the case so she can try later. Nell helps keep the case loan and the bag's actual state clear."
 "Let Emmett and Tari agree a mending plan and show what happens to the case and bag."
 {"finish-sew" #("finish-sew" "Emmett repairs the seam and keeps his case.") "finish-loan" #("finish-loan" "Tari borrows the case and the seam remains loose.")}
 #(
 (Beat "ask-emmett" "ask-emmett" emmett.id
  "Emmett keeps his own wooden needle case on a shelf at home. He says the case holds one needle he uses for mending. Tari has a loose seam on a small cloth bag. Emmett will bring the case outside himself, and both can decide whether he repairs the bag now or lends the case for Tari to do it later."
  "Emmett keeps his own wooden needle case on a shelf at home." :pattern "ask ?thing about the needle case")
 (Beat "ask-tari" "ask-tari" tari.id
  "Tari uses the little cloth bag for dry pottery tools. She points to a short loose seam and says she has not mended it yet. She would like the bag closed, but has time to try the sewing herself later if Emmett is comfortable lending his case. She will ask rather than take it."
  "Tari uses the little cloth bag for dry pottery tools." :pattern "ask ?thing about the bag" :after #("ask-emmett"))
 (Beat "ask-nell" "ask-nell" nell.id
  "Nell says a small practice of one stitch would show what the loose edge needs. Emmett can sew that one place now, or Tari can take the needle and case under an agreed loan. Nell will write down whose case it is and whether the bag has actually been mended; a loan is not a repair."
  "Nell says a small practice of one stitch would show what the loose edge needs." :pattern "ask ?thing about the mending" :after #("ask-tari"))
 (Beat "bring" "bring" emmett.id
  "Emmett goes into his family home and brings his own closed wooden case out to a public table on Church Spinney. Tari places her cloth bag beside it; Nell sets out a tray and a blank note. One needle is inside the case and not visible while it is closed. Emmett has not lent the case."
  "Emmett goes into his family home and brings his own closed wooden case out to a public table on Church Spinney." :pattern "bring the needle case with ?thing" :after #("ask-nell") :reveal #(#(case.id table) #(needle case.id) #(table road.id) #(bag table) #(tray table) #(note table) #(thread table) #(stitch None)))
 (Beat "check-bag" "check-bag" tari.id
  "Tari shows the loose place in the seam of her bag. Nell can see the edges pull apart when Tari gently holds the bag open. They agree that a single short stitch would join this practice place. The bag has not been mended, and the closed needle case remains on the table."
  "Tari shows the loose place in the seam of her bag." :pattern "check the loose seam with ?thing" :after #("bring"))
 (Beat "ask-open" "ask-open" emmett.id
  "Emmett agrees to open his own case and show the needle. He says nobody else needs to take his case to look. Tari can ask to borrow it later, but he has not agreed to a loan yet. Nell waits with the tray so the needle has a visible place while they discuss the bag."
  "Emmett agrees to open his own case and show the needle." :pattern "ask ?thing to open the case" :after #("check-bag"))
 (Beat "open" "open" emmett.id
  "Emmett opens his own case and places its one needle on the separate tray. The actual needle can now be seen on the tray; the case is open and empty. He keeps his hand beside it. The thread and Tari’s bag remain on the table, and no sewing has happened."
  "Emmett opens his own case and places its one needle on the separate tray." :pattern "open the needle case with ?thing" :after #("ask-open") :reveal #(#(needle tray)))
 (Beat "compare" "compare" nell.id
  "Nell points from the needle on the tray to the loose seam. Tari says she can do the stitch but would like time to practise. Emmett says he can do it now if she prefers. Neither the needle nor the case has been lent, and the seam is still loose."
  "Nell points from the needle on the tray to the loose seam." :pattern "compare the seam and needle with ?thing" :after #("open"))
 (Beat "ask-return" "ask-return" tari.id
  "Tari says she would like to borrow the case with its needle only if Emmett agrees. She would carry the closed case and bring it back to him after her later mending. She does not promise a time she cannot keep. Emmett says she may ask him explicitly after they choose, but he has not yet lent it."
  "Tari says she would like to borrow the case with its needle only if Emmett agrees." :pattern "ask ?thing about borrowing" :after #("compare"))
 (Beat "discuss" "discuss" emmett.id
  "Emmett asks Tari whether she wants him to sew the seam now or to borrow his case for a later attempt. Tari can choose either. Nell says the note should name both the actual bag state and the holder of the case. The needle remains on the tray while they decide."
  "Emmett asks Tari whether she wants him to sew the seam now or to borrow his case for a later attempt." :pattern "discuss the mending plan with ?thing" :after #("ask-return"))
 (Beat "choose-sew" "choose-sew" tari.id
  "Tari asks Emmett to make the short stitch now, and he agrees. Emmett still owns the case and needle; the needle is on the tray until he uses it. The seam has not yet been mended."
  "Tari asks Emmett to make the short stitch now, and he agrees." :pattern "choose the mending now with ?thing" :after #("discuss") :group "choice")
 (Beat "sew" "sew" emmett.id
  "Emmett takes his needle from the tray, threads it and makes one short stitch joining the loose place on Tari’s bag. He returns the needle to the tray. Tari checks that the two seam edges now stay together. The stitch is part of her actual bag, not an advance claim that every seam was checked."
  "Emmett takes his needle from the tray, threads it and makes one short stitch joining the loose place on Tari’s bag." :pattern "sew the loose seam with ?thing" :after #("choose-sew") :reveal #(#(stitch bag)))
 (Beat "store" "store" emmett.id
  "Emmett puts his needle back inside his own case and closes it. The needle is no longer visible on the tray. Tari’s bag keeps the new stitch. Emmett has not lent the case, and he leaves it on the table until he picks it up."
  "Emmett puts his needle back inside his own case and closes it." :pattern "put the needle in the case with ?thing" :after #("sew") :reveal #(#(needle case.id)))
 (Beat "record-sew" "record-sew" nell.id
  "Nell writes ONE SEAM STITCHED; CASE WITH EMMETT on the note. Emmett picks up his own closed case with the needle inside. Tari takes her bag with the actual stitch. The note stays on the public table."
  "Nell writes ONE SEAM STITCHED; CASE WITH EMMETT on the note." :pattern "record the mended bag with ?thing" :after #("store") :reveal #(#(case.id emmett.id) #(bag tari.id)))
 (Beat "finish-sew" "finish-sew" emmett.id
  "Emmett holds his own closed case with the needle inside. Tari holds the bag with its short new stitch. Nell leaves the note on the table. The group has checked this one seam, not every part of the bag."
  "Emmett holds his own closed case with the needle inside." :pattern "finish the mending with ?thing" :after #("record-sew") :group "ending")
 (Beat "choose-loan" "choose-loan" tari.id
  "Tari chooses to try the seam later and asks Emmett to lend his case with the needle. Emmett agrees to this loan, not a gift, and Tari says she will bring it back to him afterward. No date is agreed. The needle remains on the tray until Emmett puts it away."
  "Tari chooses to try the seam later and asks Emmett to lend his case with the needle." :pattern "choose the later mending with ?thing" :after #("discuss") :group "choice")
 (Beat "pack-loan" "pack-loan" emmett.id
  "Emmett puts his needle back in his case and closes it for Tari. The needle is no longer visible on the tray. The case remains on the table until he actually hands it to Tari. The seam on her bag is still loose."
  "Emmett puts his needle back in his case and closes it for Tari." :pattern "pack the needle for tari with ?thing" :after #("choose-loan") :reveal #(#(needle case.id)))
 (Beat "give" "give" emmett.id
  "Emmett gives the actual closed case to Tari and she accepts the loan. His needle remains inside, and Emmett remains the owner. Tari has not yet stitched her bag. She will return the case to Emmett after the later mending; no return has happened yet."
  "Emmett gives the actual closed case to Tari and she accepts the loan." :pattern "lend the case to tari with ?thing" :after #("pack-loan") :reveal #(#(case.id tari.id)))
 (Beat "record-loan" "record-loan" nell.id
  "Nell writes CASE LENT TO TARI; SEAM STILL LOOSE on the separate note. Tari holds the borrowed case with the needle inside and takes her bag with the loose seam. Emmett remains its owner. The note does not claim a completed repair or a fixed return time."
  "Nell writes CASE LENT TO TARI; SEAM STILL LOOSE on the separate note." :pattern "record the case loan with ?thing" :after #("give") :reveal #(#(bag tari.id)))
 (Beat "finish-loan" "finish-loan" tari.id
  "Tari holds Emmett’s closed case with the needle inside, under their agreed loan, and the seam on her bag is still loose. Emmett expects the case back after her later work. Nell leaves the note on the public table; no return or repair has yet taken place."
  "Tari holds Emmett’s closed case with the needle inside, under their agreed loan, and the seam on her bag is still loose." :pattern "finish the case loan with ?thing" :after #("record-loan") :group "ending")
 (Beat "ask-owner" "ask-owner" emmett.id
  "Emmett says the case and its needle are his. He has not offered them to the visitor. He may lend the case to Tari if they agree, but a look at the needle does not itself transfer it."
  "Emmett says the case and its needle are his." :pattern "ask ?thing who owns the case" :after #("bring"))
 (Beat "ask-seam" "ask-seam" tari.id
  "Tari says the seam is still loose. She has not chosen who will mend it yet."
  "Tari says the seam is still loose." :pattern "ask ?thing about the seam" :after #("check-bag"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {emmett.id road.id tari.id road.id nell.id road.id} :props {case.id home.id table None needle None tray None bag None stitch None thread None note None}
 :local {table (Entity "feature" "the mending table" #("mending table" "table") "A public table for this mending practice.") needle (Entity "feature" "Emmett's needle" #("needle") "Emmett's one needle, normally kept inside his case.") tray (Entity "feature" "the needle tray" #("needle tray" "tray") "A separate tray for the needle during the check.") bag (Entity "feature" "Tari's cloth bag" #("cloth bag" "bag") "Tari's small cloth bag with a loose place in the seam.") stitch (Entity "feature" "the new seam stitch" #("seam stitch" "stitch") "The actual stitch joining one loose place.") thread (Entity "feature" "the mending thread" #("thread") "Thread for the one short stitch.") note (Entity "feature" "the mending note" #("mending note" "note") "A separate note of their agreed plan.")}
 :fixtures [case.id table needle tray bag stitch thread note] :open-holders {table "on" tray "on" bag "on"} :aliases {emmett.id #("emmett") tari.id #("tari") nell.id #("nell") case.id #("needle case" "case")} :answers {"where is emmetts case" case-answer "what happened to the seam" seam-answer "what does the mending note say" note-answer "where is the needle" (fn [w] (at-item w needle))} :village v))
(defclass NeedleCase [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give") (not (in "pack-loan" self.story))) "Emmett and Tari have not agreed and packed the case for a loan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-owner") (.play-beat (super) (beat._replace :reply (+ "Emmett owns the case and has not offered it to the visitor. " (case-answer self)))) (= beat.id "ask-seam") (.play-beat (super) (beat._replace :reply (seam-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item case.id) (case-answer self) (= item bag) (seam-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type NeedleCase entry-room road.id anchor-facts #("emmett-reed-needle-case" "emmett-reed" "tari-okoro" "nell-reed" "dovecote-31-church-spinney" "church-spinney") walkthroughs {"finish-sew" #("ask emmett about the needle case" "ask tari about the bag" "ask nell about the mending" "bring the needle case with emmett" "check the loose seam with tari" "ask emmett to open the case" "open the needle case with emmett" "compare the seam and needle with nell" "ask tari about borrowing" "discuss the mending plan with emmett" "choose the mending now with tari" "sew the loose seam with emmett" "put the needle in the case with emmett" "record the mended bag with nell" "finish the mending with emmett") "finish-loan" #("ask emmett about the needle case" "ask tari about the bag" "ask nell about the mending" "bring the needle case with emmett" "check the loose seam with tari" "ask emmett to open the case" "open the needle case with emmett" "compare the seam and needle with nell" "ask tari about borrowing" "discuss the mending plan with emmett" "choose the later mending with tari" "pack the needle for tari with emmett" "lend the case to tari with emmett" "record the case loan with nell" "finish the case loan with tari")})
(setv optional-walkthroughs {"finish-sew" #("ask emmett about the needle case" "ask tari about the bag" "ask nell about the mending" "bring the needle case with emmett" "ask emmett who owns the case" "check the loose seam with tari" "ask tari about the seam" "ask emmett to open the case" "open the needle case with emmett" "compare the seam and needle with nell" "ask tari about borrowing" "discuss the mending plan with emmett" "choose the mending now with tari" "sew the loose seam with emmett" "put the needle in the case with emmett" "record the mended bag with nell" "finish the mending with emmett")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
