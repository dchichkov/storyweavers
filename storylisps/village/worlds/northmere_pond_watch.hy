"Aled and Luka make a record of Pond's movements."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) fish (village.fact "northmere-pond") aled (village.fact "aled-pond") luka (village.fact "luka-pond") spoon (village.fact "northmere-pond-food-spoon") home (village.one fish.id "home") street (village.one home.id "street") beads (village.fact "luka-pond-tally-beads") card "pond-watch-card" cross "pond-cross-card" look "pond-look-card")
(assert (= (get fish.fields "species") "fish"))
(assert (= (fish.one "owner") aled.id))
(assert (= (spoon.one "owner") aled.id))
(assert (in fish.id (spoon.targets "used-with")))
(assert (= (beads.one "owner") luka.id))
(assert (beads.allowed? "lend" luka.id))
(assert (in luka.id (aled.targets "child")))
(setv entry-room street.id anchor-facts #("northmere-pond" "aled-pond" "luka-pond" "northmere-pond-food-spoon" "luka-pond-tally-beads" "northmere-27-basin-edge" "basin-edge"))
(defn result [w] (cond (in "cross-finished" w.story) "Luka recorded four crossings during one watch. That number does not say where Pond was at three other times." (in "look-finished" w.story) "Luka recorded Pond at the front on two of three looks. Those looks do not count all the crossings." True "Luka has not yet made a record of Pond's movements."))
(defn method [w] (cond (in "choose-cross" w.story) "Aled and Luka will watch for crossings during one minute." (in "choose-look" w.story) "Aled and Luka will make three separate looks at the front of the tank." True "Aled and Luka have not chosen which question to answer."))
(setv story-type
 (connected-story "Pond at the Front" street.id
  "On Basin Edge, Aled comes out of his home with Luka. Luka has drawn Pond, their fish, and wants to say how often it goes to the front of the tank. Aled says two different questions can sound alike. They have time for one careful record before Aled leaves for his round. Pond stays inside; Aled and Luka can look and return with what they saw."
  "Help Luka choose a question, make a record, and say what the record can tell him."
  {"cross-finished" #("crossing-record" "A minute of crossings is recorded.") "look-finished" #("three-looks" "Three separate looks are recorded.")}
  #((Beat "heard" "ask-drawing" luka.id
      "Luka shows you his drawing. ‘I said Pond is always at the front. Dad says he saw Pond behind the weed.’ Aled does not want to tell him the answer without looking. ‘We can watch for crossings, or look at three separate times. They answer different questions.’ Luka offers to use his own tally beads, if Aled will help him keep place."
      "Luka wants to find out where Pond goes." :pattern "ask ?thing about the drawing")
    (Beat "heard-aled" "ask-record" aled.id
      "Aled points toward the house. ‘Pond is a fish and lives in its tank inside. Luka and I can look quietly and bring the record out. We won't take the tank into the street or feed Pond to make it move.’ Luka says he wants the record to show what they actually see, even if it changes his claim."
      "Aled and Luka will observe Pond inside and report back." :after #("heard") :pattern "ask ?thing about the record")
    (Beat "detail-question" "detail-question" luka.id
      "Luka holds up his drawing. “I wanted to know whether Pond stays near the front. Then I started talking about how often it crossed.” Aled says those are different questions. A look can answer where Pond is at that moment; a watch can count trips over a line. Luka turns the page to leave room for whichever answer they choose."
      "Aled and Luka discussed question." :after #("heard-aled") :pattern "ask ?thing what he wants to know")
    (Beat "detail-place" "detail-place" aled.id
      "Aled says Pond lives in the tank in their home, with a place behind the weed as well as the open front. Luka points to the weed in his drawing. “I left that out,” he says, and adds it. Aled says there is no need to move anything in the tank to see what Pond chooses to do."
      "Aled and Luka discussed place." :after #("heard-aled") :pattern "ask ?thing about the tank")
    (Beat "detail-claim" "detail-claim" luka.id
      "“I said always because Pond was at the front when I looked yesterday,” Luka says. Aled asks if one look shows the whole day. Luka laughs and draws a little space beside the word. He can change the claim after they make a record, without pretending the first drawing was a record too."
      "Aled and Luka discussed claim." :after #("heard-aled") :pattern "ask ?thing about always")
    (Beat "detail-beads" "detail-beads" luka.id
      "Luka shows his own tally beads. He can slide one bead for each crossing, or use three beads to keep place during three looks. He gives Aled permission to hold them while they check. Aled promises to hand them straight back; Luka has not given them away."
      "Aled and Luka discussed beads." :after #("heard-aled") :pattern "ask ?thing about the beads")
    (Beat "detail-line" "detail-line" aled.id
      "Aled draws a line on a paper sketch of the front of the tank. They can agree which line they mean before counting. “If Pond stays on the line, that is not another crossing,” Luka says. Aled agrees to count each complete trip across the line, not each moment nearby."
      "Aled and Luka discussed line." :after #("heard-aled") :pattern "ask ?thing about the line")
    (Beat "detail-time" "detail-time" aled.id
      "Aled has time for one minute of watching before his round. A count from that minute will not describe the whole day. Luka says a short watch is still useful if they write down when it begins and ends. Aled agrees; the limit belongs beside the number, not hidden on another page."
      "Aled and Luka discussed time." :after #("heard-aled") :pattern "ask ?thing about the minute")
    (Beat "detail-looks" "detail-looks" luka.id
      "Luka suggests three looks, with a short wait between each. At each look they can mark whether Pond is at the front. Aled says the record will not show all the movement between those moments. Luka puts three spaces on his page so each answer has a place."
      "Aled and Luka discussed looks." :after #("heard-aled") :pattern "ask ?thing about separate looks")
    (Beat "detail-food" "detail-food" aled.id
      "Aled owns Pond’s food spoon and keeps it inside. He feeds Pond as part of its care; he will not use food to draw it to the front for this test. Luka says a fish coming for food would answer a different question. They leave the spoon where Aled keeps it."
      "Aled and Luka discussed food." :after #("heard-aled") :pattern "ask ?thing about the food")
    (Beat "detail-quiet" "detail-quiet" luka.id
      "Luka says they can stand still and speak softly. Aled agrees that they should not tap on the tank or move the weed to make Pond easier to see. If they cannot see it at a look, they will write what they could see rather than guess where it went."
      "Aled and Luka discussed quiet." :after #("heard-aled") :pattern "ask ?thing how to watch")
    (Beat "detail-later" "detail-later" aled.id
      "Aled says a second watch on another day could give another small record. It would not turn the first minute into a whole day. Luka suggests keeping the two dates apart on the page so that they can compare them without adding different things together."
      "Aled and Luka discussed later." :after #("heard-aled") :pattern "ask ?thing about another day")
    (Beat "detail-two" "detail-two" luka.id
      "Luka wants both answers, but Aled must leave for his round and there is only time for one method today. Luka asks whether they can choose the other one another time. Aled says yes, if they have time and Pond can be left in its usual place. The missing record will stay missing today."
      "Aled and Luka discussed two." :after #("heard-aled") :pattern "ask ?thing about two questions")
    (Beat "detail-mistake" "detail-mistake" aled.id
      "Aled asks what they should do if they lose count. Luka suggests starting the count again instead of guessing a number. For separate looks they can leave a mark unclear and say so. Aled says he would rather bring back a small honest record than a neat one they cannot explain."
      "Aled and Luka discussed mistake." :after #("heard-aled") :pattern "ask ?thing about a wrong mark")
    (Beat "detail-drawing" "detail-drawing" luka.id
      "The drawing has a front line and the weed now. Luka points out that his drawing is a picture, not the tank; it helps him describe where he looked but does not show everything Pond did. Aled says the card should carry the actual result, next to the picture."
      "Aled and Luka discussed drawing." :after #("heard-aled") :pattern "ask ?thing about the drawing again")
    (Beat "detail-sharing" "detail-sharing" luka.id
      "Luka wants to show Irma, after Aled leaves. Aled asks him to read the question as well as the number, so Irma can tell what the marks mean. Luka says he will leave the drawing and the record together. Irma does not need to have watched to understand the limit."
      "Aled and Luka discussed sharing." :after #("heard-aled") :pattern "ask ?thing who will see the card")
    (Beat "detail-choice" "detail-choice" aled.id
      "Aled asks which answer Luka would like to show Irma today. “How many times did Pond cross in one minute?” needs the continuous watch. “Was Pond at the front when we looked?” needs the three separate looks. Luka can pick either; neither proves where Pond is all day."
      "Aled and Luka discussed choice." :after #("heard-aled") :pattern "ask ?thing how to choose")
    (Beat "detail-return" "detail-return" luka.id
      "Luka wants his beads back after the count. Aled repeats the plan: he will hold them only while they watch and then hand them to Luka. The paper card will stay with the drawing. Luka agrees and makes space beside the picture for whichever record they bring back."
      "Aled and Luka discussed return." :after #("heard-aled") :pattern "ask ?thing about the beads afterwards")
    (Beat "choose-cross" "choose-cross" luka.id
      "Luka chooses to count each time Pond crosses a line at the front during one minute. Aled draws a line on a separate paper tank, not on the glass. Luka gives Aled the beads with permission. They go inside together and start only when both can see the line. They will miss what happens before and after the minute."
      "Luka chose a one-minute count of crossings." :after #("heard-aled") :group "method" :reveal #(#(card luka.id) #(beads.id aled.id)) :pattern "choose crossings with ?thing")
    (Beat "cross-watch" "watch-cross" aled.id
      "Aled and Luka return. ‘Four,’ Luka says. ‘Pond went across the line four times while we watched.’ Aled asks whether that means the fish stayed at the front. Luka shakes his head: ‘No. It had to leave before it could cross again.’ They put four marks on a card and keep the one-minute limit beside the number."
      "Four crossings were observed in one minute." :after #("choose-cross") :reveal #(#(cross street.id)) :pattern "hear the crossings from ?thing")
    (Beat "cross-check" "check-cross" luka.id
      "Luka reads the card: ‘Four crossings in one minute.’ Aled asks what happened on the next minute. ‘We didn't watch,’ Luka says, and adds the time beside the marks. The beads are his, and Aled hands them back. The card tells a small true story instead of claiming Pond is always at the front."
      "The crossing card names the minute and its limit." :after #("cross-watch") :reveal #(#(beads.id luka.id)) :pattern "check the crossing card with ?thing")
    (Beat "cross-finished" "finish-cross" luka.id
      "Luka puts the crossing card beside his drawing. ‘I can say what happened during that minute,’ he says. ‘I can't say it always happens.’ Aled has enough time to leave for his round. The three separate looks remain undone, but Luka has a record he can explain."
      "Luka kept the crossing record with his drawing." :after #("cross-check") :reveal #(#(cross luka.id)) :pattern "finish the crossing record with ?thing")
    (Beat "choose-look" "choose-look" luka.id
      "Luka chooses three separate looks. Each time, Aled will ask whether Pond is at the front at that moment. Luka lends Aled his beads to keep their place. They will not count every trip between looks; this record can say how many looks found Pond at the front."
      "Luka chose three separate looks." :after #("heard-aled") :group "method" :reveal #(#(card luka.id) #(beads.id aled.id)) :pattern "choose three looks with ?thing")
    (Beat "look-watch" "hear-looks" aled.id
      "Aled and Luka return after their three looks. Luka holds up two fingers. ‘At the front for the first and third. Behind the weed on the second.’ Aled asks if that means exactly two crossings. Luka says no: they did not watch between looks. They mark yes, no, yes on their card."
      "Pond was at the front on two of three separate looks." :after #("choose-look") :reveal #(#(look street.id)) :pattern "hear the three looks from ?thing")
    (Beat "look-check" "check-looks" luka.id
      "Luka points to the middle mark. ‘That is the time behind the weed. It was not at the front for every look.’ Aled gives back Luka's beads and asks what happened between looks. ‘We don't know,’ Luka says. He adds three small spaces to the card so no one reads the marks as three crossings."
      "The three-look card does not claim to count crossings." :after #("look-watch") :reveal #(#(beads.id luka.id)) :pattern "check the look card with ?thing")
    (Beat "look-finished" "finish-look" luka.id
      "Luka puts the three-look card beside his drawing. He changes ‘always at the front’ to ‘at the front on two of our three looks.’ Aled leaves for his round. The minute of crossings remains uncounted, but Luka has a clear answer to the question he chose."
      "Luka kept the three-look record with his drawing." :after #("look-check") :reveal #(#(look luka.id)) :pattern "finish the look record with ?thing"))
  :rooms [street.id] :cast {aled.id street.id luka.id street.id}
  :props {beads.id luka.id card None cross None look None}
  :local {card (Entity "item" "the drawing of Pond" #("drawing") "Luka's drawing of the fish and its tank.") cross (Entity "item" "the crossing card" #("crossing card") "Four marks show crossings seen in one minute.") look (Entity "item" "the look card" #("look card") "Three marks show the results of three separate looks.")}
  :fixtures [beads.id card cross look] :aliases {aled.id #("aled") luka.id #("luka")}
  :answers {"what did luka find" result "what did luka choose" method "where is the crossing card" (fn [w] (at-item w cross)) "where is the look card" (fn [w] (at-item w look))} :village village))
(setv walkthroughs {"cross-finished" #("ask luka about the drawing" "ask aled about the record" "choose crossings with luka" "hear the crossings from aled" "check the crossing card with luka" "finish the crossing record with luka") "look-finished" #("ask luka about the drawing" "ask aled about the record" "choose three looks with luka" "hear the three looks from aled" "check the look card with luka" "finish the look record with luka")})
(setv optional-walkthroughs {"look-finished" #("ask luka about the drawing" "ask aled about the record" "ask luka what he wants to know" "ask aled about the tank" "ask luka about always" "ask luka about the beads" "ask aled about the line" "ask aled about the minute" "ask luka about separate looks" "ask aled about the food" "ask luka how to watch" "ask aled about another day" "ask luka about two questions" "ask aled about a wrong mark" "ask luka about the drawing again" "ask luka who will see the card" "ask aled how to choose" "ask luka about the beads afterwards" "choose three looks with luka" "hear the three looks from aled" "check the look card with luka" "finish the look record with luka")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
