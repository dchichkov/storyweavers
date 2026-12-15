"Ron's pencil and the paper escape."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ron-ford-pencil")
      ron (v.fact "ron-ford")
      erin (v.fact "erin-muir")
      home (v.fact "maplefold-31-red-sill")
      street (v.fact "red-sill")
      gallery (v.fact "little-acorn-gallery")
      ron-pronouns (get ron.fields "pronouns")
      erin-pronouns (get erin.fields "pronouns")
      street-access (street.attribute "access")
      board "pencil-escape-board"
      ground "pencil-escape-ground"
      sheet "pencil-escape-sheet"
      arrow "pencil-escape-arrow")

(assert (and (= (pencil.one "owner") ron.id)
             (pencil.allowed? "lend" ron.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "hue") "red")))
(assert (and (= ron-pronouns "he") (= erin-pronouns "she")))
(assert (and (= (get home.fields "access") "family")
             (= street-access "open")))
(assert (and (in erin.id (gallery.targets "stewards"))
             (in gallery.id (street.targets "buildings"))))

(setv entry-room street.id
      anchor-facts #("ron-ford-pencil" "ron-ford" "erin-muir"
                     "maplefold-31-red-sill" "red-sill" "little-acorn-gallery"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn arrow-place [w]
  (at-item w arrow))

(defn line-state [w]
  (cond
    (in "draw-line" w.story)
    "The last line is drawn across the sheet."
    (in "fold-guide" w.story)
    "The last line isn't drawn. A fold and the paper arrow show where it would go."
    (in "try-fold" w.story)
    "The last line isn't drawn. You have tried a fold at the edge of the sheet."
    True
    "The last line isn't drawn yet."))

(defn loan-state [w]
  (cond
    (in "hand-back" w.story)
    "Erin has returned the pencil to Ron."
    (in "extend-choice" w.story)
    "Ron agreed to let Erin use the pencil until the gallery bell."
    (in "return-choice" w.story)
    "Erin plans to return the pencil now, but hasn't handed it back yet."
    True
    "Ron lent the pencil to Erin, and their first agreed time is here."))

(defn joke-state [w]
  (if (in "show-joke" w.story)
    "Ron reached for the paper escape arrow and brushed the sheet onto the ground. He saw the pencil in Erin's hand afterward."
    "Erin's paper arrow points away from the board. Ron hasn't yet seen her joke."))

(defn plan-state [w]
  (cond
    (in "draw-line" w.story)
    "The longer loan let you draw the last line."
    (in "fold-guide" w.story)
    "The returned-pencil plan uses a fold and an arrow instead of a drawn line."
    (in "return-choice" w.story)
    "Erin chose to return the pencil and try a fold."
    (in "extend-choice" w.story)
    "Ron agreed to more time with the pencil."
    (in "compare" w.story)
    "Erin and Ron have named two ways forward, but haven't chosen one."
    True
    "They haven't settled on a way to finish the sheet."))

(setv story-type
  (connected-story
    "The Pencil That Tried to Leave"
    street.id
    "A paper arrow on a board points down Red Sill. Erin has written PENCIL ESCAPE on it, and she is trying not to laugh. Ron approaches with his quiet smile. His red pencil is in Erin's hand: he lent it to her for a gallery sheet, and the time they agreed for its return has arrived. The last line on the sheet is still missing."
    "Help Erin and Ron settle the loan, then make the unfinished sheet useful."
    {"return-end" #("pencil-returned"
                    "Ron has his pencil. The folded sheet and its arrow remain on the board.")
     "extend-end" #("loan-extended"
                    "The last line is drawn. Ron's pencil rests on the board under the new agreement.")}
    #(
      (Beat "show-joke" "show-joke" erin.id
        "You invite Erin to show Ron the arrow. ‘It says the pencil got away,’ she says, with a straight face that lasts about a second. Ron reaches down as though to catch it. His sleeve brushes the board, and the work sheet slides onto the pavement. ‘I caught the wrong thing,’ he says. Erin opens her hand to show him the red pencil."
        "Ron's response to the joke sent the sheet onto the ground."
        :reveal #(#(sheet ground))
        :pattern "invite ?thing to show the joke")

      (Beat "notice-sheet" "notice-sheet" sheet
        "You crouch beside the sheet and hold one corner against the little breeze. A broad blank space runs across its lower half. The paper has picked up a gray mark at the edge, but the rest is dry. Erin bends to see it too. ‘That space needs a line for the gallery,’ she says. ‘I thought I'd have it done by now.’"
        "You held the fallen sheet and found the unfinished space."
        :after #("show-joke")
        :pattern "steady the sheet for ?thing")

      (Beat "ask-time" "ask-time" ron.id
        "Ron looks at the pencil in Erin's hand. ‘I said I'd have it back when I came along Red Sill. Here I am.’ He smiles, but his hand stays open at his side. He wants to write a note of his own this afternoon. ‘I can wait a little if we agree on it. I don't want to guess when it will come back.’"
        "Ron explained why the agreed return time matters."
        :after #("show-joke")
        :pattern "ask ?thing about the time")

      (Beat "show-gap" "show-gap" erin.id
        "Erin points across the blank space without touching the gray edge. She is making a sheet for the Little Acorn Gallery, where she helps as a steward. ‘I wanted a line to separate the words from the space below,’ she says. ‘It doesn't need to be a special picture. It does need to show people where the words stop.’"
        "Erin explained the missing line on her gallery sheet."
        :after #("notice-sheet")
        :pattern "show ?thing the blank space")

      (Beat "try-fold" "try-fold" sheet
        "You lift just the edge of the sheet and try a small fold across the blank space. It makes a pale straight ridge, easy to feel but not easy to see from where Ron stands. He steps closer. ‘There it is. I missed it at first.’ Erin asks you to leave the sheet where it is while they think about what the fold might need."
        "You tried a fold; Ron found that it was hard to see."
        :after #("show-gap")
        :pattern "try a fold in ?thing")

      (Beat "compare" "compare" ron.id
        "You ask Ron to consider the faint fold. Erin suggests setting her paper arrow beside it, so a visitor can find the ridge without a drawn line. Ron turns the idea over. ‘Or you could ask me for more time with the pencil,’ he says. ‘I can write my note after the gallery bell.’ Erin wants the sheet ready before then."
        "Ron and Erin considered a visible fold or a longer loan."
        :after #("ask-time" "try-fold")
        :pattern "weigh the two plans with ?thing")

      (Beat "return-choice" "return-choice" erin.id
        "Erin looks at Ron's open hand and then at the sheet. ‘Let's give it back now. I can use the fold and my funny arrow.’ Ron nods. The pencil is still in Erin's hand; neither of them has moved it yet. You agree to help with the paper once Ron has his pencil. Erin takes a breath and holds the pencil out."
        "Erin chose to return the pencil and use the fold."
        :after #("compare")
        :group "pencil-plan"
        :pattern "choose the fold with ?thing")

      (Beat "hand-back" "hand-back" erin.id
        "Erin places the red pencil in Ron's hand. He turns it once between his fingers, then closes his hand around it. ‘Thank you,’ he says. The sheet remains on the pavement, with its small fold at the edge. Erin looks at the board. ‘Now I need your hands on the paper, not on his pencil.’ Ron moves clear of the board."
        "Erin returned Ron's pencil to him."
        :after #("return-choice")
        :reveal #(#(pencil.id ron.id))
        :pattern "return the pencil with ?thing")

      (Beat "raise-fold-sheet" "raise-fold-sheet" sheet
        "You lift the sheet by two dry corners and set it on the board. The gray mark stays at the edge, away from the words. Erin holds the board steady while you ease the paper flat. The little fold is still there, though it nearly disappears in the soft light. Ron watches from the side, keeping his pencil in his hand."
        "You moved the sheet from the ground onto the board."
        :after #("hand-back")
        :reveal #(#(sheet board))
        :pattern "raise the folded ?thing")

      (Beat "fold-guide" "fold-guide" sheet
        "You press the fold across the sheet and set Erin's paper arrow on it. The arrow points along the ridge rather than away down the street. Ron leans back to his earlier place and spots it at once. ‘That I can see,’ he says. Erin laughs. ‘My escape arrow has found a job.’ There is still no pencil line across the space."
        "You placed the paper arrow on the fold."
        :after #("raise-fold-sheet")
        :reveal #(#(arrow sheet))
        :pattern "make a guide on ?thing")

      (Beat "return-end" "return-end" erin.id
        "Erin reads the words above the fold, then follows the arrow with one finger without moving it. ‘This will do for the sheet,’ she says. Ron salutes with a small lift of his closed hand. ‘And I can write my note.’ The board stays on Red Sill for the moment, with the folded sheet and arrow where you set them."
        "Erin accepted the folded guide; Ron has his pencil."
        :after #("fold-guide")
        :pattern "finish the folded guide with ?thing")

      (Beat "extend-choice" "extend-choice" ron.id
        "You ask Ron whether Erin may have the pencil until the gallery bell. He thinks of his note, then nods. ‘Yes, until the bell. I'll write afterward.’ Erin thanks him, and repeats the time so they both know what he agreed to. She still holds the pencil; asking for more time has not moved it or finished the line."
        "Ron made the loan longer, until the gallery bell."
        :after #("compare")
        :group "pencil-plan"
        :pattern "request more pencil time from ?thing")

      (Beat "lay-pencil" "lay-pencil" erin.id
        "Erin lays the pencil on the clear side of the board. Its red wood shows against the pale surface. ‘Ron says we have until the bell,’ she tells you. ‘Will you draw while I hold the sheet?’ Ron agrees that the pencil can rest there while you work. He keeps a little space beside the board for the sheet."
        "Erin placed the lent pencil on the board for the work."
        :after #("extend-choice")
        :reveal #(#(pencil.id board))
        :pattern "set the pencil ready with ?thing")

      (Beat "raise-line-sheet" "raise-line-sheet" sheet
        "You lift the sheet from the pavement and spread it on the board beside the red pencil. Erin catches the upper corners before the breeze can lift them. The gray edge is visible, but it has not reached the words. ‘I can hold these,’ she says. Ron watches the blank space and points out where the line should finish."
        "You moved the sheet from the ground onto the board."
        :after #("lay-pencil")
        :reveal #(#(sheet board))
        :pattern "raise the line ?thing")

      (Beat "draw-line" "draw-line" erin.id
        "Erin holds the sheet while you pick up Ron's pencil and draw across the blank space. The point makes a soft sound on the paper. Your line runs a little high at one end; Erin tips her head and grins. ‘It still separates the words.’ You set the pencil back on the board, where Ron can see it."
        "You drew the last line and returned the pencil to the board."
        :after #("raise-line-sheet")
        :reveal #(#(pencil.id board))
        :pattern "draw the last line with ?thing")

      (Beat "extend-end" "extend-end" ron.id
        "Ron reads the sheet from beside the board. ‘I like that it doesn't pretend to be perfectly straight,’ he says. Erin lets go of the corners and thanks you both. The pencil remains on the board under Ron's agreement. The bell has not sounded yet; Ron will have it back then, and his own note can wait until afterward."
        "The line is complete and the longer loan remains in effect."
        :after #("draw-line")
        :pattern "finish the pencil line with ?thing")

      (Beat "ask-joke" "ask-joke" erin.id
        "Erin admits that she made the arrow while Ron was on his way. ‘I thought he'd see it and ask where the pencil had gone. I was going to open my hand and say it hadn't got far.’ She smiles at Ron. ‘I didn't think the sheet would travel instead.’ Ron says the sheet made a better escape than the pencil."
        "Erin described the joke she had planned."
        :after #("show-joke")
        :pattern "ask ?thing how the joke began")

      (Beat "ask-note" "ask-note" ron.id
        "Ron says he wants to write a short note for someone later in the afternoon. He taps his pocket and smiles. ‘Nothing very special. I know what I want to say, and I'd like to write it myself.’ He had chosen the return time because he expected to be passing this way, not because he wanted to hurry Erin."
        "Ron explained the note he wanted to write."
        :after #("ask-time")
        :pattern "ask ?thing about his note")

      (Beat "ask-gallery" "ask-gallery" erin.id
        "Erin says she helps at the Little Acorn Gallery as a steward, and she teaches too. ‘I like a sheet that tells people where to start without telling them what to think,’ she says. The words above the blank space are short enough to read from nearby. She wanted the space below them to stay open for people to consider."
        "Erin explained what she wanted the gallery sheet to do."
        :after #("show-gap")
        :pattern "ask ?thing about the gallery sheet")

      (Beat "ask-sight" "ask-sight" ron.id
        "Ron recalls standing back from the little fold when you first tried it. ‘My eyes found the words, but they went straight past the ridge. When I came closer, I could see it.’ He holds two fingers a little way apart. ‘A person looking from the street might stand farther away than that. A useful sign should be easy to notice.’"
        "Ron described what he saw during the first fold test."
        :after #("try-fold")
        :pattern "ask ?thing about seeing the fold")

      (Beat "ask-arrow" "ask-arrow" erin.id
        "Erin describes cutting the arrow from a piece of paper before Ron arrived. She made it broad so he could read the joke from the street. ‘I nearly made it tiny,’ she says. ‘Then I thought he'd have to come right up to the board to see it, and that would give the game away.’ Ron says the broad arrow really caught his eye."
        "Erin described making the paper arrow."
        :after #("show-joke")
        :pattern "ask ?thing about making the arrow")
      )
    :rooms [street.id home.id gallery.id]
    :closed [home.id]
    :cast {ron.id street.id erin.id street.id}
    :props {pencil.id erin.id board street.id ground street.id
            sheet board arrow board}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board with room for a sheet of paper.")
            ground (Entity "feature" "the pavement patch" #("patch")
                     "A dry patch of pavement beside the board.")
            sheet (Entity "feature" "the work sheet" #("sheet")
                    "A paper sheet with words above a broad space.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A broad paper arrow with a few words on it.")}
    :fixtures [pencil.id board ground sheet arrow]
    :open-holders {board "on" ground "on" sheet "on"}
    :aliases {ron.id #("ron") erin.id #("erin") pencil.id #("pencil")}
    :answers {"where is rons pencil" pencil-place
              "where is the work sheet" sheet-place
              "where is the paper arrow" arrow-place
              "what happened to the line" line-state
              "what is the pencil agreement" loan-state
              "what happened to the joke" joke-state
              "what is the plan" plan-state}
    :village v))

(setv q #("where is rons pencil")
      common
      (+ #("invite erin to show the joke")
         q
         #("steady the sheet for sheet")
         q
         #("ask ron ford about the time")
         q
         #("show erin the blank space")
         q
         #("try a fold in sheet")
         q
         #("weigh the two plans with ron")
         q)
      returned
      (+ common
         #("choose the fold with erin muir")
         q
         #("return the pencil with erin")
         q
         #("raise the folded sheet")
         q
         #("make a guide on sheet")
         q)
      extended
      (+ common
         #("request more pencil time from ron")
         q
         #("set the pencil ready with erin")
         q
         #("raise the line sheet")
         q
         #("draw the last line with erin muir")
         q)
      extras
      (+ #("ask erin how the joke began")
         q
         #("ask ron about his note")
         q
         #("ask erin about the gallery sheet")
         q
         #("ask ron about seeing the fold")
         q
         #("ask erin about making the arrow")
         q))

(setv walkthroughs
  {"return-end" (+ returned #("finish the folded guide with erin"))
   "extend-end" (+ extended #("finish the pencil line with ron ford"))}
  optional-walkthroughs
  {"return-end" (+ returned extras #("finish the folded guide with erin"))
   "extend-end" (+ extended extras #("finish the pencil line with ron"))})
