"A small arrow and a loud road."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "rana-moss-satchel")
      rana (v.fact "rana-moss")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      home (v.fact "eastgate-21-east-avenue")
      road (v.fact "east-avenue"))

(assert (and (= (satchel.one "owner") rana.id)
             (satchel.allowed? "shift" rana.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= (get rana.fields "pronouns") "she")
             (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (in faris.id (rana.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "market-walk" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("rana-moss-satchel" "rana-moss" "reem-moss"
                     "faris-moss" "eastgate-21-east-avenue" "east-avenue")
      board "moss-arrow-board"
      patch "moss-arrow-patch"
      sketch "moss-arrow-sketch"
      word "moss-arrow-word")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn sketch-place [w]
  (at-item w sketch))

(defn word-place [w]
  (at-item w word))

(defn heard-state [w]
  (cond
    (in "palm-heard" w.story)
      "Faris has repeated Reem's word: wait. He saw her raised hand first."
    (in "board-heard" w.story)
      "Faris has read Reem's word: wait. He saw it on the board."
    (in "failed-call" w.story)
      "Faris first heard something like way and thought Reem meant a turn. He has not yet repeated her reply."
    True
      "Faris has not yet heard the reply."))

(defn reply-state [w]
  (if (in "correct" w.story)
    "Reem told you that her reply was wait by the hedge, not take the turn."
    (if (in "failed-call" w.story)
      "Reem called back, but the noise covered her reply. You do not yet know all of it."
      "Reem has not yet answered.")))

(defn plan-state [w]
  (cond
    (in "hand-choice" w.story)
      "The plan is to use Reem's raised hand. Choosing it did not move the satchel."
    (in "board-choice" w.story)
      "The plan is to show Faris a written word on the board. Choosing it did not move the satchel."
    (in "compare" w.story)
      "Faris has suggested a written word or a raised hand. Neither plan has been chosen."
    True
      "No way to send the reply has been chosen."))

(setv story-type
  (connected-story
    "Rana and the Arrow That Meant Go"
    road.id
    "A cart rattles along East Avenue just as Rana calls to Reem. Faris points down the road. ‘She said go that way!’ Rana grips her cream satchel. ‘Did she? I asked if we should wait by the hedge.’ Reem is farther along the pavement, trying to answer over the wheels. Rana wants her satchel with her; Faris wants to get the turn right."
    "Find out Reem's reply and get it to Faris, then help Rana settle her satchel."
    {"board-end" #("word-on-board"
                   "The written word stays on Faris's board under the edge of Rana's satchel.")
     "hand-end" #("satchel-in-hand"
                  "Rana holds her satchel again, and Faris knows what Reem's raised hand meant.")}
    #(
      (Beat "failed-call" "call-across" reem.id
        "You call to Reem, ‘Wait or turn?’ She cups a hand by her mouth and calls back. The cart gives a great clatter just then. Faris catches only something like ‘way’ and points toward the turn. ‘There, I knew it!’ Rana stays where she is. ‘I couldn't hear the rest,’ she says. Reem can see you, but her answer has not got through."
        "The first call failed; Faris thought a sound was a direction."
        :pattern "call to ?thing across the road")

      (Beat "spread-sketch" "spread-sketch" faris.id
        "Faris takes a little sketch from his pocket and spreads it on his board. A left arrow points to a dot. ‘That's the way to the hedge,’ he says. ‘So she must mean the turn.’ The sheet lifts at one corner in the air from the passing cart. Rana leans toward it but keeps both hands on her satchel."
        "Faris showed his sketch and treated its arrow as Reem's answer."
        :after #("failed-call")
        :reveal #(#(sketch board))
        :pattern "spread the sketch with ?thing")

      (Beat "read-sketch" "read-sketch" sketch
        "You hold the lifting corner long enough to read the little sketch. The arrow shows a way to the dot marked hedge. There is no word saying go or wait. Faris looks from the paper to Reem and then back again. ‘Oh,’ he says. ‘I drew the way before I asked her. It can't tell us what she just said.’"
        "The sketch shows a way, not Reem's reply."
        :after #("spread-sketch")
        :pattern "read ?thing for the mark")

      (Beat "correct" "check-reply" reem.id
        "You go a few steps toward Reem and ask again. ‘Wait by the hedge,’ she says, slowly. ‘I didn't say take the turn now.’ Faris can see you talking, but another clatter covers the words for him. He folds his sketch and slips it into Rana's open satchel. Rana closes it. ‘We still have to tell him,’ she says."
        "Reem gave you the reply; Faris put the sketch in Rana's satchel."
        :after #("spread-sketch")
        :reveal #(#(sketch satchel.id))
        :pattern "check the reply with ?thing")

      (Beat "settle-satchel" "settle-satchel" rana.id
        "Rana lowers her satchel onto a dry patch beside the board. Its soft cloth side settles against the ground. ‘I want it near me,’ she says, ‘but I want my hands for a moment too.’ She stays beside it while you and Reem think about Faris. The folded sketch is inside; the satchel has not been left with the visitor."
        "Rana set her satchel on the dry patch."
        :after #("correct")
        :reveal #(#(satchel.id patch))
        :pattern "settle the satchel with ?thing")

      (Beat "compare" "compare-signals" faris.id
        "Faris puts his hand by his ear. ‘I can see you, but I can't hear all the words.’ You tell him there may be two ways. Reem could write a word on a sheet for his board, or hold up her hand and say it again when he is watching. ‘I'd like to be sure,’ he says. Rana looks at the satchel beside the board."
        "Faris considered a written word and a raised hand."
        :after #("settle-satchel")
        :pattern "compare the signals with ?thing")

      (Beat "board-choice" "choose-board" reem.id
        "You suggest a written word. Reem nods. ‘I'll make it big enough for Faris to read from there.’ Rana points to her satchel. ‘It can hold the paper down if I put it on the board.’ The satchel is still on the dry patch, and Reem has not written the word yet. Faris waits at the other end of the noisy stretch."
        "The written-word plan was chosen; nothing moved yet."
        :after #("compare")
        :group "signal-choice"
        :pattern "choose a written word with ?thing")

      (Beat "board-bag" "weight-board" rana.id
        "Rana picks up her satchel and sets it on the near edge of Faris's board. The board gives a small knock against the ground. She leaves room beside the bag for a sheet, with its corner to go under the soft cloth edge. ‘There,’ she says. ‘I can see my bag and the paper can stay still.’ The dry patch is clear."
        "Rana moved her satchel from the patch onto the board."
        :after #("board-choice")
        :reveal #(#(satchel.id board))
        :pattern "weight the board with ?thing")

      (Beat "write-word" "write-word" reem.id
        "Reem takes a clean sheet from her pocket and writes WAIT in large dark letters. You hold its edge while she slides one corner under Rana's satchel. The rest lies open on the board. A little air lifts the free edge, but the word stays in place. Reem turns the board so Faris can see the letters without coming into the road."
        "Reem wrote WAIT and placed the sheet under the satchel's edge."
        :after #("board-bag")
        :reveal #(#(word board))
        :pattern "write the word with ?thing")

      (Beat "board-heard" "show-word" faris.id
        "You point to the sheet. Faris shades his eyes, then reads, ‘Wait!’ He looks toward the hedge and stays where he is. ‘That isn't what I thought I heard.’ Reem lifts her thumb, pleased that he has the word at last. The sheet and satchel remain on the board, with the letters clear of the cloth."
        "Faris read WAIT and understood that he should wait."
        :after #("write-word")
        :pattern "show the word to ?thing")

      (Beat "board-end" "finish-board" rana.id
        "Rana crouches beside the board and touches the satchel's handle. ‘I'll carry it when we go,’ she says. For now she leaves it holding the sheet. Faris can still see WAIT, and Reem can see Faris standing where he is. The cart has gone on. ‘Next time I'll look at the whole word,’ Faris says, and gives Rana a quick smile."
        "The satchel and written reply remain on the board."
        :after #("board-heard")
        :pattern "finish by the board with ?thing")

      (Beat "hand-choice" "choose-hand" reem.id
        "You suggest a raised hand. Reem opens her palm and holds it up where Faris can see. ‘I'll say the word as well, once he's looking,’ she says. Rana wants her satchel back in her hand for the wait. It is still on the dry patch; Reem's first gesture has not yet given Faris the whole reply."
        "The raised-hand plan was chosen; the satchel is still on the patch."
        :after #("compare")
        :group "signal-choice"
        :pattern "choose a raised hand with ?thing")

      (Beat "hand-bag" "return-satchel" rana.id
        "Rana bends and lifts her satchel by its firm handle. The dry patch is clear again. She holds the bag close against her light coat, with the folded sketch still inside. ‘Mine,’ she says, and gives the handle a little squeeze. Reem waits with her hand lowered until Faris turns to look at her."
        "Rana lifted her satchel from the patch and holds it."
        :after #("hand-choice")
        :reveal #(#(satchel.id rana.id))
        :pattern "return the satchel with ?thing")

      (Beat "raise-palm" "raise-palm" reem.id
        "You point toward Faris to get his attention. Reem raises her open hand and holds it still. ‘Wait by the hedge,’ she calls when he is looking. This time the cart is farther away, and her voice comes through between the last rattles. Faris has seen the hand; he opens his mouth to answer, but has not yet said what he heard."
        "Reem showed her palm and called the reply again."
        :after #("hand-bag")
        :pattern "raise a palm with ?thing")

      (Beat "palm-heard" "repeat-reply" faris.id
        "Faris raises his own hand. ‘Wait by the hedge,’ he calls back. Reem nods, and he lowers his hand without taking the turn. ‘I heard way before,’ he says. ‘I filled in the rest myself.’ Rana smiles at him over the top of her satchel. The board is still beside the clear patch, with no written reply on it."
        "Faris repeated Reem's reply after seeing her hand."
        :after #("raise-palm")
        :pattern "hear the reply from ?thing")

      (Beat "hand-end" "finish-hand" rana.id
        "Rana takes a small step toward the hedge, her satchel in her hand. Faris stays with her rather than going round the turn. Reem comes nearer along the pavement. ‘You heard each other that time,’ Rana says. She opens and shuts her free hand once, like Reem, then rests it on the handle beside her other hand."
        "Rana keeps the satchel in her hand while the family waits."
        :after #("palm-heard")
        :pattern "finish by the hedge with ?thing")

      (Beat "satchel-wish" "ask-satchel" rana.id
        "Rana runs a finger along the round edge of her cream satchel. ‘It's mine,’ she says. ‘I like carrying it. Faris can show me his drawing, but I want my bag close.’ She gives you a quick smile and holds out her hand to show how the firm handle fits. The cloth has a soft look against her sleeve."
        "Rana explained why she wants her satchel close."
        :pattern "ask ?thing about her satchel")

      (Beat "first-sound" "ask-sound" faris.id
        "‘I heard way,’ Faris says. He makes the word short, as it sounded to him under the wheels of the cart. ‘I thought that meant the way on my sketch. I didn't hear all the other words.’ He points down the pavement, then drops his hand. ‘I should have asked what she said instead of filling it in.’"
        "Faris described the sound he first got wrong."
        :after #("failed-call")
        :pattern "ask ?thing about the first sound")

      (Beat "hedge-question" "ask-hedge" reem.id
        "Reem points toward the hedge. ‘Rana asked whether we should wait there or take the turn. I wanted her to wait.’ She speaks softly, but close up you can hear her. ‘A way to the hedge and an answer about when to go are different things. Faris drew one; I was trying to give the other.’"
        "Reem explained the question Rana asked."
        :after #("correct")
        :pattern "ask ?thing about the hedge question")

      (Beat "rana-ideas" "ask-rana-ideas" rana.id
        "‘A big word would be good,’ Rana says. ‘I could see it too.’ She opens her hand. ‘But I can see a hand like that, even when there isn't any paper.’ She studies her own palm and makes her fingers straight. ‘Faris has to look first, doesn't he?’ Reem says that either sign needs his attention."
        "Rana compared what she could see in each signal."
        :after #("compare")
        :pattern "ask ?thing what she can see")

      (Beat "board-ideas" "ask-board-ideas" faris.id
        "Faris pats the edge of his board. ‘I brought it for my drawing. A sheet can lie flat here, but the air from a cart can lift a corner.’ He presses his palm down to show you. ‘A bag would hold it, or a hand would. If we use a hand instead of a word, I'll have to watch Reem.’"
        "Faris explained how the board could hold a sheet."
        :after #("compare")
        :pattern "ask ?thing about his board")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {rana.id road.id reem.id road.id faris.id road.id}
    :props {satchel.id rana.id board road.id patch road.id sketch None word None}
    :local {board (Entity "feature" "Faris's board" #("board")
                    "A small board Faris brought for his drawing.")
            patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch of pavement beside Faris's board.")
            sketch (Entity "feature" "the little sketch" #("sketch")
                     "A left arrow points to a dot marked hedge. There is no word saying go or wait.")
            word (Entity "feature" "the written word" #("word" "sheet")
                   "WAIT is written in large dark letters on the sheet.")}
    :fixtures [satchel.id board patch sketch word]
    :open-holders {board "on" patch "on" satchel.id "in"}
    :aliases {rana.id #("rana") reem.id #("reem") faris.id #("faris")
              satchel.id #("satchel")}
    :answers {"where is ranas satchel" satchel-place
              "where is the sketch" sketch-place
              "where is the written word" word-place
              "what did faris hear" heard-state
              "what was reems reply" reply-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("call to reem across the road"
    "what did faris hear"
    "where is ranas satchel"
    "spread the sketch with faris"
    "where is the sketch"
    "check the reply with reem"
    "what was reems reply"
    "where is the sketch"
    "settle the satchel with rana"
    "where is ranas satchel"
    "compare the signals with faris"
    "what is the plan"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("choose a written word with reem"
         "what is the plan"
         "where is ranas satchel"
         "weight the board with rana"
         "where is ranas satchel"
         "write the word with reem"
         "where is the written word"
         "show the word to faris"
         "what did faris hear"
         "finish by the board with rana"))
   "hand-end"
    (+ common
       #("choose a raised hand with reem"
         "what is the plan"
         "where is ranas satchel"
         "return the satchel with rana"
         "where is ranas satchel"
         "raise a palm with reem"
         "hear the reply from faris"
         "what did faris hear"
         "finish by the hedge with rana"))})

(setv optional-common
  #("ask rana about her satchel"
    "call to reem across the road"
    "ask faris about the first sound"
    "spread the sketch with faris"
    "read sketch for the mark"
    "where is the sketch"
    "check the reply with reem"
    "where is the sketch"
    "ask reem about the hedge question"
    "settle the satchel with rana"
    "compare the signals with faris"
    "ask rana what she can see"
    "ask faris about his board"))

(setv optional-walkthroughs
  {"board-end"
    (+ optional-common
       #("choose a written word with reem"
         "weight the board with rana"
         "write the word with reem"
         "show the word to faris"
         "finish by the board with rana"))
   "hand-end"
    (+ optional-common
       #("choose a raised hand with reem"
         "return the satchel with rana"
         "raise a palm with reem"
         "hear the reply from faris"
         "finish by the hedge with rana"))})
