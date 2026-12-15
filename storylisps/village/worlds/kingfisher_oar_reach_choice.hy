"The Reach at the Oar Stand"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) stand (v.fact "leat-boat-workshop-oar-stand") workshop (v.one stand.id "building") road (v.one workshop.id "street") beni (v.one workshop.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") marker (v.fact "leat-boat-workshop-oar-stand-location-marker") low "oar-low-place" high "oar-high-place" table "oar-check-table" hand "oar-fia-hand" short "oar-short-practice" long "oar-long-practice" stick "oar-reach-stick" note "oar-reach-note")
(assert (= "staff" (get stand.fields "access")))
(assert (= "staff" (get workshop.fields "access")))
(assert (workshop.allowed? "manage" beni.id))
(assert (marker.allowed? "shift" beni.id))
(assert (= stand.id (get (v.initial-placement marker.id) 0)))
(assert (in fia.id (beni.targets "child")))
(assert (in rami.id (beni.targets "child")))
(defn reach-answer [w] (if (in "test-reach" w.story) "From her marked standing place, Fia reached the lower practice stick; the high place was above her hand. Beni could reach the high place." "The group has not yet checked Fia's reach at the two stand places."))
(defn placement-answer [w] (cond (= (.get w.positions short) hand) "Fia holds the short practice oar for her supervised turn; the long oar remains high." (= (.get w.positions long) hand) "Fia holds the long practice oar for her supervised turn; the short oar remains high." (in "store-short" w.story) "The short practice oar is in the lower place for Fia; the long practice oar is at the higher place." (in "store-long" w.story) "The long practice oar is in the lower place for Fia; the short practice oar is at the higher place." True "The two practice oars have not yet been assigned to the stand places."))
(defn scope-answer [w] "The reach check is for Fia at this stand today. It is not a test of an oar on water or permission to enter the staff workshop later.")
(setv story-type (connected-story "The Reach at the Oar Stand" road.id
 "Beni's staff Leat Boat Workshop has two separate practice oars at its Oar Stand. Fia wants to choose one she can reach for a supervised lesson; Beni will handle the other at a higher place. They can check the stand with a light practice stick, choose which oar goes low, and actually take and return the chosen oar once."
 "Enter with Beni's invitation, check the reach, and place and try the chosen oar."
 {"finish-short" #("finish-short" "Fia's chosen short practice oar is at the reachable lower place.") "finish-long" #("finish-long" "Fia's chosen long practice oar is at the reachable lower place.")}
 #((Beat "ask-beni" "ask-beni" beni.id
  "Beni meets the visitor on public Kingfisher Way. ‘The workshop and Oar Stand are staff places,’ he says. ‘I can invite you for one supervised practice. Fia can choose one of two workshop practice oars for the lower place; I will handle the other. This is not a water or boat test.’"
  "Beni offered one supervised reach check at the staff Oar Stand." :pattern "ask ?thing about the stand")
 (Beat "ask-fia" "ask-fia" fia.id
  "Fia says she wants to choose which practice oar she can take and return during the lesson. She does not want to climb for the higher place. She asks Beni to check her reach first and then let her choose between the short and long oars. Beni agrees to remain beside her during the actual turn."
  "Fia wants a lower reachable place and a choice between the two oars." :pattern "ask ?thing about choosing" :after #("ask-beni"))
 (Beat "ask-rami" "ask-rami" rami.id
  "Rami wants to be able to tell which oar Fia has chosen. He suggests keeping a short note with the low and high places, not guessing from the order in which the oars happened to arrive. He will watch while Fia checks the lower place and will leave the workshop marker where it belongs."
  "Rami offered to record the actual stand arrangement." :pattern "ask ?thing about the oars" :after #("ask-fia"))
 (Beat "invite" "invite" beni.id
  "Beni invites the visitor, Fia and Rami inside for one supervised visit to the staff Oar Stand. He will handle the high place and stay beside Fia for the low-place turn. The visitor does not receive general workshop access; after leaving the stand, the family must ask staff again before entering."
  "Beni invited the group for one supervised stand visit." :pattern "ask ?thing to invite us inside" :after #("ask-rami") :reveal #(#(beni.id stand.id) #(fia.id stand.id) #(rami.id stand.id)))
 (Beat "prepare" "prepare" beni.id
  "At the Oar Stand, Beni points to separate lower and higher places and lays the two workshop practice oars on a clear check table. He puts a light practice stick at the lower place and leaves the location marker of the stand where it belongs. Rami sets a note nearby. The real water and boats are not part of this indoor check."
  "Beni prepared two actual practice oars and a light reach stick." :pattern "prepare the stand with ?thing" :after #("invite") :reveal #(#(low stand.id) #(high stand.id) #(table stand.id) #(hand stand.id) #(short table) #(long table) #(stick low) #(note stand.id) #(marker.id stand.id)))
 (Beat "check-oars" "check-oars" rami.id
  "Rami points to the separate short and long practice oars on the check table. Each belongs to the workshop for this lesson. They are not joined to a boat, and neither is in the stand yet. Fia says a long oar may be the one she wants, but she will wait for the reach check before deciding."
  "Rami identified the two separate practice oars before placement." :pattern "check the two oars with ?thing" :after #("prepare"))
 (Beat "test-reach" "test-reach" fia.id
  "Fia stands at the marked place and reaches the light practice stick at the lower stand place without climbing. The higher place is above her hand. Beni reaches the higher place himself while the stick remains at the lower place. This check shows Fia's reach at this stand today; it does not show that anyone can safely handle an oar elsewhere."
  "Fia reached the lower stick while the higher place was above her hand." :pattern "test the lower reach with ?thing" :after #("check-oars"))
 (Beat "clear-stick" "clear-stick" beni.id
  "Beni takes the light practice stick from the lower place and sets it back on the check table. The low and high stand places are empty for the two oars. Rami points out that reaching a stick is not yet an oar turn; Beni will stay beside Fia while she takes and returns her chosen oar."
  "Beni cleared the practice stick before placing either oar." :pattern "clear the reach stick with ?thing" :after #("test-reach") :reveal #(#(stick table)))
 (Beat "compare" "compare" fia.id
  "Fia compares the choices. She may put the short practice oar at the lower place and leave the long one for Beni at the higher place, or put the long one low and leave the short one high. The lower place is the one she reached in this check. Beni will place both oars and stay with her for one supervised take-and-return."
  "Fia compared which actual oar would occupy her reachable place." :pattern "compare the oar places with ?thing" :after #("clear-stick"))
 (Beat "choose-short" "choose-short" fia.id
  "Fia chooses the short practice oar for her lower place. Beni agrees to put the long one at the higher place, which he can reach. Rami repeats both names before Beni moves them. Fia's choice concerns this supervised lesson; it does not make either oar hers."
  "Fia chose the short practice oar for the low place." :pattern "choose the short oar with ?thing" :after #("compare") :group "choice")
 (Beat "store-short" "store-short" beni.id
  "Beni places the short practice oar at the lower place and the long one at the higher place. Rami checks both actual positions and writes them on the note. Fia can now try the lower oar while Beni stays beside her. The oars still belong to the workshop."
  "Beni placed the short oar low and the long oar high." :pattern "place the short oar low with ?thing" :after #("choose-short") :reveal #(#(short low) #(long high)))
 (Beat "take-short" "take-short" fia.id
  "With Beni beside her, Fia takes the short oar from the lower place and holds it at the marked hand place. Rami watches the clear space around its ends. The long oar remains high under Beni's care. Fia will return this oar to the same lower place before the lesson ends."
  "Fia took the low short practice oar for one supervised turn." :pattern "lift the short oar with ?thing" :after #("store-short") :reveal #(#(short hand)))
 (Beat "return-short" "return-short" fia.id
  "Fia returns the short practice oar to the lower place with Beni beside her. Rami checks it is back where the note says. The long oar has stayed at the higher place, and the light practice stick remains on the check table. No oar has been used on water."
  "Fia returned the short oar to the lower place." :pattern "return the short oar with ?thing" :after #("take-short") :reveal #(#(short low)))
 (Beat "finish-short" "finish-short" rami.id
  "Rami reads the note: short oar low, long oar high. Fia has taken and returned the short one during this supervised turn. Beni keeps the workshop oars and the stand marker at their places. The reach check is not a claim about using either oar in a boat."
  "The short oar is back low after Fia's supervised turn." :pattern "finish the short oar plan with ?thing" :after #("return-short") :group "ending")
 (Beat "choose-long" "choose-long" fia.id
  "Fia chooses the long practice oar for her lower place. Beni agrees to put the short one at the higher place, which he can reach. Rami repeats both names before Beni moves them. Fia's choice concerns this supervised lesson; it does not make either oar hers."
  "Fia chose the long practice oar for the low place." :pattern "choose the long oar with ?thing" :after #("compare") :group "choice")
 (Beat "store-long" "store-long" beni.id
  "Beni places the long practice oar at the lower place and the short one at the higher place. Rami checks both actual positions and writes them on the note. Fia can now try the lower oar while Beni stays beside her. The oars still belong to the workshop."
  "Beni placed the long oar low and the short oar high." :pattern "place the long oar low with ?thing" :after #("choose-long") :reveal #(#(long low) #(short high)))
 (Beat "take-long" "take-long" fia.id
  "With Beni beside her, Fia takes the long oar from the lower place and holds it at the marked hand place. Rami watches the clear space around its ends. The short oar remains high under Beni's care. Fia will return this oar to the same lower place before the lesson ends."
  "Fia took the low long practice oar for one supervised turn." :pattern "lift the long oar with ?thing" :after #("store-long") :reveal #(#(long hand)))
 (Beat "return-long" "return-long" fia.id
  "Fia returns the long practice oar to the lower place with Beni beside her. Rami checks it is back where the note says. The short oar has stayed at the higher place, and the light practice stick remains on the check table. No oar has been used on water."
  "Fia returned the long oar to the lower place." :pattern "return the long oar with ?thing" :after #("take-long") :reveal #(#(long low)))
 (Beat "finish-long" "finish-long" rami.id
  "Rami reads the note: long oar low, short oar high. Fia has taken and returned the long one during this supervised turn. Beni keeps the workshop oars and the stand marker at their places. The reach check is not a claim about using either oar in a boat."
  "The long oar is back low after Fia's supervised turn." :pattern "finish the long oar plan with ?thing" :after #("return-long") :group "ending")
 (Beat "ask-marker" "ask-marker" beni.id
  "Beni points to the workshop's location marker at Oar Stand. He may shift it as steward, but there is no need to move it for a reach check. The practice stick and two oars are separate from the marker. The visitor does not take a staff fixture."
  "Beni kept the stand marker at its own place." :pattern "ask ?thing about the marker" :after #("prepare"))
 (Beat "ask-stick" "ask-stick" fia.id
  "Fia says the light practice stick is a way to check the lower reach before an oar is placed there. It is not an oar and a successful reach does not by itself show the whole take-and-return. Beni will supervise whichever actual oar she chooses."
  "Fia distinguished a reach stick from an actual oar turn." :pattern "ask ?thing about the stick" :after #("check-oars"))
 (Beat "ask-high" "ask-high" beni.id
  "Beni says he can reach the higher place and will handle the oar stored there. Fia does not need to climb or borrow a tool. Their check concerns the present stand and people; it does not determine who might reach another stand."
  "Beni retained responsibility for the higher stand place." :pattern "ask ?thing about the higher place" :after #("test-reach"))
 (Beat "ask-return" "ask-return" fia.id
  "Fia says she will take the chosen oar only for the supervised turn and return it to the lower place. It remains the workshop's oar. Rami's note should say what was placed, not promise that Fia may take it away later."
  "Fia agreed to a supervised turn and return of the workshop oar." :pattern "ask ?thing about returning" :after #("compare"))
 (Beat "ask-note" "ask-note" rami.id
  "Rami says the note will name which practice oar is low and which is high after Beni places them. A choice alone is not a placement. The note will also leave out any claim that an oar has been used on water."
  "Rami will record actual stand positions rather than a future promise." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id workshop.id stand.id] :cast {beni.id road.id fia.id road.id rami.id road.id}
 :props {marker.id None low None high None table None hand None short None long None stick None note None}
 :local {low (Entity "feature" "the lower stand place" #("lower place") "The lower stand place Fia can check from the marked standing place.") high (Entity "feature" "the higher stand place" #("higher place") "The higher stand place Beni handles.") table (Entity "feature" "the oar check table" #("check table" "table") "A clear table for the two practice oars and reach stick.") hand (Entity "feature" "Fia's marked hand place" #("fia hand") "The place where Fia holds a practice oar during her supervised turn.") short (Entity "feature" "the short practice oar" #("short oar") "A short workshop practice oar.") long (Entity "feature" "the long practice oar" #("long oar") "A long workshop practice oar.") stick (Entity "feature" "the light reach stick" #("reach stick" "stick") "A light stick for the initial reach check.") note (Entity "feature" "Rami's oar placement note" #("note") "A note for the actual lower and higher oar positions.")}
 :fixtures [marker.id low high table hand short long stick note] :open-holders {low "on" high "on" table "on" hand "on"} :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami")}
 :answers {"what did the reach check show" reach-answer "where are the oars" placement-answer "what does the check prove" scope-answer} :village v))
(defclass OarReach [story-type]
 (defn before-travel [self room]
  (when (in room #(workshop.id stand.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Beni must invite you for the supervised stand visit first.")))
   (when (and (= room workshop.id) (= self.location road.id) (in stand.id self.visited)) (raise (RuleError "That supervised workshop visit has ended; the staff room is closed to this visitor.")))
   (when (and (= room stand.id) (in stand.id self.visited)) (raise (RuleError "That supervised stand visit has ended; the staff room is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "take-short") (not (in "store-short" self.story))) "First let Fia choose the short oar and Beni place it at the lower stand place.")
      (when (and (= beat.id "take-long") (not (in "store-long" self.story))) "First let Fia choose the long oar and Beni place it at the lower stand place.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-note") (= (.get self.positions short) hand)) (.play-beat (super) (beat._replace :reply "Rami says the note marks the short oar's lower place, but Fia holds it for the turn now. The long oar remains high." :reason "Rami distinguished the marked place from Fia's current hold."))
        (and (= beat.id "ask-note") (= (.get self.positions long) hand)) (.play-beat (super) (beat._replace :reply "Rami says the note marks the long oar's lower place, but Fia holds it for the turn now. The short oar remains high." :reason "Rami distinguished the marked place from Fia's current hold."))
        (and (= beat.id "ask-return") (in "return-short" self.story)) (.play-beat (super) (beat._replace :reply "Fia says she took the short practice oar for the supervised turn and has returned it to the lower place. It remains the workshop's oar." :reason "Fia confirmed the short oar was returned."))
        (and (= beat.id "ask-return") (in "return-long" self.story)) (.play-beat (super) (beat._replace :reply "Fia says she took the long practice oar for the supervised turn and has returned it to the lower place. It remains the workshop's oar." :reason "Fia confirmed the long oar was returned."))
        (and (= beat.id "ask-stick") (or (in "return-short" self.story) (in "return-long" self.story))) (.play-beat (super) (beat._replace :reply "Fia says she reached the light stick at the lower place, then took and returned her chosen oar with Beni beside her." :reason "Fia described both the reach check and completed oar turn."))
        (and (= beat.id "ask-stick") (in "test-reach" self.story)) (.play-beat (super) (beat._replace :reply "Fia says she reached the light stick at the lower place; the higher place was above her hand. Beni will supervise the actual oar turn." :reason "Fia described the completed reach check."))
        (and (= beat.id "ask-note") (in "store-short" self.story)) (.play-beat (super) (beat._replace :reply "Rami says the note now records the short practice oar low and the long one high. If Fia takes the short one briefly, she will return it low." :reason "Rami read the actual short-low stand arrangement."))
        (and (= beat.id "ask-note") (in "store-long" self.story)) (.play-beat (super) (beat._replace :reply "Rami says the note now records the long practice oar low and the short one high. If Fia takes the long one briefly, she will return it low." :reason "Rami read the actual long-low stand arrangement."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item low) (cond (= (.get self.positions short) low) "The lower stand place holds the short practice oar." (= (.get self.positions long) low) "The lower stand place holds the long practice oar." (= (.get self.positions stick) low) "The lower place holds the light reach stick." True "The lower stand place is empty.")
        (= item high) (cond (= (.get self.positions short) high) "The higher stand place holds the short practice oar." (= (.get self.positions long) high) "The higher stand place holds the long practice oar." True "The higher stand place is empty.")
        (= item short) (cond (= (.get self.positions short) low) "The short practice oar is at the lower stand place." (= (.get self.positions short) high) "The short practice oar is at the higher stand place." (= (.get self.positions short) hand) "Fia holds the short practice oar for the supervised turn." True "The short practice oar is on the check table.")
        (= item long) (cond (= (.get self.positions long) low) "The long practice oar is at the lower stand place." (= (.get self.positions long) high) "The long practice oar is at the higher stand place." (= (.get self.positions long) hand) "Fia holds the long practice oar for the supervised turn." True "The long practice oar is on the check table.")
        (= item note) (cond (= (.get self.positions short) hand) "Rami's note marks the short oar's lower place; Fia holds it for the supervised turn now." (= (.get self.positions long) hand) "Rami's note marks the long oar's lower place; Fia holds it for the supervised turn now." (in "store-short" self.story) "Rami's note says short oar low and long oar high for the supervised lesson." (in "store-long" self.story) "Rami's note says long oar low and short oar high for the supervised lesson." True "Rami's note is ready for the chosen oar positions.")
        True (.description (super) item))))
(setv story-type OarReach entry-room road.id anchor-facts #("leat-boat-workshop-oar-stand" "leat-boat-workshop-oar-stand-location-marker" "leat-boat-workshop" "kingfisher-way" "beni-saab" "fia-saab" "rami-saab")
 walkthroughs {"finish-short" #("ask beni about the stand" "ask fia about choosing" "ask rami about the oars" "ask beni to invite us inside" "go to leat boat workshop" "go to oar stand" "prepare the stand with beni" "check the two oars with rami" "test the lower reach with fia" "clear the reach stick with beni" "compare the oar places with fia" "choose the short oar with fia" "place the short oar low with beni" "lift the short oar with fia" "return the short oar with fia" "finish the short oar plan with rami")
 "finish-long" #("ask beni about the stand" "ask fia about choosing" "ask rami about the oars" "ask beni to invite us inside" "go to leat boat workshop" "go to oar stand" "prepare the stand with beni" "check the two oars with rami" "test the lower reach with fia" "clear the reach stick with beni" "compare the oar places with fia" "choose the long oar with fia" "place the long oar low with beni" "lift the long oar with fia" "return the long oar with fia" "finish the long oar plan with rami")})
(setv optional-walkthroughs {"finish-short" #("ask beni about the stand" "ask fia about choosing" "ask rami about the oars" "ask beni to invite us inside" "go to leat boat workshop" "go to oar stand" "prepare the stand with beni" "ask beni about the marker" "check the two oars with rami" "ask fia about the stick" "test the lower reach with fia" "ask beni about the higher place" "clear the reach stick with beni" "compare the oar places with fia" "ask fia about returning" "ask rami about the note" "choose the short oar with fia" "place the short oar low with beni" "lift the short oar with fia" "return the short oar with fia" "finish the short oar plan with rami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
