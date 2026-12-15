"Two Cards at the Rail"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rail (v.fact "alder-boat-store-ticket-rail") store (v.one rail.id "building") road (v.one store.id "street") jules (v.one store.id "stewards") rafi (v.fact "rafi-penn") kit (v.fact "kit-vale") nora (v.fact "nora-vale") clip (v.fact "alder-boat-store-ticket-rail-spring-clip") table "rail-turn-table" mark "rail-turn-basin-mark" kit-card "rail-turn-kit-card" rafi-card "rail-turn-rafi-card" kit-start "rail-turn-kit-start" rafi-start "rail-turn-rafi-start" kit-stand "rail-turn-kit-stand" shared "rail-turn-shared-basin" second "rail-turn-second-basin" kit-boat "rail-turn-kit-boat" rafi-boat "rail-turn-rafi-boat")
(assert (= "staff" (get rail.fields "access")))
(assert (= "staff" (get store.fields "access")))
(assert (store.allowed? "manage" jules.id))
(assert (clip.allowed? "shift" jules.id))
(assert (= rail.id (get (v.initial-placement clip.id) 0)))
(assert (= jules.id (rafi.one "parent")))
(assert (in nora.id (kit.targets "parent")))
(defn cards-answer [w] (if (in "check-cards" w.story) "Kit and Rafi each have a agreed practice card marked three. Neither card alone gives first place." "The two turn cards have not yet been checked together."))
(defn rule-answer [w] (cond (in "check-mark" w.story) "The rail mark says one boat at a time in the shared practice basin; the first must be lifted out before the next turn." (in "prepare" w.story) "The visible mark says one boat at a time in the shared practice basin; Jules has not yet read it with the group." True "The shared-basin mark has not yet been set out."))
(defn turns-answer [w] (cond (in "rafi-launch" w.story) "Kit launched first and lifted his boat to his stand; Rafi then launched in the shared basin." (in "launch-separate" w.story) "Kit launched in the shared basin and Rafi in the separate second basin." (in "kit-lift" w.story) "Kit launched and lifted his boat to his stand; Rafi has not yet launched." (in "kit-launch" w.story) "Kit's boat is in the shared basin; Rafi has not yet launched." True "Neither practice boat has launched."))
(setv story-type (connected-story "Two Cards at the Rail" road.id
 "Kit and Rafi each have a agreed practice launch card marked three, but both expected the same small shared basin. The Ticket Rail mark allows only one boat in that basin at a time. After checking the actual cards and both basin places, the children can agree to ordered turns at the shared basin or launch in separate basin places."
 "Read the actual rail mark, hear both owners agree, and carry out the chosen turns."
 {"finish-sequence" #("finish-sequence" "Kit turns and lifts his boat before Rafi uses the shared basin.") "finish-separate" #("finish-separate" "Kit and Rafi launch their boats in separate basin places.")}
 #(
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules manages the staff Alder Boat Store. At the Ticket Rail, Kit and Rafi each have a agreed practice launch turn marked three. Both were expecting the same small shared basin. Jules says the rail has a mark about that basin, and offers one supervised visit so the group can read it and make a plan together."
  "Jules manages the staff Alder Boat Store." :pattern "ask ?thing about the rail")
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit has his own small practice boat and a separate turn card marked three. He wants to launch it, and does not want Rafi's equally marked turn called wrong. He is willing to take a turn before Rafi or use a separate basin if they can check the places first."
  "Kit has his own small practice boat and a separate turn card marked three." :pattern "ask ?thing about kits turn" :after #("ask-jules"))
 (Beat "ask-rafi" "ask-rafi" rafi.id
  "Rafi has his own separate practice boat and a turn card also marked three. He thought having three meant he could use the shared basin at the same moment as Kit. He would accept waiting for Kit's boat to be lifted out, or using a separate basin, if Kit also agrees."
  "Rafi has his own separate practice boat and a turn card also marked three." :pattern "ask ?thing about rafis turn" :after #("ask-kit"))
 (Beat "ask-nora" "ask-nora" nora.id
  "Nora says both children have actual cards marked for the same practice time. Neither card by itself says that its holder goes first. She will stay with Kit; Jules will manage the store and the basin places. They should read the shared-basin mark before promising a simultaneous launch there."
  "Nora says both children have actual cards marked for the same practice time." :pattern "ask ?thing about the two turns" :after #("ask-rafi"))
 (Beat "invite" "invite" jules.id
  "Jules invites the group into the staff boat store and its Ticket Rail for one supervised practice visit. He will handle the store's spring clip and set out the separate small basin places. Leaving the rail ends this staff invitation. The exercise concerns these small practice boats, not a full-size launch or a promise about the water outside."
  "Jules invites the group into the staff boat store and its Ticket Rail for one supervised practice visit." :pattern "ask ?thing to invite us to the rail" :after #("ask-nora") :reveal #(#(jules.id rail.id) #(rafi.id rail.id) #(kit.id rail.id) #(nora.id rail.id)))
 (Beat "prepare" "prepare" jules.id
  "At the rail, Kit and Rafi put their two separate turn cards on a table, both showing three. Their two small practice boats wait at separate starting places. Jules sets out the shared basin and an empty second basin. He clips a separate basin mark to the rail using the store's spring clip; neither boat has been launched."
  "At the rail, Kit and Rafi put their two separate turn cards on a table, both showing three." :pattern "prepare the two practice turns with ?thing" :after #("invite") :reveal #(#(table rail.id) #(mark clip.id) #(clip.id rail.id) #(kit-card table) #(rafi-card table) #(kit-start rail.id) #(rafi-start rail.id) #(kit-stand rail.id) #(shared rail.id) #(second rail.id) #(kit-boat kit-start) #(rafi-boat rafi-start)))
 (Beat "check-cards" "check-cards" nora.id
  "Nora reads Kit's card and Rafi's card. Each actually says three, and neither has a first-place mark. She tells the children that both turns are agreed for this practice time. The cards alone do not say whether two boats can enter the shared basin at once or which child must go first."
  "Nora reads Kit's card and Rafi's card." :pattern "check the two turn cards with ?thing" :after #("prepare"))
 (Beat "check-mark" "check-mark" jules.id
  "Jules reads the mark held by the actual rail clip: ‘One boat at a time in the shared basin. Lift it out before the next turn.’ The mark applies to the shared practice basin, not the second basin or a real boat launch. Both turn cards remain agreed, but the two boats cannot be put in that shared basin together under this rule."
  "Jules reads the mark held by the actual rail clip: ‘One boat at a time in the shared basin." :pattern "read the shared basin mark with ?thing" :after #("check-cards"))
 (Beat "check-basins" "check-basins" rafi.id
  "Rafi checks the empty shared basin and the separate second basin. Each is a distinct small practice place with room for one of the boats. Jules says the rail mark covers the shared basin only. If both owners agree, one can use each basin; otherwise they can take ordered turns at the shared one."
  "Rafi checks the empty shared basin and the separate second basin." :pattern "check both practice basin places with ?thing" :after #("check-mark"))
 (Beat "check-boats" "check-boats" kit.id
  "Kit points to his own boat at its starting place and Rafi's boat at the other. Both are still dry and neither child has given a boat away. Kit can place and lift his own boat; Rafi can place his. Nora says the group should agree on the order or the two places before either launch."
  "Kit points to his own boat at its starting place and Rafi's boat at the other." :pattern "check the two boats with ?thing" :after #("check-basins"))
 (Beat "ask-kit-plans" "ask-kit-plans" kit.id
  "Kit agrees either to launch first at the shared basin and lift his boat before Rafi's turn, or to use the shared basin while Rafi uses the second basin. He asks that his own boat stay his and that Rafi's turn not be treated as less agreed. Both boats remain at their starting places."
  "Kit agrees either to launch first at the shared basin and lift his boat before Rafi's turn, or to use the shared basin while Rafi uses the second basin." :pattern "ask ?thing about kits launch plan" :after #("check-boats"))
 (Beat "ask-rafi-plans" "ask-rafi-plans" rafi.id
  "Rafi agrees to wait for Kit's boat to be lifted out if they use the shared basin, or to launch in the separate second basin while Kit uses the first. He keeps ownership of his boat. Jules confirms that each plan follows the shared-basin mark and both three cards."
  "Rafi agrees to wait for Kit's boat to be lifted out if they use the shared basin, or to launch in the separate second basin while Kit uses the first." :pattern "ask ?thing about rafis launch plan" :after #("ask-kit-plans"))
 (Beat "discuss" "discuss" jules.id
  "Jules compares the actual choices. In the ordered plan, Kit turns and removes his boat before Rafi turns into the same basin. In the separate-place plan, Kit uses the shared basin and Rafi uses the second basin. Both have agreed to either plan. The cards do not decide between them, and neither boat has yet moved."
  "Jules compares the actual choices." :pattern "discuss the rail plans with ?thing" :after #("ask-rafi-plans"))
 (Beat "choose-sequence" "choose-sequence" kit.id
  "Kit chooses ordered turns at the shared basin. Rafi agrees to Kit's first turn and will wait until Kit lifts his boat out. Nora confirms that the choice does not end Rafi's agreed card. Both boats remain at their starting places until the actual turns."
  "Kit chooses ordered turns at the shared basin." :pattern "choose the ordered turns with ?thing" :after #("discuss") :group "choice")
 (Beat "kit-launch" "kit-launch" kit.id
  "Kit places his own boat in the shared practice basin. Rafi keeps his own boat at its starting place. The shared-basin mark allows this one boat; the second launch has not happened. Nora watches while Kit prepares to lift his boat clear for Rafi."
  "Kit places his own boat in the shared practice basin." :pattern "launch kits boat first with ?thing" :after #("choose-sequence") :reveal #(#(kit-boat shared)))
 (Beat "kit-lift" "kit-lift" kit.id
  "Kit lifts his actual boat from the shared basin onto his separate resting stand. The shared basin is empty again. Rafi still has his boat at its starting place and may now take the second agreed turn. Kit has not given his boat to anyone."
  "Kit lifts his actual boat from the shared basin onto his separate resting stand." :pattern "lift kits boat clear with ?thing" :after #("kit-launch") :reveal #(#(kit-boat kit-stand)))
 (Beat "rafi-launch" "rafi-launch" rafi.id
  "Rafi places his own boat in the now-empty shared basin. Kit's boat remains on his resting stand. The two agreed turns happened in the agreed order, with the first boat actually lifted out before the second entered. Both turn cards remain at the rail."
  "Rafi places his own boat in the now-empty shared basin." :pattern "launch rafis boat second with ?thing" :after #("kit-lift") :reveal #(#(rafi-boat shared)))
 (Beat "finish-sequence" "finish-sequence" jules.id
  "Jules checks Rafi's boat in the shared basin, Kit's boat on its stand, and both three cards at the rail. The clipped mark still describes one boat at a time in the shared basin. Kit launched and lifted his boat before Rafi launched; the second basin remains empty."
  "Jules checks Rafi's boat in the shared basin, Kit's boat on its stand, and both three cards at the rail." :pattern "finish the ordered basin turns with ?thing" :after #("rafi-launch") :group "ending")
 (Beat "choose-separate" "choose-separate" rafi.id
  "Rafi chooses the two separate basin places. Kit agrees to use the shared one while Rafi uses the second. Each child will move his own boat. The boats are still at their starting places; choosing separate places has not yet launched either one."
  "Rafi chooses the two separate basin places." :pattern "choose the separate basin places with ?thing" :after #("discuss") :group "choice")
 (Beat "launch-separate" "launch-separate" kit.id
  "Kit puts his actual boat into the shared basin while Rafi puts his actual boat into the second basin. Each basin contains one boat. The clipped mark on the shared basin is respected and both agreed cards have been used for their agreed practice turns. Neither boat was handed to the other child."
  "Kit puts his actual boat into the shared basin while Rafi puts his actual boat into the second basin." :pattern "launch in the separate basin places with ?thing" :after #("choose-separate") :reveal #(#(kit-boat shared) #(rafi-boat second)))
 (Beat "finish-separate" "finish-separate" jules.id
  "Jules checks Kit's boat in the shared basin and Rafi's in the second basin. The two three cards remain at the rail, and the shared-basin mark remains in the store clip. Both owners chose the separate-place plan; the boats have actually moved into distinct basin places."
  "Jules checks Kit's boat in the shared basin and Rafi's in the second basin." :pattern "finish the separate basin turns with ?thing" :after #("launch-separate") :group "ending")
 (Beat "ask-clip" "ask-clip" jules.id
  "Jules says the spring clip belongs to the boat store and is kept at the Ticket Rail. He may shift it but has not offered it to the visitor. It holds the shared-basin mark; the children's own turn cards and boats are separate things."
  "Jules says the spring clip belongs to the boat store and is kept at the Ticket Rail." :pattern "ask ?thing about the rail clip" :after #("prepare"))
 (Beat "ask-three" "ask-three" nora.id
  "Nora says each turn card says three. The matching number makes both claims agreed for this exercise; it does not say that either boy has already launched or automatically goes first. The shared-basin mark still needs to be read."
  "Nora says each turn card says three." :pattern "ask ?thing about the two cards" :after #("check-cards"))
 (Beat "ask-plan" "ask-plan" rafi.id
  "Rafi says ordered turns need Kit to lift his boat before Rafi uses the shared basin. Separate places allow one boat in each basin. Both children agreed to either complete plan, but have not yet chosen or launched."
  "Rafi says ordered turns need Kit to lift his boat before Rafi uses the shared basin." :pattern "ask ?thing about the two plans" :after #("discuss"))
 ) :rooms [road.id store.id rail.id] :cast {jules.id road.id rafi.id road.id kit.id road.id nora.id road.id}
 :props {clip.id rail.id table None mark None kit-card None rafi-card None kit-start None rafi-start None kit-stand None shared None second None kit-boat None rafi-boat None}
 :local {table (Entity "feature" "the turn card table" #("turn table" "table") "The table for the separate turn cards.") mark (Entity "feature" "the shared basin mark" #("basin mark" "rail mark") "The clipped rule for the shared practice basin.") kit-card (Entity "feature" "Kit's turn card" #("kits card" "kit card") "Kit's separate card for the practice time.") rafi-card (Entity "feature" "Rafi's turn card" #("rafis card" "rafi card") "Rafi's separate card for the practice time.") kit-start (Entity "feature" "Kit's starting place" #("kits start") "The starting place for Kit's boat.") rafi-start (Entity "feature" "Rafi's starting place" #("rafis start") "The starting place for Rafi's boat.") kit-stand (Entity "feature" "Kit's resting stand" #("kits stand" "resting stand") "The stand where Kit can put his lifted boat.") shared (Entity "feature" "the shared practice basin" #("shared basin") "The basin covered by the clipped mark.") second (Entity "feature" "the second practice basin" #("second basin") "A separate basin for Rafi's other option.") kit-boat (Entity "feature" "Kit's practice boat" #("kits boat" "kit boat") "Kit's separate small practice boat.") rafi-boat (Entity "feature" "Rafi's practice boat" #("rafis boat" "rafi boat") "Rafi's separate small practice boat.")}
 :fixtures [clip.id table mark kit-card rafi-card kit-start rafi-start kit-stand shared second kit-boat rafi-boat] :open-holders {clip.id "in" table "on" kit-start "on" rafi-start "on" kit-stand "on" shared "in" second "in"} :aliases {jules.id #("jules") rafi.id #("rafi") kit.id #("kit") nora.id #("nora") clip.id #("rail clip" "spring clip")}
 :answers {"what do the two turn cards say" cards-answer "what does the shared basin mark say" rule-answer "what happened to the practice boats" turns-answer} :village v))
(defclass RailTurns [story-type]
 (defn before-travel [self room]
  (when (in room #(store.id rail.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Jules must invite you for the supervised rail visit first.")))
   (when (and (= room store.id) (= self.location road.id) (in rail.id self.visited)) (raise (RuleError "That supervised store visit has ended; the staff store is closed to this visitor.")))
   (when (and (= room rail.id) (in rail.id self.visited)) (raise (RuleError "That supervised rail visit has ended; the staff rail is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "rafi-launch") (not (in "kit-lift" self.story))) "First have Kit lift his boat out of the shared basin.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-three") (in "check-mark" self.story)) (.play-beat (super) (beat._replace :reply "Nora says both cards say three; the rail mark requires one boat at a time in the shared basin."))
        (and (= beat.id "ask-plan") (or (in "rafi-launch" self.story) (in "launch-separate" self.story))) (.play-beat (super) (beat._replace :reply (turns-answer self)))
        (and (= beat.id "ask-plan") (in "kit-lift" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says Kit has lifted his boat clear, and Rafi can now take the agreed shared-basin turn."))
        (and (= beat.id "ask-plan") (in "kit-launch" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says Kit's boat is in the shared basin and must be lifted out before his turn."))
        (and (= beat.id "ask-plan") (in "choose-sequence" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says they chose Kit first at the shared basin, then Rafi after Kit lifts his boat."))
        (and (= beat.id "ask-plan") (in "choose-separate" self.story)) (.play-beat (super) (beat._replace :reply "Rafi says they chose one basin each; neither boat has launched yet."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item mark) "The clipped mark says one boat at a time in the shared practice basin, lifted out before the next turn."
        (= item kit-card) "Kit's turn card says three."
        (= item rafi-card) "Rafi's separate turn card also says three."
        (= item kit-boat) (cond (= (.get self.positions kit-boat) shared) "Kit's boat is in the shared practice basin." (= (.get self.positions kit-boat) kit-stand) "Kit's boat is on his resting stand after his turn." True "Kit's boat is at his starting place.")
        (= item rafi-boat) (cond (= (.get self.positions rafi-boat) shared) "Rafi's boat is in the shared practice basin." (= (.get self.positions rafi-boat) second) "Rafi's boat is in the second practice basin." True "Rafi's boat is at his starting place.")
        (= item shared) (cond (= (.get self.positions kit-boat) shared) "The shared basin holds Kit's boat." (= (.get self.positions rafi-boat) shared) "The shared basin holds Rafi's boat." True "The shared practice basin is empty.")
        (= item second) (if (= (.get self.positions rafi-boat) second) "The second basin holds Rafi's boat." "The second practice basin is empty.")
        (= item kit-stand) (if (= (.get self.positions kit-boat) kit-stand) "Kit's resting stand holds his lifted boat." "Kit's resting stand is empty.")
        True (.description (super) item))))
(setv story-type RailTurns entry-room road.id anchor-facts #("alder-boat-store-ticket-rail" "alder-boat-store-ticket-rail-spring-clip" "alder-boat-store" "wren-lane" "jules-penn" "rafi-penn" "kit-vale" "nora-vale")
 walkthroughs {"finish-sequence" #("ask jules about the rail" "ask kit about kits turn" "ask rafi about rafis turn" "ask nora about the two turns" "ask jules to invite us to the rail" "go to alder boat store" "go to ticket rail" "prepare the two practice turns with jules" "check the two turn cards with nora" "read the shared basin mark with jules" "check both practice basin places with rafi" "check the two boats with kit" "ask kit about kits launch plan" "ask rafi about rafis launch plan" "discuss the rail plans with jules" "choose the ordered turns with kit" "launch kits boat first with kit" "lift kits boat clear with kit" "launch rafis boat second with rafi" "finish the ordered basin turns with jules")
 "finish-separate" #("ask jules about the rail" "ask kit about kits turn" "ask rafi about rafis turn" "ask nora about the two turns" "ask jules to invite us to the rail" "go to alder boat store" "go to ticket rail" "prepare the two practice turns with jules" "check the two turn cards with nora" "read the shared basin mark with jules" "check both practice basin places with rafi" "check the two boats with kit" "ask kit about kits launch plan" "ask rafi about rafis launch plan" "discuss the rail plans with jules" "choose the separate basin places with rafi" "launch in the separate basin places with kit" "finish the separate basin turns with jules")})
(setv optional-walkthroughs {"finish-sequence" #("ask jules about the rail" "ask kit about kits turn" "ask rafi about rafis turn" "ask nora about the two turns" "ask jules to invite us to the rail" "go to alder boat store" "go to ticket rail" "prepare the two practice turns with jules" "ask jules about the rail clip" "check the two turn cards with nora" "ask nora about the two cards" "read the shared basin mark with jules" "check both practice basin places with rafi" "check the two boats with kit" "ask kit about kits launch plan" "ask rafi about rafis launch plan" "discuss the rail plans with jules" "ask rafi about the two plans" "choose the ordered turns with kit" "launch kits boat first with kit" "lift kits boat clear with kit" "launch rafis boat second with rafi" "finish the ordered basin turns with jules")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
