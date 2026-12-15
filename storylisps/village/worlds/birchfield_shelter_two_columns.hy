"The Day Above the Time"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) glass (v.fact "lime-fold-shelter-timetable-glass") shelter (v.one glass.id "building") road (v.one shelter.id "street") birch (v.fact "birch-walk") anwar (v.one shelter.id "stewards") naji (v.fact "naji-hess") tess (v.fact "tess-lark") wipe (v.fact "lime-fold-shelter-timetable-glass-wipe") schedule "shelter-day-table" weekday "shelter-weekday-column" saturday "shelter-saturday-column" smudge "shelter-glass-mark" date-card "shelter-date-card" note "shelter-meeting-note")
(assert (= "public" (get glass.fields "access")))
(assert (in birch.id (road.targets "joins")))
(assert (shelter.allowed? "manage" anwar.id))
(assert (wipe.allowed? "shift" anwar.id))
(assert (= glass.id (get (v.initial-placement wipe.id) 0)))
(assert (= anwar.id (naji.one "parent")))
(defn table-answer [w]
  (cond (in "check-today" w.story) "The schedule gives 2:15 on other days and 2:50 on Saturday. Tess checked that today is Saturday."
        (in "read-days" w.story) "The schedule gives 2:15 on other days and 2:50 on Saturday. Tess still needs to check which day it is."
        True "The group has not yet read both day headings and times."))
(defn meeting-answer [w] (cond (in "finish-walk" w.story) "Naji walked to Birch Walk and met Tess there; Anwar stayed at the shelter." (in "finish-wait" w.story) "Tess went to Birch Walk. Naji stayed with Anwar at the shelter to wait for the scheduled 2:50 service; Tess agreed to meet at three." True "The group has not completed a meeting plan."))
(defn certainty-answer [w] "The posted time is a schedule, not proof that a bus has arrived or will arrive exactly then.")
(setv story-type (connected-story "The Day Above the Time" road.id
 "On Orchard Bank, Naji and Anwar want to meet Tess on joined Birch Walk. A time behind the shelter's timetable glass is hard to read, and the two visible times belong to different day columns. Today is Saturday. Tess can walk ahead and either meet Naji on Birch Walk now or agree to a later meeting while he waits with Anwar for the scheduled service."
 "Clear and read the glass, match the day to the correct time, then carry out an agreed plan."
 {"finish-walk" #("finish-walk" "Naji walks to Birch Walk and meets Tess now.") "finish-wait" #("finish-wait" "Tess goes ahead and agrees to meet at three while Naji waits with Anwar.")}
 #((Beat "ask-anwar" "ask-anwar" anwar.id
  "Anwar looks after the public Lime Fold Shelter. ‘The example timetable behind the glass has one row for this stop,’ he says. ‘The day headings matter. A mark on the outside makes one heading hard to see, so I can use the shelter wipe and put it back. A posted time is a plan, not proof the bus is here.’"
  "Anwar offered to clear the timetable glass and read the day headings." :pattern "ask ?thing about the timetable")
 (Beat "ask-naji" "ask-naji" naji.id
  "Naji says he and Anwar had planned to meet Tess on Birch Walk. He noticed 2:15 on the posted row and thought that might be the next service, but could not see the heading above it. He is willing to walk along the real joined road or wait with Anwar once they know which column applies."
  "Naji saw 2:15 but has not yet checked its day heading." :pattern "ask ?thing about the meeting" :after #("ask-anwar"))
 (Beat "ask-tess" "ask-tess" tess.id
  "Tess says she can walk to Birch Walk now. Naji can come with her and meet there at once, or she can go ahead and meet him at three if he and Anwar choose to wait. She makes the later offer herself; a timetable cannot promise that another person is willing to wait."
  "Tess offered a meeting now or, by her agreement, at three." :pattern "ask ?thing about birch walk" :after #("ask-naji"))
 (Beat "go-glass" "go-glass" anwar.id
  "Anwar leads the group to the public Timetable Glass inside the shelter. He points to a mark on the outside above the first time. The posted row, day headings, and separate meeting note are here; the shelter's wipe belongs at the glass and he will use it himself. Tess keeps the entrance clear for other people."
  "Anwar brought the group to the glass and identified the outside mark." :pattern "visit the timetable with ?thing" :after #("ask-tess") :reveal #(#(anwar.id glass.id) #(naji.id glass.id) #(tess.id glass.id) #(schedule glass.id) #(weekday schedule) #(saturday schedule) #(smudge glass.id) #(wipe.id glass.id) #(note glass.id) #(date-card tess.id)))
 (Beat "look-mark" "look-mark" naji.id
  "Naji points to 2:15 and 2:50 on the same posted row. The first heading is partly hidden by the mark; the second can be read as Saturday. He says seeing two numbers is not enough to choose one until they can read both headings and know today's day. Anwar reaches for the shelter wipe."
  "Naji distinguished the visible times from their partly hidden headings." :pattern "check the glass mark with ?thing" :after #("go-glass"))
 (Beat "wipe-glass" "wipe-glass" anwar.id
  "Anwar wipes the outside mark from the glass with the shelter's own wipe. The first heading is now clear. He puts the wipe back at Timetable Glass, where it belongs; nobody takes it away or changes the posted sheet. Naji can read the headings and the row from the same place."
  "Anwar cleared the outside mark and returned the shelter wipe." :pattern "wipe the glass with ?thing" :after #("look-mark") :reveal #(#(smudge wipe.id) #(wipe.id glass.id)))
 (Beat "read-days" "read-days" naji.id
  "Naji reads both columns aloud from the glass: ‘Other days, 2:15. Saturday, 2:50.’ The 2:15 is really written on the sheet but belongs to the other day column. Tess points to Saturday above 2:50. The group has read the printed schedule; no one has seen a bus arrive."
  "Naji read 2:15 for other days and 2:50 for Saturday." :pattern "read the day columns with ?thing" :after #("wipe-glass"))
 (Beat "check-today" "check-today" tess.id
  "Tess checks the date on her own small date card and says today is Saturday. Anwar checks the Saturday heading against the 2:50 entry again. Naji changes his first guess: today's posted time is 2:50, not 2:15. The date card supplies today's day; the timetable supplies the scheduled time."
  "Tess named Saturday and the group matched it to 2:50." :pattern "check today with ?thing" :after #("read-days"))
 (Beat "check-join" "check-join" anwar.id
  "Anwar points out that Orchard Bank joins Birch Walk. Tess says she can walk to their chosen meeting place on that joined street. If Naji walks with her now, they can meet there now; if he waits here, she offers to wait for him there until three. Neither plan needs a claim about a bus already arriving."
  "Anwar checked the real joined street and Tess repeated her offer." :pattern "check the joined road with ?thing" :after #("check-today"))
 (Beat "compare-plans" "compare-plans" naji.id
  "Naji compares walking with Tess now against waiting with Anwar for the posted 2:50 service while Tess goes ahead. Tess confirms that a meeting at three is acceptable if they choose to wait. Anwar agrees to remain with Naji. They will write which agreement they make, not just copy a number without a day."
  "Naji compared a meeting now with Tess's agreed later meeting." :pattern "compare the meeting plans with ?thing" :after #("check-join"))
 (Beat "choose-walk" "choose-walk" naji.id
  "Naji chooses to walk with Tess now. She agrees, and Anwar says he will remain at the shelter. Naji writes the current plan on the meeting note: walk together to Birch Walk now. The 2:50 Saturday entry remains visible for other passengers; the group has not claimed a bus arrived."
  "Naji chose to walk with Tess to Birch Walk now." :pattern "choose the walk with ?thing" :after #("compare-plans") :group "choice")
 (Beat "walk-birch" "walk-birch" tess.id
  "Tess and Naji leave the glass together and walk from Orchard Bank to the joined Birch Walk meeting place. Anwar stays at Timetable Glass, and the note stays there too. Naji asks the visitor to follow if they want to see the actual meeting, rather than treating a route named on paper as an arrival."
  "Tess and Naji actually walked to Birch Walk together." :pattern "walk to birch walk with ?thing" :after #("choose-walk") :reveal #(#(tess.id birch.id) #(naji.id birch.id)))
 (Beat "finish-walk" "finish-walk" naji.id
  "On Birch Walk Naji and Tess greet one another at the meeting place. They have completed the walking plan; Anwar remains at the shelter beside the note and the cleared timetable. Naji says reading the correct Saturday column helped them make a choice, even though they did not wait for the service."
  "Naji met Tess on Birch Walk after walking with her." :pattern "finish the walking meeting with ?thing" :after #("walk-birch") :group "ending")
 (Beat "choose-wait" "choose-wait" naji.id
  "Naji chooses to wait with Anwar for the service scheduled at 2:50 on Saturday. Tess confirms she will go ahead and meet him on Birch Walk at three. Anwar writes the agreed day, scheduled time, and meeting time on the separate note. They understand a schedule is not proof of an actual arrival."
  "Naji chose to wait and Tess agreed to a three o'clock meeting." :pattern "choose to wait with ?thing" :after #("compare-plans") :group "choice")
 (Beat "tess-goes" "tess-goes" tess.id
  "Tess walks from Orchard Bank to the joined Birch Walk meeting place. Naji and Anwar remain at the shelter beside the timetable and their note. Tess has agreed to wait until three, but Naji has not arrived there yet. No bus appears or departs during this step."
  "Tess went ahead to Birch Walk while Naji stayed with Anwar." :pattern "send tess ahead with ?thing" :after #("choose-wait") :reveal #(#(tess.id birch.id)))
 (Beat "finish-wait" "finish-wait" naji.id
  "Naji waits with Anwar at the glass. The note says Saturday 2:50 is the posted service and Tess agreed to meet at three on Birch Walk. Tess is already at the meeting place; Naji has not yet joined her, and the group has not observed a bus. The clean glass and shelter wipe remain available here."
  "Naji stayed with Anwar to wait; Tess is on Birch Walk for their later meeting." :pattern "finish the waiting plan with ?thing" :after #("tess-goes") :group "ending")
 (Beat "ask-wipe" "ask-wipe" anwar.id
  "Anwar says the small wipe belongs to the shelter and is kept at Timetable Glass. He may move it as steward to clean the outside, but the visitor is not offered it. Clearing the glass can reveal the printed heading; it cannot change the timetable or make a bus appear."
  "Anwar retained the shelter wipe and limited what cleaning can show." :pattern "ask ?thing about the wipe" :after #("go-glass"))
 (Beat "ask-saturday" "ask-saturday" tess.id
  "Tess shows the date card she used to identify today. She does not use the time printed in the Saturday column as proof of today's date; she checks the day separately. Anwar reads the time only after Tess names the day, so the two pieces of information do different jobs."
  "Tess distinguished today's day from the scheduled time on the timetable." :pattern "ask ?thing about saturday" :after #("check-today"))
 (Beat "ask-later" "ask-later" tess.id
  "Tess says three works for her today if Naji decides to wait. She will go to their Birch Walk meeting place herself. Her offer is for this meeting, not a promise that she will wait indefinitely or that the bus will run exactly to its posted time. Naji thanks her for giving an actual answer."
  "Tess agreed to a specific later meeting if Naji waits." :pattern "ask ?thing about three" :after #("check-join"))
 (Beat "ask-first" "ask-first" naji.id
  "Naji explains why he first noticed 2:15: it was visible on the row even though the heading above it was partly hidden. After Anwar cleared the glass, he could see it belonged to other days. He changes his answer because of the added heading, not because the number itself changed."
  "Naji corrected his first guess after reading the other day heading." :pattern "ask ?thing about the first time" :after #("read-days"))
 (Beat "ask-note" "ask-note" anwar.id
  "Anwar says the note will record the chosen meeting and distinguish a scheduled service from an observed bus. If Naji walks, it will say he and Tess went now. If he waits, it will include Tess's agreement for three and say he remains with Anwar. The timetable remains a separate public sheet."
  "Anwar will record the actual meeting choice and the limit of the schedule." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [road.id shelter.id glass.id birch.id] :cast {anwar.id road.id naji.id road.id tess.id road.id}
 :props {wipe.id None schedule None weekday None saturday None smudge None date-card None note None}
 :local {schedule (Entity "feature" "the posted timetable row" #("timetable" "row") "A posted row with separate day headings and times.") weekday (Entity "feature" "the other day column" #("other day column") "The other day entry reads 2:15 when its heading is clear.") saturday (Entity "feature" "the Saturday column" #("saturday column") "The Saturday entry reads 2:50.") date-card (Entity "feature" "Tess’s date card" #("date card") "Tess’s card says today is Saturday.") smudge (Entity "feature" "the outside mark" #("mark") "A mark partly hiding the first day heading.") note (Entity "feature" "the meeting note" #("note") "A separate note for the chosen meeting plan.")}
 :fixtures [wipe.id schedule weekday saturday smudge date-card note] :open-holders {schedule "on"} :aliases {anwar.id #("anwar") naji.id #("naji") tess.id #("tess")}
 :answers {"what does the timetable say" table-answer "what meeting did they choose" meeting-answer "did the bus arrive" certainty-answer} :village v))
(defclass ShelterDays [story-type]
 (defn description [self item]
  (if (= item note)
   (cond (in "choose-walk" self.story) "The note says Naji and Tess chose to walk together to Birch Walk now."
         (in "choose-wait" self.story) "The note says Saturday 2:50 is the scheduled service, and Tess agreed to meet Naji on Birch Walk at three."
         True "A note ready for the agreed meeting plan.")
   (if (= item weekday)
    (if (in "wipe-glass" self.story) "The clear heading says other days; the entry below it is 2:15." "A mark partly hides the heading above the 2:15 entry.")
    (.description (super) item)))))
(setv story-type ShelterDays entry-room road.id anchor-facts #("lime-fold-shelter-timetable-glass" "lime-fold-shelter-timetable-glass-wipe" "lime-fold-shelter" "orchard-bank" "birch-walk" "anwar-hess" "naji-hess" "tess-lark")
 walkthroughs {"finish-walk" #("ask anwar about the timetable" "ask naji about the meeting" "ask tess about birch walk" "visit the timetable with anwar" "go to lime fold shelter" "go to timetable glass" "check the glass mark with naji" "wipe the glass with anwar" "read the day columns with naji" "check today with tess" "check the joined road with anwar" "compare the meeting plans with naji" "choose the walk with naji" "walk to birch walk with tess" "go to lime fold shelter" "go to orchard bank" "go to birch walk" "finish the walking meeting with naji")
 "finish-wait" #("ask anwar about the timetable" "ask naji about the meeting" "ask tess about birch walk" "visit the timetable with anwar" "go to lime fold shelter" "go to timetable glass" "check the glass mark with naji" "wipe the glass with anwar" "read the day columns with naji" "check today with tess" "check the joined road with anwar" "compare the meeting plans with naji" "choose to wait with naji" "send tess ahead with tess" "finish the waiting plan with naji")})
(setv optional-walkthroughs {"finish-wait" #("ask anwar about the timetable" "ask naji about the meeting" "ask tess about birch walk" "visit the timetable with anwar" "go to lime fold shelter" "go to timetable glass" "ask anwar about the wipe" "check the glass mark with naji" "wipe the glass with anwar" "read the day columns with naji" "ask naji about the first time" "check today with tess" "ask tess about saturday" "check the joined road with anwar" "ask tess about three" "compare the meeting plans with naji" "ask anwar about the note" "choose to wait with naji" "send tess ahead with tess" "finish the waiting plan with naji")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
