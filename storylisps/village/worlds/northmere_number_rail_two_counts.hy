"Two Counts at Number Rail"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rail (v.fact "basin-edge-locker-number-rail") locker (v.one rail.id "building") road (v.one locker.id "street") kim (v.one locker.id "stewards") aled (v.fact "aled-pond") luka (v.fact "luka-pond") clip (v.fact "basin-edge-locker-number-rail-spring-clip") first "number-count-first" second "number-count-second" third "number-count-third" blue "number-count-blue-card" tray "number-count-tray" tag "number-count-reservation" record "number-count-first-record" update "number-count-updated-record")
(assert (= "staff" (get rail.fields "access")))
(assert (= "staff" (get locker.fields "access")))
(assert (locker.allowed? "manage" kim.id))
(assert (clip.allowed? "shift" kim.id))
(assert (= rail.id (get (v.initial-placement clip.id) 0)))
(assert (in aled.id (kim.targets "neighbor")))
(assert (= aled.id (luka.one "parent")))
(defn count-answer [w] (cond (in "reserve" w.story) "This practice rail has three places: the first holds a blue card, the second is reserved for Luka, and the third is free." (in "prepare" w.story) "This practice rail has three places: the first holds a blue card and the second and third are free." True "The three practice places have not yet been set out."))
(defn record-answer [w] (cond (= (.get w.positions update) clip.id) "The clipped record says three places, one occupied, the second reserved for Luka, and one free." (= (.get w.positions record) clip.id) (if (in "reserve" w.story) "The clipped record still says two free, but the second place is now reserved; it needs replacing." "The clipped record says three places, one occupied and two free.") True "No checked count record is clipped yet."))
(defn scope-answer [w] "The counts concern these three practice places. A number here does not establish ownership of a parcel or a place in another line.")
(setv story-type (connected-story "Two Counts at Number Rail" road.id
 "Aled says two and Luka says three when asked about the same practice rail. At the staff Number Rail, Kim can help them count all positions and the free ones separately. The group records what they can actually establish, then either leaves both free places open or reserves one for Luka and changes the record."
 "Check the actual places, name what each number counts, and leave a correct record for the next learner."
 {"finish-open" #("finish-open" "The practice rail keeps two free places and the checked record.") "finish-reserve" #("finish-reserve" "One place is reserved for Luka and the record says one remains free.")}
 #(
 (Beat "ask-kim" "ask-kim" kim.id
  "Kim manages the staff Basin Edge Locker. Aled and Luka each gave a different number for the same small practice rail: Aled said two and Luka said three. Kim offers one supervised visit to check the actual places and what each person counted. The exercise does not decide who owns a parcel."
  "Kim manages the staff Basin Edge Locker." :pattern "ask ?thing about the number rail")
 (Beat "ask-aled" "ask-aled" aled.id
  "Aled says he counted the places that looked free for another practice card. He saw two of those places. He did not mean that the rail had only two positions in all, but he had not said that part aloud. Kim asks him to check the actual places with Luka."
  "Aled says he counted the places that looked free for another practice card." :pattern "ask ?thing about the two places" :after #("ask-kim"))
 (Beat "ask-luka" "ask-luka" luka.id
  "Luka says they counted every position on the same practice rail, including one with a card already in it. They saw three positions. They did not mean all three were free. Aled says the two answers may concern different things and wants to inspect the occupied place as well."
  "Luka says they counted every position on the same practice rail, including one with a card already in it." :pattern "ask ?thing about the three places" :after #("ask-aled"))
 (Beat "invite" "invite" kim.id
  "Kim invites the visitor, Aled and Luka into the staff locker and Number Rail for one supervised practice visit. Kim will handle the locker spring clip. The three small places and their cards are a separate exercise; leaving ends the staff invitation, and no parcel will be released on the strength of a number."
  "Kim invites the visitor, Aled and Luka into the staff locker and Number Rail for one supervised practice visit." :pattern "ask ?thing to invite us to the rail" :after #("ask-luka") :reveal #(#(kim.id rail.id) #(aled.id rail.id) #(luka.id rail.id)))
 (Beat "prepare" "prepare" kim.id
  "At Number Rail, Kim sets out three separate practice places on a rail. A blue practice card occupies the first; the second and third are empty. A blank check card, a separate reservation tag and a small waiting tray are nearby. Kim points to the locker spring clip at the rail; neither count has yet been checked together."
  "At Number Rail, Kim sets out three separate practice places on a rail." :pattern "prepare the practice rail with ?thing" :after #("invite") :reveal #(#(first rail.id) #(second rail.id) #(third rail.id) #(blue first) #(tray rail.id) #(tag tray) #(record tray) #(update tray) #(clip.id rail.id)))
 (Beat "count-total" "count-total" luka.id
  "Luka points to each actual practice place once: first, second and third. The first holds the blue practice card, but it still counts as a place. Kim confirms three total places. This check alone does not say how many are free."
  "Luka points to each actual practice place once: first, second and third." :pattern "count all the rail places with ?thing" :after #("prepare"))
 (Beat "count-free" "count-free" aled.id
  "Aled checks each actual place. The first holds the blue card; the second and third are empty. He counts two free places. Luka agrees the same rail can have three places in all and two free now. The checked count describes this practice setup, not other locker places."
  "Aled checks each actual place." :pattern "count the free rail places with ?thing" :after #("count-total"))
 (Beat "compare" "compare" kim.id
  "Kim repeats the two observations: three actual places in total, one holding the blue practice card, and two free now. Aled counted free places; Luka counted all places. Both accounts were useful once their units were named. Neither count gives a person ownership of a parcel or a place in another line."
  "Kim repeats the two observations: three actual places in total, one holding the blue practice card, and two free now." :pattern "compare the two rail counts with ?thing" :after #("count-free"))
 (Beat "make-record" "make-record" luka.id
  "Luka writes on the separate check card: ‘three places; one holds a card; two free.’ Kim checks the words against all three actual positions. The reservation tag remains in the tray, and the new record has not yet been clipped to the rail."
  "Luka writes on the separate check card: ‘three places; one holds a card; two free." :pattern "write the checked rail record with ?thing" :after #("compare"))
 (Beat "clip-record" "clip-record" kim.id
  "Kim uses the locker spring clip to hold the actual checked record at Number Rail. It says three total, one occupied by the practice card and two free. The blue card remains at the first place, and the second and third remain free. The record describes this setup at this moment."
  "Kim uses the locker spring clip to hold the actual checked record at Number Rail." :pattern "clip the checked record with ?thing" :after #("make-record") :reveal #(#(record clip.id)))
 (Beat "discuss" "discuss" aled.id
  "Luka would like to reserve the second place for a later practice turn. Aled is also willing to leave both places free. Kim can keep the checked arrangement and record as they are, or, with both people's agreement, put the separate reservation tag at the second place and replace the record with the new actual count. Neither plan releases a parcel."
  "Luka would like to reserve the second place for a later practice turn." :pattern "discuss the next practice turn with ?thing" :after #("clip-record"))
 (Beat "hear-luka" "hear-luka" luka.id
  "Luka says they would welcome the second practice place reserved for their later turn, but are willing to leave it open. They understand that a reservation would reduce the free now count from two to one. Kim will move a real tag and change the record only if that plan is chosen."
  "Luka says they would welcome the second practice place reserved for their later turn, but are willing to leave it open." :pattern "ask ?thing about the reservation" :after #("discuss"))
 (Beat "hear-aled" "hear-aled" aled.id
  "Aled agrees to either leaving two free places or holding the second for Luka's later practice. He asks the record to describe what is actually left, so the next learner does not read the earlier two-free count after a place is reserved."
  "Aled agrees to either leaving two free places or holding the second for Luka's later practice." :pattern "ask ?thing about the open places" :after #("hear-luka"))
 (Beat "choose-open" "choose-open" kim.id
  "Kim chooses to leave both free practice places open. Aled and Luka agree. The blue card stays at the first place, the reservation tag stays in its tray, and the checked record remains in the spring clip. No reservation is made by this choice."
  "Kim chooses to leave both free practice places open." :pattern "choose to leave both places open with ?thing" :after #("hear-aled") :group "choice")
 (Beat "check-open" "check-open" luka.id
  "Luka checks that the second and third places are still empty. The first still holds the blue practice card. Kim reads the clipped record again: three total, one occupied, two free. The record and actual places agree."
  "Luka checks that the second and third places are still empty." :pattern "check the two open places with ?thing" :after #("choose-open"))
 (Beat "finish-open" "finish-open" aled.id
  "Aled checks the two free practice places and the record in the locker clip. Luka can see the same three total positions and the occupied blue card. The separate reservation tag remains in its tray, and no parcel has been claimed or released."
  "Aled checks the two free practice places and the record in the locker clip." :pattern "finish the two open places with ?thing" :after #("check-open") :group "ending")
 (Beat "choose-reserve" "choose-reserve" kim.id
  "Kim chooses to reserve the second practice place for Luka's later turn; Luka and Aled agree. Kim will place the actual reservation tag there and change the clipped record. The second place is still empty and the earlier record still says two free until those changes happen."
  "Kim chooses to reserve the second practice place for Luka's later turn; Luka and Aled agree." :pattern "choose to reserve the second place with ?thing" :after #("hear-aled") :group "choice")
 (Beat "reserve" "reserve" kim.id
  "Kim moves the actual reservation tag from the tray to the second practice place. The first still holds the blue card and the third remains free. There are now one occupied place, one reserved place and one free place. The clipped record still says two free and needs to be replaced."
  "Kim moves the actual reservation tag from the tray to the second practice place." :pattern "place lukas reservation tag with ?thing" :after #("choose-reserve") :reveal #(#(tag second)))
 (Beat "update-record" "update-record" luka.id
  "Luka writes a new separate record: ‘three places; one occupied; second reserved for Luka; one free.’ Kim moves the earlier two-free record into the tray and clips the new record at the rail. The actual reservation tag remains at the second place; the original blue card remains at the first."
  "Luka wrote and clipped the new record." :pattern "replace the rail record with ?thing" :after #("reserve") :reveal #(#(record tray) #(update clip.id)))
 (Beat "finish-reserve" "finish-reserve" aled.id
  "Aled checks the blue card at the first place, Luka's reservation at the second, the empty third place, and the updated record in the locker clip. The earlier two-free record is in the tray, no longer displayed as current. The reservation is for this practice turn, not a parcel claim."
  "Aled checks the blue card at the first place, Luka's reservation at the second, the empty third place, and the updated record in the locker clip." :pattern "finish the reserved rail place with ?thing" :after #("update-record") :group "ending")
 (Beat "ask-clip" "ask-clip" kim.id
  "Kim says the spring clip belongs to the locker and is kept at Number Rail. Kim may shift it but has not offered it to the visitor. The clip can hold the checked practice record; it does not decide who owns a parcel or make a free place."
  "Kim says the spring clip belongs to the locker and is kept at Number Rail." :pattern "ask ?thing about the rail clip" :after #("prepare"))
 (Beat "ask-two" "ask-two" aled.id
  "Aled says two was his count of free positions after checking the blue card at the first. Three was Luka's count of all positions. If the group later reserves a free place, the current free count must be checked again."
  "Aled says two was his count of free positions after checking the blue card at the first." :pattern "ask ?thing about the number two" :after #("count-free"))
 (Beat "ask-record" "ask-record" luka.id
  "Luka says the clipped record describes three total, one occupied by the blue card and two free. If Kim reserves the second place, the old record must be replaced after the tag is actually moved."
  "Luka says the clipped record describes three total, one occupied by the blue card and two free." :pattern "ask ?thing about the record" :after #("clip-record"))
 ) :rooms [road.id locker.id rail.id] :cast {kim.id road.id aled.id road.id luka.id road.id}
 :props {clip.id rail.id first None second None third None blue None tray None tag None record None update None}
 :local {first (Entity "feature" "the first practice place" #("first place") "The first of three practice positions.") second (Entity "feature" "the second practice place" #("second place") "The second of three practice positions.") third (Entity "feature" "the third practice place" #("third place") "The third of three practice positions.") blue (Entity "feature" "the blue practice card" #("blue card") "A separate card at the first place.") tray (Entity "feature" "the rail waiting tray" #("waiting tray" "tray") "The place for unused practice cards and tag.") tag (Entity "feature" "Luka's reservation tag" #("reservation tag" "tag") "The separate tag Kim may place for Luka's later practice turn.") record (Entity "feature" "the checked two-free record" #("checked record" "first record") "The record of three total, one occupied and two free.") update (Entity "feature" "the updated rail record" #("updated record") "The record used after the second place is reserved.")}
 :fixtures [clip.id first second third blue tray tag record update] :open-holders {first "on" second "on" third "on" tray "on" clip.id "in"} :aliases {kim.id #("kim") aled.id #("aled") luka.id #("luka") clip.id #("rail clip" "spring clip")}
 :answers {"how many practice places are free" count-answer "what does the clipped record say" record-answer "what does this count establish" scope-answer} :village v))
(defclass RailCounts [story-type]
 (defn before-travel [self room]
  (when (in room #(locker.id rail.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Kim must invite you for the supervised rail visit first.")))
   (when (and (= room locker.id) (= self.location road.id) (in rail.id self.visited)) (raise (RuleError "That supervised locker visit has ended; the staff locker is closed to this visitor.")))
   (when (and (= room rail.id) (in rail.id self.visited)) (raise (RuleError "That supervised rail visit has ended; the staff rail is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "update-record") (not (in "reserve" self.story))) "First place the agreed reservation tag at the second place.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-two") (in "reserve" self.story)) (.play-beat (super) (beat._replace :reply "Aled says two places were free at the first check; after Kim reserved the second for Luka, only the third remains free."))
        (and (= beat.id "ask-record") (in "update-record" self.story)) (.play-beat (super) (beat._replace :reply (record-answer self)))
        (and (= beat.id "ask-record") (in "reserve" self.story)) (.play-beat (super) (beat._replace :reply "Luka says the earlier record still shows two free, but the second place now has a reservation. The record needs replacing."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item first) "The first practice place holds the blue practice card."
        (= item second) (if (= (.get self.positions tag) second) "The second practice place holds Luka's reservation tag." "The second practice place is free.")
        (= item third) "The third practice place is free."
        (= item tag) (if (= (.get self.positions tag) second) "Luka's reservation tag is on the second practice place." "The reservation tag is in the waiting tray.")
        (= item record) (cond (= (.get self.positions record) clip.id) "The checked record in the clip says three places, one occupied and two free." (in "update-record" self.story) "The earlier two-free record is in the waiting tray." (in "make-record" self.story) "The written two-free record waits in the tray to be clipped." True "The separate check card is still blank.")
        (= item update) (if (= (.get self.positions update) clip.id) "The updated clipped record says three places, one occupied, one reserved for Luka, and one free." "The separate sheet for a later record is blank.")
        (= item clip.id) (record-answer self)
        True (.description (super) item))))
(setv story-type RailCounts entry-room road.id anchor-facts #("basin-edge-locker-number-rail" "basin-edge-locker-number-rail-spring-clip" "basin-edge-locker" "mirror-turn" "kim-ross" "aled-pond" "luka-pond")
 walkthroughs {"finish-open" #("ask kim about the number rail" "ask aled about the two places" "ask luka about the three places" "ask kim to invite us to the rail" "go to basin edge locker" "go to number rail" "prepare the practice rail with kim" "count all the rail places with luka" "count the free rail places with aled" "compare the two rail counts with kim" "write the checked rail record with luka" "clip the checked record with kim" "discuss the next practice turn with aled" "ask luka about the reservation" "ask aled about the open places" "choose to leave both places open with kim" "check the two open places with luka" "finish the two open places with aled")
 "finish-reserve" #("ask kim about the number rail" "ask aled about the two places" "ask luka about the three places" "ask kim to invite us to the rail" "go to basin edge locker" "go to number rail" "prepare the practice rail with kim" "count all the rail places with luka" "count the free rail places with aled" "compare the two rail counts with kim" "write the checked rail record with luka" "clip the checked record with kim" "discuss the next practice turn with aled" "ask luka about the reservation" "ask aled about the open places" "choose to reserve the second place with kim" "place lukas reservation tag with kim" "replace the rail record with luka" "finish the reserved rail place with aled")})
(setv optional-walkthroughs {"finish-open" #("ask kim about the number rail" "ask aled about the two places" "ask luka about the three places" "ask kim to invite us to the rail" "go to basin edge locker" "go to number rail" "prepare the practice rail with kim" "ask kim about the rail clip" "count all the rail places with luka" "count the free rail places with aled" "ask aled about the number two" "compare the two rail counts with kim" "write the checked rail record with luka" "clip the checked record with kim" "ask luka about the record" "discuss the next practice turn with aled" "ask luka about the reservation" "ask aled about the open places" "choose to leave both places open with kim" "check the two open places with luka" "finish the two open places with aled")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
