"A wet cloth needs room at the boat store."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(import storylisps.village.worlds.alderbank-scales-room-two-places [upper loan-detail])
(setv village (Village) rack (village.fact "alder-boat-store-dry-rack") store (village.fact "alder-boat-store") peg (village.fact "alder-boat-store-dry-rack-rack-peg") street (village.one store.id "street") jules (village.fact "jules-penn") kit (village.fact "kit-vale") ida (village.fact "ida-vale") cloth "rack-wet-cloth" second "rack-second-cloth" tag "rack-wait-tag")
(assert (= (rack.one "building") store.id))
(assert (= (get rack.fields "access") "staff"))
(assert (= (peg.one "kept-at") rack.id))
(assert (peg.allowed? "shift" jules.id))
(assert (in jules.id (store.targets "stewards")))
(assert (in kit.id (ida.targets "grandchild")))
(setv entry-room street.id anchor-facts #("alder-boat-store-dry-rack" "alder-boat-store" "alder-boat-store-dry-rack-rack-peg" "wren-lane" "jules-penn" "kit-vale" "ida-vale"))
(defn outcome [w] (cond (in "open-end" w.story) "Kit's wet cloth is spread across the rack; Ida's second cloth waits for space." (in "shared-end" w.story) "Both cloths hang on the rack, with Kit's cloth doubled and its inner fold still damp." True "Jules has not yet settled how to use the rack."))
(defn test-result [w] (if (in "checked-fold" w.story) "The outside of the folded cloth felt less wet, but the touching inner fold still felt damp. The test did not show when either cloth would be dry." "The two sides of the fold have not yet been checked."))
(setv story-type
 (connected-story "Room on the Dry Rack" street.id
  "Outside the Alder Boat Store on Wren Lane, Jules has a wet cloth from a boat job. Kit wants it to dry open. Ida has another cloth that needs the same rack. Jules can invite them into the staff store to test the fold and decide how to share the space. They can spread the first cloth and make the second wait, or hang both with the first cloth doubled."
  "Check the cloth and the available space, then agree how to use the rack."
  {"open-end" #("open-cloth" "One cloth is spread and the other waits.") "shared-end" #("shared-rack" "Both cloths hang, one doubled.")}
  #((Beat "invited" "ask-rack" jules.id
      "Jules manages the Alder Boat Store and says, ‘The Dry Rack is in the staff area. You may come in with me for this check.’ Kit holds the wet cloth on a tray. Ida has a second cloth ready to hang. Jules brings the group to the rack and asks them not to move its peg without him."
      "Jules invited the group to the staff rack for a check." :reveal #(#(jules.id rack.id) #(kit.id rack.id) #(ida.id rack.id)) :pattern "ask ?thing about the rack")
    (Beat "heard-kit" "ask-cloth" kit.id
      "Kit points to the wet cloth. ‘I want all of it open to the air.’ Ida holds up her cloth and asks if there will be room for hers too. Jules shows the available part of the rack. A single cloth can use most of it spread open; folding one cloth over itself leaves room for the second, but the inner fold touches itself."
      "Kit wants the first cloth open; Ida needs space for another." :after #("invited") :reveal #(#(cloth rack.id) #(second ida.id)) :pattern "ask ?thing about the cloth")
    (Beat "tested-fold" "test-fold" jules.id
      "Jules lays part of the first wet cloth over itself for a short test. He puts the store's rack peg in place to hold it, as the person allowed to shift the peg. Kit points to the exposed side; Ida points to the two faces touching inside. They wait together, without claiming that the whole cloth is dry."
      "Jules folded part of the wet cloth for a test." :after #("heard-kit") :pattern "test the fold with ?thing")
    (Beat "checked-fold" "check-fold" kit.id
      "Kit touches the exposed patch and says it feels less wet. Jules opens the small fold and asks Ida to feel the part that was touching. ‘Still damp,’ Ida says. Kit changes his first claim: the outer patch changed, but the inside did not feel the same. Jules puts the cloth back on the tray so they can choose a final arrangement."
      "The exposed patch and the touching fold felt different." :after #("tested-fold") :pattern "check both sides with ?thing")
    (Beat "detail-rack" "detail-rack" jules.id
      "Jules says the rack is part of the staff boat store. He invited the group in for this particular check and will remain with them. It is used for hanging things, and today only part of it is free. Kit asks whether the whole rack can be taken over; Jules says other work needs the rest."
      "The group discussed rack." :after #("checked-fold") :pattern "ask ?thing about the dry rack")
    (Beat "detail-peg" "detail-peg" jules.id
      "The rack peg belongs to the store and is kept at this rack. Jules has permission to shift it, so he offers to set it for the test and for either final arrangement. Kit may point to a useful place but should not take the peg. Jules will leave it at the rack after the test."
      "The group discussed peg." :after #("checked-fold") :pattern "ask ?thing about the peg")
    (Beat "detail-first" "detail-first" kit.id
      "Kit says the first cloth is wet from a boat job and wants it open to the air. Jules agrees that spreading it gives more of its surface room, but asks Kit to notice that the free rack space is limited. The group can check a fold before deciding whether to make Ida wait."
      "The group discussed first." :after #("checked-fold") :pattern "ask ?thing about the first cloth")
    (Beat "detail-second" "detail-second" ida.id
      "Ida has a second cloth ready to hang. She does not want to push the first cloth off the rack. If they use the shared plan, she will put hers beside it with space between them. If the first cloth is spread across the free part, she can carry hers back and wait for a message."
      "The group discussed second." :after #("checked-fold") :pattern "ask ?thing about the second cloth")
    (Beat "detail-space" "detail-space" jules.id
      "Jules shows where the free part begins and ends. A single cloth can lie open across most of it, leaving no useful space for the second. If the first is doubled over itself, the second can hang beside it. He asks the group to leave the other part of the rack for the work already there."
      "The group discussed space." :after #("checked-fold") :pattern "ask ?thing about the free space")
    (Beat "detail-inside" "detail-inside" kit.id
      "Kit expects the fold to feel the same on both sides. Jules suggests touching an exposed patch and then opening the fold to feel the touching faces. Ida says the check should be gentle and the cloth should go back on the tray while they decide. Kit agrees to say what he feels, not guess a result."
      "The group discussed inside." :after #("checked-fold") :pattern "ask ?thing about the inside of the fold")
    (Beat "detail-time" "detail-time" jules.id
      "Jules says the short test can show how the two touched patches feel at that moment. It does not measure how long the whole cloth will take to dry. Kit asks whether they can write a time on Ida’s tag. Jules says they should write who will tell her when the rack is free instead."
      "The group discussed time." :after #("checked-fold") :pattern "ask ?thing about drying time")
    (Beat "detail-touch" "detail-touch" ida.id
      "Ida asks before touching the wet cloth. Kit agrees to the two small checks with Jules present. Ida will not move the peg or rearrange the cloth while checking. She says a damp patch and a dry patch can be reported separately instead of giving one answer for the whole cloth."
      "The group discussed touch." :after #("checked-fold") :pattern "ask ?thing about touching the cloth")
    (Beat "detail-later" "detail-later" kit.id
      "Kit suggests opening the fold again later if they choose to hang both cloths. Jules agrees to check the touching part as well as the outer face. They cannot say the entire cloth is dry just because one exposed patch feels less wet. Ida likes that both plans include a clear next action."
      "The group discussed later." :after #("checked-fold") :pattern "ask ?thing about another check")
    (Beat "detail-wait" "detail-wait" ida.id
      "Ida can wait for the first cloth to leave the rack, but she wants to know when there is space. Kit offers to tell her. Ida asks him not to promise a time they have not tested. She can keep her own cloth and the wait tag until he has a real answer."
      "The group discussed wait." :after #("checked-fold") :pattern "ask ?thing about waiting")
    (Beat "detail-share" "detail-share" kit.id
      "Kit says he would like Ida to use the rack too. He also wants the first cloth open. Jules asks him to fit both wants into the free space; Kit sees that both cloths cannot hang fully spread there. A shared rack means accepting the touching fold and checking it later."
      "The group discussed share." :after #("checked-fold") :pattern "ask ?thing about sharing the rack")
    (Beat "detail-path" "detail-path" jules.id
      "Jules checks that the hanging cloths will not reach into the way through the staff room. He asks Ida and Kit to point out where each cloth would hang before putting it up. Either final plan must leave the path and the occupied part of the rack clear."
      "The group discussed path." :after #("checked-fold") :pattern "ask ?thing about the path")
    (Beat "detail-tag" "detail-tag" ida.id
      "Ida asks for a separate tag if her cloth must wait. It can say whose cloth is waiting and who will tell her when the rack is free. Jules will not attach a claim that the cloth is dry or a made-up time to it. Ida can carry the tag while keeping her own cloth."
      "The group discussed tag." :after #("checked-fold") :pattern "ask ?thing about the wait tag")
    (Beat "detail-choice" "detail-choice" kit.id
      "Kit names the trade: spread the first cloth and Ida waits, or hang both and leave part of the first touching itself. Ida says she can accept either plan if she knows what comes next. Jules asks Kit to use what they felt in the fold test when making the choice."
      "The group discussed choice." :after #("checked-fold") :pattern "ask ?thing what each plan costs")
    (Beat "detail-return" "detail-return" jules.id
      "Jules plans to put the peg where the chosen hanging arrangement needs it, then leave it at the rack. It belongs to the boat store, not to Kit or Ida. Kit may point and ask him to move it, but the visitors will not carry it away when the check is done."
      "The group discussed return." :after #("checked-fold") :pattern "ask ?thing about the peg after the test")
    (Beat "detail-claim" "detail-claim" kit.id
      "Kit admits he first thought a fold would dry just as the outside did. He wants to feel both faces before saying so. Ida asks him to keep the two observations apart. Jules says changing a claim after a check is useful: the group can make a better plan with what they actually found."
      "The group discussed claim." :after #("checked-fold") :pattern "ask ?thing what he first thought")
    (Beat "open-choice" "choose-open" kit.id
      "Kit chooses to spread the first cloth. With Jules's agreement he lays it across most of the available rack. Ida keeps her second cloth and waits for the space to open. ‘I can come back,’ she says, ‘but please tell me when it is free.’ Jules writes a wait tag; he does not promise a drying time they have not measured."
      "The first cloth is open and Ida's cloth must wait." :after #("checked-fold") :group "rack" :reveal #(#(cloth rack.id) #(second ida.id) #(tag rack.id)) :pattern "choose the open cloth with ?thing")
    (Beat "open-check" "check-open" ida.id
      "Ida checks that the first cloth is spread without blocking the rack's other work. She keeps her second cloth in her bag and reads the tag: ‘Ida's cloth waits for the rack.’ Kit agrees to tell her when the rack is free, rather than say it is already dry. The fold test has not given them a time."
      "Ida's second cloth waits and Kit will tell her when space is free." :after #("open-choice") :pattern "check the open rack with ?thing")
    (Beat "open-end" "finish-open" jules.id
      "Jules leaves the first cloth spread on the Dry Rack and gives Ida the wait tag. Kit will tell her when the space is free. The cloth has more exposed area, but Ida's is not hanging yet. Jules keeps the rack peg at the rack, and thanks the visitors for the check."
      "One cloth is open and the other waits." :after #("open-check") :reveal #(#(tag ida.id)) :pattern "finish the open rack with ?thing")
    (Beat "shared-choice" "choose-shared" kit.id
      "Kit chooses to double the first cloth so Ida can hang hers too. Jules shifts the rack peg and holds the fold while Kit places the cloth. Ida hangs the second cloth in the space left beside it. Kit points out the touching part inside: they have room for both, but the first cloth is not spread all the way open."
      "Both cloths hang; the first has a touching fold." :after #("checked-fold") :group "rack" :reveal #(#(cloth rack.id) #(second rack.id)) :pattern "choose the shared rack with ?thing")
    (Beat "shared-check" "check-shared" ida.id
      "Ida checks that the second cloth hangs clear of the first and neither falls into the path. Jules lifts one edge of the first cloth with Kit's agreement and shows the fold still touching inside. Kit asks him to check it again later, not to call the whole cloth dry because the outer face changed."
      "Both cloths fit; the first still needs its fold checked later." :after #("shared-choice") :pattern "check the shared rack with ?thing")
    (Beat "shared-end" "finish-shared" jules.id
      "Jules leaves both cloths on the rack, with the first doubled. Ida is pleased hers is hanging now; Kit accepts that the inner fold needs another check. Jules keeps the store's peg in place. He will check the cloth later, and thanks the visitors for the check."
      "Both cloths hang, and the fold in the first cloth will be checked later." :after #("shared-check") :pattern "finish the shared rack with ?thing"))
  :rooms [street.id store.id rack.id] :cast {jules.id street.id kit.id street.id ida.id street.id}
  :props {peg.id rack.id cloth None second None tag None}
  :local {cloth (Entity "item" "the wet boat cloth" #("wet cloth" "cloth") "A wet cloth for the rack.") second (Entity "item" "Ida's second cloth" #("second cloth") "A second cloth needing rack space.") tag (Entity "item" "the rack wait tag" #("wait tag" "tag") "A tag saying Ida's cloth waits for rack space.")}
  :fixtures [peg.id cloth second tag] :aliases {jules.id #("jules") kit.id #("kit") ida.id #("ida")}
  :answers {"how is the rack used" outcome "what did the fold test show" test-result "where is the wet cloth" (fn [w] (at-item w cloth)) "where is the second cloth" (fn [w] (at-item w second)) "where is the wait tag" (fn [w] (at-item w tag))} :village village))
(defclass DryRackStory [story-type]
 (defn description [self item]
  (if (= item cloth)
   (cond (in "shared-choice" self.story) "The first cloth hangs doubled, with its inner faces touching." (in "open-choice" self.story) "The first cloth is spread open across most of the rack." (in "checked-fold" self.story) "The wet cloth is on the tray after the fold test." (in "tested-fold" self.story) "Part of the wet cloth is folded over itself for the test." True (.description (super) item))
   (.description (super) item))))
(setv borrowed "rack-ada-box" box-rest "rack-ada-box-rest" bar "rack-loan-bar")
(defn loan-answer [w]
 (cond
  (in "clear-loan-rack" w.story) "Kit's cloth stays open on the rack. Ida took her cloth off the bar, and Jules sent the box back to Ada."
  (in "hang-second-with-box" w.story) "Kit's cloth is open on the rack. Ida's cloth hangs on the bar held by Ada's box."
  (in "return-unused-box" w.story) "Kit's cloth is open on the rack. Ida keeps her own cloth, and Jules sent back Ada's box."
  (in "test-loan-bar" w.story) "Jules checked that the box holds the bar beside the rack. Ida has not hung her cloth there yet."
  (in "show-rack-box" w.story) "Jules set Ada's empty box beside the rack. He has yet to check the bar."
  True "Ada's box has yet to be set beside the rack."))
(defclass DryRackWithBox [DryRackStory]
 (setv import-views {#("alderbank-scales-room-two-places" upper)
         (ItemView borrowed (Entity "item" "Ada's borrowed practice box" #("borrowed practice box" "borrowed box") loan-detail))}
       entities (| DryRackStory.entities
        {box-rest (Entity "feature" "the dry place beside the rack" #("box place") "Space for a low support, clear of the path.")
         bar (Entity "feature" "the separate drying bar" #("drying bar" "bar") "A short bar for the second cloth.")})
       starting-positions (| DryRackStory.starting-positions {box-rest None bar None})
       fixtures (| DryRackStory.fixtures #{box-rest bar})
       open-holders (| DryRackStory.open-holders {box-rest "on" borrowed "on" bar "on"})
       answers (| DryRackStory.answers
        {"what did ada's box change" loan-answer
         "how is the rack used" (fn [w] (if (in "show-rack-box" w.story) (loan-answer w) (outcome w)))})
       linked-epilogues #{"clear-loan-rack"}
       linked-outcomes {"story"
        {"leave-the-box-support" #("both-cloths-open" "Both cloths hang separately, with the second supported by Ada's box.")
         "return-unused-box" #("one-open-with-box-returned" "Kit's cloth hangs open, Ida keeps hers, and the empty box goes back.")}}
       beats (+ DryRackStory.beats #(
        (Beat "show-rack-box" "show-rack-box" jules.id
         "Jules takes Ada's empty box and stands it on its flat side in a dry place beside the rack. ‘My short bar might sit across that,’ he says. Kit watches Jules set the bar down separately first. Ida keeps her cloth in her hands."
         "Jules put Ada's actual box at the side of the rack."
         :after #("checked-fold") :carry #(borrowed) :group "rack" :pattern "show the borrowed box to ?thing"
         :reveal #(#(box-rest rack.id) #(borrowed box-rest) #(bar rack.id)))
        (Beat "test-loan-bar" "test-loan-bar" jules.id
         "Jules sets the short bar across the box. Kit walks past without touching it while Ida checks the room under the bar. Her small cloth can hang with both edges clear of the floor. Kit spreads his boat cloth on the regular rack."
         "Jules tested an extra support while Kit opened his cloth on the rack."
         :after #("show-rack-box") :pattern "test the bar on the box with ?thing"
         :reveal #(#(bar borrowed) #(cloth rack.id)))
        (Beat "hang-second-with-box" "hang-second-with-box" ida.id
         "Ida hangs her cloth over the short bar with its edges apart. She can reach both sides. Jules checks that the bar stays on Ada's box and Kit's cloth stays open on the rack. ‘We can leave mine here a while,’ Ida says."
         "Ida used the new support for her second cloth."
         :after #("test-loan-bar") :group "box-plan" :pattern "hang the second cloth on the bar with ?thing"
         :reveal #(#(second bar)))
        (Beat "leave-the-box-support" "leave-the-box-support" jules.id
         "Jules leaves the box and bar under Ida's cloth and Kit's cloth open on the rack. ‘Come back when Ida wants her cloth. Then I can give you Ada's box.’ Neither cloth has been checked for dryness yet."
         "Both cloths stayed open on their separate supports."
         :after #("hang-second-with-box") :pattern "leave both cloths open with ?thing")
        (Beat "return-unused-box" "return-unused-box" ida.id
         "Ida looks at the extra bar and says she'd rather take her cloth with her. Kit leaves his open on the rack. Jules removes the bar from the empty box, puts the bar beside the rack, and hands you Ada's box."
         "Ida kept her cloth and Jules sent the unused box back to Ada."
         :after #("test-loan-bar") :group "box-plan" :pattern "keep the second cloth and return the box with ?thing"
         :reveal #(#(bar rack.id) #(borrowed "pack")))
        (Beat "clear-loan-rack" "clear-loan-rack" ida.id
         "Ida lifts her cloth off the bar and keeps it in her hands. Jules takes the bar off the box and puts it beside the rack. Kit's cloth stays open. Jules hands you the same empty box for Ada."
         "Ida cleared her cloth before Jules returned the borrowed box."
         :after #("leave-the-box-support") :pattern "clear the bar and return the box with ?thing"
         :reveal #(#(second ida.id) #(bar rack.id) #(borrowed "pack"))))))
 (defn description [self item]
  (if (and (= item cloth) (in "test-loan-bar" self.story))
    "The first cloth is spread open on the rack."
    (.description (super) item)))
 (defn take [self item]
  (when (and (= item borrowed) (= (.get self.positions item) box-rest))
    (raise (RuleError "Ask Jules before taking away the support.")))
  (.take (super) item)))
(setv story-type DryRackWithBox)
(setv walkthroughs {"open-end" #("ask jules about the rack" "go to alder boat store" "go to dry rack" "ask kit about the cloth" "test the fold with jules" "check both sides with kit" "choose the open cloth with kit" "check the open rack with ida" "finish the open rack with jules") "shared-end" #("ask jules about the rack" "go to alder boat store" "go to dry rack" "ask kit about the cloth" "test the fold with jules" "check both sides with kit" "choose the shared rack with kit" "check the shared rack with ida" "finish the shared rack with jules")})
(setv optional-walkthroughs {"shared-end" #("ask jules about the rack" "go to alder boat store" "go to dry rack" "ask kit about the cloth" "test the fold with jules" "check both sides with kit" "ask jules about the dry rack" "ask jules about the peg" "ask kit about the first cloth" "ask ida about the second cloth" "ask jules about the free space" "ask kit about the inside of the fold" "ask jules about drying time" "ask ida about touching the cloth" "ask kit about another check" "ask ida about waiting" "ask kit about sharing the rack" "ask jules about the path" "ask ida about the wait tag" "ask kit what each plan costs" "ask jules about the peg after the test" "ask kit what he first thought" "choose the shared rack with kit" "check the shared rack with ida" "finish the shared rack with jules")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
