"The Watch with the Moon Mark"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) case (village.fact "violet-watchmaker-pickup-case") shop (village.one case.id "building") dian (village.one shop.id "stewards") abel (village.fact "abel-nunn") marker (village.fact "violet-watchmaker-pickup-case-location-marker") street (village.one shop.id "street") ella (village.fact "ella-webb") moon "pickup-moon-watch" plain "pickup-plain-watch" label "pickup-ella-label" receipt "pickup-ella-receipt" note "pickup-review-note")
(assert (= "staff" (get shop.fields "access") (get case.fields "access")))
(assert (shop.allowed? "manage" dian.id))
(assert (in abel.id (shop.targets "workers")))
(assert (= case.id (get (village.initial-placement marker.id) 0)))
(assert (marker.allowed? "shift" dian.id))
(defn result-answer [w] (cond (in "finish-correct" w.story) "Dian matched Ella's receipt to the moon-marked watch and gave it to Ella; the other watch stays at the shop without Ella's label." (in "finish-hold" w.story) "Dian kept both watches at the Pickup Case for another check; Ella has a note and no watch was handed over." True "Dian has not chosen how to finish the pickup."))
(defn evidence-answer [w] (if (in "compare" w.story) "Ella's receipt names a moon mark; the label was on the plain watch, while the other watch has the moon mark." "The receipt, label, and watch marks have not all been compared."))
(defn access-answer [w] "Violet Watchmaker and its Pickup Case are for staff; Dian and Abel bring the two watches outside for the check.")
(setv story-type
 (connected-story "The Watch with the Moon Mark" street.id
 "Outside the staff Violet Watchmaker, Ella is collecting a watch. Dian finds Ella's name label on a plain watch, but Ella remembers a moon mark on hers. Abel offers to bring the other waiting watch outside so the group can compare both with Ella's receipt before any handoff."
 "Compare the receipt and two watch marks, then choose whether to correct the pickup or hold both for another check."
 {"finish-correct" #("finish-correct" "Ella receives the watch that matches her receipt.") "finish-hold" #("finish-hold" "Dian holds both watches for another check.")}
 #((Beat "ask-dian" "ask-dian" dian.id
    "Dian meets Ella outside Violet Watchmaker. ‘The shop and Pickup Case are for staff,’ she says. ‘The watch with your name label has no moon mark. Abel and I can bring the two waiting watches outside and check them with your receipt before handing anything over.’ Ella agrees and keeps her receipt."
    "Dian offered an outside check of two watches before a pickup." :pattern "ask ?thing about the pickup" :reveal #(#(receipt ella.id)))
   (Beat "ask-ella" "ask-ella" ella.id
    "Ella says her watch has a small moon mark on its back. She shows Dian the receipt made when she left it: the same mark is written there. ‘I do not want the other person's watch,’ she says. Dian agrees not to treat the name label alone as enough if it does not match the receipt and the watch Ella describes."
    "Ella described a moon mark that is also named on her receipt." :pattern "ask ?thing about her watch" :after #("ask-dian"))
   (Beat "ask-abel" "ask-abel" abel.id
    "Abel says he works at the shop and will bring out both waiting watches for Dian to check. He does not tell Ella who owns the second watch. Dian keeps the Pickup Case and its location marker inside the staff room; the visitor can help compare the offered watches outside without entering the shop."
    "Abel offered to bring both waiting watches outside while retaining the staff case." :pattern "ask ?thing about the two watches" :after #("ask-ella"))
   (Beat "bring-watches" "bring-watches" dian.id
    "Dian and Abel bring two watches to a clear table on Violet Row. The name label ‘Ella’ is attached to the plain watch. The second has a small moon mark on its back and no Ella label. Dian keeps both on the table and asks Ella to compare them with the receipt rather than take either at once."
    "Dian showed the plain watch carrying Ella's label and the separate moon-marked watch." :pattern "bring the watches with ?thing" :after #("ask-abel") :reveal #(#(plain street.id) #(moon street.id) #(label plain)))
   (Beat "check-receipt" "check-receipt" ella.id
    "Ella reads her receipt aloud: the watch left for pickup has a moon mark. Abel asks whether the receipt says anything about the plain watch. Ella says no. She holds the paper beside both watches without covering their backs. The receipt is evidence about Ella's watch, not proof of the other owner of the watch."
    "Ella read the moon-mark description on her receipt." :pattern "check the receipt with ?thing" :after #("bring-watches"))
   (Beat "check-marks" "check-marks" abel.id
    "Abel turns the watches so the backs are visible. One is plain and carries Ella's name label; the other has a moon mark. Ella points to the marked one and says it matches her receipt and her own description. Abel agrees that the label and the two checks do not match. He does not remove a label yet."
    "Abel and Ella found that the receipt matches the moon watch, not the labeled plain one." :pattern "check the watch marks with ?thing" :after #("check-receipt"))
   (Beat "compare" "compare" dian.id
    "Dian places the receipt next to the moon-marked watch and the name label next to the plain watch. Ella's description and receipt agree with the moon mark, while the label is attached to the other watch. ‘That is enough for me to recognize my watch,’ Ella says. Dian still does not know who owns the plain watch or how the label came to be there."
    "The receipt and Ella's description match the moon watch; the label does not match." :pattern "compare the evidence with ?thing" :after #("check-marks"))
   (Beat "agree-options" "agree-options" ella.id
    "Ella says she is willing to accept the moon-marked watch after Dian corrects the label on the wrong watch, or wait while Dian checks the record again. In either plan the plain watch stays with the shop and is not given a new owner. Dian will record the difference instead of pretending the label was right."
    "Ella accepted either a checked correction or a hold for another record check." :pattern "agree the pickup options with ?thing" :after #("compare") :reveal #(#(note street.id)))
   (Beat "choose-correct" "choose-correct" dian.id
    "You choose the checked correction. Dian removes Ella's label from the plain watch, matches it to the moon watch using Ella's receipt and description, and records why it moved. The plain watch has no named owner at the shop. Ella checks the moon mark once more before Dian offers her the watch."
    "Dian moved Ella's label to the watch matching her receipt and recorded the difference." :pattern "choose the correction with ?thing" :after #("agree-options") :group "plan" :reveal #(#(label moon) #(plain case.id) #(note dian.id)))
   (Beat "finish-correct" "finish-correct" ella.id
    "Ella confirms the moon mark and accepts the watch from Dian. Abel returns the plain watch to the staff Pickup Case without Ella's label. Dian keeps the note explaining the label change. The evidence supports Ella's pickup; it does not identify the other owner of the watch."
    "Ella received the matching watch; the plain watch stayed at the shop." :pattern "finish the corrected pickup with ?thing" :after #("choose-correct") :group "ending" :reveal #(#(moon ella.id)))
   (Beat "choose-hold" "choose-hold" dian.id
    "You choose another record check. Dian separates Ella's label on the wrong watch from the plain watch and keeps both watches for review. She writes Ella a note saying the pickup is not complete and Dian will contact her after the check. Ella agrees to wait rather than take either watch today."
    "Dian held both watches and gave Ella a note for the later check." :pattern "choose the record check with ?thing" :after #("agree-options") :group "plan" :reveal #(#(label dian.id) #(moon case.id) #(plain case.id) #(note ella.id)))
   (Beat "finish-hold" "finish-hold" ella.id
    "Ella reads the note and confirms that she has not received a watch. Dian and Abel keep both in the staff Pickup Case while they check the record again. The name label is separate from the plain watch, and no new owner has been assigned to it. Ella keeps her receipt and the review note."
    "Both watches remain at the staff case; Ella keeps the review note." :pattern "finish the record check with ?thing" :after #("choose-hold") :group "ending")
   (Beat "ask-family" "ask-family" ella.id
    "Ella says Dian is her child, but that does not make the watch with her name label automatically hers. She still has the receipt and can describe the mark. Dian agrees to use the same careful check she would offer another customer. Knowing each other makes it easy to ask, and they will still match the watch."
    "Ella and Dian agreed to check the watch rather than rely on being family." :pattern "ask ?thing about the family check" :after #("ask-ella"))
   (Beat "ask-receipt-detail" "ask-receipt-detail" ella.id
    "Ella points to the moon written on the receipt. Abel asks whether the receipt describes the other watch as well. She reads the line again and says it describes the one she left, not every watch in the case. Dian keeps the receipt with Ella and will compare the mark outside."
    "Ella limited the receipt to the watch she left at the shop." :pattern "ask ?thing about the receipt" :after #("ask-ella"))
   (Beat "ask-marker" "ask-marker" dian.id
    "Dian says the Pickup Case location marker belongs to the watchmaker and stays in the staff room. She can shift it while managing the shop, but it is not a name label or a watch. Abel will bring the two watches out for the check; neither visitor needs to take the marker."
    "Dian kept the Pickup Case marker separate from the watches and label." :pattern "ask ?thing about the case marker" :after #("ask-abel"))
   (Beat "ask-label" "ask-label" abel.id
    "Abel points to the label on the plain watch. It says Ella, but he does not know how it got there. He will not move it until Dian and Ella have compared the receipt and marks. A name label is evidence to check, not a reason to ignore a different mark written when the watch was left."
    "Abel treated the name label as a clue to check, not a settled answer." :pattern "ask ?thing about the name label" :after #("bring-watches"))
   (Beat "ask-plain" "ask-plain" ella.id
    "Ella looks at the plain back and says it does not have the moon named on her receipt. She does not claim to know whose watch it is. Dian asks whether a plain back alone identifies the owner. Ella says no. They leave the watch on the table and check the other one."
    "Ella did not recognize the plain watch as hers and did not name its owner." :pattern "ask ?thing about the plain watch" :after #("check-marks"))
   (Beat "ask-moon" "ask-moon" ella.id
    "Ella points to the small moon on the other watch and matches it to the receipt. Abel asks if she recognizes it independently of the paper. Ella says the mark is the one she remembers when she left the watch. Dian notes that her description and the receipt agree, while the attached name label points elsewhere."
    "Ella matched the moon with both her memory and her receipt." :pattern "ask ?thing about the moon mark" :after #("check-marks"))
   (Beat "ask-why" "ask-why" dian.id
    "You ask how the name label came to be on the plain watch. Dian says she does not know. Abel did not see it move, and Ella only knows what is on her own receipt. Dian will record the difference they found rather than invent a person or time. They can decide what to do with the pickup without assigning blame."
    "Dian did not infer who put the label on the plain watch." :pattern "ask ?thing how the label moved" :after #("compare"))
   (Beat "ask-other" "ask-other" abel.id
    "Abel says the plain watch still needs its own owner and record checked. Ella's receipt names the moon watch; it cannot identify the plain one. Dian agrees to retain the plain watch at the shop whichever plan the group chooses. No new label will be assigned to it on the strength of Ella's receipt."
    "Abel will keep the plain watch for its own owner check." :pattern "ask ?thing about the other owner" :after #("compare"))
   (Beat "ask-hold" "ask-hold" ella.id
    "Ella says she can wait if Dian wants another record check, though she came to collect her watch. She would keep the receipt and a note that the pickup is unfinished. Dian agrees that holding both watches avoids handing either over today, but leaves Ella without her watch until the check is done."
    "Ella described the cost of waiting for another check." :pattern "ask ?thing about waiting" :after #("agree-options"))
   (Beat "ask-correct" "ask-correct" dian.id
    "Dian describes the correction: remove Ella's name label from the plain watch, use Ella's receipt and description to identify the moon watch, and record why the label was moved. Ella must still confirm the mark before accepting it. The plain watch stays at the shop for a separate owner check."
    "Dian described the checked label correction and a separate check for the plain watch." :pattern "ask ?thing about correcting the label" :after #("agree-options"))
   (Beat "ask-choice" "ask-choice" ella.id
    "Ella repeats the two options: take the moon watch after Dian records the correction and she confirms the mark, or wait while the shop checks again. She is willing to use either plan. Abel will retain the plain watch in both. Ella asks the visitor to choose the next action, not the owner of the other watch."
    "Ella accepted either pickup plan while leaving the other owner unknown." :pattern "ask ?thing which pickup plan to use" :after #("agree-options"))
   (Beat "ask-case" "ask-case" dian.id
    "You ask to inspect the Pickup Case yourself. Dian says the watchmaker and case are for staff. She and Abel can bring the two watches outside, but the visitor does not enter the room or take its location marker. Dian manages the shop and will return the case marker to its place."
    "Dian retained the staff Pickup Case and offered an outside check." :pattern "ask ?thing about the pickup case" :after #("ask-dian")))
 :rooms [street.id shop.id case.id] :cast {dian.id street.id abel.id street.id ella.id street.id}
 :props {marker.id None moon None plain None label None receipt None note None}
 :local {moon (Entity "feature" "the moon-marked watch" #("moon watch") "A watch with a small moon mark on its back.") plain (Entity "feature" "the plain watch" #("plain watch") "A watch with a plain back.") label (Entity "feature" "Ella's name label" #("label") "A removable name label that was on the plain watch.") receipt (Entity "feature" "Ella's receipt" #("receipt") "A receipt naming a watch with a moon mark.") note (Entity "feature" "the pickup check note" #("note") "A note recording the choice and the label difference.")}
 :fixtures [marker.id moon plain label receipt note] :closed [shop.id case.id] :open-holders {moon "on" plain "on"} :aliases {dian.id #("dian") abel.id #("abel") ella.id #("ella")}
 :answers {"what happened to the watches" result-answer "what did the evidence show" evidence-answer "who can inspect the pickup case" access-answer} :village village))
(setv entry-room street.id anchor-facts #("violet-watchmaker-pickup-case" "violet-watchmaker-pickup-case-location-marker" "violet-watchmaker" "dian-webb" "abel-nunn" "ella-webb" "violet-row")
 walkthroughs {"finish-correct" #("ask dian about the pickup" "ask ella about her watch" "ask abel about the two watches" "bring the watches with dian" "check the receipt with ella" "check the watch marks with abel" "compare the evidence with dian" "agree the pickup options with ella" "choose the correction with dian" "finish the corrected pickup with ella") "finish-hold" #("ask dian about the pickup" "ask ella about her watch" "ask abel about the two watches" "bring the watches with dian" "check the receipt with ella" "check the watch marks with abel" "compare the evidence with dian" "agree the pickup options with ella" "choose the record check with dian" "finish the record check with ella")})
(setv optional-walkthroughs {"finish-correct" #("ask dian about the pickup" "ask dian about the pickup case" "ask ella about her watch" "ask ella about the family check" "ask ella about the receipt" "ask abel about the two watches" "ask dian about the case marker" "bring the watches with dian" "ask abel about the name label" "check the receipt with ella" "check the watch marks with abel" "ask ella about the plain watch" "ask ella about the moon mark" "compare the evidence with dian" "ask dian how the label moved" "ask abel about the other owner" "agree the pickup options with ella" "ask ella about waiting" "ask dian about correcting the label" "ask ella which pickup plan to use" "choose the correction with dian" "finish the corrected pickup with ella")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
