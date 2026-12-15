"A lent stem gauge and a choice of arrangements."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) gauge (village.fact "meg-gray-stem-gauge") meg (village.fact "meg-gray")
      nia (village.fact "nia-gray") bina (village.fact "bina-gray") home (village.one meg.id "home")
      street (village.one home.id "street") table "gauge-work-table" stems "gauge-two-stems" cup "gauge-small-cup" tall "gauge-tall-container" card "gauge-note-card")
(assert (= (gauge.one "owner") meg.id))
(assert (gauge.allowed? "lend" meg.id))
(assert (gauge.allowed? "shift" meg.id))
(assert (not (gauge.allowed? "take" nia.id)))
(assert (in meg.id (nia.targets "parent")))
(assert (in bina.id (nia.targets "parent")))
(assert (= (get meg.fields "role") "florist"))
(setv entry-room street.id anchor-facts #("meg-gray-stem-gauge" "meg-gray" "nia-gray" "bina-gray" "eastgate-27-gravel-cross" "gravel-cross"))
(defn outcome [w]
 (cond (in "short-finished" w.story) "Meg and Nia shortened one stem to fit the small cup; the cut piece is saved for a second display."
       (in "tall-finished" w.story) "The stems remain whole in the tall container. The small cup is empty and saved for another day."
       True "The two stems have not yet been arranged."))
(defn evidence [w] (if (in "measured" w.story) "The taller stem rises above the low window line in the small cup. A shorter stem would leave that view clear." "The stems have not yet been checked against the window line."))
(setv story-type
 (connected-story "The Height We Keep" street.id
  "Meg has brought two stems and her stem gauge outside on Gravel Cross. Nia wants a small flower display that leaves the low window clear for someone sitting inside. Bina likes the taller stem as it is. There is enough time to compare a small cup with a taller container, but only one stem can be cut if they choose the cup."
  "Check the actual heights, decide whether to cut, and make a display with the owner of the stems."
  {"short-finished" #("short-stem" "One stem is shortened and the window view stays clear.") "tall-finished" #("whole-stems" "Both stems stay whole in a taller container away from the window.")}
  #((Beat "heard" "ask-task" meg.id
      "Meg puts the two stems on a clean work table. ‘The gauge is mine, and I can lend it for the check. I will do any cutting after we agree.’ Nia points to a low window line on her paper. ‘I want to see out while sitting down.’ Bina says she likes the taller stem whole. Meg asks you to help test both ideas before anyone cuts."
      "Meg offered a limited loan and Nia wants a clear view from the low window." :pattern "ask ?thing about the stems")
    (Beat "hear-nia" "ask-nia" nia.id
      "Nia places her finger at the line on the paper. ‘I can see the street above this. A flower in front of it is nice, but not if it covers the whole view.’ Bina asks if a taller container could go somewhere else. ‘Yes, as long as we really check the other place,’ Nia says. Meg sets her gauge beside the stems and waits for a request before lending it."
      "Nia would accept a tall display away from the window if its new place is checked." :after #("heard") :pattern "ask ?thing about the view")
    (Beat "borrow" "borrow-gauge" meg.id
      "You ask Meg to lend the stem gauge for the comparison. She agrees to lend it for this check and places it on the table. Nia may read the marks while Meg steadies the stems. ‘Please give it back when we have the answer,’ Meg says. The tool is not a gift or a general invitation to take it away."
      "Meg lent the gauge for a specific comparison and asked for its return." :after #("hear-nia") :reveal #(#(gauge.id table)) :pattern "ask ?thing to lend the gauge")
    (Beat "measured" "measure" gauge.id
      "Meg lines the lower ends of the stems with the same mark. Nia reads their different heights against her window line. In the small cup the taller stem would reach above it; the shorter one would stay below. Bina holds the paper at Nia's sitting height to check the comparison. They agree the gauge gives a useful comparison, not a reason to cut yet."
      "The taller stem in the small cup would rise above the window line." :after #("borrow") :pattern "measure the stems with ?thing")
    (Beat "ask-owner" "ask-owner" meg.id
      "Meg explains that she uses her gauge when she needs to compare stem lengths. It belongs to her and normally stays at home. Nia asks whether she can take it next week. Meg says today’s offer is for this check; Nia can ask again when she knows what she needs. They agree that the gauge will go back to Meg after the comparison."
      "Meg described the gauge’s ownership and the limit of the loan." :after #("measured") :pattern "ask ?thing about the gauge")
    (Beat "ask-cup" "ask-cup" nia.id
      "Nia says she likes the small cup because it fits below the window and leaves room beside it. Bina points out that the taller stem would need to be shortened to use it there. Nia considers the stem before answering. “I like the cup, but I want to know what we lose if we cut.” Meg offers to show the cut point before doing anything."
      "Nia likes the low cup but wants to understand the cost of a cut." :after #("measured") :pattern "ask ?thing about the cup")
    (Beat "ask-height" "ask-height" bina.id
      "Bina holds her hand beside the taller stem without bending it. “I like how it reaches up. If we cut it, we cannot join it back as a whole stem.” Meg says an offcut may still make a small display of its own, but agrees that this is different from keeping the original height. Nia asks to see both options measured before deciding."
      "Bina values the full height and recognizes that an offcut is a different display." :after #("measured") :pattern "ask ?thing about the tall stem")
    (Beat "ask-edge" "ask-edge" meg.id
      "Meg describes the side table: it can hold a taller container if the base sits well inside the edge. A tall display there will leave less room for a card. Nia wants to check the view from her sitting place rather than guess from the street. Meg agrees to move the container only after they have chosen that option."
      "The side table may hold a tall container, with less space left for the card." :after #("measured") :pattern "ask ?thing about the side table")
    (Beat "ask-mark" "ask-mark" meg.id
      "Meg places the gauge beside the stems and shows Nia the starting mark. “Both ends must begin at the same place, or the numbers compare different things.” Nia points to the lower ends and asks if she should press the stems down. Meg says a light hold is enough. They practice lining up two spare strips before touching the stems."
      "Meg showed how to line up both lower ends before comparing heights." :after #("measured") :pattern "ask ?thing how to read the marks")
    (Beat "ask-cut" "ask-cut" meg.id
      "Meg says she will handle any cutting herself, after the group has agreed on a mark. The gauge can be returned before that work; it is a measuring tool, not the cutting tool. Nia asks what happens to the removed piece. Meg offers to save it for a small separate display, provided the group understands it will no longer be part of the tall stem."
      "Meg will make any agreed cut and can save the removed piece." :after #("measured") :pattern "ask ?thing about cutting")
    (Beat "ask-look" "ask-look" nia.id
      "Nia sits at the height she uses by the window and asks Bina to hold the paper line there. From above, the flowers seem lower than the line; from her seat, the taller one crosses it. Bina lowers her head to compare the same view. “I was looking from the wrong place,” she says. Nia asks her to check from the seat again after the arrangement is made."
      "Nia showed why the view must be checked from her sitting height." :after #("measured") :pattern "ask ?thing about sitting height")
    (Beat "ask-reminder" "ask-reminder" bina.id
      "Bina offers a card so the group can keep track of what is saved. If they cut, it can mark the offcut for a second display. If they keep the stems whole, the card must live somewhere other than the crowded side table. Meg says either use is fine and leaves the card blank until they choose."
      "The card can label a saved piece or remain separate from the tall arrangement." :after #("measured") :pattern "ask ?thing about the card")
    (Beat "ask-water" "ask-water" meg.id
      "Meg checks that the small cup and the taller container can each hold the stems without tipping. She puts neither on the edge of the table. Nia asks whether a taller container makes a short stem taller. Meg says the bottom of the stem sits at a different height in each container, so they must check the actual display in its chosen place."
      "Each container needs a separate check in its actual position." :after #("measured") :pattern "ask ?thing about the containers")
    (Beat "ask-agree" "ask-agree" nia.id
      "Nia says she wants Bina to have time to look before a cut is made. Bina says she wants Nia to check the view before a tall display is left in place. Meg repeats both requests. They agree that the person making the choice must invite the other to check it; choosing quickly will not make the compromise disappear."
      "Nia and Bina will check each other’s concern before committing." :after #("measured") :pattern "ask ?thing how to decide")
    (Beat "choice" "ask-choice" bina.id
      "Bina suggests keeping both stems whole in a taller container placed away from the window. Nia suggests shortening the taller one for the small cup and saving the offcut. Meg says a cut cannot be undone, but the taller display will need a different place and the small cup will stay empty. She returns the gauge to her hand while the group chooses."
      "The group can cut one stem for the window or keep both whole elsewhere." :after #("measured") :reveal #(#(gauge.id meg.id)) :pattern "ask ?thing about the two displays")
    (Beat "short-choice" "choose-short" nia.id
      "Nia chooses the small cup and asks Meg to shorten the taller stem. Meg lays it against the measured line and asks Nia to confirm where the cut will go. Nia agrees after Bina points out that the removed piece cannot be put back. They put a little card beside the offcut so it will not be mistaken for waste."
      "Nia chose the small cup after confirming the irreversible cut." :after #("choice") :group "display" :reveal #(#(card table)) :pattern "choose the small cup with ?thing")
    (Beat "short-check" "check-cut" meg.id
      "Meg checks the intended cut against the gauge once more, then sets the gauge aside. Nia holds the paper window line at sitting height. Bina compares the stem from the side, not from above. The mark falls below the line. Meg asks everyone to move their hands clear before she picks up her own cutting tool."
      "The group confirmed the proposed cut before Meg used her tool." :after #("short-choice") :pattern "check the cut with ?thing")
    (Beat "short-finished" "make-short" meg.id
      "Meg cuts the taller stem at the agreed mark and places it with the other in the small cup. Nia checks the view from the marked sitting height: the flowers stay below her line. The cut piece goes beside its card for a second small display. Bina says she misses the tall shape, but likes that the piece was saved. Meg takes her gauge home."
      "Meg cut one stem; the small display leaves the view clear and the offcut is saved." :after #("short-check") :reveal #(#(stems cup) #(gauge.id meg.id) #(card table)) :pattern "make the small display with ?thing")
    (Beat "tall-choice" "choose-tall" bina.id
      "Bina chooses to keep both stems whole and move the display away from the low window. Nia asks to check the proposed place from her seat before they settle it. Meg sets the small cup aside and brings the taller container. It will use more space on the side table, leaving no room there for the little card."
      "The stems will stay whole, but the small cup and side-table space are given up." :after #("choice") :group "display" :pattern "choose the tall display with ?thing")
    (Beat "tall-check" "check-place" nia.id
      "Nia looks from her sitting position while Bina holds the tall container at the side of the window. The flowers no longer cover the view, but the container is close to the edge. Meg moves it farther in. Nia confirms she can still see out. They leave the little card on the work table because the new display uses its old space."
      "Nia checked the new place and Meg moved the tall container away from the edge." :after #("tall-choice") :reveal #(#(card table)) :pattern "check the tall place with ?thing")
    (Beat "tall-finished" "make-tall" meg.id
      "Meg puts both stems whole in the taller container at the checked place. Nia sits and looks out once more. Bina enjoys the full height; Nia has her view. The small cup stays empty for another day, and the card remains on the work table. Meg takes back her gauge, thanking Nia for reading the marks carefully."
      "The whole stems stand away from the window; the small cup is unused." :after #("tall-check") :reveal #(#(stems tall) #(gauge.id meg.id)) :pattern "make the tall display with ?thing"))
  :rooms [street.id] :cast {meg.id street.id nia.id street.id bina.id street.id}
  :props {gauge.id meg.id table street.id stems table cup table tall street.id card None}
  :local {table (Entity "feature" "the work table" #("table") "A clear table for the stems and gauge.") stems (Entity "item" "the two stems" #("stems") "One taller stem and one shorter stem.") cup (Entity "feature" "the small cup" #("cup") "A low cup for a short display.") tall (Entity "feature" "the tall container" #("container") "A container at the checked place away from the low window.") card (Entity "item" "the offcut card" #("card") "A card marking where to save the cut piece.")}
  :fixtures [gauge.id table stems cup card] :open-holders {table "on" cup "in" tall "in"} :aliases {meg.id #("meg") nia.id #("nia") bina.id #("bina") gauge.id #("gauge")}
  :answers {"what happened to the stems" outcome "what did the height check show" evidence "where is the gauge" (fn [w] (at-item w gauge.id)) "where is the card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"short-finished" #("ask meg about the stems" "ask nia about the view" "ask meg to lend the gauge" "measure the stems with gauge" "ask bina about the two displays" "choose the small cup with nia" "check the cut with meg" "make the small display with meg")
 "tall-finished" #("ask meg about the stems" "ask nia about the view" "ask meg to lend the gauge" "measure the stems with gauge" "ask bina about the two displays" "choose the tall display with bina" "check the tall place with nia" "make the tall display with meg")})
(setv optional-walkthroughs {"short-finished" #("ask meg about the stems" "ask nia about the view" "ask meg to lend the gauge" "measure the stems with gauge" "ask meg about the gauge" "ask nia about the cup" "ask bina about the tall stem" "ask meg about the side table" "ask meg how to read the marks" "ask meg about cutting" "ask nia about sitting height" "ask bina about the card" "ask meg about the containers" "ask nia how to decide" "ask bina about the two displays" "choose the small cup with nia" "check the cut with meg" "make the small display with meg")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
