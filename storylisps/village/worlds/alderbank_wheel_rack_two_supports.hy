"The Same Wheel at Two Supports"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) rack (v.fact "brook-cycle-shed-wheel-rack") shed (v.one rack.id "building") road (v.one shed.id "street") jules (v.one shed.id "stewards") rafi (v.fact "rafi-penn") kit (v.fact "kit-vale") peg (v.fact "brook-cycle-shed-wheel-rack-rack-peg") wheel "rack-check-wheel" start "rack-check-dot-start" line "rack-check-dot-line" dot "rack-check-dot" stand "rack-check-low-stand" peg-pointer "rack-check-peg-pointer" stand-pointer "rack-check-stand-pointer" chair "rack-check-seat" table "rack-check-table" card "rack-check-next-card" spare "jules-spare-arrow-pointer")
(assert (= "staff" (get rack.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (shed.allowed? "manage" jules.id))
(assert (peg.allowed? "shift" jules.id))
(assert (= rack.id (get (v.initial-placement peg.id) 0)))
(assert (= jules.id (rafi.one "parent")))
(defn tests-answer [w] (cond (in "turn-stand" w.story) "The dot on the same practice wheel reached a still pointer on the rack peg and again on the low stand during slow supported turns." (in "turn-peg" w.story) "The dot on the practice wheel reached the rack-peg pointer; the low stand has not yet been tested." True "The practice wheel has not yet completed either supported turn."))
(defn wheel-answer [w] (cond (= (.get w.positions wheel) peg.id) "The actual practice wheel is supported on the rack peg." (= (.get w.positions wheel) stand) "The actual practice wheel is supported on the separate low stand." True "The practice wheel has not yet been set out."))
(defn next-answer [w] (cond (in "set-peg" w.story) "Kit's next-turn card is beside the actual wheel on the rack peg. His later turn has not happened." (in "set-stand" w.story) "Kit's next-turn card is beside the actual wheel on the low stand. His later turn has not happened." (in "prepare" w.story) "Kit's next-turn card remains on the table; no final support has been set." True "The next-turn card has not yet been set out."))
(defn spare-answer [w] (if (in "give-pointer" w.story) "Jules gave the visitor his separate spare pointer to keep. The two checked pointer marks remain with the practice supports." "Jules has not given the visitor his separate spare pointer."))
(setv story-type (connected-story "The Same Wheel at Two Supports" road.id
 "Jules, Rafi and Kit can watch the same small practice wheel turn on the staff Wheel Rack's peg and on a separate low stand. The rim dot passes a still pointer at each support. After both tests, Kit chooses where the actual wheel and his next-turn card will wait for a later practice turn."
 "Test the actual practice wheel on both supports, then leave it and the next-turn card together."
 {"finish-peg" #("finish-peg" "The checked wheel and next-turn card wait at the rack peg.") "finish-stand" #("finish-stand" "The checked wheel and next-turn card wait at the low stand.")}
 #(
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules manages the staff Brook Cycle Shed. He has a separate small practice wheel with a dot on its rim, not a bicycle wheel waiting for repair. Rafi wants to see the dot pass a fixed pointer; Kit wants the next turn. Jules offers to test the same wheel on the rack peg and on a separate low stand before they choose a setup."
  "Jules manages the staff Brook Cycle Shed." :pattern "ask ?thing about the wheel rack")
 (Beat "ask-rafi" "ask-rafi" rafi.id
  "Rafi says the dot matters because he can see a turn happen when the dot reaches the pointer. He will watch from a seat during both checks. He would like the wheel supported while Jules turns it, not balanced in someone's hand. Rafi does not claim that a single mark tests whether a real bicycle is safe."
  "Rafi says the dot matters because he can see a turn happen when the dot reaches the pointer." :pattern "ask ?thing about the dot" :after #("ask-jules"))
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit would like to make the next slow practice turn after Rafi has seen both supports. He is willing to use either checked support. He asks that the wheel and a next-turn card be left together, so his later turn is not mistaken for one that already happened."
  "Kit would like to make the next slow practice turn after Rafi has seen both supports." :pattern "ask ?thing about kits plan" :after #("ask-rafi"))
 (Beat "invite" "invite" jules.id
  "Jules invites you, Rafi and Kit into the staff cycle shed and Wheel Rack for one supervised visit. He will handle the shed's rack peg and the practice wheel while the children watch. The invitation ends when the visitor leaves. A later visit to the staff shed would need a new invitation."
  "Jules invites you, Rafi and Kit into the staff cycle shed and Wheel Rack for one supervised visit." :pattern "ask ?thing to invite us to the rack" :after #("ask-kit") :reveal #(#(jules.id rack.id) #(rafi.id rack.id) #(kit.id rack.id)))
 (Beat "prepare" "prepare" jules.id
  "At Wheel Rack, Jules puts the separate practice wheel on the store's rack peg by its center opening. He places a fixed pointer beside that support and a separate low stand with its own pointer nearby. Rafi's seat faces the two supports. Kit sets a next-turn card on the table. The dot on the actual wheel starts away from either pointer."
  "At Wheel Rack, Jules puts the separate practice wheel on the store's rack peg by its center opening." :pattern "prepare the two wheel supports with ?thing" :after #("invite") :reveal #(#(peg.id rack.id) #(wheel peg.id) #(start wheel) #(line wheel) #(dot start) #(stand rack.id) #(peg-pointer peg.id) #(stand-pointer stand) #(chair rack.id) #(table rack.id) #(card table)))
 (Beat "check-wheel" "check-wheel" rafi.id
  "Rafi sees the actual small wheel supported by the rack peg. Its marked dot is away from the fixed pointer, and Jules can turn it slowly without the wheel leaving the peg. Jules says this is a practice wheel fitting this peg, not evidence about an unseen bicycle wheel or repair."
  "Rafi sees the actual small wheel supported by the rack peg." :pattern "check the supported wheel with ?thing" :after #("prepare"))
 (Beat "check-peg" "check-peg" jules.id
  "Jules identifies the rack peg as a shed object kept at Wheel Rack. He may shift it, but the visitor is not offered it. The center opening of the small practice wheel sits on the peg; the separate pointer stays still beside it. The low stand has not yet been tried with this wheel."
  "Jules identifies the rack peg as a shed object kept at Wheel Rack." :pattern "check the rack peg with ?thing" :after #("check-wheel"))
 (Beat "turn-peg" "turn-peg" jules.id
  "Jules turns the actual wheel slowly on the rack peg until its rim dot reaches the fixed pointer. The same wheel remains supported by the peg. Rafi watches from his seat and can see the dot meet the pointer. The low stand is still empty; the group has not yet tried the wheel there."
  "Jules turns the actual wheel slowly on the rack peg until its rim dot reaches the fixed pointer." :pattern "turn the wheel on the rack peg with ?thing" :after #("check-peg") :reveal #(#(dot line)))
 (Beat "check-peg-turn" "check-peg-turn" rafi.id
  "Rafi checks the dot at the peg pointer and says he saw it move into place. Kit points out that the dot is on the wheel and the pointer is separate and still. This check describes one slow turn of this practice wheel on this support; it does not establish a repair or a result at the other support."
  "Rafi checks the dot at the peg pointer and says he saw it move into place." :pattern "check the peg turn with ?thing" :after #("turn-peg"))
 (Beat "move-stand" "move-stand" jules.id
  "Jules lifts the same practice wheel off the rack peg and places its center on the low stand. He turns it back to the starting position, with its dot away from the separate pointer at the stand. The rack peg remains at Wheel Rack. Kit and Rafi can see the wheel and the empty peg as different objects."
  "Jules lifts the same practice wheel off the rack peg and places its center on the low stand." :pattern "move the wheel to the low stand with ?thing" :after #("check-peg-turn") :reveal #(#(wheel stand) #(dot start)))
 (Beat "check-stand" "check-stand" kit.id
  "Kit sees the actual wheel supported on the separate low stand, with its dot away from the pointer at that stand. The rack peg is empty. Jules says he can turn the same wheel here while the pointer remains still. There is still only one wheel, and the test does not require changing a real cycle."
  "Kit sees the actual wheel supported on the separate low stand, with its dot away from the pointer at that stand." :pattern "check the low stand with ?thing" :after #("move-stand"))
 (Beat "turn-stand" "turn-stand" jules.id
  "Jules turns the same supported wheel slowly on the low stand until its rim dot reaches the fixed pointer at the stand. Rafi watches from the same seat and sees the dot meet this pointer too. The rack peg remains empty; the actual wheel has been checked on both supports in turn."
  "Jules turns the same supported wheel slowly on the low stand until its rim dot reaches the fixed pointer at the stand." :pattern "turn the wheel on the low stand with ?thing" :after #("check-stand") :reveal #(#(dot line)))
 (Beat "compare" "compare" rafi.id
  "Rafi compares what he saw. On the rack peg and on the low stand, the same dot reached a still pointer during a slow supported turn. The wheel is now on the low stand. Kit says either checked setup would let him try a later turn; neither result proves a bicycle repair or a safe road wheel."
  "Rafi compares what he saw." :pattern "compare the supported turns with ?thing" :after #("turn-stand"))
 (Beat "check-card" "check-card" kit.id
  "Kit reads the separate card: ‘Kit's next practice turn.’ It names a turn that has not happened yet. The group can place the card beside whichever support they keep ready. Rafi asks to see the actual wheel left at that support, not just a note saying where it might go."
  "Kit reads the separate card: ‘Kit's next practice turn." :pattern "check the next turn card with ?thing" :after #("compare"))
 (Beat "discuss" "discuss" jules.id
  "Jules and the children compare the two actual options. They can return the wheel to the checked rack peg and put Kit's card beside it, or leave the wheel on the checked low stand and put the card there. Kit accepts either. Both arrangements are for a later practice turn, and neither is a completed repair."
  "Jules and the children compare the two actual options." :pattern "discuss the supported arrangements with ?thing" :after #("check-card"))
 (Beat "give-pointer" "give-pointer" jules.id
  "Jules offers you a separate small pointer of his own to keep. It has a flat base and a movable arrow and is not the shed peg, either checked pointer, or proof of what happened at the wheel. He gives it after both supported turns. ‘If you try it somewhere else, check that it stands and can be seen at the actual place. Alder Close is reached by Wren Lane; the Weigh House has a hatch there,’ he says."
  "Jules offers you a separate small pointer of his own to keep." :pattern "ask ?thing for the spare pointer" :after #("compare") :reveal #(#(spare "pack")))
 (Beat "choose-peg" "choose-peg" kit.id
  "Kit chooses the rack peg for his later turn. Rafi agrees that the same wheel was checked there. Jules will move the wheel back and place Kit's card by that support. The wheel is still on the low stand until the actual move."
  "Kit chooses the rack peg for his later turn." :pattern "choose the rack peg setup with ?thing" :after #("discuss") :group "choice")
 (Beat "set-peg" "set-peg" jules.id
  "Jules lifts the practice wheel from the low stand, supports it on the rack peg, and turns the dot to the checked fixed pointer. Kit places his next-turn card beside that setup. The low stand is empty. Kit has not yet taken his later turn; the wheel and card are physically together at the rack peg."
  "Jules lifts the practice wheel from the low stand, supports it on the rack peg, and turns the dot to the checked fixed pointer." :pattern "set the wheel at the rack peg with ?thing" :after #("choose-peg") :reveal #(#(wheel peg.id) #(dot line) #(card peg.id)))
 (Beat "finish-peg" "finish-peg" rafi.id
  "Rafi checks the actual wheel on the rack peg, its dot at the still pointer, and Kit's card beside it. The low stand is empty. The group has left a checked setup for Kit's later practice, not reported that his turn or a bicycle repair is complete."
  "Rafi checks the actual wheel on the rack peg, its dot at the still pointer, and Kit's card beside it." :pattern "finish the rack peg setup with ?thing" :after #("set-peg") :group "ending")
 (Beat "choose-stand" "choose-stand" kit.id
  "Kit chooses the low stand for his later turn. Rafi agrees that the same wheel was checked there. The wheel is already supported on that stand from the second test, but Kit's card is still on the table until he moves it."
  "Kit chooses the low stand for his later turn." :pattern "choose the low stand setup with ?thing" :after #("discuss") :group "choice")
 (Beat "set-stand" "set-stand" kit.id
  "Kit places his next-turn card beside the actual wheel on the low stand. Its dot remains at the fixed stand pointer from the checked turn. The rack peg is empty. Kit has not yet taken his later turn; the wheel and card are physically together at the low stand."
  "Kit places his next-turn card beside the actual wheel on the low stand." :pattern "set the next card by the low stand with ?thing" :after #("choose-stand") :reveal #(#(card stand)))
 (Beat "finish-stand" "finish-stand" rafi.id
  "Rafi checks the actual wheel on the low stand, its dot at the still pointer, and Kit's card beside it. The rack peg is empty. The group has left a checked setup for Kit's later practice, not reported that his turn or a bicycle repair is complete."
  "Rafi checks the actual wheel on the low stand, its dot at the still pointer, and Kit's card beside it." :pattern "finish the low stand setup with ?thing" :after #("set-stand") :group "ending")
 (Beat "ask-pointer" "ask-pointer" jules.id
  "Jules says each supported setup has a still pointer beside the wheel. A moving dot can meet a still pointer during a slow turn. These pointer marks do not measure a bicycle wheel or guarantee a repair, and both checked marks stay with their practice supports."
  "Jules says each supported setup has a still pointer beside the wheel." :pattern "ask ?thing about the pointer marks" :after #("prepare"))
 (Beat "ask-peg" "ask-peg" jules.id
  "Jules says the rack peg belongs to the cycle shed and remains at Wheel Rack. He can shift it, but he has not offered it to the visitor. The small practice wheel fits this peg for the check; that says nothing about a different wheel."
  "Jules says the rack peg belongs to the cycle shed and remains at Wheel Rack." :pattern "ask ?thing about the peg" :after #("check-peg"))
 (Beat "ask-next" "ask-next" kit.id
  "Kit says the card is for his next practice turn. The group has not yet decided which support and has not done that later turn. He wants the actual wheel and card together at the chosen place."
  "Kit says the card is for his next practice turn." :pattern "ask ?thing about the next turn" :after #("check-card"))
 ) :rooms [road.id shed.id rack.id] :cast {jules.id road.id rafi.id road.id kit.id road.id}
 :props {peg.id rack.id wheel None start None line None dot None stand None peg-pointer None stand-pointer None chair None table None card None spare None}
 :local {wheel (Entity "feature" "the small practice wheel" #("practice wheel" "wheel") "One separate practice wheel with a marked rim dot.") start (Entity "feature" "the dot starting position" #("dot start") "The wheel position away from the active pointer.") line (Entity "feature" "the dot pointer position" #("dot pointer position") "The wheel position where the dot meets the active pointer.") dot (Entity "feature" "the wheel rim dot" #("rim dot" "dot") "The one marked dot on the practice wheel.") stand (Entity "feature" "the low wheel stand" #("low stand" "stand") "A separate low support for the practice wheel.") peg-pointer (Entity "feature" "the rack peg pointer" #("peg pointer") "A fixed pointer for the rack peg support.") stand-pointer (Entity "feature" "the low stand pointer" #("stand pointer") "A fixed pointer for the low stand support.") chair (Entity "feature" "Rafi's watching seat" #("watching seat" "seat") "The seat from which Rafi checks both turns.") table (Entity "feature" "the next turn table" #("turn table" "table") "The starting place for Kit's next-turn card.") card (Entity "feature" "Kit's next turn card" #("next turn card" "card") "A card for Kit's later practice turn.") spare (Entity "item" "Jules's spare arrow pointer" #("spare pointer" "arrow pointer") "Jules's separate small pointer with a flat base and a movable arrow, given to the visitor to keep; test it at another place.")}
 :fixtures [peg.id wheel start line dot stand peg-pointer stand-pointer chair table card] :open-holders {peg.id "on" wheel "on" start "on" line "on" stand "on" table "on"} :aliases {jules.id #("jules") rafi.id #("rafi") kit.id #("kit") peg.id #("rack peg" "peg")}
 :answers {"what did the supported turns show" tests-answer "where is the practice wheel" wheel-answer "where is kits next turn card" next-answer "who gave the spare pointer" spare-answer "where is the spare pointer" (fn [w] (at-item w spare))} :village v))
(defclass WheelSupports [story-type]
 (defn before-travel [self room]
  (when (in room #(shed.id rack.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Jules must invite you for the supervised rack visit first.")))
   (when (and (= room shed.id) (= self.location road.id) (in rack.id self.visited)) (raise (RuleError "That supervised shed visit has ended; the staff shed is closed to this visitor.")))
   (when (and (= room rack.id) (in rack.id self.visited)) (raise (RuleError "That supervised rack visit has ended; the staff rack is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "turn-stand") (not (in "move-stand" self.story))) "First move the actual practice wheel to the low stand with Jules.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-next") (or (in "set-peg" self.story) (in "set-stand" self.story))) (.play-beat (super) (beat._replace :reply (next-answer self)))
        (and (= beat.id "ask-next") (in "choose-peg" self.story)) (.play-beat (super) (beat._replace :reply "Kit chose the rack peg; the wheel and card have not yet been moved there."))
        (and (= beat.id "ask-next") (in "choose-stand" self.story)) (.play-beat (super) (beat._replace :reply "Kit chose the low stand; his card has not yet been moved beside the wheel."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item wheel) (wheel-answer self)
        (= item peg.id) (cond (and (= (.get self.positions wheel) peg.id) (= (.get self.positions card) peg.id)) "The rack peg supports the practice wheel and holds Kit's next-turn card beside it." (= (.get self.positions wheel) peg.id) "The shed rack peg supports the practice wheel; Kit's card is not beside it yet." True "The shed rack peg is at Wheel Rack without the practice wheel.")
        (= item stand) (cond (and (= (.get self.positions wheel) stand) (= (.get self.positions card) stand)) "The low stand supports the practice wheel and holds Kit's next-turn card beside it." (= (.get self.positions wheel) stand) "The low stand supports the practice wheel; Kit's card is not beside it yet." True "The low stand is empty of the practice wheel.")
        (= item dot) (if (= (.get self.positions dot) line) "The rim dot on the wheel is at the still pointer for its current support." "The rim dot on the wheel is away from the current pointer.")
        (= item card) (next-answer self)
        (= item table) (if (= (.get self.positions card) table) "The table holds Kit's next-turn card." "The table no longer holds Kit's next-turn card.")
        True (.description (super) item))))
(setv story-type WheelSupports entry-room road.id anchor-facts #("brook-cycle-shed-wheel-rack" "brook-cycle-shed-wheel-rack-rack-peg" "brook-cycle-shed" "brook-turn" "jules-penn" "rafi-penn" "kit-vale")
 walkthroughs {"finish-peg" #("ask jules about the wheel rack" "ask rafi about the dot" "ask kit about kits plan" "ask jules to invite us to the rack" "go to brook cycle shed" "go to wheel rack" "prepare the two wheel supports with jules" "check the supported wheel with rafi" "check the rack peg with jules" "turn the wheel on the rack peg with jules" "check the peg turn with rafi" "move the wheel to the low stand with jules" "check the low stand with kit" "turn the wheel on the low stand with jules" "compare the supported turns with rafi" "check the next turn card with kit" "discuss the supported arrangements with jules" "choose the rack peg setup with kit" "set the wheel at the rack peg with jules" "finish the rack peg setup with rafi")
 "finish-stand" #("ask jules about the wheel rack" "ask rafi about the dot" "ask kit about kits plan" "ask jules to invite us to the rack" "go to brook cycle shed" "go to wheel rack" "prepare the two wheel supports with jules" "check the supported wheel with rafi" "check the rack peg with jules" "turn the wheel on the rack peg with jules" "check the peg turn with rafi" "move the wheel to the low stand with jules" "check the low stand with kit" "turn the wheel on the low stand with jules" "compare the supported turns with rafi" "check the next turn card with kit" "discuss the supported arrangements with jules" "choose the low stand setup with kit" "set the next card by the low stand with kit" "finish the low stand setup with rafi")})
(setv optional-walkthroughs {"finish-peg" #("ask jules about the wheel rack" "ask rafi about the dot" "ask kit about kits plan" "ask jules to invite us to the rack" "go to brook cycle shed" "go to wheel rack" "prepare the two wheel supports with jules" "ask jules about the pointer marks" "check the supported wheel with rafi" "check the rack peg with jules" "ask jules about the peg" "turn the wheel on the rack peg with jules" "check the peg turn with rafi" "move the wheel to the low stand with jules" "check the low stand with kit" "turn the wheel on the low stand with jules" "compare the supported turns with rafi" "ask jules for the spare pointer" "check the next turn card with kit" "discuss the supported arrangements with jules" "ask kit about the next turn" "choose the rack peg setup with kit" "set the wheel at the rack peg with jules" "finish the rack peg setup with rafi")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
