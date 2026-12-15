"Four Apples Through the Chute"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.rules [RuleError])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) chute (v.fact "orchard-press-apple-chute") press (v.one chute.id "building") road (v.one press.id "street") mae (v.one press.id "stewards") erin (v.fact "erin-cole") edna (v.fact "edna-marsh") marker (v.fact "orchard-press-apple-chute-location-marker") entry "apples-chute-top" exit "apples-chute-bottom" tray "apples-sorting-tray" red1 "apple-red-one" red2 "apple-red-two" green1 "apple-green-one" green2 "apple-green-two" erin-basket "apple-erin-basket" edna-basket "apple-edna-basket" note "apple-division-note")
(assert (= "staff" (get chute.fields "access")))
(assert (= "staff" (get press.fields "access")))
(assert (press.allowed? "manage" mae.id))
(assert (marker.allowed? "shift" mae.id))
(assert (= chute.id (get (v.initial-placement marker.id) 0)))
(assert (in erin.id (mae.targets "child")))
(defn result-answer [w] (cond (in "finish-mixed" w.story) "Erin and Edna each have one red and one green apple after the chute." (in "finish-own" w.story) "Erin has her two red apples and Edna has her two green apples after the chute." True "The four apples have not yet been divided into the final baskets."))
(defn count-answer [w] (if (in "count-tray" w.story) "Four actual apples arrived on the sorting tray: Erin's two red and Edna's two green." "The group has not yet counted all four apples on the tray."))
(defn scope-answer [w] "The four apples are for this sharing exercise. Moving them down the chute does not say they were pressed or made into juice.")
(setv story-type (connected-story "Four Apples Through the Chute" road.id
 "Outside the staff Orchard Press, Mae, Erin and Edna have four apples for a small sharing exercise. Erin brought two red apples and Edna brought two green ones. Mae can invite the visitor inside while she runs the apples one at a time down the Apple Chute. The group will count the actual fruit at the bottom, then decide whether to exchange one of each colour or each keep the apples brought."
 "Ask Mae about the staff space, follow her inside by invitation, and divide the counted apples."
 {"finish-mixed" #("finish-mixed" "Each person receives one red and one green apple.") "finish-own" #("finish-own" "Each person keeps the two apples they brought.")}
 #((Beat "ask-mae" "ask-mae" mae.id
  "Mae manages the Orchard Press. She meets the visitor on Lime Fold with Erin and Edna. ‘We have a small count and sharing job at the apple chute,’ she says. ‘The press is a staff place. I can invite you in and stay with you while we use the chute, but nobody should enter the other work rooms without permission.’"
  "Mae described a supervised sharing exercise at the staff press." :pattern "ask ?thing about the apples")
 (Beat "ask-erin" "ask-erin" erin.id
  "Erin shows two red apples in her own hands. She brought both and says Edna brought the two green ones. ‘I could keep both of mine or swap one with Edna,’ she says. She wants to check the total after the chute before choosing, because a drawing of four apples would not show which fruit actually arrived."
  "Erin named her two red apples and offered a possible exchange." :pattern "ask ?thing about the red apples" :after #("ask-mae"))
 (Beat "ask-edna" "ask-edna" edna.id
  "Edna shows two green apples. She is happy to discuss an exchange but does not give either one away just by bringing it to the press. She wants one basket for herself and one for Erin after they count. Mae agrees to keep both options open until the actual fruit has come down."
  "Edna kept her two green apples while thinking about an exchange." :pattern "ask ?thing about the green apples" :after #("ask-erin"))
 (Beat "invite" "invite" mae.id
  "Mae opens the staff press door and invites the visitor, Erin and Edna to follow her to the Apple Chute for this exercise. She will stay with them and run the chute herself. The separate work rooms remain for staff; the group needs only the chute and a small sorting tray. She takes the four apples inside with their owners' agreement."
  "Mae invited the group to the staff chute and will supervise the exercise." :pattern "ask ?thing to invite us inside" :after #("ask-edna") :reveal #(#(mae.id chute.id) #(erin.id chute.id) #(edna.id chute.id)))
 (Beat "prepare" "prepare" mae.id
  "At the Apple Chute Mae places an empty sorting tray at its lower end and sets two empty baskets beside it, one for Erin and one for Edna. At the upper place are Erin's two red apples and Edna's two green apples. Mae keeps the location marker for the chute at its place. The apples have not yet reached the lower tray."
  "Mae prepared the top, bottom, tray, and two empty baskets." :pattern "prepare the chute with ?thing" :after #("invite") :reveal #(#(entry chute.id) #(exit chute.id) #(tray exit) #(erin-basket chute.id) #(edna-basket chute.id) #(red1 entry) #(red2 entry) #(green1 entry) #(green2 entry) #(marker.id chute.id) #(note chute.id)))
 (Beat "check-top" "check-top" erin.id
  "Erin points at the two red apples she brought at the upper place, and Edna points at her two green ones. Mae counts aloud: red one, red two, green one, green two. The labels in their talk distinguish the four pieces while they are moved; they are not a claim about taste or condition."
  "Erin and Edna identified the four separate apples at the upper place." :pattern "check the apples at the top with ?thing" :after #("prepare"))
 (Beat "send-red" "send-red" mae.id
  "Mae sends Erin's first red apple through the chute to its lower end, then the second. Each rolls into the sorting tray; Erin checks both arrive before Mae touches the green ones. The two green apples remain at the upper place. Mae does not put either red apple into a final basket yet."
  "Both red apples moved from the upper place to the sorting tray." :pattern "send the red apples with ?thing" :after #("check-top") :reveal #(#(red1 tray) #(red2 tray)))
 (Beat "send-green" "send-green" mae.id
  "Mae sends Edna's first green apple through the chute, then the second. Edna watches both arrive on the same sorting tray beside the red pair. All four actual apples have now passed through the chute. The final baskets are still empty, and nobody claims that sending apples through a chute pressed them."
  "Both green apples joined the red pair on the sorting tray." :pattern "send the green apples with ?thing" :after #("send-red") :reveal #(#(green1 tray) #(green2 tray)))
 (Beat "count-tray" "count-tray" edna.id
  "Edna points to each apple on the tray: two red, two green, four altogether. Erin points to the empty baskets and repeats that two portions can each contain two pieces. Mae asks the owners what they want to do, rather than assigning fruit based on the count alone. The four pieces remain on the tray for their choice."
  "Edna counted the four actual apples on the lower tray." :pattern "count the tray with ?thing" :after #("send-green"))
 (Beat "compare" "compare" erin.id
  "Erin compares the two agreed possibilities. She and Edna can each take one red and one green and exchange one apple each. Or Erin can keep her two red apples and Edna her two green apples. In either case each has two apples. Edna says equal numbers matter to her here, and so does asking before giving away someone else's fruit."
  "Erin compared equal portions with and without an exchange." :pattern "compare the portions with ?thing" :after #("count-tray"))
 (Beat "choose-mixed" "choose-mixed" edna.id
  "Edna chooses to exchange one of her green apples for one of Erin's red apples. Erin agrees and points to the two pieces they will swap. Mae waits until both have agreed before anyone puts fruit into a basket. Their decision concerns these four apples, not any future batch at the press."
  "Erin and Edna agreed to exchange one apple each." :pattern "choose the mixed portions with ?thing" :after #("compare") :group "choice")
 (Beat "sort-mixed" "sort-mixed" mae.id
  "At the owners' request Mae places one red and one green apple in Erin's basket, and the other red and green in Edna's basket. The sorting tray is now empty. Erin and Edna each point to two pieces in their own basket and confirm the exchange happened as agreed."
  "Mae moved one red and one green apple into each basket." :pattern "sort the mixed portions with ?thing" :after #("choose-mixed") :reveal #(#(red1 erin-basket) #(green1 erin-basket) #(red2 edna-basket) #(green2 edna-basket)))
 (Beat "finish-mixed" "finish-mixed" erin.id
  "Erin and Edna each check their basket. Each has one red and one green apple. They thank Mae and carry their own baskets back to Lime Fold, where they set them down. Mae leaves a note of the exchange beside the baskets. The location marker stays at the chute."
  "The exchanged portions each contain one red and one green apple." :pattern "finish the mixed portions with ?thing" :after #("sort-mixed") :group "ending"
  :reveal #(#(erin.id road.id) #(edna.id road.id) #(erin-basket road.id) #(edna-basket road.id) #(note road.id)))
 (Beat "choose-own" "choose-own" edna.id
  "Edna chooses to keep the two green apples she brought, and Erin chooses to keep the two red ones she brought. They agree that matching counts do not require an exchange. Mae waits for both answers before sorting and does not describe a swap that nobody requested."
  "Erin and Edna agreed to keep the apples each brought." :pattern "choose the own portions with ?thing" :after #("compare") :group "choice")
 (Beat "sort-own" "sort-own" mae.id
  "Mae places Erin's two red apples in Erin's basket and Edna's two green apples in Edna's basket. The lower tray is now empty. Each person points to two actual pieces and confirms that these are the apples they brought. The group has equal numbers without giving away the owners' fruit."
  "Mae returned the two red apples to Erin and two green to Edna." :pattern "sort the own portions with ?thing" :after #("choose-own") :reveal #(#(red1 erin-basket) #(red2 erin-basket) #(green1 edna-basket) #(green2 edna-basket)))
 (Beat "finish-own" "finish-own" erin.id
  "Erin checks her two red apples and Edna checks her two green apples. They carry their own baskets back to Lime Fold and set them down. Mae leaves a note beside them recording which apples each person kept. The location marker stays at the chute."
  "The owners each kept their own two apples after the chute." :pattern "finish the own portions with ?thing" :after #("sort-own") :group "ending"
  :reveal #(#(erin.id road.id) #(edna.id road.id) #(erin-basket road.id) #(edna-basket road.id) #(note road.id)))
 (Beat "ask-door" "ask-door" mae.id
  "Mae explains that the press and chute are staff spaces. Her invitation is for this supervised exercise at the chute; it does not open the separate work rooms. The visitor can ask to follow Mae inside and should stay with the group. Mae controls the chute and the press equipment."
  "Mae limited her invitation to the supervised chute exercise." :pattern "ask ?thing about the door" :after #("ask-mae"))
 (Beat "ask-marker" "ask-marker" mae.id
  "Mae points to the press location marker at Apple Chute. It identifies the work place and belongs to the press. Although Mae may move it as steward, the group has no need to use it as an apple tag. The marker stays where it is while the four separate pieces are counted."
  "Mae left the chute marker at its own work place." :pattern "ask ?thing about the marker" :after #("prepare"))
 (Beat "ask-one" "ask-one" erin.id
  "Erin says sending the apples one at a time lets her and Edna check each arrival. Two red pieces have the same colour, but they are still two separate pieces in the count. She will not call a piece a third apple merely because it rolls twice. Mae agrees to wait for each arrival."
  "Erin explained the one-at-a-time check." :pattern "ask ?thing about the count" :after #("check-top"))
 (Beat "ask-colour" "ask-colour" edna.id
  "Edna says the colours help the group follow who brought each pair during this small exercise. The colours do not say which apple tastes better or which person should have it. She and Erin can agree to exchange fruit, or keep their own while still ending with two each."
  "Edna distinguished a useful colour clue from a claim about the apples." :pattern "ask ?thing about the colours" :after #("count-tray"))
 (Beat "ask-note" "ask-note" mae.id
  "Mae says the note will name the chosen arrangement after the actual fruit has moved. It cannot say an exchange happened if the owners keep their own apples. She will also leave out any claim about pressing or taste: this exercise tests counting and agreement, not juice."
  "Mae will record the actual sorting without inventing a press result." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id press.id chute.id] :cast {mae.id road.id erin.id road.id edna.id road.id}
 :props {marker.id None entry None exit None tray None red1 None red2 None green1 None green2 None erin-basket None edna-basket None note None}
 :local {entry (Entity "feature" "the chute upper place" #("upper place" "top") "The upper place where the four apples begin.") exit (Entity "feature" "the chute lower place" #("lower place" "bottom") "The lower place beside the sorting tray.") tray (Entity "feature" "the apple sorting tray" #("sorting tray" "tray") "The tray for the actual apples after the chute.") red1 (Entity "feature" "Erin's first red apple" #("first red apple") "One of Erin's two red apples.") red2 (Entity "feature" "Erin's second red apple" #("second red apple") "The other of Erin's two red apples.") green1 (Entity "feature" "Edna's first green apple" #("first green apple") "One of Edna's two green apples.") green2 (Entity "feature" "Edna's second green apple" #("second green apple") "The other of Edna's two green apples.") erin-basket (Entity "feature" "Erin's apple basket" #("erin basket") "The basket for Erin's chosen portion.") edna-basket (Entity "feature" "Edna's apple basket" #("edna basket") "The basket for Edna's chosen portion.") note (Entity "feature" "Mae's apple note" #("note") "A note for the arrangement the owners choose.")}
 :fixtures [marker.id entry exit tray red1 red2 green1 green2 erin-basket edna-basket note] :open-holders {entry "on" exit "on" tray "on" erin-basket "in" edna-basket "in"} :aliases {mae.id #("mae") erin.id #("erin") edna.id #("edna")}
 :answers {"how were the apples divided" result-answer "how many apples arrived" count-answer "were the apples pressed" scope-answer} :village v))
(defclass FourApples [story-type]
 (defn before-travel [self room]
  (when (in room #(press.id chute.id))
   (when (not (in "invite" self.story))
    (raise (RuleError "The staff press requires Mae’s invitation for this supervised visit.")))
   (when (and self.ending (not (and (= self.location chute.id) (= room press.id))))
    (raise (RuleError "Mae's invitation was for the exercise that just ended."))))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item note)
   (cond (in "finish-mixed" self.story) "Mae's note says Erin and Edna agreed to exchange one apple each; each basket holds one red and one green."
         (in "finish-own" self.story) "Mae's note says Erin kept her two red apples and Edna kept her two green apples."
         True "Mae's note is ready for the owners' chosen arrangement.")
   (.description (super) item))))
(setv story-type FourApples entry-room road.id anchor-facts #("orchard-press-apple-chute" "orchard-press" "lime-fold" "mae-cole" "erin-cole" "edna-marsh" "orchard-press-apple-chute-location-marker")
 walkthroughs {"finish-mixed" #("ask mae about the apples" "ask erin about the red apples" "ask edna about the green apples" "ask mae to invite us inside" "go to orchard press" "go to apple chute" "prepare the chute with mae" "check the apples at the top with erin" "send the red apples with mae" "send the green apples with mae" "count the tray with edna" "compare the portions with erin" "choose the mixed portions with edna" "sort the mixed portions with mae" "finish the mixed portions with erin")
 "finish-own" #("ask mae about the apples" "ask erin about the red apples" "ask edna about the green apples" "ask mae to invite us inside" "go to orchard press" "go to apple chute" "prepare the chute with mae" "check the apples at the top with erin" "send the red apples with mae" "send the green apples with mae" "count the tray with edna" "compare the portions with erin" "choose the own portions with edna" "sort the own portions with mae" "finish the own portions with erin")})
(setv optional-walkthroughs {"finish-mixed" #("ask mae about the apples" "ask mae about the door" "ask erin about the red apples" "ask edna about the green apples" "ask mae to invite us inside" "go to orchard press" "go to apple chute" "prepare the chute with mae" "ask mae about the marker" "check the apples at the top with erin" "ask erin about the count" "send the red apples with mae" "send the green apples with mae" "count the tray with edna" "ask edna about the colours" "compare the portions with erin" "ask mae about the note" "choose the mixed portions with edna" "sort the mixed portions with mae" "finish the mixed portions with erin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
