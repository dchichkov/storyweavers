"Mika chooses which part of a notice to catch."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) street (village.fact "bell-green") way (village.fact "copper-way") walk (village.fact "pond-walk") hut (village.fact "pond-watch-hut") mika (village.fact "mika-north") ula (village.fact "ula-dunn") ravi (village.fact "ravi-kaur") table "wind-notice-table" board "wind-notice-board" high "wind-high-ledge" time "wind-time-strip" place "wind-place-strip" new-time "wind-new-time-strip" new-place "wind-new-place-strip" note "wind-collection-note")
(assert (in way.id (street.targets "joins")))
(assert (in walk.id (street.targets "joins")))
(assert (= (hut.one "street") street.id))
(assert (= (get hut.fields "access") "public"))
(assert (= (get mika.fields "role") "clerk"))
(assert (= (get ravi.fields "role") "teacher"))
(setv entry-room street.id anchor-facts #("bell-green" "copper-way" "pond-walk" "pond-watch-hut" "mika-north" "ula-dunn" "ravi-kaur"))
(defn outcome [w] (cond (in "time-end" w.story) "Mika caught the time strip; Ula supplied the place again. The original place strip remains on the high ledge for later collection." (in "place-end" w.story) "Mika caught the place strip; Ravi supplied the time again. The original time strip remains on the high ledge for later collection." True "The wind-blown notice has not yet been put together."))
(defn progress [w] (cond (in "time-rewrite" w.story) "The original time and Ula's newly written place are on the notice board." (in "place-rewrite" w.story) "The original place and Ravi's newly written time are on the notice board." (in "catch-time" w.story) "Mika caught the time; the place strip reached the high ledge." (in "catch-place" w.story) "Mika caught the place; the time strip reached the high ledge." True "Both notice strips are still on the table."))
(setv story-type
 (connected-story "One Hand in the Wind" street.id
  "On Bell Green, Mika is setting out a notice for a story meeting at the Pond Watch Hut at four. Ravi wrote the time on one strip; Ula wrote the place on another. A gust lifts both strips toward a high ledge. Ula must hold a box of other papers shut, and Mika can catch one strip before the other lands out of reach. Ravi and Ula can each confirm the part they wrote, so the notice can be put together without anyone climbing for the missing strip."
  "Catch one strip, ask who wrote the other part, and put together the notice honestly."
  {"time-end" #("caught-time" "Mika caught the time and Ula wrote the place again.") "place-end" #("caught-place" "Mika caught the place and Ravi wrote the time again.")}
  #((Beat "heard" "ask-notice" mika.id
      "Mika sets the two separate strips beside a small notice board on Bell Green. Ravi wrote ‘four’ for the meeting time; Ula wrote ‘Pond Watch Hut’ for the place. Ula holds the box of other papers. A gust lifts both loose strips toward a high ledge. Mika reaches for one and asks which is more useful to catch first."
      "A gust lifted the time and place strips at once." :reveal #(#(table street.id) #(board table) #(high street.id) #(time table) #(place table)) :pattern "ask ?thing about the notice")
    (Beat "hear-choice" "ask-choice" ula.id
      "Ula keeps the paper box shut and says she can write the place again if Mika catches the time. Ravi says he can write the time again if Mika catches the place. The other original will land on the high ledge out of reach until someone can collect it safely later. They agree not to climb for it now."
      "Mika can catch one strip and ask who wrote the other to replace it." :after #("heard") :pattern "ask ?thing about the two strips")
    (Beat "catch-time" "catch-time" mika.id
      "Mika catches the time strip. The place strip lands on the high ledge. Ula still holds the box shut, and Ravi helps keep the caught strip flat. Mika has the original ‘four’ but needs Ula to supply the place again. The high strip stays where it is; nobody climbs for it."
      "Mika caught the time; the place strip reached the high ledge." :after #("hear-choice") :group "catch" :reveal #(#(time mika.id) #(place high)) :pattern "catch the time strip with ?thing")
    (Beat "save-time" "save-time" mika.id
      "Mika sets the caught time strip on the small board and puts a hand over its end. 'Four is still here,' Ravi says. Ula can now write the place beside it without having to take the original from Mika. The place strip stays on the high ledge; putting down the time does not bring the other strip back."
      "Mika set the caught time on the board." :after #("catch-time") :reveal #(#(time board)) :pattern "set the caught time on the board with ?thing")
    (Beat "look-place" "look-place" ula.id
      "Ula looks up from the closed box. She can see the place strip on the high ledge, but not all its writing from here. 'I remember what I wrote,' she says. 'Please ask me rather than guessing from the bit you can see.' Mika leaves the strip alone and turns to Ula."
      "Ula offered to confirm the place herself." :after #("catch-time") :pattern "ask ?thing about the high place strip")
    (Beat "check-hut" "check-hut" ravi.id
      "Ravi points across Bell Green toward the Pond Watch Hut. 'That is the hut we chose for the story meeting,' he says. 'The name matters; the green is where we are standing, but it is not the place written for the meeting.' Ula agrees and keeps her hand on the box until the papers are safe."
      "Ravi confirmed the hut rather than the green." :after #("catch-time") :pattern "ask ?thing which hut was chosen")
    (Beat "check-place-copy" "check-place-copy" ula.id
      "Ula points to her fresh place strip. 'I wrote this one after the wind. The one above is the first strip.' Mika reads the new place aloud and Ravi agrees that it names the meeting place. Ula asks Mika to keep a note about the first strip, so no one thinks it has already come down."
      "Ula checked her fresh place strip." :after #("time-rewrite") :pattern "check the new place with ?thing")
    (Beat "ask-place" "ask-place" ula.id
      "Mika asks Ula what place she wrote. Ula says, ‘Pond Watch Hut here on Bell Green. I wrote that strip.’ Ravi checks the hut is the intended place, not merely the nearest building. Ula sets the box down once the other papers are safe and offers to write a separate replacement."
      "Ula confirmed the place she had written." :after #("catch-time") :pattern "ask ?thing to confirm the place")
    (Beat "time-rewrite" "rewrite-place" ula.id
      "Ula writes ‘Pond Watch Hut’ on a fresh strip. Mika places it beside the caught ‘four’ on the small notice board. Ravi reads both back: the story meeting is at the hut at four. The original place strip remains on the high ledge; the new strip is a replacement, not the recovered original."
      "Ula replaced the place strip beside the caught time." :after #("ask-place") :reveal #(#(new-place board) #(time board) #(note table)) :pattern "replace the place strip with ?thing")
    (Beat "time-end" "finish-time" mika.id
      "Mika leaves the put together notice with the caught time and Ula's new place strip. Ravi can read the time and Ula can recognize the place she wrote again. Mika records that the original place strip is still on the high ledge and needs safe collection later. The story meeting can be announced without claiming that strip was recovered."
      "The notice was put together; the original place strip remains on the ledge." :after #("time-rewrite") :reveal #(#(note mika.id)) :pattern "finish the caught time plan with ?thing")
    (Beat "catch-place" "catch-place" mika.id
      "Mika catches the place strip. The time strip lands on the high ledge. Ula keeps the box shut while Ravi helps keep the caught strip flat. Mika has the original ‘Pond Watch Hut’ but needs Ravi to supply the time again. The high strip stays where it is; nobody climbs for it."
      "Mika caught the place; the time strip reached the high ledge." :after #("hear-choice") :group "catch" :reveal #(#(place mika.id) #(time high)) :pattern "catch the place strip with ?thing")
    (Beat "save-place" "save-place" mika.id
      "Mika sets the caught place strip on the small board and puts a hand over its end. 'Pond Watch Hut is still here,' Ula says. Ravi can now write the time beside it without taking the original from Mika. The time strip stays on the high ledge; putting down the place does not bring the other strip back."
      "Mika set the caught place on the board." :after #("catch-place") :reveal #(#(place board)) :pattern "set the caught place on the board with ?thing")
    (Beat "look-time" "look-time" ravi.id
      "Ravi looks at the time strip on the high ledge. He can see the paper, but he cannot read the writing from below. 'I wrote four,' he says. 'Ask me before putting a time on the board; the strip above is too far away to check by looking.' Mika leaves it alone."
      "Ravi offered to confirm the time himself." :after #("catch-place") :pattern "ask ?thing about the high time strip")
    (Beat "check-meeting" "check-meeting" ula.id
      "Ula says the meeting is for stories at the Pond Watch Hut. There may be other things happening on Bell Green, so the place alone would not tell everyone when this meeting begins. Ravi wrote the time for this meeting and can give it again. Mika agrees to ask him."
      "Ula explained why the meeting still needs a time." :after #("catch-place") :pattern "ask ?thing about the story meeting")
    (Beat "check-time-copy" "check-time-copy" ravi.id
      "Ravi points to his fresh time strip. 'I wrote this one after the wind. The one above is the first strip.' Mika reads four aloud and Ula agrees that it is the meeting time. Ravi asks Mika to keep a note about the first strip, so no one thinks it has already come down."
      "Ravi checked his fresh time strip." :after #("place-rewrite") :pattern "check the new time with ?thing")
    (Beat "ask-time" "ask-time" ravi.id
      "Mika asks Ravi what time he wrote. Ravi says, ‘Four. I wrote that strip for the story meeting.’ Ula confirms that the place is still the Pond Watch Hut, not a different meeting. Ravi offers to write the time on a separate replacement while the original stays on the ledge."
      "Ravi confirmed the time he had written." :after #("catch-place") :pattern "ask ?thing to confirm the time")
    (Beat "place-rewrite" "rewrite-time" ravi.id
      "Ravi writes ‘four’ on a fresh strip. Mika places it beside the caught ‘Pond Watch Hut’ on the small notice board. Ula reads both back: the story meeting is at the hut at four. The original time strip remains on the high ledge; the new strip is a replacement, not the recovered original."
      "Ravi replaced the time strip beside the caught place." :after #("ask-time") :reveal #(#(new-time board) #(place board) #(note table)) :pattern "replace the time strip with ?thing")
    (Beat "place-end" "finish-place" mika.id
      "Mika leaves the put together notice with the caught place and Ravi's new time strip. Ula can read the place and Ravi can recognize the time he wrote again. Mika records that the original time strip is still on the high ledge and needs safe collection later. The meeting can be announced without claiming that strip was recovered."
      "The notice was put together; the original time strip remains on the ledge." :after #("place-rewrite") :reveal #(#(note mika.id)) :pattern "finish the caught place plan with ?thing"))
  :rooms [street.id] :cast {mika.id street.id ula.id street.id ravi.id street.id}
  :props {table None board None high None time None place None new-time None new-place None note None}
  :local {table (Entity "feature" "the notice work table" #("table") "A small table on Bell Green for the notice work.") board (Entity "feature" "the small notice board" #("board") "A separate small board for the two meeting details.") high (Entity "feature" "the high ledge" #("high ledge" "ledge") "A ledge out of reach until someone can collect a strip safely later.") time (Entity "item" "Ravi's original time strip" #("time strip") "The original strip Ravi wrote: four.") place (Entity "item" "Ula's original place strip" #("place strip") "The original strip Ula wrote: Pond Watch Hut.") new-time (Entity "item" "Ravi's replacement time strip" #("new time") "A fresh replacement strip Ravi wrote: four.") new-place (Entity "item" "Ula's replacement place strip" #("new place") "A fresh replacement strip Ula wrote: Pond Watch Hut.") note (Entity "item" "the strip collection note" #("collection note" "note") "A note naming the original strip still on the high ledge.")}
  :fixtures [table board high time place new-time new-place note] :open-holders {table "on" board "on" high "on"} :aliases {mika.id #("mika") ula.id #("ula") ravi.id #("ravi")}
  :answers {"what happened to the notice" outcome "which strips are on the notice" progress "where is the original time strip" (fn [w] (at-item w time)) "where is the original place strip" (fn [w] (at-item w place)) "where is the collection note" (fn [w] (at-item w note))} :village village))
(defclass WindNotice [story-type]
 (defn description [self item]
  (if (= item board)
   (cond (in "time-rewrite" self.story) "The board has Ravi's caught time strip and Ula's fresh place strip: the Pond Watch Hut at four." (in "place-rewrite" self.story) "The board has Ula's caught place strip and Ravi's fresh time strip: the Pond Watch Hut at four." True "The small notice board is ready for the meeting's time and place strips.")
   (.description (super) item))))
(setv story-type WindNotice)
(setv walkthroughs {"time-end" #("ask mika about the notice" "ask ula about the two strips" "catch the time strip with mika" "ask ula to confirm the place" "replace the place strip with ula" "finish the caught time plan with mika") "place-end" #("ask mika about the notice" "ask ula about the two strips" "catch the place strip with mika" "ask ravi to confirm the time" "replace the time strip with ravi" "finish the caught place plan with mika")})
(setv optional-walkthroughs {"time-end" #("ask mika about the notice" "ask ula about the two strips" "catch the time strip with mika" "set the caught time on the board with mika" "ask ula about the high place strip" "ask ravi which hut was chosen" "ask ula to confirm the place" "replace the place strip with ula" "check the new place with ula" "finish the caught time plan with mika") "place-end" #("ask mika about the notice" "ask ula about the two strips" "catch the place strip with mika" "set the caught place on the board with mika" "ask ravi about the high time strip" "ask ula about the story meeting" "ask ravi to confirm the time" "replace the time strip with ravi" "check the new time with ravi" "finish the caught place plan with mika")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
