"An early invitation meets a screen on Gravel Cross."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "meg-gray-pencil")
      meg (v.fact "meg-gray")
      nia (v.fact "nia-gray")
      home (v.fact "eastgate-27-gravel-cross")
      street (v.fact "gravel-cross")
      avenue (v.fact "east-avenue")
      needle-room (v.fact "eastgate-needle-room")
      sheet "early-flower-sheet"
      near-stand "early-flower-near-stand"
      far-stand "early-flower-far-stand"
      screen "early-flower-screen"
      screen-face "early-flower-screen-face")

(assert (and (= (pencil.one "owner") meg.id)
             (= (pencil.one "kept-at") home.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "loan") "ask")
             (pencil.allowed? "lend" meg.id)))
(assert (and (= (get meg.fields "pronouns") "she")
             (= (get nia.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (get needle-room.fields "access") "staff")))
(assert (and (in avenue.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("meg-gray-pencil" "meg-gray" "nia-gray"
                     "eastgate-27-gravel-cross" "gravel-cross"
                     "east-avenue" "eastgate-needle-room"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sheet-place [w]
  (if (= (.get w.positions sheet) screen)
    "The sheet is tucked behind the screen face. Meg cannot see the paper from her side."
    (at-item w sheet)))

(defn invitation-state [w]
  (cond
    (in "explain-invitation" w.story)
      "Meg meant that Nia could join the flower drawing later. Nia heard an invitation to come early and start it."
    (in "hear-nia" w.story)
      "Nia says she came early because she thought Meg wanted her to start the flower drawing. Meg has not yet explained what she meant."
    True
      "Nia has arrived early. She and Meg have not yet compared what they heard."))

(defn plan-state [w]
  (cond
    (in "near-move" w.story)
      "Nia chose to point while the visitor draws. The sheet is on the near stand."
    (in "east-move" w.story)
      "Nia chose a drawing turn on East Avenue. The sheet is on the east stand."
    (in "choose-near" w.story)
      "Nia chose to stay on Gravel Cross. The sheet has not yet been brought out from behind the screen."
    (in "choose-east" w.story)
      "Nia chose the clear place on East Avenue. The sheet has not yet been moved there."
    (in "settle-options" w.story)
      "Nia can choose the near stand or the clear place on East Avenue. The sheet has not moved for either plan."
    True
      "No place for the drawing has been chosen."))

(defn drawing-state [w]
  (cond
    (in "nia-draws" w.story)
      "Nia has drawn a tall flower on the sheet beside the visitor's first flower."
    (in "near-point" w.story)
      "The visitor has drawn the flower Nia chose. Nia has pointed out where she wants another."
    (or (in "near-write" w.story) (in "east-write" w.story))
      "The visitor has drawn the first flower Nia chose."
    True
      "There is no flower on the sheet yet."))

(defn screen-state [w]
  (cond
    (in "try-screen" w.story)
      (if (= (.get w.positions sheet) screen)
        "Nia tried to show Meg the sheet behind the screen, but Meg could not see its face. It is still there."
        "Nia tried to show Meg the sheet behind the screen, but Meg could not see its face. The sheet has since been moved.")
    True
      "Nia has not yet tried the sheet behind the screen."))

(setv story-type
  (connected-story
    "Nia's Flowers Beyond the Screen"
    street.id
    "A sheet of paper lifts in the breeze as Nia arrives on Gravel Cross. ‘I'm early, so I can start!’ she calls. Meg, standing beside a low screen, looks up in surprise. She has her pencil with her and a flower drawing in mind, but she seems to have expected Nia later."
    "Help Meg and Nia find a place where Nia can take part in the flower drawing."
    {"near-end" #("flowers-near" "The sheet stays on the near stand, with Nia beside it and Meg's pencil back in Meg's hand.")
     "east-end" #("flowers-east" "The sheet stays on the stand on East Avenue, with Nia's flower beside the first one and Meg's pencil back with Meg.")}
    #(
      (Beat "hear-nia" "hear-nia" nia.id
        "Nia catches the edge of the sheet before the breeze can lift it again. ‘Meg said I could come and help with flowers. I thought if I came early, I could start the drawing before she was ready.’ She points to the blank paper on the near stand. ‘I already know which flower should go first. Can I show her?’"
        "Nia explains why she came early."
        :pattern "ask ?thing why she came")

      (Beat "try-screen" "try-screen" nia.id
        "You suggest trying the other side of the low screen. Nia lifts the sheet from the stand and tucks it behind the screen face, where she thinks it will stay out of the breeze. ‘There! Can you see?’ Meg bends toward her voice, then shakes her head. The screen hides the paper from Meg's side. Nia's first idea has kept it still but made it hard to share."
        "Nia put the sheet behind the screen; Meg could not see it."
        :after #("hear-nia")
        :reveal #(#(sheet screen))
        :pattern "try the screen with ?thing")

      (Beat "explain-invitation" "explain-invitation" meg.id
        "Meg speaks softly, but Nia stops to listen. ‘I meant you could join me for the drawing later, after I got the flowers ready. I didn't mean you had to wait away from me until then.’ Nia's face changes. ‘Oh. I thought early was what you wanted.’ Meg smiles. ‘I'm glad you're here. Let's find a way to start together.’"
        "Meg explains the invitation and welcomes Nia."
        :after #("try-screen")
        :pattern "ask ?thing what she meant")

      (Beat "call-nia" "call-nia" nia.id
        "‘I don't want to sit and watch a blank sheet,’ Nia says. ‘I want to choose the flowers, and I want Meg to see them too.’ Meg says she wants room to make a drawing she can use when she works with flowers. Nia considers that. ‘Then the first one can be easy to see. A big one, not a little dot.’"
        "Nia wants to choose flowers that Meg can see."
        :after #("explain-invitation")
        :pattern "call ?thing into the talk")

      (Beat "weigh-distance" "weigh-distance" meg.id
        "Meg looks from the screen toward the open road. ‘We could bring the sheet back to that near stand and work here. Or we could take it to the clear stand on East Avenue. There's more room there, but we would have to walk around the screen and along the road.’ Nia leans out to look. Neither place has the sheet yet."
        "Meg names a near place and a farther clear place."
        :after #("call-nia")
        :pattern "weigh the distance with ?thing")

      (Beat "lend-pencil" "lend-pencil" meg.id
        "You ask about the pencil. Meg draws it from her pocket and places the small, cream wood pencil in your hand. ‘It's mine, and I brought it from my desk. You may use it for the flowers. You can pass it to Nia if she wants a turn; please bring it back to me when you're done.’ The round pencil feels firm between your fingers."
        "Meg lends her pencil for the drawing."
        :after #("weigh-distance")
        :reveal #(#(pencil.id "pack"))
        :pattern "request the pencil from ?thing")

      (Beat "settle-options" "settle-options" nia.id
        "Nia looks toward the near stand, then along the way to East Avenue. ‘Here, I could point while you draw. Over there, I'd like to draw one myself after you start.’ Meg says either would help her see Nia's idea. Nia asks you to choose with her. The sheet remains behind the screen while you decide; the pencil is still in your hand."
        "Nia offers two ways to take part."
        :after #("lend-pencil")
        :pattern "settle the options with ?thing")

      (Beat "choose-near" "choose-near" nia.id
        "‘Let's stay here,’ Nia says when you choose the near stand. ‘I'll show you the flower with my finger, and you can draw it where Meg can see.’ Meg moves aside from the screen to make room. Nobody has moved the sheet yet. Nia waits for you to reach around the screen rather than trying to show the hidden paper again."
        "Nia chooses to point while the visitor draws nearby."
        :after #("settle-options")
        :group "flower-place"
        :pattern "choose the near place with ?thing")

      (Beat "near-move" "near-move" meg.id
        "Meg holds the screen steady while you reach around it. You draw the sheet out and spread it on the near stand. A corner lifts; Nia presses it flat with one finger. ‘Now I can see the whole sheet,’ Meg says. The screen still stands where it was, but the paper is no longer hidden behind its face."
        "The visitor moves the sheet onto the near stand."
        :after #("choose-near")
        :reveal #(#(sheet near-stand))
        :pattern "draw the sheet out with ?thing")

      (Beat "near-write" "near-write" meg.id
        "Nia points to a place on the sheet. ‘A flower with five big petal shapes, please.’ You use Meg's pencil to draw it there, with a round center and a short stem. Meg bends close enough to see. ‘I like the space between those petal shapes,’ she says. Nia counts them aloud, then lifts her finger so the pencil can pass."
        "The visitor draws Nia's first flower on the near sheet."
        :after #("near-move")
        :carry #(pencil.id)
        :pattern "write the near flower with ?thing")

      (Beat "near-point" "near-point" nia.id
        "Nia moves her finger to a clear place beside the flower. ‘Another can go here later. Give it a long stem, so it can stand above this one.’ Meg follows the line Nia makes in the air. ‘I can use that when I arrange them,’ she says. Nia grins at the drawing. The sheet stays on the near stand."
        "Nia points out a place for another flower."
        :after #("near-write")
        :pattern "invite ?thing to point")

      (Beat "near-end" "near-end" meg.id
        "You place the pencil back in Meg's hand. She turns it between her fingers and looks at the flower on the near stand. ‘We'll leave the second space for now,’ she says. Nia keeps a finger beside it, not on the drawing. ‘I can tell you about that one while you get the flowers.’ Meg makes room beside her."
        "Meg gets her pencil back; the sheet remains near Nia."
        :after #("near-point")
        :carry #(pencil.id)
        :reveal #(#(pencil.id meg.id))
        :pattern "return the near pencil to ?thing")

      (Beat "choose-east" "choose-east" nia.id
        "‘East Avenue!’ Nia says when you choose the farther place. ‘I want a turn with the pencil after the first flower.’ Meg agrees. She points along the road around the screen, toward the clear stand. For the moment the sheet is still behind the screen. Nia waits with Meg while you make ready to bring it out."
        "Nia chooses the farther place and wants a drawing turn."
        :after #("settle-options")
        :group "flower-place"
        :pattern "choose east avenue with ?thing")

      (Beat "east-move" "east-move" meg.id
        "You reach behind the screen and bring out the sheet. Meg takes its edges, and Nia walks beside her as they go around the screen and along to East Avenue. Meg lays the paper on the clear stand there. ‘Come along,’ Nia calls back. The screen and the empty near stand remain on Gravel Cross; you still have Meg's pencil."
        "Meg and Nia move the sheet to East Avenue."
        :after #("choose-east")
        :reveal #(#(sheet far-stand) #(meg.id avenue.id) #(nia.id avenue.id))
        :pattern "carry the sheet east with ?thing")

      (Beat "east-write" "east-write" meg.id
        "On East Avenue, Nia points to the middle of the sheet. ‘Start with five big petal shapes, please.’ You draw a round center, five petal shapes and a short stem with Meg's pencil. Meg can stand beside Nia and see the lines as they appear. ‘There's room for another,’ she says. Nia holds out her hand, then waits for you."
        "The visitor draws Nia's first flower on the east sheet."
        :after #("east-move")
        :carry #(pencil.id)
        :pattern "write the east flower with ?thing")

      (Beat "nia-draws" "nia-draws" nia.id
        "You pass Meg's pencil to Nia, as Meg offered. Nia draws a tall stem beside the first flower, then adds a flower with long, thin petal shapes. ‘Mine can see over yours,’ she says. Meg laughs softly and follows each stem with her eyes. Nia keeps the pencil in her hand, and both flowers stay visible on the sheet."
        "Nia takes the lent pencil and draws a second flower."
        :after #("east-write")
        :carry #(pencil.id)
        :reveal #(#(pencil.id nia.id))
        :pattern "offer the pencil to ?thing")

      (Beat "east-end" "east-end" meg.id
        "Meg asks for her pencil back, and Nia gives it to her. Nia stands beside the East Avenue sheet, looking at the tall flower. ‘I didn't have to wait to have an idea,’ she says. ‘And I got to draw it.’ Meg nods. ‘I can see both of them from here. Let's keep the sheet on this stand for a little while.’"
        "Nia returns the pencil to Meg; the drawing remains on East Avenue."
        :after #("nia-draws")
        :reveal #(#(pencil.id meg.id))
        :pattern "return the east pencil to ?thing")

      (Beat "early-detail" "early-detail" nia.id
        "‘I heard “come and help” and I thought the earlier I came, the more help I could be,’ Nia says. ‘I even chose the five petal shapes on my way here.’ She opens her hand and counts them on her fingers. ‘I didn't know Meg meant later. I didn't ask, because I was busy thinking about the flower.’"
        "Nia describes what she thought on her way."
        :after #("hear-nia")
        :pattern "ask ?thing about arriving early")

      (Beat "screen-detail" "screen-detail" meg.id
        "‘The screen is low enough to speak over,’ Meg says, ‘but I couldn't see the paper when Nia tucked it behind the face. I could hear her very well.’ She smiles at Nia. ‘That's why I shook my head, not because I didn't want to see your idea.’ Nia nods. ‘I thought the paper would be easy to see there.’"
        "Meg explains what the screen hid when Nia tried it."
        :after #("try-screen")
        :pattern "ask ?thing about the screen")

      (Beat "pencil-detail" "pencil-detail" meg.id
        "‘The pencil is mine,’ Meg says. ‘I keep it at my desk at home, and I brought it out with me today. It's good for a small drawing because the point lets me leave space between the lines.’ She describes the cream wood and the gray trim. ‘I like being able to see each petal on its own.’"
        "Meg describes her pencil and why she brought it."
        :after #("explain-invitation")
        :pattern "ask ?thing about her pencil")

      (Beat "flower-detail" "flower-detail" nia.id
        "Nia makes a broad circle in the air. ‘The first flower has a round middle. The petal shapes are big enough that you can count them without putting your nose on the paper.’ Meg tries the shape with one finger in the air too. ‘And a stem?’ she asks. ‘A short one first,’ Nia says, ‘so there's room above it.’"
        "Nia describes the flower she has in mind."
        :after #("call-nia")
        :pattern "ask ?thing about the flower")
      )
    :rooms [street.id avenue.id home.id needle-room.id]
    :closed [home.id needle-room.id]
    :cast {meg.id street.id nia.id street.id}
    :props {pencil.id meg.id
            sheet near-stand
            near-stand street.id
            far-stand avenue.id
            screen street.id
            screen-face screen}
    :local {sheet (Entity "feature" "the flower sheet" #("sheet" "paper")
                    "A sheet of paper for Meg and Nia's flower drawing.")
            near-stand (Entity "feature" "the near stand" #("near stand")
                         "A small stand on Gravel Cross, with a flat top.")
            far-stand (Entity "feature" "the east stand" #("east stand")
                        "A small stand in the clear place on East Avenue.")
            screen (Entity "feature" "the low screen" #("screen")
                     "A low screen beside the stand on Gravel Cross, with room to tuck paper behind its face.")
            screen-face (Entity "feature" "the screen face" #("screen face")
                          "The broad face of the low screen.")}
    :fixtures [pencil.id sheet near-stand far-stand screen screen-face]
    :open-holders {near-stand "on" far-stand "on" screen "in"}
    :holder-covers {screen screen-face}
    :aliases {meg.id #("meg") nia.id #("nia") pencil.id #("pencil")}
    :answers {"where is megs pencil" pencil-place
              "where is the sheet" sheet-place
              "what was the invitation" invitation-state
              "what is the plan" plan-state
              "what is on the sheet" drawing-state
              "what happened at the screen" screen-state}
    :village v))

(setv common
  #("ask nia why she came"
    "where is the sheet"
    "try the screen with nia"
    "where is the sheet"
    "ask meg what she meant"
    "call nia into the talk"
    "weigh the distance with meg"
    "where is megs pencil"
    "request the pencil from meg"
    "where is megs pencil"
    "settle the options with nia"))

(setv walkthroughs
  {"near-end"
   (+ common
      #("choose the near place with nia"
        "what is the plan"
        "draw the sheet out with meg"
        "where is the sheet"
        "write the near flower with meg"
        "invite nia to point"
        "what is on the sheet"
        "return the near pencil to meg"))
   "east-end"
   (+ common
      #("choose east avenue with nia"
        "what is the plan"
        "carry the sheet east with meg"
        "where is the sheet"
        "go to east avenue"
        "write the east flower with meg"
        "offer the pencil to nia"
        "what is on the sheet"
        "return the east pencil to meg"))})

(setv optional-common
  #("ask nia why she came"
    "ask nia about arriving early"
    "try the screen with nia"
    "ask meg about the screen"
    "ask meg what she meant"
    "ask meg about her pencil"
    "call nia into the talk"
    "ask nia about the flower"
    "weigh the distance with meg"
    "request the pencil from meg"
    "settle the options with nia"))

(setv optional-walkthroughs
  {"near-end"
   (+ optional-common
      #("choose the near place with nia"
        "draw the sheet out with meg"
        "write the near flower with meg"
        "invite nia to point"
        "return the near pencil to meg"))
   "east-end"
   (+ optional-common
      #("choose east avenue with nia"
        "carry the sheet east with meg"
        "go to east avenue"
        "write the east flower with meg"
        "offer the pencil to nia"
        "return the east pencil to meg"))})
