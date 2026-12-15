"A Turn on the Map"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village)
      case (village.fact "elm-turn-shelter-map-case")
      marker (village.fact "elm-turn-shelter-map-case-location-marker")
      shelter (village.one case.id "building")
      lise (village.one shelter.id "stewards")
      sid (village.fact "sid-clay")
      elm (village.one shelter.id "street")
      card "map-case-practice-card")
(assert (= "public" (get case.fields "access")))
(assert (= (get (village.initial-placement marker.id) 0) case.id))
(assert (marker.allowed? "shift" lise.id))
(defn plan-answer [w]
 (cond (in "finish-case" w.story) "Lise put the practice card at the Map Case for a reader to follow the turn there."
       (in "finish-carry" w.story) "Lise gave the practice card to the visitor to carry along the turn."
       True "The group has not chosen where to use the practice card."))
(defn marker-answer [w]
 (if (in "check-marker" w.story) "Lise returned the location marker to the Map Case after showing the turn." "The location marker remains at the Map Case."))
(setv story-type
 (connected-story "A Turn on the Map" shelter.id
 "At Elm Turn Shelter, Lise has a question for someone reading the Map Case: is it easier to learn a turn at the case or carry a small copy along the way? She has a practice card and time to try both."
 "Try the turn and choose where the practice card will be used."
 {"finish-case" #("finish-case" "The card stays at the Map Case for the next reader.")
  "finish-carry" #("finish-carry" "The visitor carries the card along the turn.")}
 #((Beat "ask-lise" "ask-lise" lise.id
    "Lise points to the Map Case. ‘The map can show where the road turns, but a reader may want to look again while walking. I have one practice card. We can leave it here for the next reader, or give it to someone to carry.’ She asks you to try the map first, before choosing where the card will be most useful."
    "Lise offered one practice card for a reader at the case or on the road." :pattern "ask ?thing about the map")
   (Beat "check-marker" "check-marker" lise.id
    "Lise turns the location marker toward the map and asks you to find Elm Turn. You follow the road to the place where it joins Maple Drive. She returns the marker to its place at the Map Case. ‘The marker belongs here,’ she says. ‘The card can show the same turn without taking it away.’"
    "Lise showed the turn with the location marker and returned it to the Map Case." :pattern "check the turn with ?thing" :after #("ask-lise"))
   (Beat "make-card" "make-card" lise.id
    "Lise draws a short line on the practice card and adds the turn onto Maple Drive. She asks you to point from the shelter to the turn, then from the turn to the other road. You do it in that order. The card shows only this part of the journey, so a reader will still need the larger map for other places."
    "Lise made a practice card showing the Elm Turn to Maple Drive turn." :pattern "make the practice card with ?thing" :after #("check-marker") :reveal #(#(card shelter.id)))
   (Beat "test-case" "test-case" lise.id
    "You stand beside the case and follow the short line on the card. Lise points to the same turn on the larger map. Here the reader can compare them, but the card will be out of sight after leaving the shelter. Lise asks you to remember that difference when deciding where the card should go."
    "At the case, the card can be compared with the larger map." :pattern "test the card at the case with ?thing" :after #("make-card"))
   (Beat "test-carry" "test-carry" lise.id
    "Lise holds the card while you both look toward the road. She points to the turn again and then back to the card. A person carrying it can check the line away from the case, though the next reader at the shelter would not have it. Lise brings the card back while you decide."
    "A carried card can be checked away from the case but is unavailable to the next reader." :pattern "test carrying the card with ?thing" :after #("test-case"))
   (Beat "ask-sid" "ask-sid" sid.id
    "Sid looks from the Map Case to the road. ‘The turn seems easy from here. I could remember that without carrying a card,’ Sid says. Lise is less sure: the drawing on the map stays still, but a person looking back from the road will see the shelter from another side. Sid agrees to walk out and try it before asking the next reader to rely on memory. Lise takes the practice card so that it can answer the question if they need it."
    "Sid thinks the turn can be remembered; Lise wants to check it from the road." :pattern "ask ?thing about remembering the turn" :after #("test-carry") :reveal #(#(sid.id elm.id)))
   (Beat "try-road" "try-road" sid.id
    "On Elm Turn, Sid points toward Maple Drive without looking at the card. Then Sid turns back toward the shelter and points again, this time at the wrong road. ‘I was holding the picture in my head as though I were still at the case,’ Sid says. Lise asks you to find the shelter first, then trace the road away from it. Sid tries that order and finds the correct turn. The first mistake shows why facing matters; it does not mean that everyone needs the card."
    "Sid first pointed to the wrong road when facing back, then found the turn by starting at the shelter." :pattern "try the turn from the road with ?thing" :after #("ask-sid"))
   (Beat "check-card-road" "check-card-road" sid.id
    "You show Sid the short line on the card. Sid turns the card so the shelter end points back toward the real shelter and follows the line away from it. The turn now matches the road. Lise asks whether the card supplied a new destination. ‘No,’ Sid says, ‘it helped me put the picture the right way around.’ Sid can also use the same starting point without the card after practicing."
    "The card helped Sid turn the drawing by matching its shelter end to the real shelter." :pattern "check the card on the road with ?thing" :after #("try-road"))
   (Beat "return-from-road" "return-from-road" sid.id
    "Sid and Lise walk back to the shelter. Sid no longer says every reader can remember the turn at once; Lise agrees the card is not the only way to learn it. They put the card beside the map while you choose. If it stays here, the next reader can compare it with the map. If you take it, you can check it again on your walk, but the next reader will need the map alone."
    "After the road test, Sid and Lise agree that either use of the card has a cost." :pattern "return to the shelter with ?thing" :after #("check-card-road") :reveal #(#(sid.id shelter.id)))
   (Beat "ask-facing" "ask-facing" sid.id
    "Sid stands on the road facing the shelter, then turns to face the direction of travel. ‘My left hand points somewhere else when I turn around,’ Sid says. Lise suggests naming the starting place before naming a side. They repeat the route from the shelter to Maple Drive. The card's line does not move, but turning the paper to match the road makes the two directions easier to compare."
    "Sid found that facing changes which side a hand points toward." :pattern "ask ?thing about facing" :after #("try-road"))
   (Beat "ask-no-card" "ask-no-card" sid.id
    "You ask Sid to try again without looking at the card. Sid points first to the shelter, follows the road away from it, and names the turn. Lise checks against the card and agrees. ‘I had a second try,’ Sid says. ‘Someone in a hurry might want the card with them anyway.’ This practice helps Sid, but it does not settle the choice for another reader."
    "Sid found the turn without the card after practicing the starting point." :pattern "ask ?thing to try without the card" :after #("check-card-road"))
   (Beat "ask-others" "ask-others" lise.id
    "Lise asks who will arrive at the case next. Nobody knows. Sid suggests leaving the card for that unknown reader; you point out that the person carrying it would have a check on the road now. Lise accepts both points. A useful plan must choose between these readers for today, because there is only one card. She could draw another later, but has not offered a second one for this test."
    "Lise and Sid considered the unknown next reader and the person walking now." :pattern "ask ?thing about the next reader" :after #("return-from-road"))
   (Beat "ask-line" "ask-line" lise.id
    "Lise puts a finger at each end of the practice line. One end represents the shelter; the other continues along Maple Drive. Sid asks whether the line includes every road in the village. ‘No,’ Lise says, ‘only the part we checked.’ She will leave the full map visible in either plan, so the short card is a reminder of this turn and not a replacement for the larger map."
    "Lise explained the two ends and the short route on the card." :pattern "ask ?thing about the short line" :after #("return-from-road"))
   (Beat "ask-position" "ask-position" sid.id
    "Sid tries placing the card across the case, but it covers part of the larger map. Lise moves it to the side, where the line can be seen without hiding the map. Sid agrees that leaving a card for a reader should not make the original harder to use. If the group chooses the road instead, that clear space will remain empty."
    "Sid and Lise found a place beside the case that does not cover the map." :pattern "ask ?thing where the card can sit" :after #("return-from-road"))
   (Beat "ask-memory" "ask-memory" sid.id
    "Sid describes the first try: facing the shelter made the road look different from the map at the case. Lise asks what changed on the second try. Sid names the shelter first and follows the road away from it. The two repeat the explanation slowly enough for a new reader to try. The card can support the same method, but it cannot tell whether a reader has understood without a chance to ask."
    "Sid described using the shelter as the starting point after the first mistake." :pattern "ask ?thing what changed on the second try" :after #("return-from-road"))
   (Beat "ask-offer" "ask-offer" lise.id
    "You ask whether taking the card means taking the Map Case marker too. Lise points out that the marker is part of the public case and stays there. The small card is the separate thing she has offered for this test. She can shift the marker to show the map and return it, but a visitor does not need to remove it to follow the copied line."
    "Lise distinguished the offered card from the Map Case marker." :pattern "ask ?thing about the offer" :after #("return-from-road"))
   (Beat "ask-again" "ask-again" sid.id
    "Sid asks Lise to describe the road from the shelter once more. She names the starting place and follows the line to the turn. Sid adds that the person on the road should find the real shelter before turning the card. They have two ways to explain the same short route: compare it beside the map, or carry the reminder and match it to the place."
    "Sid and Lise practiced explaining the same route at the case and on the road." :pattern "ask ?thing to explain the turn again" :after #("return-from-road"))
   (Beat "choose-case" "choose-case" lise.id
    "You ask Lise to leave the card at the Map Case. She agrees and puts it beside the map, where another reader can compare the two. She does not attach it over the map or move the location marker. The visitor will need to remember the short turn after leaving."
    "Lise chose to leave the practice card beside the map." :pattern "choose the case with ?thing" :after #("return-from-road") :group "plan" :reveal #(#(card case.id)))
   (Beat "finish-case" "finish-case" lise.id
    "Lise reads the card once more from shelter to turn. ‘That is the direction we meant,’ she says. She leaves it at the case for the next reader and asks you to show anyone who needs it how the small line matches the larger map. The marker remains in its own place."
    "The practice card remains at the Map Case for the next reader." :pattern "finish the case plan with ?thing" :after #("choose-case") :group "ending")
   (Beat "choose-carry" "choose-carry" lise.id
    "You ask to carry the card along the turn. Lise agrees and gives it to you. She points out that the next reader at the shelter will have the map and marker but no practice card. You can look at the line on the way and bring it back when you are done."
    "Lise gave the practice card to the visitor to carry." :pattern "choose the road with ?thing" :after #("return-from-road") :group "plan" :reveal #(#(card "pack")))
   (Beat "finish-carry" "finish-carry" lise.id
    "You show Lise the line on the card and point toward the turn. She follows your finger and agrees that the card is facing the right way. You keep it for the walk; the larger map and location marker stay at the shelter for the next reader."
    "The visitor carries the practice card while the map and marker stay at the shelter." :pattern "finish the road plan with ?thing" :after #("choose-carry") :group "ending")
   (Beat "ask-return" "ask-return" lise.id
    "You ask whether the card can come back after a walk. ‘Yes,’ Lise says. ‘Bring it to the case or give it to me. It is a practice card, not a change to the map.’ She points to the place beside the case where a reader can see both."
    "Lise will accept the practice card back after a walk." :pattern "ask ?thing about returning the card" :after #("make-card")))
 :rooms [shelter.id case.id elm.id] :cast {lise.id shelter.id sid.id shelter.id}
 :props {marker.id None card None}
 :local {card (Entity "item" "the practice card" #("card") "A short line shows the turn from Elm Turn onto Maple Drive.")}
 :fixtures [marker.id card] :aliases {lise.id #("lise") sid.id #("sid")}
 :answers {"where is the practice card" plan-answer "where is the location marker" marker-answer "what does the practice card show" (fn [w] (if (in "make-card" w.story) "The card shows the turn from Elm Turn onto Maple Drive." "Lise has not made the card yet."))}
 :village village))
(setv entry-room shelter.id anchor-facts #("elm-turn-shelter-map-case" "elm-turn-shelter-map-case-location-marker" "elm-turn-shelter" "lise-clay" "elm-turn")
 walkthroughs {"finish-case" #("ask lise about the map" "check the turn with lise" "make the practice card with lise" "test the card at the case with lise" "test carrying the card with lise" "ask sid about remembering the turn" "go to elm turn" "try the turn from the road with sid" "check the card on the road with sid" "return to the shelter with sid" "go to elm turn shelter" "choose the case with lise" "finish the case plan with lise")
 "finish-carry" #("ask lise about the map" "check the turn with lise" "make the practice card with lise" "test the card at the case with lise" "test carrying the card with lise" "ask sid about remembering the turn" "go to elm turn" "try the turn from the road with sid" "check the card on the road with sid" "return to the shelter with sid" "go to elm turn shelter" "choose the road with lise" "finish the road plan with lise")})
(setv optional-walkthroughs {"finish-carry" #("ask lise about the map" "check the turn with lise" "make the practice card with lise" "ask lise about returning the card" "test the card at the case with lise" "test carrying the card with lise" "ask sid about remembering the turn" "go to elm turn" "try the turn from the road with sid" "ask sid about facing" "check the card on the road with sid" "ask sid to try without the card" "return to the shelter with sid" "go to elm turn shelter" "ask lise about the next reader" "ask lise about the short line" "ask sid where the card can sit" "ask sid what changed on the second try" "ask lise about the offer" "ask sid to explain the turn again" "choose the road with lise" "finish the road plan with lise")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
