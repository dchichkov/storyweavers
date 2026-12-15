"A paper arrow gives Bina two ways to hear an instruction."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "gravel-bus-shelter-queue-line-location-marker")
      shelter (v.fact "gravel-bus-shelter")
      queue (v.fact "gravel-bus-shelter-queue-line")
      road (v.fact "gravel-cross")
      bina (v.fact "bina-gray")
      nia (v.fact "nia-gray")
      jem (v.fact "jem-nash"))

(assert (and (= (marker.one "owner") shelter.id)
             (= (marker.one "kept-at") queue.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (get marker.fields "state") "ready")))
(assert (and (marker.allowed? "shift" bina.id)
             (marker.allowed? "lend" bina.id)
             (not (marker.allowed? "take" bina.id))))
(assert (and (= (get bina.fields "pronouns") "she")
             (= (get nia.fields "pronouns") "she")
             (= (get jem.fields "pronouns") "they")))
(assert (and (= (get queue.fields "access") "public")
             (= (queue.one "building") shelter.id)
             (in "milk-row" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("gravel-bus-shelter-queue-line-location-marker"
                     "gravel-bus-shelter"
                     "gravel-bus-shelter-queue-line"
                     "gravel-cross"
                     "bina-gray"
                     "nia-gray"
                     "jem-nash")
      card "arrow-test-card"
      stone "arrow-test-stone"
      far "arrow-test-far-end"
      near "arrow-test-near-end"
      display "arrow-test-display"
      stand "arrow-test-stand"
      shelf "arrow-test-shelf")

(defn marker-place [w]
  (at-item w marker.id))

(defn card-place [w]
  (at-item w card))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Bina remembered her promise: Nia can find the words, and Bina will shift the shelter marker herself."
    "Bina has not yet told you what she promised Nia."))

(defn instruction-state [w]
  (cond
    (in "find-words" w.story)
    "Nia means the end near the shelter door, not the end toward the curb. She can say which end she means."
    (in "compare-ends" w.story)
    "The same words led to two ends. Nia has not yet given her new instruction."
    (in "try-far" w.story)
    "Jem took the end of the line to mean the end toward the curb. Nia has not yet shown the other reading."
    True
    "Nia said to move it to the end of the line. It is not yet clear which end she means."))

(defn far-state [w]
  (cond
    (in "test-far" w.story)
    "Jem put the paper at the curb end. Nia tried following it and found herself facing away from the shelter door."
    (in "try-far" w.story)
    "Jem has put the paper at the curb end; Nia has not yet tried following it."
    True
    "Jem has not yet tried the curb end."))

(defn choice-state [w]
  (cond
    (in "near-end" w.story)
    "Bina has left the marker at the door end for now. The paper is on the stand with its arrow showing."
    (in "near-card" w.story)
    "The marker is at the door end and the paper is on the stand with its arrow showing."
    (in "place-near" w.story)
    "The marker is at the door end. The paper has not yet been set on the stand for this plan."
    (in "choose-near" w.story)
    "The door end was chosen, but Bina has not yet moved the marker there."
    (in "shelf-end" w.story)
    "Bina has returned the marker to its shelf. The paper is on the stand with its wait side showing."
    (in "shelf-card" w.story)
    "The marker is back on its shelf and the paper is on the stand with its wait side showing."
    (in "return-marker" w.story)
    "The marker is back on its shelf. The paper has not yet been set on the stand for this plan."
    (in "choose-shelf" w.story)
    "The shelf was chosen, but Bina has not yet returned the marker."
    True
    "No one has chosen where the marker will go."))

(setv story-type
  (connected-story
    "Nia's Two Ends"
    road.id
    "A card skips across Gravel Cross and lands by your shoe. Nia calls, ‘Move it to the end of the line!’ Jem starts toward the curb, while Bina, holding the shelter's green oval marker, looks toward the door. Nia's card has an arrow on one side and WAIT on the other. Catch it before another gust takes it."
    "Try both meanings of Nia's words, then help her and Bina decide what to do with the marker."
    {"near-end" #("marker-at-door" "The marker stays at the door end for now, and the arrow on the stand faces the street.")
     "shelf-end" #("marker-on-shelf" "The marker is back on its shelf, and the wait side of the card faces the street.")}
    #(
      (Beat "catch-card" "catch-card" nia.id
        "You catch the card against your shoe before it can skip into the road. Nia laughs, then holds the stone while you slide the card beneath its edge. An arrow shows above the stone; on the other side is the word WAIT. ‘That's my test card,’ she says. ‘I was trying to show where the line starts.’"
        "The visitor caught Nia's card and set it under the stone."
        :reveal #(#(card stone))
        :pattern "catch the card with ?thing")
      (Beat "try-far" "try-far" jem.id
        "‘The end is over here, isn't it?’ Jem asks. They slide the paper from under the stone and set it at the end toward the curb, arrow pointing away from the shelter. Nia opens her mouth, then stops. Jem steps back to let her see it. The card stays there, held by the edge of the low curb."
        "Jem tried the curb end with the paper."
        :after #("catch-card") :reveal #(#(card far))
        :pattern "try the curb end with ?thing")
      (Beat "test-far" "test-far" nia.id
        "Nia follows the arrow in three small steps. She ends up facing the road, with the shelter door behind her. ‘Oh! I'd be looking for a bus instead of seeing where to stand.’ Jem turns and sees it too. ‘I heard end and chose the one farther out,’ they say. ‘I didn't think to ask which end.’"
        "Nia tested the curb end and found that the arrow faced away from the door."
        :after #("try-far")
        :pattern "follow the arrow with ?thing")
      (Beat "remember-promise" "remember-promise" bina.id
        "Bina rests the green oval in her hand. ‘I promised Nia she could find the words before I moved the marker. I also said I'd shift it myself; it belongs to the shelter.’ Nia gives her a quick nod. ‘You can move my paper,’ she tells you, ‘but let me say what I want it to show.’"
        "Bina remembered her promise to let Nia find the words and to shift the marker herself."
        :after #("catch-card")
        :pattern "hear the promise from ?thing")
      (Beat "show-near" "show-near" nia.id
        "Nia points to the end nearest the shelter door. You bring the card back from the curb and set it there, with its arrow pointing toward the door. Nia follows it again. This time she can see the entrance as she stops. ‘That's the end I meant,’ she says. Jem looks from one end to the other."
        "The visitor moved the card to the door end and Nia tried that reading."
        :after #("test-far") :reveal #(#(card near))
        :pattern "show the door end with ?thing")
      (Beat "compare-ends" "compare-ends" jem.id
        "Jem stands by the curb and points first to their feet, then to the door end. ‘Both are ends,’ they say. ‘I wasn't hearing a different word. I was seeing a different place.’ Nia taps the arrow. She likes the door end because someone following it can see where they are going. Bina waits without moving the marker."
        "Jem compared the two readings without moving the marker."
        :after #("show-near")
        :pattern "compare the ends with ?thing")
      (Beat "find-words" "find-words" nia.id
        "Nia takes a breath. ‘Place the marker at the end nearest the shelter door,’ she says. ‘Not the end by the curb.’ Jem repeats the words and points to the door end. ‘That's much easier to hear.’ Nia smiles. ‘I still get to choose whether we put it there now, don't I?’ Bina says she does."
        "Nia made the intended end clear."
        :after #("compare-ends" "remember-promise")
        :pattern "find clearer words with ?thing")
      (Beat "show-marker" "show-marker" bina.id
        "Bina sets the marker on a small display ledge beside the shelter entrance. Its green face is plain, and its rounded wooden edge catches the soft light. ‘Now we can look at it while we decide,’ she says. Nia keeps the paper at the door end. Jem suggests either using the marker for now or returning it to its shelf."
        "Bina moved the marker from her hand to the display ledge."
        :after #("find-words") :reveal #(#(marker.id display))
        :pattern "view the marker with ?thing")

      (Beat "choose-near" "choose-near" nia.id
        "‘Let's use the door end for now,’ Nia says. She wants someone arriving from the street to see the arrow and then find the marker near the entrance. Jem likes being able to follow the test with their eyes. Bina agrees to make the move herself. The marker is still on the display ledge; the choice has not moved it."
        "Nia chose the door end; the marker remains on the display ledge."
        :after #("show-marker") :group "marker-plan"
        :pattern "choose the door end with ?thing")
      (Beat "place-near" "place-near" bina.id
        "Bina lifts the oval from the display ledge and places it at the door end, where Nia's paper has been resting. The marker sits flat on the low ledge there. ‘Near the door, not near the curb,’ Bina says, looking to Nia. Nia nods and leaves room around the marker so its green face can be seen."
        "Bina moved the marker from the display ledge to the door end."
        :after #("choose-near") :reveal #(#(marker.id near))
        :pattern "set the marker by the door with ?thing")
      (Beat "near-card" "near-card" nia.id
        "Nia asks you to give the card a place of its own. You lift it from beside the marker and set it on the little stand, arrow side facing the street and arrow pointing toward the door. The green oval remains at the door end. Jem follows the arrow with one finger through the air, then stops at the entrance."
        "The visitor moved the arrow card to the stand."
        :after #("place-near") :reveal #(#(card stand))
        :pattern "set the arrow with ?thing")
      (Beat "near-end" "near-end" bina.id
        "Bina stands back with Nia and Jem. From the street, the paper arrow points toward the door, and the green oval can be seen at that end. ‘We'll leave it there for now,’ Bina says. Nia reads her new words once more, slowly. Jem points to the door without having to ask which end she means."
        "Bina left the marker at the door end for now."
        :after #("near-card")
        :pattern "settle the door plan with ?thing")

      (Beat "choose-shelf" "choose-shelf" nia.id
        "Nia looks at the open street and then at the marker. ‘We know which end I mean now. Could we wait before using it?’ She wants to try her words with the paper first. Jem likes that idea; Bina can return the marker and Nia can still show where the line begins. The marker remains on the display ledge."
        "Nia chose to wait and return the marker; it is still on the display ledge."
        :after #("show-marker") :group "marker-plan"
        :pattern "choose to wait with ?thing")
      (Beat "return-marker" "return-marker" bina.id
        "Bina picks up the oval from the display ledge and carries it inside to the Queue Line. She returns it to the high keeper shelf, then comes back out to Nia and Jem. The display ledge is empty. ‘There,’ she says. ‘We can use your paper while we find out whether your new words are clear.’"
        "Bina returned the marker from the display ledge to its keeper shelf."
        :after #("choose-shelf") :reveal #(#(marker.id shelf))
        :pattern "return the marker with ?thing")
      (Beat "shelf-card" "shelf-card" nia.id
        "Nia turns the card over so WAIT shows. At her request, you lift it from the door end and set it on the little stand, with the word facing the street. ‘I'll use my words as well,’ she says. Jem reads the card, then asks where to wait. Nia points to the end nearest the shelter door."
        "The visitor moved the card to the stand with WAIT showing."
        :after #("return-marker") :reveal #(#(card stand))
        :pattern "set the wait card with ?thing")
      (Beat "shelf-end" "shelf-end" nia.id
        "Jem walks up from the street once more. Nia says, ‘Please wait at the end nearest the shelter door.’ Jem goes there and turns to her. ‘That time I knew which end you wanted.’ Nia gives the stand a pleased tap. Inside, the marker stays on its shelf; the paper can do the talking for now."
        "Nia used her clearer words while the marker remained on its shelf."
        :after #("shelf-card")
        :pattern "settle the waiting plan with ?thing")

      (Beat "nia-promise" "nia-promise" nia.id
        "‘I asked Bina not to do it straight away,’ Nia says. ‘Sometimes I know what I mean but my words come out too short.’ She folds one corner of her sleeve between her fingers. ‘I wanted time to try saying it again, not time for someone to guess for me.’ Bina gives her a small, quick smile."
        "Nia explained why she wanted time to find her words."
        :after #("remember-promise")
        :pattern "ask ?thing why words matter")
      (Beat "jem-mistake" "jem-mistake" jem.id
        "Jem touches the back of their neck. ‘I thought the end was the bit most distant from the shelter. That's a good end if you're counting from the door, but it wasn't the end Nia wanted.’ They smile at her. ‘Next time I'll ask which way you're counting before I move the paper.’ Nia grins back."
        "Jem described their earlier reading of the instruction."
        :after #("test-far")
        :pattern "hear the mistake from ?thing")
      (Beat "bina-wood" "bina-wood" bina.id
        "‘It's wood, with a plain green face,’ Bina says of the marker. ‘The round edge feels good in the hand, and it's light enough for me to carry easily.’ She likes that the face can be seen without a lot of writing. ‘The shape doesn't tell anyone which end Nia means, though. We need her words for that.’"
        "Bina described the marker and the limits of its plain face."
        :after #("remember-promise")
        :pattern "ask ?thing about the green oval")
      (Beat "nia-card" "nia-card" nia.id
        "‘The arrow was my first idea,’ Nia says. ‘Then I wrote WAIT on the back in case I wanted people to stop and listen instead.’ She holds up one finger. ‘It's one card, not two. If I turn it over, the arrow is on the other side.’ She asks you to handle the paper by its edges."
        "Nia explained the two sides of her test card."
        :after #("catch-card")
        :pattern "ask ?thing about the card")
      (Beat "jem-line" "jem-line" jem.id
        "‘I like a line when I can see where it begins,’ Jem says. ‘I don't like standing in the way while I work it out.’ They point toward the shelter entrance rather than stepping into the road. ‘A word and a place together help me. An arrow on its own can point somewhere I didn't expect.’"
        "Jem explained what helps them find a waiting place."
        :after #("compare-ends")
        :pattern "ask ?thing about finding a place")
    )
    :rooms [road.id shelter.id queue.id]
    :cast {bina.id road.id nia.id road.id jem.id road.id}
    :props {marker.id bina.id
            card road.id stone road.id far road.id near road.id
            display road.id stand road.id shelf queue.id}
    :local {
      card (Entity "feature" "the test card" #("card" "paper")
             "Nia's card has an arrow on one side and WAIT on the other.")
      stone (Entity "feature" "the small stone" #("stone")
              "A small stone can hold the edge of the card.")
      far (Entity "feature" "the curb end" #("curb end")
            "The end farther from the shelter door, beside the curb.")
      near (Entity "feature" "the door end" #("door end")
             "The end nearest the shelter door has a low ledge.")
      display (Entity "feature" "the display ledge" #("display ledge")
                "A little ledge outside the shelter entrance.")
      stand (Entity "feature" "the card stand" #("stand" "card stand")
              "A small stand faces the street and can hold Nia's card.")
      shelf (Entity "feature" "the keeper shelf" #("shelf" "keeper shelf")
              "The high shelf at the Queue Line is for the keeper.")
    }
    :fixtures [marker.id card stone far near display stand shelf]
    :open-holders {stone "on" far "on" near "on" display "on" stand "on"}
    :aliases {bina.id #("bina") nia.id #("nia") jem.id #("jem")
              marker.id #("marker" "oval" "green marker")}
    :details {road.id "Gravel Cross is paved, with a low curb and a shelter entrance beside the street."
              shelter.id "The public shelter has a wide window and a low front step."
              queue.id "The Queue Line is inside the shelter. Its keeper shelf is high."}
    :answers {
      "where is the marker" marker-place
      "where is the card" card-place
      "what did bina promise" promise-state
      "what does the instruction mean" instruction-state
      "what happened at the curb end" far-state
      "what has been chosen" choice-state}
    :village v))

(setv common #("catch the card with nia"
               "try the curb end with jem"
               "follow the arrow with nia"
               "hear the promise from bina"
               "show the door end with nia"
               "compare the ends with jem"
               "find clearer words with nia"
               "view the marker with bina"))

(setv walkthroughs
  {"near-end" (+ common #("choose the door end with nia"
                           "set the marker by the door with bina"
                           "set the arrow with nia"
                           "settle the door plan with bina"))
   "shelf-end" (+ common #("choose to wait with nia"
                            "return the marker with bina"
                            "set the wait card with nia"
                            "settle the waiting plan with nia"))})

(setv optional-walkthroughs
  {"near-end" (+ common #("ask nia why words matter"
                           "hear the mistake from jem"
                           "ask bina about the green oval"
                           "ask nia about the card"
                           "ask jem about finding a place"
                           "choose the door end with nia"
                           "set the marker by the door with bina"
                           "set the arrow with nia"
                           "settle the door plan with bina"))
   "shelf-end" (+ common #("ask nia why words matter"
                            "hear the mistake from jem"
                            "ask bina about the green oval"
                            "ask nia about the card"
                            "ask jem about finding a place"
                            "choose to wait with nia"
                            "return the marker with bina"
                            "set the wait card with nia"
                            "settle the waiting plan with nia"))})
