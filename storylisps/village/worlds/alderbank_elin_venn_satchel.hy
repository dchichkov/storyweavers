"A rehearsal on Miller Row finds a second beat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "elin-venn-satchel")
      elin (v.fact "elin-venn")
      mara (v.fact "mara-venn")
      salim (v.fact "salim-dari")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row")
      close (v.fact "alder-close")
      clapper "row-rehearsal-clapper"
      pad "row-rehearsal-pad"
      board "row-rehearsal-board")

(assert (and (= (satchel.one "owner") elin.id)
             (satchel.allowed? "shift" elin.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "blue")))
(assert (and (= (get elin.fields "pronouns") "she")
             (= (get mara.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (in close.id (road.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (elin.one "home") home.id)))

(setv entry-room road.id
      anchor-facts #("elin-venn-satchel" "elin-venn" "mara-venn"
                     "salim-dari" "alderbank-21-miller-row"
                     "miller-row" "alder-close"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn clapper-place [w]
  (at-item w clapper))

(defn sound-state [w]
  (cond
    (in "tap-board" w.story)
      "You heard the clapper on the board during Elin's line. Earlier, Salim's heel made a separate tap on the paving."
    (in "speak-quiet" w.story)
      "Elin spoke without the clapper. Earlier, Salim's heel made a separate tap on the paving."
    (in "trace-tap" w.story)
      "The clapper made the first sound when it fell. Salim's heel made the other tap."
    (in "muffle-tap" w.story)
      "Salim set the clapper on the pad, but another tap followed. Its source is not yet clear."
    True
      "The clapper fell on the paving during Elin's line. A second tap followed."))

(defn choice-state [w]
  (cond
    (in "choose-tapping" w.story)
      "Elin chose to use the clapper on the board between the words."
    (in "choose-quiet" w.story)
      "Elin chose to set the clapper aside and leave a quiet space between the words."
    (in "offer-ways" w.story)
      "Elin has two ways to try the line; she has not chosen one yet."
    True
      "Elin has not chosen how to use the interruption."))

(defn line-state [w]
  (cond
    (in "tapping-end" w.story)
      "Elin shared the line with a tap on the board between its two parts."
    (in "quiet-end" w.story)
      "Elin shared the line with a quiet space between its two parts."
    (in "space-words" w.story)
      "Mara found room for both parts of the line around the tap."
    (in "speak-quiet" w.story)
      "Elin tried the line with a quiet space; Mara heard both parts."
    (in "try-line" w.story)
      "Elin has tried the line again, but has not yet settled its middle."
    True
      "The interruption stopped Elin in the middle of her line."))

(setv story-type
  (connected-story
    "Elin and the Second Tap"
    road.id
    "‘The rain comes down, and then—’ A wooden clapper falls from Elin's blue satchel and hits the paving. Tap. A second tap follows. Elin stops, her mouth still open for the next word. Mara turns toward the sound. Salim has a small board and a folded cloth beside him. They are listening to Elin rehearse on Miller Row; she wants to try the line for an audience, but now even she is looking at the ground."
    "Find the second sound, then help Elin make the interruption part of her rehearsal or give the words a quiet space."
    {"tapping-end" #("the-tapping-line" "The clapper remains on the board, ready for Elin's tapping line.")
     "quiet-end" #("the-quiet-line" "The clapper remains in Elin's satchel on the board, while her line keeps its quiet space.")}
    #(
      (Beat "muffle-tap" "muffle-tap" salim.id
        "You ask Salim to soften the sound of the clapper. Elin nods, and he lifts it from the paving onto his folded cloth. ‘That should do it,’ he says. Elin takes a breath to start again. Tap. Salim looks at the clapper, lying still on the cloth, then at his boots. ‘Well, I was too quick there.’ The sound has not gone away."
        "Salim's attempt to soften the sound failed."
        :reveal #(#(clapper pad))
        :pattern "muffle the clapper with ?thing")

      (Beat "trace-tap" "trace-tap" mara.id
        "Mara raises one hand. ‘Wait. Do that again, Salim.’ He shifts his weight, and his heel taps the paving. He holds his foot still; the next moment is quiet. ‘I thought the little piece of wood had hit the paving twice,’ Mara says. Elin grins. ‘So did I. It sounded like an answer to my line.’ Salim lifts his heel and sets it down without a tap."
        "Mara found that Salim's heel made the second tap."
        :after #("muffle-tap")
        :pattern "trace the other tap with ?thing")

      (Beat "try-line" "try-line" elin.id
        "Elin begins again, bright and quick: ‘The rain comes down, and then the street can sing.’ She stops before the last word and laughs. ‘I keep waiting for that tap.’ Mara says she heard the first part clearly, but the ending ran away from her. Elin wants the line to have a surprise. She asks you to listen for a place where the ending can be heard."
        "Elin tried the line again and asked for a listener."
        :after #("trace-tap")
        :pattern "try the rain line with ?thing")

      (Beat "test-pause" "test-pause" mara.id
        "You raise a hand between the two parts, and Mara waits there without speaking. Elin tries the line once more. The little space lets Mara catch ‘the street can sing’ before Elin drops her hand. ‘I can hear the end now,’ Mara says softly. Elin likes the space too, though she looks back at the clapper. ‘It doesn't have to be empty,’ she says."
        "A pause helped Mara hear the end of the line."
        :after #("try-line")
        :pattern "test a pause with ?thing")

      (Beat "offer-ways" "offer-ways" salim.id
        "Salim points to his board and then to Elin's satchel. ‘A tap on the board could answer the rain. Or Elin could set the clapper aside and let the space stay quiet.’ Mara likes being able to hear the words; Elin likes both the sound and the wait. She asks you which version to make. The clapper is still on the cloth. Nobody has moved it for either plan."
        "Salim offered a tapping line and a quiet line."
        :after #("test-pause")
        :pattern "compare the two sounds with ?thing")

      (Beat "satchel-talk" "satchel-talk" elin.id
        "Elin touches the blue cloth of her satchel. ‘It's mine. I brought the clapper in it because I thought I might need a sound for the rain.’ She smiles at the small wooden piece. ‘I didn't mean to start with it falling out.’ She is happy to move her satchel herself if the rehearsal needs it; she hasn't asked you to carry it."
        "Elin explained why she brought her satchel."
        :pattern "ask ?thing about her satchel")

      (Beat "mara-ear" "mara-ear" mara.id
        "‘At first I heard two taps and thought they came from the same thing,’ Mara says. ‘When I watched Salim's heel, I heard the difference.’ She gives a small laugh. ‘I want Elin's words to reach me, but I don't need every sound to stop. A sound can give me time to listen for what comes next.’ She leaves the next try to Elin."
        "Mara described what she heard before finding the heel."
        :after #("trace-tap")
        :pattern "ask ?thing about listening")

      (Beat "salim-heel" "salim-heel" salim.id
        "Salim rocks onto his heel and catches himself before it meets the paving. ‘I was keeping time without knowing it,’ he says. ‘I thought I was helping her along.’ He tries the movement again in the air, and Elin gives him a long look. ‘That one is much quieter.’ He grins. ‘I'll wait until you want a beat before I offer one.’"
        "Salim noticed how he had been keeping time."
        :after #("trace-tap")
        :pattern "ask ?thing about his heel")

      (Beat "soft-line" "soft-line" elin.id
        "Elin says the first half of the line very softly, then waits. You lean closer for the end, and she nearly laughs before she can say it. ‘That made you come looking for the words,’ she says. Mara heard less of that try, though she saw you move. Elin gives the line back its bright voice; she wants both listeners to have a chance."
        "Elin tested a softer voice with her listeners."
        :after #("try-line")
        :pattern "try a softer voice with ?thing")

      (Beat "count-beats" "count-beats" salim.id
        "You and Salim count on your fingers while Elin speaks: one for the rain, one for the space, one for the street. Salim's hand moves too soon on the second try, and he folds a finger down with a shy smile. Elin gives him another start. This time he waits for her breath rather than trying to send her on. Nothing has to be struck for the count."
        "Salim practiced waiting for Elin's breath."
        :after #("try-line")
        :pattern "count the spaces with ?thing")

      (Beat "elin-ending" "elin-ending" elin.id
        "‘The street can sing isn't meant to be loud,’ Elin says. ‘I like it because the street can answer in a small voice.’ She points out the paving where the clapper first fell, then the place where Salim had stood. ‘Those were two different sounds, even when we thought they were one.’ She tries the last words under her breath, with a quick smile at Mara."
        "Elin explained the ending she wants."
        :after #("try-line")
        :pattern "ask ?thing about the last words")

      (Beat "choose-tapping" "choose-tapping" elin.id
        "You suggest giving the tap a place in the line. Elin nods at once. ‘Yes. Rain first, then the little answer, then the street.’ Mara asks for enough space after the tap to hear the last words, and Elin agrees to try it. Salim reaches toward his board but waits for her. The choice has not moved the clapper from the folded cloth."
        "Elin chose the tapping line."
        :after #("offer-ways")
        :group "line-choice"
        :pattern "choose the tapping line with ?thing")

      (Beat "board-clapper" "board-clapper" salim.id
        "At Elin's request, Salim picks up the clapper and sets it on his board beside the cloth. The wood gives a small, dry click when it lands. ‘Not a big drumbeat,’ he says. ‘Just enough for an answer.’ Elin bends to listen to the sound close by, then steps back to her place. The clapper is visible on the board, within reach of your hand."
        "Salim moved the clapper onto the board."
        :after #("choose-tapping")
        :reveal #(#(clapper board))
        :pattern "set the clapper on the board with ?thing")

      (Beat "tap-board" "tap-board" clapper
        "Elin says, ‘The rain comes down, and then—’ You lift the clapper just enough to tap the board and leave it there again. The sound is short and clear. Elin comes in at once with ‘the street can sing,’ but Mara raises her hand. ‘I heard the tap and missed the first word after it.’ Elin nods. ‘I came in too fast. Let's give it a breath.’"
        "The board gave a clear tap, but Elin's ending came too soon."
        :after #("board-clapper")
        :pattern "tap the board with ?thing")

      (Beat "space-words" "space-words" mara.id
        "Mara holds up one finger for the tap and another for the breath after it. Elin speaks the line while you tap at the first finger. This time she waits for the second before giving the ending. Mara's face opens into a smile. ‘I heard street, and I heard sing.’ Salim keeps his boots still. Elin asks for one more try without the fingers."
        "Mara heard the ending after Elin waited through a breath."
        :after #("tap-board")
        :pattern "space the words with ?thing")

      (Beat "tapping-end" "tapping-end" elin.id
        "Elin begins without watching Mara's hands. You tap the clapper against the board; she lets the sound end before she says, ‘the street can sing.’ Salim answers with a quiet clap, and Mara repeats the last words as she heard them. Elin's smile comes before her bow. The clapper stays on the board, where its plain wooden edge catches the soft light."
        "Elin shared the line with a tap and a breath."
        :after #("space-words")
        :pattern "share the tapping line with ?thing")

      (Beat "choose-quiet" "choose-quiet" elin.id
        "You suggest leaving the space quiet. Elin takes a moment, then nods. ‘The audience can wait for the street to answer in words.’ Mara likes that she will have room to hear the ending. Salim offers to bring the clapper back to Elin, but she has not taken it yet. The little piece of wood remains on his folded cloth while she decides where to set her satchel."
        "Elin chose the quiet line."
        :after #("offer-ways")
        :group "line-choice"
        :pattern "choose the quiet line with ?thing")

      (Beat "return-clapper" "return-clapper" salim.id
        "Elin holds out her hand. Salim picks the clapper up from the cloth and gives it to her, taking care not to strike the board. ‘There. I can be quiet when I mean to,’ he says. Elin closes her fingers around the wood, and Mara laughs softly. The cloth is clear. Elin has both the clapper and her satchel now, but has not put one inside the other."
        "Salim returned the clapper to Elin's hand."
        :after #("choose-quiet")
        :reveal #(#(clapper elin.id))
        :pattern "return the clapper with ?thing")

      (Beat "stow-clapper" "stow-clapper" elin.id
        "Elin sets her satchel on Salim's board and slips the clapper inside. The opening stays partly open, so the wooden piece can still be seen against the blue cloth. She leaves the satchel on the board rather than keeping it in her hand. ‘Now I won't reach for the sound by mistake,’ she says. Salim moves his folded cloth aside and gives her a clear place to stand."
        "Elin placed her satchel on the board and the clapper inside it."
        :after #("return-clapper")
        :reveal #(#(satchel.id board) #(clapper satchel.id))
        :pattern "settle the clapper with ?thing")

      (Beat "speak-quiet" "speak-quiet" mara.id
        "Mara listens while Elin speaks: ‘The rain comes down, and then—’ Elin leaves a space. Salim looks up at her rather than at his feet. ‘The street can sing,’ she finishes. Mara repeats the whole ending, not just its last word. ‘I was ready for it,’ she says. Elin glances at the satchel and smiles; this time she did not wait for a tap."
        "Mara heard the ending after a quiet space."
        :after #("stow-clapper")
        :pattern "listen through the quiet with ?thing")

      (Beat "quiet-end" "quiet-end" elin.id
        "Elin gives the line again, letting the quiet sit between rain and street. Mara listens without leaning forward; Salim's hands stay open at his sides. When Elin finishes, he says, ‘I nearly made a sound there. The wait made me want to hear what came next.’ Elin gives a bow, then looks toward her satchel. The clapper is still inside, and the satchel remains on the board."
        "Elin shared the line with a quiet space."
        :after #("speak-quiet")
        :pattern "share the quiet line with ?thing")
    )
    :rooms [road.id close.id home.id]
    :closed [home.id]
    :cast {elin.id road.id mara.id road.id salim.id road.id}
    :props {satchel.id elin.id clapper road.id pad road.id board road.id}
    :local {clapper (Entity "feature" "the wooden clapper" #("clapper")
                     "A small piece of wood, made to give a short tap.")
            pad (Entity "feature" "the folded cloth" #("cloth" "pad")
                  "Salim's folded cloth lies beside the board.")
            board (Entity "feature" "the rehearsal board" #("board")
                    "Salim's small wooden board rests beside the path.")}
    :fixtures [satchel.id clapper pad board]
    :open-holders {pad "on" board "on" satchel.id "in"}
    :aliases {elin.id #("elin") mara.id #("mara") salim.id #("salim")
              satchel.id #("satchel")}
    :answers {"where is elins satchel" satchel-place
              "where is the clapper" clapper-place
              "what is the sound" sound-state
              "what did elin choose" choice-state
              "how is the rehearsal going" line-state}
    :village v))

(setv common
  #("ask elin about her satchel"
    "where is the clapper"
    "where is elins satchel"
    "what is the sound"
    "muffle the clapper with salim"
    "where is the clapper"
    "what is the sound"
    "trace the other tap with mara"
    "what is the sound"
    "try the rain line with elin"
    "test a pause with mara"
    "compare the two sounds with salim"
    "what did elin choose"))

(setv tapping-route
  #("choose the tapping line with elin"
    "what did elin choose"
    "where is the clapper"
    "set the clapper on the board with salim"
    "where is the clapper"
    "tap the board with clapper"
    "space the words with mara"
    "how is the rehearsal going"
    "share the tapping line with elin"))

(setv quiet-route
  #("choose the quiet line with elin"
    "what did elin choose"
    "where is the clapper"
    "return the clapper with salim"
    "where is the clapper"
    "where is elins satchel"
    "settle the clapper with elin"
    "where is the clapper"
    "where is elins satchel"
    "listen through the quiet with mara"
    "how is the rehearsal going"
    "share the quiet line with elin"))

(setv walkthroughs
  {"tapping-end" (+ common tapping-route)
   "quiet-end" (+ common quiet-route)})

(setv optional-walkthroughs
  {"tapping-end"
    (+ common
       #("ask mara about listening"
         "ask salim about his heel"
         "try a softer voice with elin"
         "count the spaces with salim"
         "ask elin about the last words")
       tapping-route)
   "quiet-end"
    (+ common
       #("ask mara about listening"
         "ask salim about his heel"
         "try a softer voice with elin"
         "count the spaces with salim"
         "ask elin about the last words")
       quiet-route)})
