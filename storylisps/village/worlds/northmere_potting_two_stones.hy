"What the Scoop Carries"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) place (v.fact "northmere-greenhouse-potting-tray") house (v.one place.id "building") road (v.one house.id "street") pavel (v.one house.id "stewards") bea (v.fact "bea-cruz") celia (v.fact "celia-cruz") scoop (v.fact "northmere-greenhouse-potting-tray-sorting-scoop") tray "potting-stones-tray" soil "potting-stones-soil" portion "potting-stones-loose-portion" scoop-view "potting-stones-scoop-view" first "potting-stones-first" second "potting-stones-second" leaf "potting-stones-leaf" stones "potting-stones-dish" leaves "potting-leaf-dish" card "potting-stones-card")
(assert (= "staff" (get house.fields "access"))) (assert (= "staff" (get place.fields "access"))) (assert (house.allowed? "manage" pavel.id)) (assert (in pavel.id (bea.targets "parent"))) (assert (= house.id (scoop.one "owner"))) (assert (= place.id (get (v.initial-placement scoop.id) 0))) (assert (scoop.allowed? "take" pavel.id))
(defn stones-answer [w] (cond (in "move-second" w.story) "Both stones are in the stone dish; Pavel returned the scoop to its shelf." (in "move-first" w.story) "The first stone is in the dish, the loose portion is back on the soil, and the second stone remains on the soil." (in "lift-mix" w.story) "The scoop holds the first stone and some loose soil; the second stone and leaf remain on the tray." (in "prepare" w.story) "Both stones and the leaf are visible on the practice soil; the scoop is at its shelf." True "The practice mix has not yet been set out."))
(defn scoop-answer [w] (cond (in "move-first" w.story) "The scoop is back at its shelf; the loose portion was returned to the tray and the first stone is in the dish." (in "lift-mix" w.story) "Pavel holds the scoop with the first stone and some loose soil in it." (in "prepare" w.story) "The scoop is at its shelf and has not yet lifted the mix." True "The scoop has not yet been used in this lesson."))
(defn leaf-answer [w] (cond (in "move-leaf" w.story) "The leaf is in its separate dish, not on the soil." (in "prepare" w.story) "The leaf remains on the practice soil." True "The practice mix has not yet been set out."))
(defn plan-answer [w] (cond (in "move-leaf" w.story) "The check card says TWO STONES OUT; LEAF OUT." (in "check-leave" w.story) "The check card says TWO STONES OUT; LEAF IN SOIL." (in "prepare" w.story) "The check card is blank." True "The check card has not yet been set out."))
(setv base (connected-story "What the Scoop Carries" road.id
 "Pavel, Bea and Celia compare a scoop pass with a careful hand lift at the staff Potting Tray. They then decide whether the actual leaf stays in the practice mix or moves to its own dish."
 "Check what the scoop carries, compare the hand lift, and record the agreed leaf choice."
 {"finish-leave" #("finish-leave" "Both stones are set aside and the leaf remains in the soil.") "finish-remove" #("finish-remove" "Both stones and the leaf are set aside in a stone dish and a leaf dish.")}
 #(
 (Beat "ask-pavel" "ask-pavel" pavel.id
  "Pavel manages the staff Northmere Greenhouse. He has a small dry practice mix at Potting Tray with two visible stones and a leaf on the surface. Bea wants to learn what the sorting scoop actually carries. Celia asks them to track the loose soil as well as the stones without calling the mix ready for every plant."
  "Pavel offers a supervised comparison using the actual mix." :pattern "ask ?thing about the potting tray")
 (Beat "ask-bea" "ask-bea" bea.id
  "Bea says she can see two stones and a leaf on top of the practice mix. She wonders whether the scoop will lift only a stone or bring some of the loose soil too. Pavel says they can observe a real pass and return any carried soil. Bea also wants to hear Celia's idea about the leaf."
  "Bea wonders what the scoop will carry with a stone." :pattern "ask ?thing about the practice mix" :after #("ask-pavel"))
 (Beat "ask-celia" "ask-celia" celia.id
  "Celia says she would like the leaf separate so they can look at it without searching the mix again. She is also willing to leave it where it is if Bea prefers. Both agree to have Pavel set aside any stones they actually find first. The leaf is a practice object, not a claim about soil or what a plant needs."
  "Celia says she would like the leaf separate so they can look at it without searching the mix again." :pattern "ask ?thing about the leaf" :after #("ask-bea"))
 (Beat "invite" "invite" pavel.id
  "Pavel invites the visitor, Bea and Celia into the staff greenhouse and Potting Tray for one supervised sorting lesson. Pavel will handle the greenhouse sorting scoop. Leaving ends the visitor's invitation. The small mix is for this practice; the group will not change a customer's plants or promise a potting result."
  "Pavel invites the visitor, Bea and Celia into the staff greenhouse and Potting Tray for one supervised sorting lesson." :pattern "ask ?thing for a potting tray visit" :after #("ask-celia") :reveal #(#(pavel.id place.id) #(bea.id place.id) #(celia.id place.id)))
 (Beat "prepare" "prepare" pavel.id
  "Pavel puts a separate shallow tray of dry practice soil at Potting Tray. Two stones and a leaf are visible on the surface. A small separate portion of the loose soil is also at the surface. A stone dish, leaf dish and blank check card wait beside it. The greenhouse scoop remains at its shelf until Pavel uses it."
  "Two stones, a leaf and loose soil are set out for the pass." :pattern "set out the practice mix with ?thing" :after #("invite") :reveal #(#(tray place.id) #(soil tray) #(portion soil) #(first soil) #(second soil) #(leaf soil) #(stones place.id) #(leaves place.id) #(card place.id) #(scoop-view place.id)))
 (Beat "look-surface" "look-surface" bea.id
  "Bea points to both actual stones and the actual leaf on the dry practice soil. She also points to loose soil around the first stone. She predicts the scoop might lift just the stone, but says they need to look at the contents of the actual scoop. Nothing has moved yet."
  "Both stones and the leaf are visible before the scoop pass." :pattern "check the mix surface with ?thing" :after #("prepare"))
 (Beat "lift-mix" "lift-mix" pavel.id
  "Pavel takes the greenhouse scoop and makes one pass under the first stone. He lifts the actual first stone and a separate portion of loose soil together in the scoop. He holds it still for Bea and Celia to look. The second stone and leaf remain on the tray; neither the lifted stone nor the soil has yet been returned or set aside."
  "The actual scoop holds the first stone and loose soil together." :pattern "lift the first stone with the scoop with ?thing" :after #("ask-scoop") :reveal #(#(scoop.id pavel.id) #(first scoop.id) #(portion scoop.id)))
 (Beat "compare" "compare" celia.id
  "Celia points to the first stone and loose soil together in Pavel's held scoop, then to the second stone and leaf still on the tray. Bea says her guess of stone alone was not what this pass produced. Pavel can return the loose portion to the tray and put the lifted stone in the dish; they can then try a careful hand lift for the second stone."
  "The pass carried both a stone and soil; another stone remains on the tray." :pattern "compare the scoop contents with ?thing" :after #("lift-mix"))
 (Beat "ask-scoop" "ask-scoop" pavel.id
  "Pavel says the sorting scoop belongs to the greenhouse. He may take, shift or lend it, but has not offered it to the visitor. He will make one pass and show its actual contents before moving anything to the dish. They can compare that result with a careful hand lift of the other stone."
  "Pavel will handle the greenhouse scoop for the pass." :pattern "ask ?thing about the sorting scoop" :after #("look-surface"))
 (Beat "move-first" "move-first" pavel.id
  "Pavel returns the actual loose portion from the scoop to the soil tray, then places the lifted first stone in the separate stone dish. He returns the now-empty greenhouse scoop to its usual shelf. The second stone and leaf remain on the soil. Bea checks that one stone has moved and the carried soil has come back."
  "The loose portion is back on the tray and the first stone is in the dish." :pattern "separate the first scoop contents with ?thing" :after #("compare") :reveal #(#(first stones) #(portion soil) #(scoop.id place.id)))
 (Beat "move-second" "move-second" pavel.id
  "Pavel carefully lifts the second actual stone by hand and puts it beside the first in the stone dish. The separate loose portion and the leaf remain on the soil tray; the scoop stays at its shelf. Bea compares this hand lift with the earlier scoop pass, which had carried soil as well as the first stone."
  "The second stone moved by hand while the loose portion stayed on the tray." :pattern "move the second stone by hand with ?thing" :after #("move-first") :reveal #(#(second stones)))
 (Beat "discuss" "discuss" bea.id
  "Bea asks to leave the leaf in the practice soil; Celia would like it in the separate leaf dish. Pavel says both are possible for this lesson. The two stones have already been set aside and the scoop is back at its shelf. The final card should say whether the actual leaf remains or moves, without calling the mix ready for a plant."
  "Bea asks to leave the leaf in the practice soil; Celia would like it in the separate leaf dish." :pattern "discuss the leaf after sorting with ?thing" :after #("move-second"))
 (Beat "hear-bea" "hear-bea" bea.id
  "Bea says she likes seeing the leaf in the soil and would leave it there for another look. She understands Celia can choose to examine it separately instead. Either way, the two actual stones stay in their dish. Pavel says a clear note should name the leaf's present place."
  "Bea says she likes seeing the leaf in the soil and would leave it there for another look." :pattern "ask ?thing about leaving the leaf" :after #("discuss"))
 (Beat "hear-celia" "hear-celia" celia.id
  "Celia says she can lift the leaf by hand into its own dish without moving either stone. She would then be able to examine that separate leaf. Bea agrees to either result if the card names what happened. Pavel will not use the greenhouse scoop to imply that the leaf is a stone."
  "Celia says she can lift the leaf by hand into its own dish without moving either stone." :pattern "ask ?thing about taking the leaf out" :after #("hear-bea"))
 (Beat "choose-leave" "choose-leave" pavel.id
  "Pavel chooses to leave the leaf in the practice soil, and Bea and Celia agree. The actual leaf stays on the soil and the two stones remain in their dish. The leaf dish is empty. Pavel will write the result after the group checks those places."
  "Pavel chooses to leave the leaf in the practice soil, and Bea and Celia agree." :pattern "choose to leave the leaf with ?thing" :after #("hear-celia") :group "choice")
 (Beat "check-leave" "check-leave" bea.id
  "Bea points to the actual leaf still on the soil and to both stones in their separate dish. Celia confirms the leaf dish is empty. Pavel writes TWO STONES OUT; LEAF IN SOIL on the check card. The scoop remains at its shelf. The note records the sorting, not planting advice."
  "Bea points to the actual leaf still on the soil and to both stones in their separate dish." :pattern "check the leaf in the soil with ?thing" :after #("choose-leave"))
 (Beat "finish-leave" "finish-leave" celia.id
  "Celia checks the two stones in their dish, the leaf still on the practice soil, and the matching check card. Bea can look at the leaf in place. The separate leaf dish remains empty and the greenhouse scoop is back at its shelf. Nothing has been planted or said to be suitable for a particular plant."
  "Celia checks the two stones in their dish, the leaf still on the practice soil, and the matching check card." :pattern "finish the leaf in soil with ?thing" :after #("check-leave") :group "ending")
 (Beat "choose-remove" "choose-remove" pavel.id
  "Pavel chooses to set the leaf aside, and Bea and Celia agree. The leaf is still on the soil until Celia actually moves it. Both stones remain in their dish, and the greenhouse scoop stays at its shelf. The check card is still blank."
  "Pavel chooses to set the leaf aside, and Bea and Celia agree." :pattern "choose to take the leaf out with ?thing" :after #("hear-celia") :group "choice")
 (Beat "move-leaf" "move-leaf" celia.id
  "Celia lifts the actual leaf by hand from the practice soil and places it in the separate leaf dish. The two stones remain in the stone dish. Pavel writes TWO STONES OUT; LEAF OUT on the check card. The greenhouse scoop stays at its shelf, and the note does not call the remaining soil ready to plant."
  "Celia lifts the actual leaf by hand from the practice soil and places it in the separate leaf dish." :pattern "move the leaf to its dish with ?thing" :after #("choose-remove") :reveal #(#(leaf leaves)))
 (Beat "check-remove" "check-remove" bea.id
  "Bea points to the actual leaf in its own dish and both actual stones in their separate dish. The leaf is no longer on the soil. Celia can examine the leaf without searching the mix again. The check card names both moves; no seed or customer plant has been added."
  "Bea points to the actual leaf in its own dish and both actual stones in their separate dish." :pattern "check the separate leaf with ?thing" :after #("move-leaf"))
 (Beat "finish-remove" "finish-remove" celia.id
  "Celia checks the leaf in its own dish, the two stones in theirs and the matching check card. The leaf is no longer in the practice soil. The greenhouse scoop is back at its shelf. Nothing has been planted or said to be suitable for a particular plant."
  "Celia checks the leaf in its own dish, the two stones in theirs and the matching check card." :pattern "finish the separate leaf with ?thing" :after #("check-remove") :group "ending")
 (Beat "ask-pass" "ask-pass" bea.id
  "Bea says Pavel's scoop pass lifted the first stone together with some loose soil. The second stone is still on the tray, so they have not yet compared the hand lift. Pavel holds the scoop still. The loose portion has not yet been returned to the tray."
  "The scoop now holds a stone and loose soil together." :pattern "ask ?thing about the scoop pass" :after #("lift-mix"))
 (Beat "ask-leaf" "ask-leaf" celia.id
  "Celia says the leaf is on the practice soil after the two stones were set aside. The leaf dish is empty and the scoop is back at its shelf. The group can agree to leave the leaf or move it by hand; no final leaf choice has been made."
  "Celia says the leaf is on the practice soil after the two stones were set aside." :pattern "ask ?thing where the leaf is" :after #("move-second"))
 ) :rooms [road.id house.id place.id] :cast {pavel.id road.id bea.id road.id celia.id road.id} :props {scoop.id place.id tray None soil None portion None scoop-view None first None second None leaf None stones None leaves None card None}
 :local {tray (Entity "feature" "the practice mix tray" #("mix tray" "tray") "A separate shallow tray for the practice mix.") soil (Entity "feature" "the loose practice soil" #("practice soil" "soil") "A small amount of loose dry practice soil.") portion (Entity "feature" "the loose soil portion" #("soil portion") "A separate portion of the loose practice soil.") scoop-view (Entity "feature" "the held scoop view" #("scoop view") "A view of the actual scoop and its contents, not a separate scoop.") first (Entity "feature" "the first practice stone" #("first stone") "The stone visible at the first look.") second (Entity "feature" "the second practice stone" #("second stone") "The second stone, visible from the start.") leaf (Entity "feature" "the practice leaf" #("practice leaf" "leaf") "A separate leaf from the practice mix.") stones (Entity "feature" "the stone dish" #("stone dish") "A separate dish for the two stones.") leaves (Entity "feature" "the leaf dish" #("leaf dish") "A separate dish available for the leaf.") card (Entity "feature" "the sorting check card" #("check card") "A card for the actual sorting result.")}
 :fixtures [scoop.id tray soil portion scoop-view first second leaf stones leaves card] :open-holders {tray "on" soil "on" scoop.id "in" stones "in" leaves "in"} :aliases {pavel.id #("pavel") bea.id #("bea") celia.id #("celia") scoop.id #("sorting scoop")} :answers {"where are the two stones" stones-answer "what did the scoop carry" scoop-answer "where is the practice leaf" leaf-answer "what does the sorting card say" plan-answer "where is the sorting scoop" (fn [w] (at-item w scoop.id))} :village v))
(defclass PottingStones [base]
 (defn before-travel [self room]
  (when (in room #(house.id place.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Pavel must invite you for the supervised sorting visit first.")))
   (when (and (= room house.id) (= self.location road.id) (in place.id self.visited)) (raise (RuleError "The supervised visit has ended; the staff greenhouse is closed.")))
   (when (and (= room place.id) (in place.id self.visited)) (raise (RuleError "The supervised visit has ended; Potting Tray is closed."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "move-first") (not (in "compare" self.story))) "Pavel must lift and compare the actual scoop contents first." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-pass") (in "move-first" self.story)) (.play-beat (super) (beat._replace :reply (+ "Bea saw the scoop carry a stone with loose soil. " (scoop-answer self))))
  (and (= beat.id "ask-leaf") (or (in "choose-leave" self.story) (in "choose-remove" self.story))) (.play-beat (super) (beat._replace :reply (+ (leaf-answer self) " " (plan-answer self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item scoop-view) (scoop-answer self) (= item card) (plan-answer self) (= item soil) (+ (stones-answer self) " " (leaf-answer self)) True (.description (super) item))))
(setv story-type PottingStones entry-room road.id anchor-facts #("northmere-greenhouse-potting-tray" "northmere-greenhouse-potting-tray-sorting-scoop" "northmere-greenhouse" "northmere-lane" "pavel-cruz" "bea-cruz" "celia-cruz")
 walkthroughs {"finish-leave" #("ask pavel about the potting tray" "ask bea about the practice mix" "ask celia about the leaf" "ask pavel for a potting tray visit" "go to northmere greenhouse" "go to potting tray" "set out the practice mix with pavel" "check the mix surface with bea" "ask pavel about the sorting scoop" "lift the first stone with the scoop with pavel" "compare the scoop contents with celia" "separate the first scoop contents with pavel" "move the second stone by hand with pavel" "discuss the leaf after sorting with bea" "ask bea about leaving the leaf" "ask celia about taking the leaf out" "choose to leave the leaf with pavel" "check the leaf in the soil with bea" "finish the leaf in soil with celia") "finish-remove" #("ask pavel about the potting tray" "ask bea about the practice mix" "ask celia about the leaf" "ask pavel for a potting tray visit" "go to northmere greenhouse" "go to potting tray" "set out the practice mix with pavel" "check the mix surface with bea" "ask pavel about the sorting scoop" "lift the first stone with the scoop with pavel" "compare the scoop contents with celia" "separate the first scoop contents with pavel" "move the second stone by hand with pavel" "discuss the leaf after sorting with bea" "ask bea about leaving the leaf" "ask celia about taking the leaf out" "choose to take the leaf out with pavel" "move the leaf to its dish with celia" "check the separate leaf with bea" "finish the separate leaf with celia")})
(setv optional-walkthroughs {"finish-leave" #("ask pavel about the potting tray" "ask bea about the practice mix" "ask celia about the leaf" "ask pavel for a potting tray visit" "go to northmere greenhouse" "go to potting tray" "set out the practice mix with pavel" "check the mix surface with bea" "ask pavel about the sorting scoop" "lift the first stone with the scoop with pavel" "ask bea about the scoop pass" "compare the scoop contents with celia" "separate the first scoop contents with pavel" "move the second stone by hand with pavel" "ask celia where the leaf is" "discuss the leaf after sorting with bea" "ask bea about leaving the leaf" "ask celia about taking the leaf out" "choose to leave the leaf with pavel" "check the leaf in the soil with bea" "finish the leaf in soil with celia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
