"A sound game beside the Maple First Aid Room."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slate (v.fact "maple-first-aid-room-kit-booking-slate")
      room (v.fact "maple-first-aid-room")
      road (v.fact "maple-drive")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park")
      lise (v.fact "lise-clay"))

(assert (and (= (slate.one "owner") room.id)
             (= (slate.attribute "base") "stone")))
(assert (and (slate.allowed? "shift" sami.id)
             (slate.allowed? "lend" sami.id)))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (room.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (< (get tao.fields "age") (get sami.fields "age"))
             (< (get tao.fields "age") (get lise.fields "age"))))

(setv entry-room road.id
      anchor-facts #("maple-first-aid-room-kit-booking-slate"
                     "maple-first-aid-room" "maple-drive"
                     "sami-park" "tao-park" "lise-clay")
      table "slate-sound-table"
      tray "slate-sound-tray"
      hook "slate-sound-hook"
      block "slate-sound-block")

(defn slate-place [w]
  (at-item w slate.id))

(defn sound-state [w]
  (cond
    (in "correct-count" w.story)
      "Sami tapped the slate twice and the block once. Tao caught his mistake about the count."
    (in "make-sounds" w.story)
      "Sami tapped the slate twice and the block once, then said he had tapped the slate three times."
    True
      "Sami has not made the three sounds for the game yet."))

(defn lise-role [w]
  (cond
    (in "answer-call" w.story)
      "Lise is calling the second half of the round. The visitor has answered her call on the block."
    (in "change-role" w.story)
      "Lise has turned back and is calling the second half of the round."
    (in "listen-away" w.story)
      "Lise is facing away and listening to the first half of the round."
    True
      "Lise has offered to listen without looking for the first half of the round."))

(defn count-state [w]
  (cond
    (in "correct-count" w.story)
      "Tao pointed out that the last sound was different. Sami agreed that he had counted too quickly."
    (in "make-sounds" w.story)
      "Sami said all three taps were on the slate. Tao has not corrected him yet."
    True
      "There has not been a count to correct yet."))

(defn choice-state [w]
  (cond
    (in "return-slate" w.story)
      "Sami has returned the slate to its hook in the room."
    (in "place-tray" w.story)
      "Sami has placed the slate on the tray outside."
    (in "choose-hook" w.story)
      "Tao has chosen the hook, but Sami has not returned the slate yet."
    (in "choose-tray" w.story)
      "Tao has chosen the tray, but Sami has not moved the slate there yet."
    True
      "Tao has not chosen where the slate will go after the game."))

(defn game-state [w]
  (cond
    (in "answer-call" w.story)
      "The visitor answered Lise's call with a tap on the wooden block."
    (in "change-role" w.story)
      "Lise has called for a tap on wood; the visitor has not answered yet."
    (in "guess-sound" w.story)
      "Lise named the last sound as wood while she was still facing away."
    (in "make-sounds" w.story)
      "The three taps have sounded, but Lise has not named the last one yet."
    True
      "The round has not reached the three taps yet."))

(setv story-type
  (connected-story
    "Tao Hears the Third Tap"
    road.id
    "The cream slate slips in Sami's hand and gives a little stone squeak against his ring. He catches it before it falls. Outside the Maple First Aid Room, Tao has set a wooden block on a small table, and Lise has an idea for a sound game. She wants to hear the first half without watching. Sami has brought the booking slate out from its hook for a short while."
    "Help the three players finish their sound round and decide where Sami should shift the slate."
    {"tray-end" #("slate-outside" "The slate rests on the tray outside, where Sami can keep it in sight.")
     "hook-end" #("slate-returned" "The slate rests on its hook inside the First Aid Room.")}
    #(
      (Beat "notice-block" "notice-block" tao.id
        "Tao catches the block before it can roll off the table. ‘That was nearly two things on the ground,’ he says, looking at Sami's hand. The block has a flat face and a rounded edge, and it makes a dry little knock when Tao tests it. Lise smiles. ‘I want a turn at guessing without watching. Give me sounds, not signs.’"
        "Tao presented the block and Lise proposed listening."
        :pattern "notice the block with ?thing")

      (Beat "set-slate" "set-slate" sami.id
        "Sami lays the slate flat on the table beside the block. Its cream stone face is plain and cool in the soft light. ‘The room keeps this for booking records,’ he says. ‘I can shift it, and I'll see to it when we're done.’ He gives it a small space of its own, clear of the edge. Tao draws his hands back and waits."
        "Sami shifted the booking slate from his hand to the table."
        :after #("notice-block")
        :reveal #(#(slate.id table))
        :pattern "ask ?thing to set the slate")

      (Beat "listen-away" "listen-away" lise.id
        "Lise turns her back to the table and folds her arms. ‘No signs behind me, please. I want to hear what you do.’ The street is quiet enough for the scrape of Sami's boot and the leaves at the curb. Tao starts to speak, then closes his mouth. Sami holds his hand above the two things, ready to make a short pattern."
        "Lise began the listening half with her back turned."
        :after #("set-slate")
        :pattern "invite ?thing to listen")

      (Beat "make-sounds" "make-sounds" sami.id
        "Sami taps the slate twice with a fingertip: tick, tick. Then he taps the wooden block once: knock. Lise keeps facing the street. ‘Three on the slate,’ Sami says in a lively voice, lowering his hand. Tao's head comes up at once. The last sound was shorter and softer than the first two, though all three came from the table behind Lise."
        "Sami made two taps on stone and one on wood, then gave the wrong count."
        :after #("listen-away")
        :pattern "ask ?thing to make the sounds")

      (Beat "correct-count" "correct-count" tao.id
        "‘Not three the same,’ Tao says. ‘The last one sounded different. Don't tell Lise what you touched!’ Sami looks at the block and then at his finger. ‘You're right. I counted too fast.’ Lise laughs without turning. ‘I'm glad someone was listening with me.’ Sami leaves both things where they are, and Tao lets her have the next word."
        "Tao corrected Sami without naming the last surface to Lise."
        :after #("make-sounds")
        :pattern "hear the correction from ?thing")

      (Beat "guess-sound" "guess-sound" lise.id
        "‘The last one was wood,’ Lise says. ‘The first two rang a little. The last one went knock.’ Sami tells her she has it, and Tao taps his own knee quietly, pleased. Lise still faces away; she heard the taps and the talk but did not see Sami's hand. She asks whether the visitor would like a part in the rest of the round."
        "Lise identified the last tap as wood without seeing it."
        :after #("correct-count")
        :pattern "ask ?thing to name the last sound")

      (Beat "change-role" "change-role" lise.id
        "Halfway through the round, Lise turns back to the table. ‘Now I'll call, and you make the sound,’ she tells you. She can see the block and slate again. ‘One tap on the wood, please. Don't move either thing.’ Sami steps aside so your hand can reach the block, while Tao waits to hear whether the answer matches her call."
        "Lise changed from listening without looking to calling the next sound."
        :after #("guess-sound")
        :pattern "change the role with ?thing")

      (Beat "answer-call" "answer-call" block
        "You tap the wooden block once. Knock. Lise nods, and Tao gives a quick ‘Yes!’ Sami lifts his finger as if to add another sound, then stops himself. ‘One was the call,’ he says. The block stays on the table beside the slate. Lise likes being the one to set a sound as much as she liked listening for one."
        "The visitor answered Lise's call with one tap on the block."
        :after #("change-role")
        :pattern "answer the call on ?thing")

      (Beat "choose-tray" "choose-tray" tao.id
        "Tao points to the shallow tray beside the table. ‘Could the slate stay out here for a little? I want to show Lise how different the two sounds are when we can all see.’ Sami says the tray is a good place for that, and he will move it himself. For now the slate is still flat on the table; nobody has shifted it."
        "Tao chose the outside tray; the slate remains on the table."
        :after #("answer-call") :group "slate-destination"
        :pattern "choose the outside tray with ?thing")

      (Beat "place-tray" "place-tray" sami.id
        "At your request, Sami lifts the slate with both hands and sets it flat on the tray. Its rounded edge clears the lip. The wooden block remains on the table, with a little space where the slate had been. ‘There,’ Sami says. Tao leans in to see both surfaces at once, and Lise stands beside him rather than turning away again."
        "Sami shifted the slate from the table onto the outside tray."
        :after #("choose-tray")
        :reveal #(#(slate.id tray))
        :pattern "guide ?thing to the outside tray")

      (Beat "tray-test" "tray-test" tao.id
        "Tao points first to the block on the table and then to the slate on the tray. ‘Now I can see which is which as well as hear it.’ He taps the block once. Sami taps the slate once where it rests; the sounds are not quite alike. Lise says she would have liked that little wooden knock even if she had guessed wrong."
        "Tao compared the visible block and slate after the move."
        :after #("place-tray")
        :pattern "compare the surfaces with ?thing")

      (Beat "tray-end" "tray-end" sami.id
        "Sami stands where he can see the tray. ‘We'll leave it here for this little while,’ he says. ‘Then I'll put it back on its hook.’ Tao asks for another turn at making the sounds, and Lise asks to be the caller again. The slate stays on the tray, the block stays on the table, and the three begin to plan a new pattern."
        "The slate remains on the outside tray for another round."
        :after #("tray-test")
        :pattern "finish the outside round with ?thing")

      (Beat "choose-hook" "choose-hook" tao.id
        "Tao looks at the room door. ‘Let's have the slate back on its hook. We can make a different sound with the block.’ Sami agrees and holds out his hand for a moment, but does not pick up the slate yet. Lise suggests a tap on the table for the next round. The slate remains where Sami first set it, beside the block."
        "Tao chose the room hook; the slate remains on the table."
        :after #("answer-call") :group "slate-destination"
        :pattern "choose the room hook with ?thing")

      (Beat "return-slate" "return-slate" sami.id
        "You ask Sami to return the slate. He lifts it from the table, carries it through the First Aid Room door and sets it on its hook. When he comes outside again, the block is alone on the table. ‘It fits there as it did before,’ he says. Tao taps the clear part of the table and finds a deeper sound than the block makes."
        "Sami shifted the slate from the table to its hook inside."
        :after #("choose-hook")
        :reveal #(#(slate.id hook))
        :pattern "guide ?thing to the room hook")

      (Beat "wood-test" "wood-test" tao.id
        "Tao taps the block and then the clear part of the table. ‘Both wood, but not the same,’ he says. Lise listens with her head on one side. Sami tries the same two taps and gets a softer second sound. ‘Your hand is heavier,’ Tao tells him. Sami tries once more, lightly this time, and smiles at the change."
        "Tao found two different wooden sounds for the next round."
        :after #("return-slate")
        :pattern "try the wooden sounds with ?thing")

      (Beat "hook-end" "hook-end" sami.id
        "Sami lets the door settle behind him and joins the others at the table. ‘The slate is back on its hook,’ he says. Lise asks Tao to call the next sound, and Tao points to the table with a smile. ‘This time I want one soft tap.’ Sami keeps his hand still until the visitor has had a chance to answer."
        "The slate remains on its hook while the players begin another round."
        :after #("wood-test")
        :pattern "finish the wooden round with ?thing")

      (Beat "hear-idea" "hear-idea" tao.id
        "‘I thought the block would be too quiet,’ Tao says. ‘But when I tested it on the table, it had that little knock.’ He makes the sound with his mouth rather than touching anything. ‘A good sound doesn't have to be loud.’ He looks pleased with the block, and asks you to remember that the game began with listening, not with a picture."
        "Tao explained why he brought the block into the game."
        :after #("notice-block")
        :pattern "ask ?thing about the block")

      (Beat "hear-slate" "hear-slate" sami.id
        "Sami describes the slate as small, light and easy for his hand to hold. ‘It belongs to the First Aid Room. It isn't my own slate, though I can lend or shift it.’ He likes its smooth, plain face. ‘The hook is its usual place. I brought it out for the game and I'll see that it has a place afterward.’"
        "Sami explained the owner of the slate and his part in looking after it."
        :after #("set-slate")
        :pattern "ask ?thing about the booking slate")

      (Beat "hear-listening" "hear-listening" lise.id
        "‘When my back was turned, the sounds came from the same part of the table,’ Lise says. ‘I had to listen to how they ended, not just where they came from.’ She makes a little ringing sound and then a soft knock. ‘The second sort seemed like wood to me. I could have been wrong, and I wanted to hear the answer.’"
        "Lise described how she listened during the first half."
        :after #("guess-sound")
        :pattern "ask ?thing about listening")

      (Beat "hear-mistake" "hear-mistake" tao.id
        "Tao gives Sami a sideways smile. ‘He said three on the slate, but the last tap sounded different. I didn't need to see his hand to notice that.’ Sami says he was busy thinking about the pattern and spoke before he had counted it. ‘I do that sometimes,’ he admits. Tao says, ‘That's why there are other ears here.’"
        "Tao and Sami discussed the mistaken count."
        :after #("correct-count")
        :pattern "ask ?thing about the count")

      (Beat "hear-next" "hear-next" lise.id
        "‘A caller can make the round hard without making it fast,’ Lise says. ‘Ask for two sounds, then give the person time to find them.’ She suggests a soft tap and a louder tap for another game. Tao likes the idea of making a pattern for Sami to answer. Sami says he will try to listen before he speaks this time."
        "Lise suggested a slower sound pattern for another round."
        :after #("change-role")
        :pattern "ask ?thing about another pattern")
    )
    :rooms [road.id room.id]
    :cast {sami.id road.id tao.id road.id lise.id road.id}
    :props {slate.id sami.id table road.id tray road.id hook room.id block table}
    :local {
      table (Entity "feature" "the small table" #("table")
              "A small table outside the First Aid Room, with a flat top.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray beside the table, wide enough for the slate.")
      hook (Entity "feature" "the booking hook" #("hook")
              "The hook inside the room where the booking slate is kept.")
      block (Entity "feature" "the wooden block" #("block")
               "A small wooden block with a flat face and a rounded edge.")}
    :details {
      road.id "Maple Drive runs past the First Aid Room. The paved street is quiet, and a small table stands outside the room."
      room.id "Inside the Maple First Aid Room, the booking hook is within reach. The front door leads back to Maple Drive."
      slate.id "A small, light, oval slate of cream stone, with a plain face and rounded edge."}
    :aliases {sami.id #("sami") tao.id #("tao") lise.id #("lise")
              slate.id #("slate" "booking slate")}
    :fixtures [slate.id table tray hook block]
    :open-holders {table "on" tray "on" hook "on"}
    :answers {
      "where is the booking slate" slate-place
      "what sounds did sami make" sound-state
      "what is lise doing" lise-role
      "what did tao correct" count-state
      "where will the slate go" choice-state
      "what happened in the game" game-state
      "where is the wooden block" (fn [w] (at-item w block))}
    :village v))

(setv common
  #("notice the block with tao"
    "ask sami to set the slate"
    "invite lise to listen"
    "ask sami to make the sounds"
    "hear the correction from tao"
    "ask lise to name the last sound"
    "change the role with lise"
    "answer the call on block"))

(setv tray-route
  #("choose the outside tray with tao"
    "guide sami to the outside tray"
    "compare the surfaces with tao"
    "finish the outside round with sami"))

(setv hook-route
  #("choose the room hook with tao"
    "guide sami to the room hook"
    "try the wooden sounds with tao"
    "finish the wooden round with sami"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hook-end" (+ common hook-route)})

(setv optional-common
  #("notice the block with tao"
    "ask tao about the block"
    "ask sami to set the slate"
    "ask sami about the booking slate"
    "invite lise to listen"
    "ask sami to make the sounds"
    "hear the correction from tao"
    "ask tao about the count"
    "ask lise to name the last sound"
    "ask lise about listening"
    "change the role with lise"
    "ask lise about another pattern"
    "answer the call on block"))

(setv optional-walkthroughs
  {"tray-end" (+ optional-common tray-route)
   "hook-end" (+ optional-common hook-route)})
