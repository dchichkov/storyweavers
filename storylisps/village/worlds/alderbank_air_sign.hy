"Jules and Elin make a waiting sign in two different ways."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) stand (village.fact "brook-cycle-shed-air-stand") marker (village.fact "brook-cycle-shed-air-stand-location-marker") shed (village.fact "brook-cycle-shed") street (village.one shed.id "street") jules (village.fact "jules-penn") elin (village.fact "elin-venn") rafi (village.fact "rafi-penn") table "air-sign-table" base "air-sign-base" foot-a "air-sign-foot-a" foot-b "air-sign-foot-b" board "air-sign-board" card "air-flat-card")
(assert (= (get stand.fields "access") "staff"))
(assert (= (stand.one "building") shed.id))
(assert (in jules.id (shed.targets "workers")))
(assert (in jules.id (shed.targets "stewards")))
(assert (= (marker.one "kept-at") stand.id))
(assert (marker.allowed? "shift" jules.id))
(assert (in rafi.id (jules.targets "child")))
(setv entry-room street.id anchor-facts #("brook-cycle-shed-air-stand" "brook-cycle-shed-air-stand-location-marker" "brook-cycle-shed" "brook-turn" "jules-penn" "elin-venn" "rafi-penn"))
(defn result [w] (cond (in "stand-end" w.story) "Elin assembled the sign with two feet and a board; it stood on the table for this check." (in "flat-end" w.story) "Elin set a flat waiting card on the table; the sign parts stayed separate for another time." True "The waiting sign has not yet been settled."))
(defn stage [w]
 (cond
  (in "stand-check" w.story) "Jules checked that the assembled sign stood on the table and left the path clear."
  (in "flat-check" w.story) "Jules checked that he could read the flat card near the table."
  (in "board-fitted" w.story) "Both feet and the board are in the base. The sign is ready for a check."
  (in "feet-fitted" w.story) "Both feet are in the base, and the board is still on the table."
  (in "stand-choice" w.story) "Elin chose the standing sign. Its parts are still separate."
  (in "flat-choice" w.story) "Rafi laid out the flat card for Jules to check."
  True "Elin has not chosen how to show the waiting place."))
(setv story-type
 (connected-story "A Sign for the Waiting Place" street.id
  "Jules works at the staff Brook Cycle Shed. He wants visitors to know where to wait near the Air Stand without blocking the way. Elin offers to put a small sign together from a base, two feet, and a board. Rafi suggests putting a flat card on the table instead. Jules can invite them in for the work. The standing sign takes assembly but can be seen above the table; the flat card is quicker but must be read at the table."
  "Choose a display, carry out the needed work, and check that the waiting path stays clear."
  {"stand-end" #("standing-sign" "A two-foot sign stood on the table.") "flat-end" #("flat-card" "A flat waiting card lay on the table.")}
  #((Beat "invited" "ask-sign" jules.id
      "Jules says, ‘The Air Stand is in the staff shed. You may come in with me for this small job. The location marker stays at the waiting place; it is not a loose sign part.’ Elin has a base, two feet, and a board for a separate sign. Rafi has paper for a flat card. Jules asks them to keep the way to the stand clear."
      "Jules invited the group to make a separate waiting display." :reveal #(#(jules.id stand.id) #(elin.id stand.id) #(rafi.id stand.id)) :pattern "ask ?thing about the sign")
    (Beat "heard-elin" "ask-parts" elin.id
      "At the Air Stand, Elin lays the separate parts on a small table: one base, two feet, and one board. The base has places for both feet and the board. ‘I can put this together here,’ she says. Rafi points to his blank card and says a flat notice would take fewer steps. The group will choose before fitting any parts."
      "Elin offered an assembly and Rafi offered a flat card." :after #("invited") :reveal #(#(table stand.id) #(base table) #(foot-a table) #(foot-b table) #(board table) #(card table)) :pattern "ask ?thing about the parts")
    (Beat "heard-rafi" "ask-card" rafi.id
      "Rafi says the card can say ‘wait here’ and lie on the table. A person must come near the table to read it. Elin says the assembled board can stand above the table for a person approaching, though it takes time to fit the feet and board. Jules says either display must leave the path clear."
      "A flat card is quick; a standing sign takes work but sits higher." :after #("heard-elin") :pattern "ask ?thing about the card")
    (Beat "detail-place" "detail-place" jules.id
      "Jules works at and helps manage the staff cycle shed. He invited the group to the Air Stand for this particular job. It is a waiting place inside. The display must leave a clear way through, and the visitors should not use other staff tools without asking."
      "The group discussed place." :after #("heard-rafi") :pattern "ask ?thing about the air stand")
    (Beat "detail-marker" "detail-marker" jules.id
      "The Air Stand marker belongs to the shed and is kept at this place. Jules may shift it, but it is not one of the loose sign pieces. The group will leave it where it marks the waiting place. Rafi points to the separate card and board instead."
      "The group discussed marker." :after #("heard-rafi") :pattern "ask ?thing about the location marker")
    (Beat "detail-base" "detail-base" elin.id
      "Elin points to the base and its places for two feet and a board. She can fit the feet first, then put the board into the prepared base. The pieces lie separately at the moment. A person can inspect each part on the work table without taking the shed marker."
      "The group discussed base." :after #("heard-rafi") :pattern "ask ?thing about the base")
    (Beat "detail-feet" "detail-feet" rafi.id
      "Rafi counts two separate feet. Elin says the plan uses both so the base can sit on them before the board goes in. Rafi asks whether he can watch a single foot go in and come out as practice. Elin offers to try that before the group chooses a final display."
      "The group discussed feet." :after #("heard-rafi") :pattern "ask ?thing about the feet")
    (Beat "detail-board" "detail-board" elin.id
      "The separate board says “wait here.” Once both feet are fitted, Elin can place the board into the base. Rafi will read it and Jules will check the assembled sign on the small table. The board is not the Air Stand location marker."
      "The group discussed board." :after #("heard-rafi") :pattern "ask ?thing about the board")
    (Beat "detail-flat" "detail-flat" rafi.id
      "Rafi can write the same short words on separate paper and lay the card on the table. A person nearby can read it without any assembly. Rafi offers to test it from near and farther away before the group chooses. The sign parts can remain available for another time."
      "The group discussed flat." :after #("heard-rafi") :pattern "ask ?thing about the flat card")
    (Beat "detail-path" "detail-path" jules.id
      "Jules points to the way past the work table. The display should sit on the table, not across the path to the Air Stand. Rafi offers to walk toward it and check both the words and the open space after the choice. Jules agrees to make room if a person needs to pass."
      "The group discussed path." :after #("heard-rafi") :pattern "ask ?thing about the waiting path")
    (Beat "detail-choice" "detail-choice" elin.id
      "Elin says the standing sign needs both feet, the board, and a check on this table. The flat card is quicker but must be read close to the table. Rafi likes the card; Elin likes building. Jules says either can work if the group checks it and leaves the path clear."
      "The group discussed choice." :after #("heard-rafi") :pattern "ask ?thing what each display needs")
    (Beat "detail-trial" "detail-trial" rafi.id
      "Rafi says he can write and place the flat card for a trial without choosing it as the final plan. He can walk back and say where he can read it. If the group later builds the stand, the trial card can stay separate rather than being called unused."
      "The group discussed trial." :after #("heard-rafi") :pattern "ask ?thing about trying the card")
    (Beat "detail-practice" "detail-practice" elin.id
      "Elin can fit one foot and take it out again before they decide. Rafi asks to see that the second foot remains separate during the practice. Jules says to return the first foot to the table before choosing a final plan, so the assembly stage is not mistaken for complete."
      "The group discussed practice." :after #("heard-rafi") :pattern "ask ?thing about practicing a foot")
    (Beat "detail-check" "detail-check" jules.id
      "Jules will let go of the assembled sign on this particular table and see whether it stands. Rafi can read the words and check the path. A successful check here says nothing certain about another surface or a strong wind. If the flat card is chosen, they will check that instead."
      "The group discussed check." :after #("heard-rafi") :pattern "ask ?thing how to check the stand")
    (Beat "detail-return" "detail-return" elin.id
      "Elin says the fitted feet and board stay with the base if they finish the standing sign. If they choose the card, the parts stay separate at one side of the table. Jules keeps the shed marker at the Air Stand in either plan; the display is a separate object."
      "The group discussed return." :after #("heard-rafi") :pattern "ask ?thing about the parts afterward")
    (Beat "test-card" "test-card" rafi.id
      "Rafi writes ‘wait here’ on the flat card and lays it on the table for a trial. He walks a little way back and cannot read it there; close to the table he can. Elin leaves the sign parts separate. This trial makes the flat card real but does not choose the final display."
      "Rafi tried reading the flat card from two places." :after #("heard-rafi") :reveal #(#(card table)) :pattern "try the flat card with ?thing")
    (Beat "try-foot" "try-foot" elin.id
      "Elin puts one foot into the base for a short practice. Rafi sees that the second foot is still on the table. Elin asks him to help remember which part must be taken out before the group chooses a final plan. The board remains separate."
      "Elin fitted one foot for a practice and has not returned it yet." :after #("heard-rafi") :reveal #(#(foot-a base)) :pattern "try one sign foot with ?thing")
    (Beat "return-foot" "return-foot" elin.id
      "Elin takes the practice foot out and places it beside the other foot on the table. Rafi checks that both are separate again. The group can now choose the standing sign or the flat card without treating the temporary practice as a finished assembly."
      "Elin returned the practice foot to the table." :after #("try-foot") :reveal #(#(foot-a table)) :pattern "return the practice foot with ?thing")
    (Beat "stand-choice" "choose-stand" elin.id
      "Elin chooses to put the stand together. Rafi agrees to check the words on the board afterward. Jules keeps the Air Stand marker where it belongs and clears the small table. The flat card remains separate; the feet and board are not yet fitted."
      "Elin chose to build the standing sign." :after #("heard-rafi") :group "display" :pattern "choose the standing sign with ?thing")
    (Beat "feet-fitted" "fit-feet" elin.id
      "Elin places each of the two feet in its place in the base. Rafi checks that both are seated, rather than assuming one foot is enough. The separate board still lies on the table. Jules asks Elin to fit it only after the base can sit flat on both feet."
      "Both feet were fitted to the base; the board remains separate." :after #("stand-choice") :reveal #(#(foot-a base) #(foot-b base)) :pattern "fit both feet with ?thing")
    (Beat "board-fitted" "fit-board" elin.id
      "Elin places the board in the prepared base. Rafi reads ‘wait here’ on it. The board, both feet, and base are now together. Jules asks them to check it stands on the table and leaves the path open; fitting the parts alone does not prove every possible sign would stand."
      "The board was fitted into the two-foot base." :after #("feet-fitted") :reveal #(#(board base)) :pattern "fit the sign board with ?thing")
    (Beat "stand-check" "check-stand" jules.id
      "Jules lets go while Elin watches. The assembled sign stands on the small table for this check. Rafi walks toward it and reads the words, then checks that the way to the Air Stand is clear. Jules says this is one check here, not a promise about a different surface or a strong wind."
      "The assembled sign stood on this table and the path stayed clear." :after #("board-fitted") :pattern "check the standing sign with ?thing")
    (Beat "stand-end" "finish-stand" elin.id
      "Elin leaves the assembled sign on the table for the waiting place. Rafi is pleased the words can be seen above it. The work took time and both feet; the flat card stays separate. Jules keeps the shed marker at the Air Stand."
      "The assembled sign remains at the waiting place." :after #("stand-check") :pattern "finish the standing sign with ?thing")
    (Beat "flat-choice" "choose-flat" rafi.id
      "Rafi chooses the flat card, and Elin agrees. He writes ‘wait here’ on it and lays it on the small table. The base, two feet, and board stay separate. A visitor must come close enough to read the table, but the display is ready without putting the stand together."
      "Rafi chose a flat card and left the sign parts separate." :after #("heard-rafi") :group "display" :pattern "choose the flat card with ?thing")
    (Beat "flat-check" "check-flat" jules.id
      "Jules approaches the table and reads the flat card. Rafi notices that he could not read it from farther away, so they agree it is for someone already near the table. Elin checks the separate feet and board are out of the path. The Air Stand marker remains in its own place."
      "The card can be read near the table and the path is clear." :after #("flat-choice") :pattern "check the flat card with ?thing")
    (Beat "flat-end" "finish-flat" elin.id
      "Elin leaves the card flat on the table and puts the separate sign parts together at one side, without fitting them. Rafi has a quick display, though he could not read the flat card from farther away in this check. Jules can choose to put the sign together later if needed."
      "The flat card is ready; the standing sign remains in separate parts." :after #("flat-check") :pattern "finish the flat card with ?thing"))
  :rooms [street.id shed.id stand.id] :cast {jules.id street.id elin.id street.id rafi.id street.id}
  :props {marker.id stand.id table None base None foot-a None foot-b None board None card None}
  :local {table (Entity "feature" "the sign work table" #("table") "A small table beside the waiting place, clear of the path.") base (Entity "item" "the sign base" #("sign base" "base") "A sign base with places for two feet and a board.") foot-a (Entity "item" "the first sign foot" #("first foot") "One separate foot for the sign base.") foot-b (Entity "item" "the second sign foot" #("second foot") "The other separate foot for the sign base.") board (Entity "item" "the waiting sign board" #("sign board" "board") "A separate board with the words wait here.") card (Entity "item" "the flat waiting card" #("flat card" "card") "A separate card for a table notice.")}
  :fixtures [marker.id table base foot-a foot-b board card] :open-holders {table "on" base "in"} :aliases {jules.id #("jules") elin.id #("elin") rafi.id #("rafi")}
  :answers {"what display did they make" result "what stage is the sign" stage "where is the sign base" (fn [w] (at-item w base)) "where is the first foot" (fn [w] (at-item w foot-a)) "where is the second foot" (fn [w] (at-item w foot-b)) "where is the sign board" (fn [w] (at-item w board))} :village village))
(defclass AirSign [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (in beat.id ["stand-choice" "flat-choice"]) (in "try-foot" self.story) (not (in "return-foot" self.story)))
    "Return the practice foot before choosing the display.")))
 (defn toward-beat [self id]
  (if (and (in id ["stand-choice" "flat-choice"]) (in "try-foot" self.story) (not (in "return-foot" self.story)))
   (self.toward-beat "return-foot")
   (.toward-beat (super) id)))
 (defn before-travel [self room]
  (when (and (in room [shed.id stand.id]) (not (in "invited" self.story)))
   (raise (RuleError "The cycle shed is a staff place. Ask Jules for his invitation first.")))
  (.before-travel (super) room))
 (defn description [self item]
  (cond (and (= item base) (in "board-fitted" self.story)) "The base holds both feet and the waiting sign board." (and (= item base) (in "feet-fitted" self.story)) "The base holds both feet; the board is still separate." (and (= item card) (or (in "flat-choice" self.story) (in "test-card" self.story))) "The flat card says wait here and lies on the table." True (.description (super) item))))
(setv story-type AirSign)
(setv walkthroughs {"stand-end" #("ask jules about the sign" "go to brook cycle shed" "go to air stand" "ask elin about the parts" "ask rafi about the card" "choose the standing sign with elin" "fit both feet with elin" "fit the sign board with elin" "check the standing sign with jules" "finish the standing sign with elin") "flat-end" #("ask jules about the sign" "go to brook cycle shed" "go to air stand" "ask elin about the parts" "ask rafi about the card" "choose the flat card with rafi" "check the flat card with jules" "finish the flat card with elin")})
(setv optional-walkthroughs {"stand-end" #("ask jules about the sign" "go to brook cycle shed" "go to air stand" "ask elin about the parts" "ask rafi about the card" "ask jules about the air stand" "ask jules about the location marker" "ask elin about the base" "ask rafi about the feet" "ask elin about the board" "ask rafi about the flat card" "ask jules about the waiting path" "ask elin what each display needs" "ask rafi about trying the card" "ask elin about practicing a foot" "ask jules how to check the stand" "ask elin about the parts afterward" "try the flat card with rafi" "try one sign foot with elin" "return the practice foot with elin" "choose the standing sign with elin" "fit both feet with elin" "fit the sign board with elin" "check the standing sign with jules" "finish the standing sign with elin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
