"An unexpected gust catches Nell's welcome."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "nell-lake-cloth-bag")
      nell (v.fact "nell-lake")
      bryn (v.fact "bryn-lake")
      pavel (v.fact "pavel-cruz")
      home (v.fact "northmere-23-mirror-turn")
      street (v.fact "mirror-turn")
      verge "nell-welcome-verge"
      frame "nell-welcome-frame"
      sheet "nell-welcome-sheet"
      card "nell-welcome-card")

(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (bag.one "owner") nell.id)
             (bag.allowed? "shift" nell.id)))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (in pavel.id (bryn.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("nell-lake-cloth-bag" "nell-lake" "bryn-lake"
                     "pavel-cruz" "northmere-23-mirror-turn" "mirror-turn"))

(defn sheet-place [w] (at-item w sheet))
(defn bag-place [w] (at-item w bag.id))
(defn card-place [w] (at-item w card))
(defn nell-place [w] (at-item w nell.id))

(defn card-story [w]
  (cond
    (in "set-card" w.story)
      "The card fell during Pavel's test. You brought it back, and Pavel set it in the frame again."
    (in "rescue-card" w.story)
      "The card fell during Pavel's test. You brought it to the gravel verge."
    (in "test-card" w.story)
      "Pavel tried the card in the frame, but a gust knocked it onto the paving."
    True
      "Pavel has set the card in the frame, but he hasn't tested it in the wind."))

(defn welcome-choice [w]
  (cond
    (in "choose-held" w.story)
      "Nell chose to hold the sheet herself. Her choice didn't move the sheet or her bag."
    (in "choose-frame" w.story)
      "Nell chose the frame for the sheet. Her choice didn't move the sheet or her bag."
    (in "read-card" w.story)
      "Nell has heard the two ideas and hasn't chosen one yet."
    (in "arrival" w.story)
      "Nell has arrived, but she hasn't heard the two ideas yet."
    True
      "Nell hasn't come outside to choose a welcome yet."))

(defn delay-story [w]
  (if (in "arrival" w.story)
    "Nell says she stopped to get her cloth bag before coming outside."
    "Bryn is waiting for Nell to come outside; they don't yet know what has kept her."))

(defn welcome-progress [w]
  (cond
    (in "held-end" w.story)
      "Nell is holding the sheet for her welcome."
    (in "frame-end" w.story)
      "The sheet is on the frame for Nell's welcome."
    (in "raise-sheet" w.story)
      "Nell has lifted the sheet; the welcome hasn't finished yet."
    (in "hang-sheet" w.story)
      "You have set the sheet on the frame; the welcome hasn't finished yet."
    (in "read-card" w.story)
      "Nell has read the card with help and is deciding what to do with the sheet."
    (in "arrival" w.story)
      "Nell has arrived; Bryn hasn't read the card with her yet."
    True
      "The welcome is being prepared outside."))

(setv story-type
 (connected-story
  "Nell and the Wind Bent Welcome"
  street.id
  "A paper sheet slides across the paving at Mirror Turn. Pavel tries to catch one corner, misses, and looks up just as Bryn calls, ‘The path!’ A small frame stands by the gravel verge, with a card in it. Bryn and Pavel are making a surprise welcome for Nell before she and Bryn go to the shop. Nell is still at home. The sheet is in everybody's way."
  "Clear the path, meet Nell, and help her make the welcome her own."
  {"held-end" #("welcome-in-hand"
                 "Nell holds the sheet up for Bryn and Pavel to see.")
   "frame-end" #("welcome-on-frame"
                  "The sheet stays on the frame while Nell keeps her bag.")}

  #((Beat "clear-path" "clear-path" pavel.id
     "You catch the sheet before the next gust and carry it to the gravel verge. Pavel lets go of the corner he was trying to reach. The paving is clear again, and the sheet lies flat on the gravel beside the little frame. ‘That was nearly a welcome for everyone's boots,’ he says. Bryn laughs, then looks toward the house."
     "You moved the sheet from the path to the verge."
     :reveal #(#(sheet verge))
     :pattern "free the path with ?thing")

    (Beat "test-card" "test-card" pavel.id
     "Pavel taps the card in the frame. ‘This one will stay,’ he says, and tips the frame to show you. A gust catches the card's top edge. It flips out and lands on the paving with a dry clap. Pavel looks at it. ‘Oh. I tested my hand, not the card.’ Bryn reaches out, but the card is already on the ground."
     "Pavel's test failed; the card fell onto the paving."
     :after #("clear-path")
     :reveal #(#(card street.id))
     :pattern "test the card with ?thing")

    (Beat "rescue-card" "rescue-card" bryn.id
     "You pick up the fallen card and set it on the gravel verge beside the sheet. A corner has bent, but the big word WELCOME is still easy to read. Bryn holds the frame steady for Pavel. ‘Nell will like that the letters are big,’ they say. ‘She can find the N in her name at the bottom.’"
     "You moved the fallen card to the verge."
     :after #("test-card")
     :reveal #(#(card verge))
     :pattern "rescue the card with ?thing")

    (Beat "sight-turn" "sight-turn" bryn.id
     "You stand beside Bryn and look around the bend. From the verge, the frame can be seen without anyone having to stand in the middle of the paving. Bryn takes a step to one side and tries Nell's height, bending their knees. ‘There! I can see the N from here.’ Pavel bends too, then has to put a hand on his knee to stand again."
     "You and Bryn found a view of the frame from the side."
     :after #("rescue-card")
     :pattern "check the turn with ?thing")

    (Beat "set-card" "set-card" pavel.id
     "Pavel picks up the card from the verge and slides its bent corner farther into the frame. He presses the other corner in as well, then lets go. This time the card stays where he put it. ‘A better test,’ he says, keeping his hands at his sides. Bryn calls toward the house that they are ready whenever Nell is."
     "Pavel returned the card to the frame."
     :after #("sight-turn")
     :reveal #(#(card frame))
     :pattern "settle the card with ?thing")

    (Beat "arrival" "arrival" bryn.id
     "The door opens at last. Nell comes out with her small brown cloth bag in her hand, and Bryn goes to meet her on the street. ‘I had to get my bag,’ she says in a low voice. Bryn smiles. ‘I was wondering where you'd got to. We have something for you.’ Nell looks past them at Pavel, who is trying not to smile."
     "Nell came outside carrying her own bag."
     :after #("set-card")
     :reveal #(#(nell.id street.id) #(bag.id nell.id))
     :pattern "welcome nell with ?thing")

    (Beat "read-card" "read-card" nell.id
     "Bryn reads the big word aloud. Nell finds the N underneath and puts one finger in the air beside it. ‘That's mine!’ she says. Pavel points to the sheet on the verge. Nell could hold it up herself, or you could set it on the frame for her to see. She looks from the sheet to her bag, thinking."
     "Nell saw the card and heard the two ideas for the sheet."
     :after #("arrival")
     :pattern "read the card with ?thing")

    (Beat "choose-held" "choose-held" nell.id
     "‘I want to hold the big one,’ Nell says. She lifts her free hand as high as she can. Bryn asks where she wants her bag while she does it. Nell points to the gravel verge beside the frame. She is still holding the bag, and the sheet is still on the verge; she has only said what she wants to do."
     "Nell chose to hold the sheet and set her bag on the verge."
     :after #("read-card") :group "welcome-choice"
     :pattern "choose a held welcome with ?thing")

    (Beat "park-bag" "park-bag" nell.id
     "Nell crouches and sets her cloth bag on the gravel verge, clear of the paving. The firm handle falls against its brown side. She takes her hand away, looks at Bryn, and opens both hands for the sheet. ‘I can see my bag here,’ she says. Bryn stays beside her while Pavel holds down a corner of the paper."
     "Nell set her bag on the verge."
     :after #("choose-held")
     :reveal #(#(bag.id verge))
     :pattern "settle the bag with ?thing")

    (Beat "raise-sheet" "raise-sheet" nell.id
     "You help Nell lift the sheet from the verge. She takes it in both hands and holds it up, its lower edge just above her boots. The paper bends toward her face, and she peeps over it at Pavel. ‘Can you see me?’ she asks. ‘I can see two eyes,’ he says. Bryn holds a corner until Nell has a good grip."
     "Nell lifted and holds the sheet."
     :after #("park-bag")
     :reveal #(#(sheet nell.id))
     :pattern "raise the sheet with ?thing")

    (Beat "held-end" "held-end" nell.id
     "Nell gives the sheet a little shake. Pavel calls, ‘Welcome, Nell!’ and Bryn joins in, much louder than they meant to. Nell laughs from behind the paper. Her bag remains on the verge where she put it; she can pick it up when she is ready to go with Bryn. For now she keeps both hands on her welcome."
     "Nell holds the sheet while her bag remains on the verge."
     :after #("raise-sheet")
     :pattern "finish the held welcome with ?thing")

    (Beat "choose-frame" "choose-frame" nell.id
     "Nell points to the frame. ‘There. I want to see it,’ she says, drawing her bag close to her side. Pavel makes a wide shape with his hands to show how the sheet might sit above the card. Nell nods. Nothing has been moved yet: the sheet is on the verge, and Nell still has her bag."
     "Nell chose to see the sheet on the frame."
     :after #("read-card") :group "welcome-choice"
     :pattern "choose a framed welcome with ?thing")

    (Beat "hang-sheet" "hang-sheet" pavel.id
     "You lift the sheet from the verge and set it across the top of the small frame. Pavel steadies the frame while you work. The card can still be seen below the sheet, though one paper edge hangs down over a letter. Nell keeps her bag in her hand and steps beside Bryn to see the two pieces together."
     "You moved the sheet from the verge to the frame."
     :after #("choose-frame")
     :reveal #(#(sheet frame))
     :pattern "hang the sheet with ?thing")

    (Beat "tuck-edge" "tuck-edge" pavel.id
     "Pavel points to the edge hiding a letter. You fold it back over the top of the frame, and he presses the crease with a broad finger. The whole word shows again. Nell checks from beside Bryn. ‘There's the N,’ she says. Pavel takes his hand away carefully; the folded edge stays in place, and Nell keeps hold of her bag."
     "You and Pavel folded the edge of the sheet clear of the card."
     :after #("hang-sheet")
     :pattern "tuck the edge with ?thing")

    (Beat "frame-end" "frame-end" nell.id
     "Bryn and Pavel say, ‘Welcome, Nell!’ Nell looks up at the sheet, then down at the card. She gives a small bow to the frame and holds her bag against her leg. ‘Now we can go to the shop,’ she tells Bryn, though she stays another moment to look at the N. The sheet remains on the frame."
     "The sheet remains on the frame; Nell keeps her bag."
     :after #("tuck-edge")
     :pattern "finish the framed welcome with ?thing")

    (Beat "path-talk" "path-talk" bryn.id
     "Bryn tells you how the sheet came to be there. ‘I thought Pavel had the far corner, and he thought I had it. Then the wind came between us.’ They make a little gap with their hands. ‘I'd like Nell to see a surprise, but I don't want someone walking into our paper before she gets here.’ Pavel gives them a quick smile."
     "Bryn described the first slip of the sheet."
     :pattern "ask ?thing about the path")

    (Beat "wind-talk" "wind-talk" pavel.id
     "Pavel rubs his chin. ‘I was so pleased with the frame that I didn't let go at first. That wasn't much of a test.’ He holds out both empty hands to show you. ‘A card can look very settled while someone's still holding it.’ He grins at Bryn. ‘Next time I'll give the wind a turn before I say it's ready.’"
     "Pavel described the mistake in his first test."
     :after #("test-card")
     :pattern "ask ?thing about the wind")

    (Beat "frame-talk" "frame-talk" pavel.id
     "Pavel shows you the two little corners that hold the card. ‘I brought this for the big word, not for a score or a list,’ he says. ‘Nell can see the letters from her height.’ He points to the top as well. ‘There's room for the sheet there if that's what she wants. She might have a better idea than either of us.’"
     "Pavel explained the small frame."
     :after #("set-card")
     :pattern "ask ?thing about the frame")

    (Beat "waiting-talk" "waiting-talk" bryn.id
     "‘I heard Nell moving about inside,’ Bryn says. ‘I didn't know she'd gone back for her bag.’ They smile at her. ‘I was ready to call again, but she had her own idea of what she needed before our trip.’ Nell touches the handle with one finger. ‘Shop,’ she says, and Bryn answers, ‘Yes, after the welcome.’"
     "Bryn described waiting for Nell."
     :after #("arrival")
     :pattern "ask ?thing about waiting")

    (Beat "bag-talk" "bag-talk" nell.id
     "Nell says, ‘It's my shop bag.’ Bryn tells you that the cloth is brown with gray trim, and Nell likes its firm handle. ‘I can carry it,’ she says, curling her fingers as if around the grip. Bryn nods. ‘It's Nell's. If anyone wants to move or borrow it, they can ask her.’ Nell gives you a quick, deliberate nod too."
     "Nell described her own cloth bag."
     :after #("arrival")
     :pattern "ask ?thing about the bag")

    (Beat "letters-talk" "letters-talk" nell.id
     "Nell makes an N in the air with one finger. Her first line goes sideways, and she stops to look at Bryn. They make the shape slowly beside her, without taking her hand. Nell tries again and smiles. ‘That one's mine.’ Pavel says he made the letters big so she could find them, and Nell asks him to make an N in the air too."
     "Nell tried making the letter N in the air."
     :after #("read-card")
     :pattern "ask ?thing about the letters"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {bryn.id street.id pavel.id street.id nell.id home.id}
  :props {bag.id home.id
          verge street.id frame street.id sheet street.id card frame}
  :local {verge (Entity "feature" "the gravel verge" #("verge" "gravel")
                        "A strip of gravel beside the paved path.")
          frame (Entity "feature" "the small frame" #("frame")
                        "A small frame with corners to hold a card and room across its top.")
          sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                        "A wide paper sheet for Nell's welcome.")
          card (Entity "feature" "the welcome card" #("card")
                       "A card with WELCOME in big letters and Nell's name below.")}
  :fixtures [bag.id verge frame sheet card]
  :open-holders {verge "on" frame "on"}
  :aliases {nell.id #("nell") bryn.id #("bryn") pavel.id #("pavel")
            bag.id #("bag" "cloth bag")}
  :answers {"where is the sheet" sheet-place
            "where is nells bag" bag-place
            "where is the card" card-place
            "where is nell" nell-place
            "what happened to the card" card-story
            "what did nell choose" welcome-choice
            "why is nell late" delay-story
            "how is the welcome going" welcome-progress}
  :village v))

(setv common
 #("ask bryn about the path"
   "where is the sheet"
   "free the path with pavel"
   "where is the sheet"
   "where is the card"
   "test the card with pavel"
   "where is the card"
   "rescue the card with bryn"
   "where is the card"
   "check the turn with bryn"
   "settle the card with pavel"
   "where is the card"
   "where is nells bag"
   "welcome nell with bryn"
   "where is nells bag"
   "read the card with nell"))

(setv walkthroughs
 {"held-end"
  (+ common
     #("what did nell choose"
       "choose a held welcome with nell"
       "what did nell choose"
       "where is nells bag"
       "settle the bag with nell"
       "where is nells bag"
       "where is the sheet"
       "raise the sheet with nell"
       "where is the sheet"
       "finish the held welcome with nell"))
  "frame-end"
  (+ common
     #("what did nell choose"
       "choose a framed welcome with nell"
       "what did nell choose"
       "where is the sheet"
       "hang the sheet with pavel"
       "where is the sheet"
       "tuck the edge with pavel"
       "finish the framed welcome with nell"))})

(setv optional-walkthroughs
 {"held-end"
  (+ common
     #("ask pavel about the wind"
       "ask pavel about the frame"
       "ask bryn about waiting"
       "ask nell about the bag"
       "ask nell about the letters"
       "choose a held welcome with nell"
       "settle the bag with nell"
       "raise the sheet with nell"
       "where is nells bag"
       "finish the held welcome with nell"))
  "frame-end"
  (+ common
     #("ask pavel about the wind"
       "ask pavel about the frame"
       "ask bryn about waiting"
       "ask nell about the bag"
       "ask nell about the letters"
       "choose a framed welcome with nell"
       "hang the sheet with pavel"
       "tuck the edge with pavel"
       "where is nells bag"
       "finish the framed welcome with nell"))})
