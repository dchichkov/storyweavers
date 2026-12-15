"Bina and Nia arrange Sprig's hay check around a drawing."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) sprig (village.fact "eastgate-sprig") basket (village.fact "eastgate-sprig-hay-basket")
      bina (village.fact "bina-gray") nia (village.fact "nia-gray") meg (village.fact "meg-gray")
      home (village.one sprig.id "home") street (village.one home.id "street")
      card "sprig-check-card" drawing "sprig-drawing" table "sprig-outside-table")
(assert (= (get sprig.fields "species") "rabbit"))
(assert (= (sprig.one "owner") bina.id))
(assert (= (basket.one "owner") bina.id))
(assert (= (basket.one "used-with") sprig.id))
(assert (basket.allowed? "shift" bina.id))
(assert (not (basket.allowed? "take" nia.id)))
(assert (in bina.id (nia.targets "parent")))
(assert (in meg.id (nia.targets "parent")))
(assert (= (get home.fields "access") "family"))
(setv entry-room street.id anchor-facts #("eastgate-sprig" "eastgate-sprig-hay-basket" "bina-gray" "nia-gray" "meg-gray" "eastgate-27-gravel-cross" "gravel-cross"))
(defn outcome [w]
 (cond (in "joined-finished" w.story) "Bina and Nia checked Sprig together; Bina added hay and Nia recorded it. The drawing was finished afterward."
       (in "wait-finished" w.story) "Bina checked Sprig and added hay while Nia finished the drawing outside. Nia recorded Bina's report."
       True "The hay check and drawing plan have not yet been completed."))
(defn care [w] "Sprig is Bina's rabbit at their family home. Bina owns and handles Sprig's hay basket.")
(setv story-type
 (connected-story "The Drawing and the Hay" street.id
  "Outside on Gravel Cross, Nia is making a drawing for Meg. Bina needs to check Sprig's hay basket before leaving home. Nia wants to help but also promised the drawing today. She can accompany Bina or finish outside while Bina checks. Meg can wait for either, but Nia will get different information and time."
  "Let Nia choose how to use the time, then record the actual check without guessing what Sprig needs tomorrow."
  {"joined-finished" #("checked-together" "Nia saw Bina's hay check before finishing the drawing.") "wait-finished" #("checked-and-drawn" "Nia finished drawing while Bina made the check.")}
  #((Beat "heard" "ask-hay" bina.id
      "Bina says Sprig is her rabbit and the hay basket belongs to her. ‘I will check the basket and handle it. Nia can come with me or finish the drawing while I go.’ Meg says the family home is private, so you can wait outside either way. Nia asks whether Bina will tell her what happened if she stays. Bina promises to report what she actually sees."
      "Bina will handle Sprig's hay basket and report the check." :pattern "ask ?thing about sprig")
    (Beat "hear-nia" "ask-drawing" nia.id
      "Nia shows the unfinished drawing. ‘I promised Meg the picture today, but I also want to know how Bina checks Sprig's hay.’ Meg says she can wait. Bina offers Nia the choice: join the check and finish drawing afterward, or draw now and hear the result from Bina. Neither choice lets someone else handle the basket without asking."
      "Nia can observe the check or use that time to finish her drawing." :after #("heard") :pattern "ask ?thing about the drawing")
    (Beat "ask-owner-detail" "ask-owner-detail" bina.id
      "Bina says Sprig’s hay basket belongs to her and is kept at their home. Nia may ask about it, but Bina will open and handle it today. Meg asks whether the visitor needs to come inside. Bina says no: she can report the check outside on Gravel Cross. The family home is not a public room."
      "Bina owns and handles Sprig’s basket at home." :after #("hear-nia") :pattern "ask ?thing who owns the basket")
    (Beat "ask-rabbit-detail" "ask-rabbit-detail" bina.id
      "Sprig is Bina’s rabbit. She will look at Sprig as well as the basket, rather than assume the basket alone describes everything. Nia asks whether Sprig must come over for the check. “No,” Bina says. “I will give Sprig room and describe what I actually see.” The group will not bring the rabbit outside for the lesson."
      "Bina will check Sprig without requiring the rabbit to approach." :after #("hear-nia") :pattern "ask ?thing about the rabbit")
    (Beat "ask-drawing-detail" "ask-drawing-detail" nia.id
      "Nia promised Meg the drawing today. It has a few lines left, and she wants to finish them herself. Meg says the promise is important, but she can wait while Nia joins the check if Nia chooses. Nia likes knowing she can make the choice without someone calling the drawing unimportant."
      "Meg can wait, and Nia wants to finish her own drawing." :after #("hear-nia") :pattern "ask ?thing why the drawing matters")
    (Beat "ask-wait-detail" "ask-wait-detail" meg.id
      "Meg says she can wait while Bina checks, whether Nia stays or goes with her. She cannot promise the picture will be dry the moment Nia finishes; they can set it flat and check. Bina says the hay check should not be marked done until she returns. Each task has its own finish."
      "Meg can wait for either plan and will check the drawing before carrying it." :after #("hear-nia") :pattern "ask ?thing how long she can wait")
    (Beat "ask-note-detail" "ask-note-detail" nia.id
      "Nia suggests a care card with space for the time, the person who looked, and what they did. Bina agrees. If Nia stays outside, she can write Bina’s report but should not say she saw it. Meg offers to read the words back so an account and a direct observation do not get mixed up."
      "The care card will name the observer and the action." :after #("hear-nia") :pattern "ask ?thing what the card should say")
    (Beat "ask-tomorrow-detail" "ask-tomorrow-detail" bina.id
      "Bina says today’s check cannot establish what Sprig will need tomorrow. Nia asks whether writing “hay added” means the basket will still be full then. Bina says no; the next check must be made and recorded when it happens. They leave a blank line for it rather than filling in a future answer."
      "Today’s card will not claim tomorrow’s check is done." :after #("hear-nia") :pattern "ask ?thing about tomorrow")
    (Beat "ask-help-detail" "ask-help-detail" nia.id
      "Nia wants an active role whether she goes or stays. If she joins, she can watch and write what she saw; if she stays, she can finish the drawing and write Bina’s report. Bina will keep responsibility for the basket in both plans. Nia likes choosing between jobs rather than being told she is too small to help."
      "Nia has a useful role in either plan." :after #("hear-nia") :pattern "ask ?thing how to help")
    (Beat "ask-place-detail" "ask-place-detail" meg.id
      "Meg checks that the outside table leaves the public pavement clear. She moves her bag under it, then asks Nia to place the drawing away from the edge. Bina points out where she will return from the home. Meg can hear her without standing in the doorway or calling into the private room."
      "The outside table and waiting place leave the path clear." :after #("hear-nia") :pattern "ask ?thing about the table")
    (Beat "ask-time-detail" "ask-time-detail" nia.id
      "Nia says a drawing line can be finished now or after the check, but she cannot draw and watch inside at the same time. Bina agrees to wait for her decision. Meg says an honest later drawing is better than pretending Nia observed a check from outside. The group does not need an exact time to see the trade."
      "Nia cannot observe inside and draw outside at the same time." :after #("hear-nia") :pattern "ask ?thing about the time")
    (Beat "ask-portion-detail" "ask-portion-detail" bina.id
      "Bina will see what is in the basket before deciding what to add. Nia asks her to write the amount before looking. Bina leaves that line blank: the result should follow the check, not dictate it. She will handle the hay and return the basket to its place after the visit."
      "Bina will decide the portion after checking the basket." :after #("hear-nia") :pattern "ask ?thing about the hay")
    (Beat "ask-private-detail" "ask-private-detail" bina.id
      "Bina points to the public pavement on Gravel Cross. She and Nia live in the family home; the visitor does not need to enter to help decide. If Nia accompanies her, Bina will invite her inside for the check and both will return. If Nia stays, Bina will return and report herself."
      "The visitor remains on public Gravel Cross during the home check." :after #("hear-nia") :pattern "ask ?thing where to wait")
    (Beat "ask-picture-detail" "ask-picture-detail" nia.id
      "Nia shows Meg the blank corner where a small tree will go. Meg likes the empty space too and says Nia may decide when she finishes. Nia wants to add the tree herself, even if the hay check delays it. They agree Meg will not finish the picture while Nia is inside."
      "Nia will make the final drawing line herself." :after #("hear-nia") :pattern "ask ?thing what remains to draw")
    (Beat "ask-repeat-detail" "ask-repeat-detail" meg.id
      "Meg practices repeating a possible report without adding to it. “Bina checked the basket” does not mean Meg saw it. Nia adds that a report should include what Bina says she did, not a guess about Sprig’s feelings. Bina agrees to correct the card if they get wrong her on return."
      "Meg will read Bina’s report back without claiming direct observation." :after #("hear-nia") :pattern "ask ?thing how to read the report")
    (Beat "ask-change-detail" "ask-change-detail" bina.id
      "Bina says she will deal with what she actually finds before returning, even if the basket looks different from expected. Nia asks if that would spoil the note. “It means we write a different result,” Bina says. The choice is who comes along, not a rule that Sprig must behave in a particular way."
      "The actual check sets the record, not the plan." :after #("hear-nia") :pattern "ask ?thing if the plan changes")
    (Beat "join-choice" "choose-join" nia.id
      "Nia chooses to join Bina. She puts her drawing away so paint will not dry on the public table, and Meg agrees to wait. Bina says she will open the basket and add hay if needed; Nia may watch and record what she sees. Nia accepts that the picture will take longer."
      "Nia chose to observe and postponed finishing the drawing." :after #("hear-nia") :group "time" :reveal #(#(drawing nia.id)) :pattern "choose to join with ?thing")
    (Beat "join-rule" "ask-check" bina.id
      "Bina explains that she will look at Sprig and the basket, then decide what to add. Nia asks if she can carry the basket. Bina says not today; the basket is hers and she will handle it. Nia can tell Meg what they see. They enter their family home together while you and Meg wait outside."
      "Bina keeps responsibility for Sprig and the basket while Nia sees." :after #("join-choice") :pattern "ask ?thing how to check")
    (Beat "join-report" "hear-join" nia.id
      "Bina and Nia return. They saw Sprig near the basket, which had only a little hay left. Bina added a fresh portion and left the basket in its place. Nia says she saw the check herself. Meg asks her to record the time and action rather than write a guess about how much hay Sprig will need tomorrow."
      "Nia saw Bina add hay after checking Sprig and the basket." :after #("join-rule") :reveal #(#(card street.id)) :pattern "hear the shared check from ?thing")
    (Beat "joined-finished" "finish-join" nia.id
      "Nia writes ‘Bina checked Sprig and added hay’ with the time. She then finishes the drawing and gives it to Meg. The picture took longer because Nia went inside, but she saw the check. Bina keeps the care card and will make a new check later rather than assuming today's entry covers tomorrow."
      "The shared check is recorded and Nia finished the delayed drawing." :after #("join-report") :reveal #(#(card bina.id) #(drawing meg.id)) :pattern "finish after the check with ?thing")
    (Beat "wait-choice" "choose-draw" nia.id
      "Nia chooses to finish the drawing while Bina checks. Meg stays outside with her. Bina will handle the basket and return with an account; Nia understands she will not see this check herself. The drawing can be ready sooner, but its care note must name Bina as the person who looked."
      "Nia chose drawing time while Bina checks alone." :after #("hear-nia") :group "time" :reveal #(#(drawing table) #(card table)) :pattern "choose to draw with ?thing")
    (Beat "wait-draw" "finish-drawing" nia.id
      "Nia finishes the last line and lets the drawing dry on the table. Meg asks what she will write about Sprig. ‘Nothing until Bina comes back,’ Nia says. She keeps a blank care card beside the picture, not a mark saying the check is done. Meg leaves room for another person to pass on Gravel Cross."
      "Nia finished the drawing and left the care card blank pending Bina's report." :after #("wait-choice") :pattern "finish the drawing with ?thing")
    (Beat "wait-report" "hear-report" bina.id
      "Bina returns and reports that Sprig was near the basket, with only a little hay left. She added a fresh portion and left the basket in place. Nia asks whether she should write ‘I saw’. Bina says the card should name her as the observer, because Nia stayed outside. Meg agrees to read the note back."
      "Bina reported checking Sprig and adding hay while Nia stayed outside." :after #("wait-draw") :pattern "hear the hay report from ?thing")
    (Beat "wait-finished" "finish-wait" nia.id
      "Nia writes the time and ‘Bina checked Sprig and added hay’. Meg reads it back and takes the finished drawing. Bina keeps the care card. Nia has the picture ready sooner but did not see the check; she can ask to accompany Bina another day. The card does not claim tomorrow has already been checked."
      "The drawing and Bina's reported check are complete and clearly recorded." :after #("wait-report") :reveal #(#(card bina.id) #(drawing meg.id)) :pattern "finish after the report with ?thing"))
  :rooms [street.id] :cast {bina.id street.id nia.id street.id meg.id street.id}
  :props {card None drawing None table street.id}
  :local {card (Entity "item" "the hay check card" #("card") "A card for the time, observer, and actual check.") drawing (Entity "item" "Nia's drawing" #("drawing" "picture") "An unfinished picture for Meg.") table (Entity "feature" "the outside drawing table" #("table") "A table on the clear side of the public path.")}
  :fixtures [card drawing table] :open-holders {table "on"} :aliases {bina.id #("bina") nia.id #("nia") meg.id #("meg")}
  :answers {"how was sprig checked" outcome "who cares for sprig" care "where is the hay card" (fn [w] (at-item w card)) "where is the drawing" (fn [w] (at-item w drawing))} :village village))
(setv walkthroughs {"joined-finished" #("ask bina about sprig" "ask nia about the drawing" "choose to join with nia" "ask bina how to check" "hear the shared check from nia" "finish after the check with nia")
 "wait-finished" #("ask bina about sprig" "ask nia about the drawing" "choose to draw with nia" "finish the drawing with nia" "hear the hay report from bina" "finish after the report with nia")})
(setv optional-walkthroughs {"wait-finished" #("ask bina about sprig" "ask nia about the drawing" "ask bina who owns the basket" "ask bina about the rabbit" "ask nia why the drawing matters" "ask meg how long she can wait" "ask nia what the card should say" "ask bina about tomorrow" "ask nia how to help" "ask meg about the table" "ask nia about the time" "ask bina about the hay" "ask bina where to wait" "ask nia what remains to draw" "ask meg how to read the report" "ask bina if the plan changes" "choose to draw with nia" "finish the drawing with nia" "hear the hay report from bina" "finish after the report with nia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
