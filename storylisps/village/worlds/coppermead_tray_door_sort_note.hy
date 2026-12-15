"A Note at the Tray Door"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) door (v.fact "bell-green-cafe-tray-door") cafe (v.one door.id "building") road (v.one cafe.id "street") ravi (v.one cafe.id "stewards") zaki (v.fact "zaki-ames") mika (v.fact "mika-north") scoop (v.fact "bell-green-cafe-tray-door-sorting-scoop") start "tray-door-start" ready "tray-door-ready" returns "tray-door-returns" clean-wait "tray-door-clean-wait" used-wait "tray-door-used-wait" reader "tray-door-reader-place" shifted "tray-door-shifted-place" side "tray-door-side-place" clean-tray "tray-door-clean-tray" used-tray "tray-door-used-tray" note "tray-door-sorting-note" local-weight "tray-door-local-weight")
(assert (= "public" (get door.fields "access")))
(assert (= "public" (get cafe.fields "access")))
(assert (cafe.allowed? "manage" ravi.id))
(assert (in zaki.id (cafe.targets "workers")))
(assert (scoop.allowed? "shift" ravi.id))
(assert (= door.id (get (v.initial-placement scoop.id) 0)))
(assert (in zaki.id (mika.targets "neighbor")))
(defn sort-answer [w] (cond (in "sort-now" w.story) "The clean tray is at the ready place and the used tray is at the return place. The note records both moves." (in "stage-later" w.story) "The clean and used trays remain separate at their two waiting places. The note says sorting waits." True "The two actual trays have not yet been sorted or placed at their final places."))
(defn note-answer [w] (cond (in "sort-now" w.story) "The note says clean tray ready, used tray returned." (in "stage-later" w.story) "The note says clean and used trays wait separately for later sorting." True "The note has not yet recorded a final tray plan."))
(defn wind-answer [w] (cond (in "test-local" w.story) "The loose note shifted in the light fan, then stayed in place under the cafe's separate local weight in the same check." (in "test-bare" w.story) "The loose note shifted during the light fan; no weight has yet been tested." True "The loose note and local weight have not yet both been tested."))
(setv story-type (connected-story "A Note at the Tray Door" road.id
 "A light movement of air at the Tray Door can move the sorting note Mika needs. Ravi has a cafe weight to test. Then Zaki can sort the clean and used trays or leave them in separate waiting places."
 "Test the note with the local weight, then choose and carry out a tray plan."
 {"finish-sort" #("finish-sort" "The clean tray goes to ready and the used tray goes to return.") "finish-stage" #("finish-stage" "The clean and used trays wait separately for a later sort.")}
 #((Beat "ask-ravi" "ask-ravi" ravi.id
  "Ravi manages the public Bell Green Cafe. ‘The Tray Door has room for a clean tray and a used tray to be handled separately,’ he says. ‘We can put a short note where Mika can read it, but a little moving air may shift loose paper.’ The cafe's sorting scoop stays at its own shelf for its regular work."
  "Ravi described separate tray routes and a note that needs a stable place." :pattern "ask ?thing about the tray door")
 (Beat "ask-zaki" "ask-zaki" zaki.id
  "Zaki says one actual tray has been cleaned and the other has been used. He can identify each and keep them separate. ‘I can sort them now, or put each at its own waiting place if we agree to do the sort later,’ he says. A note will tell Mika which arrangement they actually chose."
  "Zaki offered an immediate sort or separate waiting places." :pattern "ask ?thing about the trays" :after #("ask-ravi"))
 (Beat "ask-mika" "ask-mika" mika.id
  "‘I need both hands,’ Mika says. ‘Can we keep the note where I can read it?’ Ravi offers the cafe's local weight. Zaki will identify both trays before anyone moves them."
  "Mika asked for a readable note that stays put during the task." :pattern "ask ?thing about the note" :after #("ask-zaki"))
 (Beat "visit-door" "visit-door" ravi.id
  "Ravi leads the group into the public cafe and to the public Tray Door. Zaki puts the clean and used trays at a separate start place, without stacking them. Ravi sets out a note at its reading place, two final sorting places, two distinct waiting places, and the cafe's local weight at a side place. The sorting scoop remains at its own shelf."
  "The group reached the public tray door with both trays separate." :pattern "visit the tray door with ?thing" :after #("ask-mika") :reveal #(#(ravi.id door.id) #(zaki.id door.id) #(mika.id door.id) #(start door.id) #(ready door.id) #(returns door.id) #(clean-wait door.id) #(used-wait door.id) #(reader door.id) #(shifted door.id) #(side door.id) #(clean-tray start) #(used-tray start) #(note reader) #(local-weight side) #(scoop.id door.id)))
 (Beat "check-trays" "check-trays" zaki.id
  "Zaki points to the clean tray and then the used tray at the start place. He shows the separate ready and return places and the two waiting places. The trays have not changed status merely because they are beside the door. Ravi agrees that the clean and used pieces must stay separate in either plan."
  "Zaki identified the two actual trays and their distinct possible places." :pattern "check the actual trays with ?thing" :after #("visit-door"))
 (Beat "test-bare" "test-bare" mika.id
  "Mika gives the loose note a small fan of air from the same side as the door and sees it slide from the reading place to a nearby marked place. The two trays do not move. Ravi says the group has observed this one light fan, not every possible draft. Mika puts a finger beside the note so it stays in view."
  "The loose note shifted from the reader place during one light fan." :pattern "fan the loose note with ?thing" :after #("check-trays") :reveal #(#(note shifted)))
 (Beat "reset-note" "reset-note" mika.id
  "Mika returns the note to its reading place. Ravi points to the cafe weight at its side place. They can use the same light fan once the note is held."
  "Mika returned the loose note to its reading place." :pattern "return the note to the reader place with ?thing" :after #("test-bare") :reveal #(#(note reader)))
 (Beat "place-local" "place-local" ravi.id
  "Ravi puts the cafe weight on one corner of the note. Mika reads around it and gets ready to fan from the same side. Both trays stay at the start place."
  "Ravi placed the cafe's local weight on the note." :pattern "place the local weight with ?thing" :after #("reset-note") :reveal #(#(local-weight note)))
 (Beat "test-local" "test-local" mika.id
  "Mika gives the note the same light fan. This time the note stays at the reading place under Ravi's local weight. Mika can still read its open area. Ravi says this is evidence for this note and this light fan, not a promise about more moving air or every paper. The local weight remains on the note for the next choice."
  "The note stayed in place under the local weight during the matching fan." :pattern "fan the weighted note with ?thing" :after #("place-local"))
 (Beat "compare" "compare" zaki.id
  "Zaki compares the two tray plans. He can move the clean tray to the ready place and the used tray to the return place now, or put them at their separate waiting places for a later sort. Mika will read a note of what actually happens. The tested local weight can hold it during the task."
  "Zaki compared an immediate split with separate waiting places." :pattern "compare the tray plans with ?thing" :after #("test-local"))
 (Beat "choose-sort" "choose-sort" ravi.id
  "Ravi chooses to sort the two identified trays now. Zaki agrees to move the clean tray to ready and the used tray to return, one at a time. Mika checks the note remains at the reading place. The trays have not moved to their final places until Zaki carries out the sort."
  "Ravi chose to sort the clean and used trays now." :pattern "choose to sort the trays with ?thing" :after #("compare") :group "plan")
 (Beat "sort-now" "sort-now" zaki.id
  "Zaki moves the clean tray from start to the ready place, then the used tray to the return place. Mika sees the two separate moves and reads Ravi's note: ‘clean ready; used returned’. The note stays at its reading place under the local weight. No other tray is counted or moved."
  "Zaki moved the clean tray to ready and the used tray to return." :pattern "sort the two trays with ?thing" :after #("choose-sort") :reveal #(#(clean-tray ready) #(used-tray returns)))
 (Beat "finish-sort" "finish-sort" mika.id
  "Mika checks the clean tray at ready, the used tray at return, and the note at the reading place. The cafe's local weight holds the note; the sorting scoop remains at its own shelf. The group records this actual split, not a promise about trays that might arrive later."
  "The two identified trays are in their separate sorted places." :pattern "finish the tray sort with ?thing" :after #("sort-now") :group "ending")
 (Beat "choose-stage" "choose-stage" ravi.id
  "Ravi chooses to stage both trays separately and sort them later. Zaki agrees to put the clean tray at the clean waiting place and the used tray at the used waiting place. Mika checks the note remains at the reading place. Choosing the plan does not itself move either tray."
  "Ravi chose separate waiting places for a later sort." :pattern "choose to stage the trays with ?thing" :after #("compare") :group "plan")
 (Beat "stage-later" "stage-later" zaki.id
  "Zaki moves the clean tray from start to its own waiting place and the used tray to the other waiting place. Mika sees that they remain separate and reads Ravi's note: ‘clean and used wait separately; sort later’. The note stays at the reading place under the local weight. No later sorting has happened."
  "Zaki moved the two trays to separate waiting places." :pattern "stage the two trays with ?thing" :after #("choose-stage") :reveal #(#(clean-tray clean-wait) #(used-tray used-wait)))
 (Beat "finish-stage" "finish-stage" mika.id
  "Mika checks the clean tray and used tray at their separate waiting places, with the note at the reading place. The cafe's local weight holds the note; the sorting scoop remains at its own shelf. The group has placed this pair and has not claimed the later sort is complete."
  "The two identified trays remain separate for a later sort." :pattern "finish the waiting trays with ?thing" :after #("stage-later") :group "ending")
 (Beat "ask-scoop" "ask-scoop" ravi.id
  "Ravi says the sorting scoop belongs to the cafe and stays at the Tray Door. He may shift it, but the visitor is not offered it. These two trays can be moved separately by hand; the scoop does not need to be used as a weight or carried away."
  "Ravi kept the cafe sorting scoop at its own shelf." :pattern "ask ?thing about the scoop" :after #("visit-door"))
 (Beat "ask-air" "ask-air" mika.id
  "Mika says the small fan is a repeatable local check, not a measurement of every draft. The note moved when loose. They will use the same side and a similar gentle fan to check the actual note when a weight is on it. A held note does not change either tray's status."
  "Mika limited the fan check to this note and this small movement of air." :pattern "ask ?thing about the air" :after #("test-bare"))
 (Beat "ask-clean" "ask-clean" zaki.id
  "Zaki says he identified the clean tray separately from the used one. A note about their places should follow their actual moves, not turn a used tray into a clean one by changing a word. The plan to wait or sort comes after that identification."
  "Zaki kept the trays' identified status separate from the note." :pattern "ask ?thing about the clean tray" :after #("check-trays"))
 (Beat "ask-weight" "ask-weight" ravi.id
  "Ravi shows the cafe's separate local weight. It can be placed on the note without using the sorting scoop. Mika can still read the note around it. If the visitor offers a different object, the group should try that actual object with this actual note before relying on it."
  "Ravi offered a local weight and asked for a check of any different object." :pattern "ask ?thing about the local weight" :after #("reset-note"))
 (Beat "ask-note-later" "ask-note-later" mika.id
  "Mika says the note needs to name the plan after the trays actually move. A decision to sort now is not the same as a completed split, and a decision to wait should not be described as sorting already done. The reading place remains beside the two task areas."
  "Mika asked the note to follow the actual tray movements." :pattern "ask ?thing about the note words" :after #("compare")))
 :rooms [road.id cafe.id door.id] :cast {ravi.id road.id zaki.id road.id mika.id road.id}
 :props {scoop.id None start None ready None returns None clean-wait None used-wait None reader None shifted None side None clean-tray None used-tray None note None local-weight None}
 :local {start (Entity "feature" "the tray start place" #("start place") "The initial place for two separate trays.") ready (Entity "feature" "the clean ready place" #("ready place") "The place for the identified clean tray after sorting.") returns (Entity "feature" "the used return place" #("return place") "The place for the identified used tray after sorting.") clean-wait (Entity "feature" "the clean waiting place" #("clean wait") "A separate waiting place for the clean tray.") used-wait (Entity "feature" "the used waiting place" #("used wait") "A separate waiting place for the used tray.") reader (Entity "feature" "the note reading place" #("reading place") "The place where Mika reads the note.") shifted (Entity "feature" "the shifted paper place" #("shifted place") "The nearby place the loose note reaches in the fan check.") side (Entity "feature" "the local weight side place" #("side place") "The resting place for the cafe's local weight.") clean-tray (Entity "feature" "the clean tray" #("clean tray") "The tray Zaki identified as clean.") used-tray (Entity "feature" "the used tray" #("used tray") "The separate tray Zaki identified as used.") note (Entity "feature" "the tray sorting note" #("sorting note" "note") "A paper note for the actual tray plan.") local-weight (Entity "feature" "the cafe local weight" #("local weight") "A separate cafe weight for this note.")}
 :fixtures [scoop.id start ready returns clean-wait used-wait reader shifted side clean-tray used-tray note local-weight] :open-holders {start "on" ready "on" returns "on" clean-wait "on" used-wait "on" reader "on" shifted "on" side "on" note "on"} :aliases {ravi.id #("ravi") zaki.id #("zaki") mika.id #("mika") scoop.id #("sorting scoop")}
 :answers {"where are the trays" sort-answer "what does the sorting note say" note-answer "what did the paper test show" wind-answer} :village v))
(defclass TrayNote [story-type]
 (setv import-views {#("coppermead-corner-call-or-describe" "jay-spare-weight-bag") (ItemView "jay-weight-bag" (Entity "item" "Jay's spare weighted bag" #("spare weighted bag" "weighted bag") "A separate small soft bag of dry sand given by Jay after a play-shed game; any paper use needs its own check."))}
  beats (+ story-type.beats #((Beat "place-import" "place-import" mika.id
   "You offer Jay's given spare weighted bag for this actual note. With Ravi's agreement, Mika moves the cafe's local weight back to its side place and puts your separate bag on the note. Mika can still read the open area. The bag is temporarily holding the note for this test and the chosen tray task; you will get it back afterward."
   "Mika placed Jay's spare bag on the actual note and moved the local weight aside." :pattern "place jays bag on the note with ?thing" :after #("compare") :carry #("jay-weight-bag") :reveal #(#(local-weight side) #("jay-weight-bag" note)))
   (Beat "test-import" "test-import" mika.id
   "Mika gives the note the same gentle fan while Jay's actual weighted bag rests on it. The note stays at the reading place, and Mika can still read the open area. This check concerns this bag, this note and this small fan; it does not show how it would hold every paper or in more moving air. The bag remains on the note for the chosen tray task."
   "Mika checked that Jay's actual bag held this note during the matching fan." :pattern "fan the note under jays bag with ?thing" :after #("place-import"))
   (Beat "return-import" "return-import" ravi.id
   "After the tray task, Mika stops making the small fan of air. Mika lifts Jay's bag off the note and gives it back to you, then puts the cafe's local weight on the note again. The note remains at the reading place and records the actual tray plan. Your given bag returns to your pack."
   "Mika returned Jay's bag and restored the cafe weight after the tray task." :pattern "return jays bag after the task with ?thing" :after #("test-import") :reveal #(#("jay-weight-bag" "pack") #(local-weight note)))))
  answers (| story-type.answers {"how did jays bag help" (fn [w] (cond (in "return-import" w.story) "Jay's bag held the actual note for the matched fan and tray task; Mika returned it to the visitor and restored the cafe weight." (in "test-import" w.story) "Jay's bag held the actual note during the matched fan and is still on it for the tray task." (in "place-import" w.story) "Mika placed Jay's bag on the note; the matching fan check has not yet happened." True "Jay's bag has not been used at the tray door."))}))
 (defn take [self item]
  (when (and (= item "jay-weight-bag") (= (.get self.positions "jay-weight-bag") note)) (raise (RuleError "Jay's bag is holding the note for the agreed test and task; ask Ravi to return it afterward.")))
  (.take (super) item))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "test-import") (!= (.get self.positions "jay-weight-bag") note)) "First place Jay's actual bag on the note with Mika.")
      (when (and (in beat.id #("choose-sort" "choose-stage")) (in "place-import" self.story) (not (in "test-import" self.story))) "First test Jay's bag on this note with the same light fan.")
      (when (and (= beat.id "return-import") (not (or (in "sort-now" self.story) (in "stage-later" self.story)))) "First carry out the chosen tray task while the bag holds the note.")
      (when (and (in beat.id #("finish-sort" "finish-stage")) (in "place-import" self.story) (not (in "return-import" self.story))) "Ask Ravi to return Jay's bag after the tray task before finishing.")
      (when (and (= beat.id "place-import") (or (in "choose-sort" self.story) (in "choose-stage" self.story))) "Offer Jay's bag before the tray plan is chosen.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond
   (and (= beat.id "ask-note-later") (or (in "sort-now" self.story) (in "stage-later" self.story))) (.play-beat (super) (beat._replace :reply (if (in "sort-now" self.story) "Mika reads the note: clean ready; used returned. Both moves have happened." "Mika reads the note: clean and used wait separately; sort later. The later sort has not happened.")))
   (and (= beat.id "ask-air") (in "test-local" self.story)) (.play-beat (super) (beat._replace :reply "Mika says the loose note moved, and the same gentle fan left it in place under the cafe weight. This check concerns this note and that small fan."))
   True (if (in "test-import" self.story)
   (cond (= beat.id "sort-now") (.play-beat (super) (beat._replace :reply "Zaki moves the clean tray from start to ready, then the used tray to return. Mika sees both moves and reads Ravi's note: ‘clean ready; used returned’. Jay's tested bag holds the actual note during the task, while the cafe weight stays at the side. Ask Ravi to return the bag afterward." :reason "Zaki sorted both trays while Jay's tested bag held the note."))
         (= beat.id "stage-later") (.play-beat (super) (beat._replace :reply "Zaki moves the clean tray and the used tray to their separate waiting places. Mika reads Ravi's note: ‘clean and used wait separately; sort later’. Jay's tested bag holds the actual note during the task, while the cafe weight stays at the side. Ask Ravi to return the bag afterward." :reason "Zaki placed both trays while Jay's tested bag held the note."))
         (= beat.id "finish-sort") (.play-beat (super) (beat._replace :reply "Mika checks the clean tray at ready, the used tray at return, and the note at its reading place. They have returned Jay's bag, and the cafe weight holds the note again. The scoop stays at its shelf." :reason "The two trays are sorted and Jay's bag has been returned."))
         (= beat.id "finish-stage") (.play-beat (super) (beat._replace :reply "Mika checks both waiting places and the note under the cafe weight. They have returned Jay's bag. The trays are still waiting for a later sort." :reason "The trays wait separately and Jay's bag has been returned."))
         True (.play-beat (super) beat))
   (.play-beat (super) beat))))
 (defn description [self item]
  (cond (= item note) (cond (in "sort-now" self.story) "The note says clean tray ready, used tray returned." (in "stage-later" self.story) "The note says clean and used trays wait separately for a later sort." True "The note is ready for the actual tray plan.")
        (= item reader) (cond (and (= (.get self.positions note) reader) (= (.get self.positions "jay-weight-bag") note)) "The reading place holds the note under Jay's weighted bag." (and (= (.get self.positions note) reader) (= (.get self.positions local-weight) note)) "The reading place holds the note under the cafe weight." (= (.get self.positions note) reader) "The reading place holds the loose note." True "The reading place is empty because the loose note shifted.")
        (= item local-weight) (if (= (.get self.positions local-weight) note) "The cafe's local weight rests on the sorting note." "The cafe's local weight rests at the side place.")
        (= item clean-tray) (cond (= (.get self.positions clean-tray) ready) "The clean tray is at the ready place." (= (.get self.positions clean-tray) clean-wait) "The clean tray is at its separate waiting place." True "The clean tray remains at the start place.")
        (= item used-tray) (cond (= (.get self.positions used-tray) returns) "The used tray is at the return place." (= (.get self.positions used-tray) used-wait) "The used tray is at its separate waiting place." True "The used tray remains at the start place.")
        (= item ready) (if (= (.get self.positions clean-tray) ready) "The ready place holds the clean tray." "The ready place does not hold the clean tray.")
        (= item clean-wait) (if (= (.get self.positions clean-tray) clean-wait) "The clean waiting place holds the clean tray." "The clean waiting place does not hold the clean tray.")
        True (.description (super) item))))
(setv story-type TrayNote entry-room road.id anchor-facts #("bell-green-cafe-tray-door" "bell-green-cafe-tray-door-sorting-scoop" "bell-green-cafe" "copper-way" "ravi-kaur" "zaki-ames" "mika-north")
 walkthroughs {"finish-sort" #("ask ravi about the tray door" "ask zaki about the trays" "ask mika about the note" "visit the tray door with ravi" "go to bell green cafe" "go to tray door" "check the actual trays with zaki" "fan the loose note with mika" "return the note to the reader place with mika" "place the local weight with ravi" "fan the weighted note with mika" "compare the tray plans with zaki" "choose to sort the trays with ravi" "sort the two trays with zaki" "finish the tray sort with mika")
 "finish-stage" #("ask ravi about the tray door" "ask zaki about the trays" "ask mika about the note" "visit the tray door with ravi" "go to bell green cafe" "go to tray door" "check the actual trays with zaki" "fan the loose note with mika" "return the note to the reader place with mika" "place the local weight with ravi" "fan the weighted note with mika" "compare the tray plans with zaki" "choose to stage the trays with ravi" "stage the two trays with zaki" "finish the waiting trays with mika")})
(setv optional-walkthroughs {"finish-sort" #("ask ravi about the tray door" "ask zaki about the trays" "ask mika about the note" "visit the tray door with ravi" "go to bell green cafe" "go to tray door" "ask ravi about the scoop" "check the actual trays with zaki" "ask zaki about the clean tray" "fan the loose note with mika" "ask mika about the air" "return the note to the reader place with mika" "ask ravi about the local weight" "place the local weight with ravi" "fan the weighted note with mika" "compare the tray plans with zaki" "ask mika about the note words" "choose to sort the trays with ravi" "sort the two trays with zaki" "finish the tray sort with mika")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
