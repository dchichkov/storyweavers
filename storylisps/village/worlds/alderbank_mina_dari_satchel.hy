"Two stones and Mina's folded sketch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "mina-dari-satchel")
      mina (v.fact "mina-dari")
      nora (v.fact "nora-vale")
      salim (v.fact "salim-dari")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      mat "satchel-game-mat"
      edge "satchel-game-edge"
      left "satchel-game-left"
      right "satchel-game-right"
      table "satchel-game-table"
      blue "satchel-game-blue"
      flat "satchel-game-flat"
      sheet "satchel-game-sheet"
      pencil "satchel-game-pencil")

(assert (= (satchel.one "owner") mina.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (satchel.allowed? "shift" mina.id)))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get nora.fields "pronouns") "she")))
(assert (in nora.id (salim.targets "neighbor")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("mina-dari-satchel" "mina-dari" "nora-vale"
                     "salim-dari" "six-alder-close" "alder-close"))

(defn satchel-place [w] (at-item w satchel.id))
(defn blue-place [w] (at-item w blue))
(defn flat-place [w] (at-item w flat))
(defn sketch-place [w] (at-item w sheet))

(defn middle-state [w]
  (cond
    (in "read-sketch" w.story)
      "The sketch shows the old middle: tap twice, then rest the blue stone on the left. Nora remembers it now."
    (in "test-new" w.story)
      "The new middle is to rest the blue stone on the right, put the flat stone on the left, and tap the flat stone."
    (in "choose-new" w.story)
      "Nora has chosen to make a new middle. The stones have not moved just because she chose it."
    (in "choose-old" w.story)
      "Nora wants to look for the old middle in Mina's sketch. She has not read it yet."
    (in "mistake" w.story)
      "Mina tried the edge, but Nora did not recognize that as the old middle."
    True
      "Nora remembers the start and the end, but not the old middle."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
      "The old game has been played with its recovered middle."
    (in "new-end" w.story)
      "The new game has been played with a middle the three of you made together."
    (in "read-sketch" w.story)
      "Nora recognized the old middle in Mina's sketch."
    (in "test-new" w.story)
      "Mina and Nora have tried the new middle."
    (in "mistake" w.story)
      "Mina's first try put the blue stone at the edge; Nora did not recognize that move."
    True
      "Nora is trying to remember a stone game she played with Mina."))

(defn choice-state [w]
  (cond
    (in "choose-old" w.story) "Nora chose to look for the old middle."
    (in "choose-new" w.story) "Nora chose to make a new middle."
    True "Nora has not chosen between the sketch and a new middle."))

(setv story-type
  (connected-story
    "Mina's Sketch and the Missing Middle"
    street.id
    "‘Two taps, or was it one?’ Nora stops with her hand above a little blue stone. Mina is already lifting it, ready for the next part of their game, but Nora can't remember the middle. The stone slips from Mina's fingers and lands on their mat with a click. Salim looks up from a small table beside the path. Mina has her brown cloth satchel with her. The mat, two chalk squares and a flat stone are on the paving."
    "Help Nora and Mina recover the middle of their stone game, or make a new one."
    {"old-end" #("old-middle" "The blue stone rests on the left square, beside Mina's open sketch.")
     "new-end" #("new-middle" "The blue stone rests on the right square and the flat stone rests on the left.")}

    #((Beat "hear-start" "hear-start" nora.id
        "Nora points to the mat. ‘We started with the blue stone here. At the end, we picked it up and said, “Good night, stone.” It was the bit between those things that made Mina laugh.’ She tries a tap on her knee, then shakes her head. ‘I don't want to say I remember when I don't.’ Mina waits, her hand still open."
        "Nora remembers the start and end, but not the middle."
        :pattern "hear the start from ?thing")

      (Beat "suggest-guess" "suggest-guess" nora.id
        "You suggest guessing the missing move and calling that the old game. Nora's smile disappears. ‘A guess could be fun, but please don't call it the old one just yet. I want to know if the bit Mina liked comes back to me.’ Salim leans on the table. ‘We can try a move without pretending it's an answer,’ he says."
        "Nora didn't agree with calling a guess the old game."
        :after #("hear-start")
        :pattern "suggest a guess to ?thing")

      (Beat "mistake" "try-edge" mina.id
        "Mina squints at the paving. ‘I think it went over there.’ She slides the blue stone off the mat to the edge of the path. It clicks against the curb. Nora tries to follow with a tap, but her hand stops in the air. ‘No, that doesn't bring it back.’ Mina's quick smile goes away. She had been sure for a moment."
        "Mina tried the edge; Nora did not recognize the move."
        :after #("suggest-guess")
        :reveal #(#(blue edge))
        :pattern "try the edge with ?thing")

      (Beat "notice-result" "notice-result" nora.id
        "Nora crouches beside the mat. ‘I saw the stone go to the edge just now, but that isn't the part I remember. The sound I want is closer to us.’ Mina reaches toward the stone, then waits. Salim points out that the blue stone is still where her try left it. Nobody has to decide the next move in a hurry."
        "Nora noticed that the edge did not bring the game back."
        :after #("mistake")
        :pattern "hear what changed from ?thing")

      (Beat "consider-help" "consider-help" salim.id
        "Salim turns his pencil between his fingers. ‘Mina drew something after you played,’ he says. ‘It might help, if she still has it. Or you could make a middle you both like today.’ Nora looks from the stone to Mina. ‘I'd like the old one if we can find it, but I don't want you to wait all afternoon for my memory.’"
        "Salim offered a sketch or a new middle."
        :after #("notice-result")
        :pattern "consider another way with ?thing")

      (Beat "weigh-plans" "weigh-plans" mina.id
        "Mina touches her satchel. ‘I put a folded sketch in here. I can bring it out, but I don't know if it has the part Nora wants.’ She points at the two chalk squares. ‘Or we could use both stones and make a middle with those.’ Nora studies the empty squares. The blue stone is still at the edge, and the flat one is on the mat."
        "Mina offered to find her sketch or use both squares."
        :after #("consider-help")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-old" "choose-old" nora.id
        "Nora looks at Mina. ‘May we try your sketch first? I want to see if it brings back that laugh.’ Mina nods and turns toward the table. Salim moves his hands clear of its top. Nothing has come out of the satchel yet, and neither stone moves. Nora keeps watching Mina rather than reaching for her bag."
        "Nora chose to look for the old middle."
        :after #("weigh-plans") :group "middle-choice"
        :pattern "choose the old game with ?thing")

      (Beat "set-satchel" "set-satchel" mina.id
        "Mina sets her satchel on the little table herself. The brown cloth makes a soft sound against the wood; its gray trim catches the light. She keeps one hand on the opening while she finds the fold. ‘I remember drawing the stones,’ she says, ‘but I drew other things too. Give me a moment to find the right paper.’"
        "Mina set her own satchel on the table."
        :after #("choose-old")
        :reveal #(#(satchel.id table))
        :pattern "ask ?thing to set down her satchel")

      (Beat "find-sketch" "find-sketch" mina.id
        "Mina reaches into her satchel and brings out a folded sheet. She lays it on the table beside the bag, then opens it with both hands. There are two little stones and a row of marks on the paper. ‘This is the game,’ she says. Nora comes close enough to see, but waits for Mina to turn the sheet toward her."
        "Mina took her folded sketch from the satchel."
        :after #("set-satchel")
        :reveal #(#(sheet table))
        :pattern "ask ?thing to find the sketch")

      (Beat "read-sketch" "read-sketch" nora.id
        "You turn the sheet so Nora can read it. She follows Mina's marks with a finger. ‘Two taps, then the blue stone goes on the left! And then we say good night.’ Mina taps the table twice. Nora laughs at the second tap, just as Mina hoped. The sketch has brought back the missing move, but the stone remains at the edge."
        "The sketch helped Nora remember the old middle."
        :after #("find-sketch")
        :pattern "read the sketch with ?thing")

      (Beat "place-old" "place-old" blue
        "You tap the mat twice and slide the blue stone from the edge to the left square, as the sketch shows. The stone leaves a little line in the dust before it comes to rest. ‘That's it,’ Nora says. Mina taps twice in answer, a little faster. Salim watches their hands and lets the sound finish before he speaks."
        "You moved the blue stone to the left square."
        :after #("read-sketch")
        :reveal #(#(blue left))
        :pattern "slide ?thing to the left")

      (Beat "old-end" "finish-old" nora.id
        "Nora and Mina play from the start once more, tapping twice at the middle. They point to the blue stone on the left square and say, ‘Good night, stone.’ This time Nora's voice joins Mina's before the last word. Mina leaves the sketch open beside her satchel for another look. Salim gives two quiet taps on the table."
        "Nora and Mina played the recovered game."
        :after #("place-old")
        :pattern "finish the old game with ?thing")

      (Beat "choose-new" "choose-new" nora.id
        "Nora looks at both chalk squares. ‘Let's make a new middle. I can look at your sketch another time, Mina.’ Mina grins. ‘Then the stones can go to different places.’ Salim asks which stone should move first, but Nora holds up a hand. Choosing the game has not moved either stone; they can decide the moves together."
        "Nora chose to make a new middle."
        :after #("weigh-plans") :group "middle-choice"
        :pattern "choose a new game with ?thing")

      (Beat "place-new-blue" "place-new-blue" blue
        "At Mina's suggestion, you slide the blue stone from the edge to the right square. It rolls partway, then settles with a blue face up. Nora follows it with her finger without touching it. ‘That can be the first move in our new middle,’ she says. The flat stone is still on the mat, waiting for its turn."
        "You moved the blue stone to the right square."
        :after #("choose-new")
        :reveal #(#(blue right))
        :pattern "slide ?thing to the right")

      (Beat "place-new-flat" "place-new-flat" flat
        "You lift the flat stone from the mat and set it on the left square. It makes a much lower sound than the blue stone. Mina taps it once, then listens to the little click. ‘One stone here and one there,’ she says. Nora tries the same tap. Salim asks them to show him the whole new middle when they are ready."
        "You moved the flat stone to the left square."
        :after #("place-new-blue")
        :reveal #(#(flat left))
        :pattern "settle ?thing on the left")

      (Beat "test-new" "test-new" mina.id
        "Mina points to the blue stone on the right, then to the flat stone on the left. She taps the flat stone once. Nora copies her, and the two clicks come close together. ‘I like that sound,’ Nora says. ‘It isn't the one I was trying to remember, but I can remember this one.’ Mina asks her to play it from the start."
        "Mina and Nora tried the new middle."
        :after #("place-new-flat")
        :pattern "test the new middle with ?thing")

      (Beat "new-end" "finish-new" nora.id
        "Nora and Mina play from the start, pointing to the blue stone on the right and tapping the flat stone on the left. ‘Good night, stones,’ Mina says, giving the ending an extra word. Nora laughs and repeats it. The two stones stay in their squares. Mina keeps her satchel with her; its folded sketch can wait for another day."
        "Nora and Mina played their new game."
        :after #("test-new")
        :pattern "finish the new game with ?thing")

      (Beat "old-sound" "old-sound" nora.id
        "Nora taps her knee. ‘What I remembered first was Mina's laugh, not the move that came before it. I could hear us saying good night, too.’ She pauses to listen to a step on the paving. ‘It's odd how a sound can stay when the rest goes away.’ Mina gives her a small smile of support."
        "Nora described the sounds she remembered at the start."
        :after #("hear-start")
        :pattern "ask ?thing about the remembered sound")

      (Beat "bag-talk" "bag-talk" mina.id
        "Mina strokes the gray trim of her brown satchel. ‘It's mine. I like the firm handle, and the cloth feels soft here.’ She shows you the rounded edge. ‘I can find my own things in it. If you want to see something, ask me first.’ She speaks quietly, but she looks straight at you while she says it."
        "Mina explained that the satchel is hers."
        :after #("hear-start")
        :pattern "ask ?thing about her satchel")

      (Beat "first-try-talk" "first-try-talk" salim.id
        "Salim makes the shape of a little rolling stone with his hand. ‘When Mina tried the edge earlier, she really thought it was right. Then Nora heard the click and knew it didn't help her remember.’ He smiles at Mina. ‘A try can show us something even when it isn't the move we were looking for.’ Mina nods."
        "Salim spoke about Mina's earlier try."
        :after #("notice-result")
        :pattern "ask ?thing about the first try")

      (Beat "offer-pencil" "offer-pencil" salim.id
        "Salim takes his pencil from his pocket and sets it on the table. ‘Here, if anyone wants to draw another mark later.’ Mina turns it so the point faces the middle of the table. Nora makes a little circle in the air above the wood. ‘We could draw the sound as well as the stones,’ she says."
        "Salim set a pencil on the table."
        :after #("consider-help")
        :reveal #(#(pencil table))
        :pattern "ask ?thing for a pencil"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mina.id street.id nora.id street.id salim.id street.id}
    :props {satchel.id mina.id
            mat street.id edge street.id left street.id right street.id
            table street.id blue mat flat mat sheet None pencil None}
    :local {mat (Entity "feature" "the game mat" #("mat")
                  "A small mat on the paving, with room for two stones.")
            edge (Entity "feature" "the path edge" #("edge")
                   "The edge of the paved path beside the curb.")
            left (Entity "feature" "the left square" #("left square")
                   "A small chalk square on the paving.")
            right (Entity "feature" "the right square" #("right square")
                    "A small chalk square on the paving.")
            table (Entity "feature" "the little table" #("table")
                    "A low wooden table beside the path.")
            blue (Entity "feature" "the blue stone" #("blue stone")
                   "A small blue stone with a rounded side.")
            flat (Entity "feature" "the flat stone" #("flat stone")
                   "A flat stone that makes a low click when tapped.")
            sheet (Entity "feature" "the game sketch" #("sketch" "sheet")
                    "A sheet of paper with a crease down the middle.")
            pencil (Entity "feature" "the pencil" #("pencil")
                     "Salim's pencil has a dark point.")}
    :fixtures [satchel.id mat edge left right table blue flat sheet pencil]
    :open-holders {mat "on" edge "on" left "on" right "on" table "on"}
    :aliases {mina.id #("mina") nora.id #("nora") salim.id #("salim")
              satchel.id #("satchel")}
    :answers {"where is minas satchel" satchel-place
              "where is the blue stone" blue-place
              "where is the flat stone" flat-place
              "where is the sketch" sketch-place
              "what is the middle" middle-state
              "what happened in the game" game-state
              "which game did nora choose" choice-state}
    :village v))

(setv common
  #("hear the start from nora"
    "suggest a guess to nora"
    "try the edge with mina"
    "hear what changed from nora"
    "consider another way with salim"
    "weigh the two plans with mina"))

(setv walkthroughs
  {"old-end"
    (+ common #("choose the old game with nora"
                "ask mina to set down her satchel"
                "ask mina to find the sketch"
                "read the sketch with nora"
                "slide blue stone to the left"
                "finish the old game with nora"))
   "new-end"
    (+ common #("choose a new game with nora"
                "slide blue stone to the right"
                "settle flat stone on the left"
                "test the new middle with mina"
                "finish the new game with nora"))})

(setv optional-walkthroughs
  {"old-end"
    (+ common #("ask nora about the remembered sound"
                "ask mina about her satchel"
                "ask salim about the first try"
                "ask salim for a pencil"
                "choose the old game with nora"
                "ask mina to set down her satchel"
                "ask mina to find the sketch"
                "read the sketch with nora"
                "slide blue stone to the left"
                "finish the old game with nora"))
   "new-end"
    (+ common #("ask nora about the remembered sound"
                "ask mina about her satchel"
                "ask salim about the first try"
                "ask salim for a pencil"
                "choose a new game with nora"
                "slide blue stone to the right"
                "settle flat stone on the left"
                "test the new middle with mina"
                "finish the new game with nora"))})
