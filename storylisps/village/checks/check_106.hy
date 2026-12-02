"The Seat by the Gate. Aki finds something for Oded to do while everyone waits."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      lodge (village.fact "paddock-lodge")
      hook (village.fact "paddock-lodge-lead-hook")
      loop (village.fact "paddock-lodge-lead-hook-loop")
      trough (village.fact "paddock-lodge-water-trough")
      marker (village.fact "paddock-lodge-water-trough-location-marker")
      seat (village.fact "paddock-lodge-gate-seat")
      pin (village.fact "paddock-lodge-gate-seat-gate-pin")
      card (village.fact "paddock-lodge-kit-route-card")
      cafe (village.fact "cross-piece-cafe")
      tea (village.fact "cross-piece-cafe-tea-tray")
      pio (village.one lodge.id "stewards")
      deniz (village.one cafe.id "stewards")
      hana (village.fact "hana-kish")
      aki (village.fact "aki-kish")
      oded (village.fact "oded-lowe")
      paddock (village.one lodge.id "street")
      cross (village.one cafe.id "street")
      period "spring-morning"
      latch "paddock-gate-latch"
      count-card "oded-entrance-count"
      tray-order "oded-cafe-places")

(assert (= (aki.one "parent") (hana.one "parent") pio.id))
(assert (= (oded.one "parent") deniz.id))
(assert (lodge.allowed? "manage" pio.id))
(assert (cafe.allowed? "manage" deniz.id))
(assert (in cross.id (paddock.targets "joins")))
(for [place [hook trough seat]]
  (assert (= (place.one "building") lodge.id))
  (assert (= (get place.fields "access") "public")))
(assert (= (get seat.fields "setting") "outside"))
(assert (= (tea.one "building") cafe.id))
(assert (= (get tea.fields "access") "public"))
(for [[item holder slot] [[loop hook "shelf"] [marker trough "shelf"] [pin seat "shelf"] [card lodge "hook"]]]
  (assert (= (item.one "owner") lodge.id))
  (assert (= (village.initial-placement item.id) #(holder.id slot)))
  (assert (item.allowed? "shift" pio.id))
  (assert (not (item.allowed? "take" aki.id))))

(defn part-answer [world]
  (cond
    (and (in "hear-oded-make-the-call" world.story)
         (= (.get world.positions oded.id) seat.id)
         (= (.get world.positions count-card) oded.id))
      "Oded called waiting walkers in from the Gate Seat. Hana answered from the path."
    (and (in "let-oded-start-the-table" world.story)
         (= (.get world.positions oded.id) tea.id)
         (= (.get world.positions tray-order) tea.id))
      "Oded asked what each walker noticed and made room for them at the café table."
    True "Oded is still deciding what he wants to do with the walkers."))

(defn sound-answer [world]
  (if (in "test-the-echo" world.story)
    "The trough was too loud. At the Gate Seat you could hear someone answer from the path."
    "You haven't tried calling from beside the trough yet."))

(setv SeatByTheGate
  (connected-story
    "The Seat by the Gate" lodge.id
    "You're Aki Kish. Before Saturday's walk, people will come in dribs and drabs. Hana thinks Oded can wait at the lodge with the card and watch them turn up. Oded heard the word watch and asked if he would get a turn himself. Dad says the first job is to see what you can do from the seat by the gate."
    "Try the lodge and the café as meeting places, and give Oded a real part in the welcome."
    {"hear-oded-make-the-call" #("a-voice-at-the-gate" "Hana comes back the other way and asks Oded to send her through once more. He waits until your dad has looked up, then gives her the call again.")
     "let-oded-start-the-table" #("the-first-question-over-tea" "Hana says she saw the color of the gate pin. Oded makes a place for somebody else's answer, then gives his own. It was the bit of quiet while the water stopped.")}
    #((Beat "leave-room-for-the-leads" "check-the-hook-choice" loop.id
        (+ "Dad lifts the " (loop.attribute "base" period) " loop to show where a lead would hang. "
           "It leaves room to get by, but somebody waiting under it would be facing the wrong way. "
           "Hana tries looking back over her shoulder. “They'd all think I was waiting for my own dog,” she says. Dad puts the loop back.")
        "Pio checked the lead loop and the group ruled out the passage under the hook for greeting people."
        :pattern "check the waiting space below ?thing")
      (Beat "test-the-echo" "try-both-voices" marker.id
        (+ "From below the " (marker.attribute "hue" period) " marker you can hear the trough filling. Hana calls from the gate. "
           "It sounds like the last word is a cough. Out by the gate you can hear the whole of it. "
           "Oded had been turning his back to the water while it was Hana's turn.")
        "Aki compared the loud trough with the Gate Seat and saw why Oded missed part of the call."
        :after #("leave-room-for-the-leads") :reveal #(#(hana.id seat.id)) :pattern "try the call beside ?thing")
      (Beat "leave-the-gate-to-pio" "check-the-gate-pin" pin.id
        (+ "Dad puts the " (pin.attribute "base" period) " pin into the gate latch and presses once to check it. "
           "The seat is outside it. He shows you where a walker can stop without touching the gate. "
           "“You can leave and I can still answer from here,” Oded says, trying the far end of the seat.")
        "Pio secured the latch and left the public seat clear."
        :after #("test-the-echo") :reveal #(#(pin.id latch) #(oded.id seat.id))
        :pattern "watch dad secure the gate with ?thing")
      (Beat "compare-the-meeting-spots" "read-the-route-card" card.id
        "Dad takes the route card down for you. Long Paddock goes round into Cross Piece without crossing back through the gate. If you wait at the café instead, a late walker can come right into the room. Hana points out you can't see the walkers until they're through its door."
        "Pio consulted the route card and compared sight lines from the gate and the café."
        :after #("leave-the-gate-to-pio") :pattern "compare the two meeting places on ?thing")
      (Beat "ask-oded-what-counts" "offer-a-first-turn" oded.id
        "“I could say when to come,” Oded says. “If I have to hold everybody's names and none of them talk to me, that's just holding paper.” He asks whether he would get to say something first at the café as well. You tell him he can have a first turn wherever you stop."
        "Oded asked for an active speaking turn before deciding where to wait."
        :after #("compare-the-meeting-spots") :pattern "ask ?thing what he wants to do")
      (Beat "choose-the-outside-call" "give-the-call-to-oded" oded.id
        "You write one line for Oded to call. He puts the card on his knee before he reads it, and says he wants time for the answer between names. Dad tells him he'll stay at the end of the seat so Oded doesn't have to see to the gate at all. Hana goes up the path to play a late walker."
        "Oded took the call card, Pio supervised and Hana went to test the welcome from the path."
        :after #("ask-oded-what-counts") :group "welcome"
        :reveal #(#(count-card oded.id) #(pio.id seat.id) #(hana.id paddock.id))
        :pattern "offer ?thing the gate call")
      (Beat "hear-oded-make-the-call" "try-the-gate-welcome" seat.id
        "Oded puts out a hand for Hana to wait. When he can see her face, he says her name and tells her where to stand. She gives the answer they tried by the trough, and this time Oded hears all of it. He doesn't look at you to see if he ought to say the next line."
        "Oded led the public gate welcome and Hana answered from the path."
        :after #("choose-the-outside-call") :pattern "try the welcome from ?thing")
      (Beat "walk-to-the-cafe" "offer-the-cafe-turn" oded.id
        "You ask Oded if he'd like people to come one at a time to the tea table. “Could I ask them what they saw on the way?” he says. Hana asks him for the first question while you walk round to Cross Piece. He tries three of them under his breath, then tells you which one to keep."
        "Aki and Hana accompanied Oded to the café to try an active indoor welcome."
        :after #("ask-oded-what-counts") :group "welcome"
        :reveal #(#(oded.id tea.id) #(hana.id cross.id)) :pattern "offer ?thing the cafe welcome")
      (Beat "clear-the-tea-place" "make-space-for-one-answer" deniz.id
        "Deniz sets the hot things out of reach and gives Oded three clean paper places to lay out by the tea tray. He turns one over to make it the listening place. “Nobody has to tell the answer before they're sitting,” he says. Deniz asks him to try it when Hana comes in."
        "Deniz kept the hot drinks and gave Oded the paper places for the café welcome."
        :after #("walk-to-the-cafe") :reveal #(#(tray-order tea.id))
        :pattern "ask ?thing for three places at the tray")
      (Beat "let-oded-start-the-table" "try-the-first-question" tea.id
        "Hana comes in without telling you she's started. Oded asks what she noticed on the way here. He waits until she's sitting in the listening place before he asks the second question. Then he tells Deniz what he heard at the trough, because he's got one of the paper places too."
        "Oded welcomed Hana and took a turn answering over tea."
        :after #("clear-the-tea-place") :reveal #(#(hana.id tea.id)) :pattern "try the first question by ?thing"))
    :rooms [lodge.id hook.id trough.id seat.id paddock.id cross.id cafe.id tea.id]
    :cast {pio.id lodge.id hana.id lodge.id oded.id lodge.id deniz.id cafe.id}
    :props {loop.id None marker.id None pin.id None card.id None latch seat.id count-card None tray-order None}
    :local {latch (Entity "feature" "the gate latch" #("latch") "Only Pio needs to handle the gate pin.")
            count-card (Entity "item" "the gate call card" #("call card") "Say a name, then wait for the answer.")
            tray-order (Entity "item" "the three paper places" #("paper places") "The turned one makes room for a listener.")}
    :aliases {pio.id #("dad" "pio") oded.id #("oded") deniz.id #("deniz") pin.id #("gate pin")}
    :details {lodge.id "The public lodge at 44 Long Paddock lets walkers wait by the gate or inside by the trough."
              seat.id "The gate seat is outside the latch and just far enough from the path for someone to sit."
              cafe.id "The public café at 46 Cross Piece has a table near the tea tray."}
    :fixtures [loop.id marker.id pin.id card.id count-card tray-order]
    :open-holders {latch "in"}
    :answers {"what did oded get to do" part-answer
              "could we hear the call at the trough" sound-answer
              "where is the gate pin" (fn [world] (at-item world pin.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SeatByTheGate
    {"hear-oded-make-the-call" [["What did Oded get to do?" "Oded called waiting walkers in"]
                                ["Could we hear the call at the trough?" "The trough was too loud"]
                                ["Where is the gate pin?" "in the gate latch"]]
     "let-oded-start-the-table" [["What did Oded get to do?" "what each walker noticed"]
                                 ["Could we hear the call at the trough?" "hear someone answer from the path"]
                                 ["Where is the gate pin?" "in the gate latch"]]}))
