"An early arrival changes a sign on Miller Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "elin-venn-pencil")
      elin (v.fact "elin-venn")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      home (v.fact "alderbank-21-miller-row")
      street (v.fact "miller-row")
      elin-pronouns (get elin.fields "pronouns")
      mina-pronouns (get mina.fields "pronouns")
      salim-pronouns (get salim.fields "pronouns")
      home-access (get home.fields "access")
      street-access (street.attribute "access")
      sheet "venn-invite-sheet"
      crate "venn-invite-crate"
      board "venn-invite-board")

(assert (and (= (pencil.one "owner") elin.id)
             (pencil.allowed? "lend" elin.id)
             (pencil.allowed? "shift" elin.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (= home-access "family"))
(assert (and (= (home.one "street") street.id) (= street-access "open")))
(assert (and (= elin-pronouns "she") (= mina-pronouns "she")
             (= salim-pronouns "he")))

(setv entry-room street.id
      anchor-facts #("elin-venn-pencil" "elin-venn" "mina-dari"
                     "salim-dari" "alderbank-21-miller-row" "miller-row"))

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn invitation-state [w]
  (cond
    (in "show-space" w.story)
    "Mina knows Elin meant that she could come before the picture was ready. Mina had understood that she must finish a picture first."
    (in "salim-words" w.story)
    "Salim has repeated what he told Mina. Elin has not yet shown Mina the empty sheet."
    (in "elin-meaning" w.story)
    "Elin has explained what she meant, but Mina has not yet had a chance to see the empty space."
    (in "early-arrival" w.story)
    "Mina arrived early and thought she needed a finished picture before she could join in."
    True
    "Mina is here early. You have not yet asked what she understood."))

(defn plan-state [w]
  (cond
    (in "small-end" w.story)
    "Mina has the folded sign to carry; Elin has her pencil back."
    (in "write-small" w.story)
    "Mina has written on the folded sign. She and the sign are together."
    (in "fold-small" w.story)
    "The sheet is folded and Mina has it. The small sign can travel with her."
    (in "choose-small" w.story)
    "Mina chose a small sign to carry. The sheet has not been folded yet."
    (in "wide-end" w.story)
    "The wide sign is on the board, where it can be seen from the street."
    (in "write-wide" w.story)
    "Mina has written and drawn on the wide sheet on the board."
    (in "spread-wide" w.story)
    "The sheet is on the board, ready for the wide sign."
    (in "choose-wide" w.story)
    "Mina chose a wide sign for the board. The sheet is still on the crate."
    (in "show-space" w.story)
    "Mina can help make a wide sign on the board or a small one to carry."
    True
    "No sign has been chosen yet."))

(defn writing-state [w]
  (cond
    (in "write-small" w.story)
    "Mina wrote COME IN and drew a little door on the folded sheet. She has the sheet; its writing is not on public display."
    (in "write-wide" w.story)
    "Mina wrote COME IN and drew a big door on the sheet. The writing is visible on the board."
    (in "spread-wide" w.story)
    "The sheet is on the board. Mina has not written the sign yet."
    (in "fold-small" w.story)
    "The sheet has been folded, but Mina has not written the sign yet."
    True
    "The sheet is blank. Elin brought it out for a sign, not as a finished picture."))

(defn pencil-state [w]
  (cond
    (in "small-end" w.story)
    "Elin has her pencil back after Mina used it."
    (in "lend-small" w.story)
    "Mina has Elin's pencil for the small sign."
    (in "lend-wide" w.story)
    "Mina has Elin's pencil for the wide sign."
    (in "lend-pencil" w.story)
    (if (w.carried? pencil.id)
      "Elin lent you her pencil for the sign."
      (+ "Elin lent you her pencil for the sign. " (at-item w pencil.id)))
    (in "bring-pencil" w.story)
    "Elin brought her pencil out and has not lent it yet."
    True
    "Elin's pencil is kept at home. She has not brought it out."))

(setv story-type
  (connected-story
    "Mina and the Empty Invitation"
    street.id
    "A sheet of paper slides across a crate on Miller Row. Mina catches one corner before it falls. ‘I'm early,’ she says, ‘and I haven't made the picture.’ Elin looks up from a small board. ‘What picture?’ Salim stands beside Mina, one hand still raised from pointing at the blank sheet. The three have come to make a sign for a street drawing game."
    "Help Mina take part in making the sign, in a form she chooses."
    {"wide-end" #("wide-sign" "The wide sign stays on the board. Mina can point to the door she drew.")
     "small-end" #("small-sign" "Mina keeps the folded sign with her. She can open it for someone who comes along.")}
    #((Beat "early-arrival" "hear-arrival" mina.id
       "Mina presses the corner of the sheet flat. ‘Elin said to come when I was ready. I came early, but I don't have a picture ready.’ She looks at the blank paper, then at her shoes. ‘I thought I could wait until you had finished yours.’ A soft breeze lifts the other corner; Salim catches it with a finger."
       "Mina explained why she arrived early and expected to wait."
       :pattern "greet ?thing at the board")

      (Beat "elin-meaning" "hear-meaning" elin.id
       "‘Oh!’ Elin's bright voice cuts through the sound of steps on the paving. ‘I meant come when you were ready to start, not when your picture was finished.’ She turns to Mina. ‘I wanted you to help make the sign. I haven't drawn it without you.’ Mina looks up, though she keeps one hand on the paper."
       "Elin explained that her invitation was to begin together."
       :after #("early-arrival")
       :pattern "ask ?thing what she meant")

      (Beat "salim-words" "recall-words" salim.id
       "Salim's face warms. ‘I made that worse. I saw the blank sheet and told Mina to wait until it was ready. I thought you wanted a finished picture before anyone joined you.’ He lets the paper go and lifts his shoulders a little. ‘I should have asked.’ Mina says, quietly, ‘I thought you knew what Elin meant.’"
       "Salim admitted that his guess made the invitation less clear."
       :after #("elin-meaning")
       :pattern "ask ?thing what he said")

      (Beat "show-space" "show-space" mina.id
       "You point to the empty space on the sheet. ‘There's room to make it together.’ Mina bends closer. ‘Can I make the door?’ Elin says yes, and offers her a choice: a wide sign left on the board, or a smaller folded sign Mina can carry and open. Mina runs a finger above the paper, not quite touching it."
       "Mina saw the blank space and heard both ways to help."
       :after #("salim-words")
       :pattern "show the empty space to ?thing")

      (Beat "bring-pencil" "bring-pencil" elin.id
       "‘We need something to write with,’ Elin says. She goes to her home and returns with her own pencil from the desk. Its tan wood is warm in her hand, and its round edge rolls a little against her thumb. ‘It's ready. I'll keep hold of it until we know who wants to use it.’ Mina watches the pencil rather than the door."
       "Elin brought her pencil outside and holds it."
       :after #("show-space")
       :reveal #(#(pencil.id elin.id))
       :pattern "ask ?thing to bring her pencil")

      (Beat "lend-pencil" "lend-pencil" elin.id
       "You ask to borrow the pencil for the sign. Elin puts it into your hand. ‘Yes. Mina can use it too; please give it back when we're done.’ The wood feels light, with a firm grip. Salim takes his finger off the sheet now that Mina has a corner. Neither the paper nor the board has moved."
       "Elin lent you her pencil for the sign."
       :after #("bring-pencil")
       :reveal #(#(pencil.id "pack"))
       :pattern "borrow the pencil from ?thing")

      (Beat "choose-wide" "choose-wide" mina.id
       "Mina points at the board. ‘A big door there. People can see it before they get close.’ Elin likes the idea of a sign that stays in one place while the game begins. Salim holds the board steady with his foot. The sheet remains on the crate; choosing the wide sign has not moved it."
       "Mina chose a wide sign for the board."
       :after #("lend-pencil")
       :group "sign-choice"
       :pattern "choose the wide sign with ?thing")

      (Beat "spread-wide" "spread-wide" elin.id
       "At Elin's suggestion, you lift the blank sheet from the crate and spread it on the board. She holds one edge while you smooth the other with your palm. The paper makes a dry sound against the wood. ‘That gives the door room for a very big handle,’ she says. Mina grins and shows you how big with both hands."
       "You moved the sheet from the crate onto the board."
       :after #("choose-wide")
       :carry #(pencil.id)
       :reveal #(#(sheet board))
       :pattern "spread the wide sheet with ?thing")

      (Beat "lend-wide" "lend-wide" mina.id
       "You offer Mina the pencil. She takes it carefully and tries its weight in her fingers without making a mark. ‘A big door needs a big handle,’ she says, still holding her hands far apart. Elin laughs. ‘The handle can be smaller than the door.’ Salim keeps the board steady while Mina decides where to start."
       "You gave Elin's pencil to Mina for the wide sign."
       :after #("spread-wide")
       :carry #(pencil.id)
       :reveal #(#(pencil.id mina.id))
       :pattern "offer the wide pencil to ?thing")

      (Beat "write-wide" "write-wide" mina.id
       "Mina writes COME IN across the sheet, slowly enough to leave room for each letter. Under the words she draws a tall door and a round handle. Elin holds the paper flat; Salim moves his foot away when she has finished. ‘Now they can see it from here,’ Mina says, stepping back to look at her work."
       "Mina made the wide sign on the sheet."
       :after #("lend-wide")
       :pattern "invite ?thing to make the wide sign")

      (Beat "wide-end" "finish-wide" salim.id
       "Salim stands back beside you and reads the words from the street. ‘That door is hard to miss.’ Mina points out its little round handle, which he had not noticed at first. Elin leaves the sheet on the board so the sign can welcome people to the game. Mina still has the pencil; Elin asks her for it when she has finished showing the drawing."
       "The wide sign remains visible on the board."
       :after #("write-wide")
       :pattern "finish the wide welcome with ?thing")

      (Beat "choose-small" "choose-small" mina.id
       "Mina looks from the board to the sheet. ‘Could I carry it? I could show someone the door myself.’ Elin pauses, then says the sign would be smaller and not as easy to see from far away. Mina nods. ‘But I could take it to them.’ The sheet is still flat on the crate; nobody has folded it yet."
       "Mina chose a small sign that she can carry."
       :after #("lend-pencil")
       :group "sign-choice"
       :pattern "choose the small sign with ?thing")

      (Beat "fold-small" "fold-small" elin.id
       "You lift the sheet from the crate and fold it with Elin, pressing a neat crease with the side of your hand. The paper is smaller now, with room for words and a door on the outside. Mina holds out both hands, and you give her the folded sheet. ‘I can open it as well,’ she says, testing the fold."
       "You folded the sheet and gave it to Mina."
       :after #("choose-small")
       :carry #(pencil.id)
       :reveal #(#(sheet mina.id))
       :pattern "fold the small sheet with ?thing")

      (Beat "lend-small" "lend-small" mina.id
       "You offer Mina Elin's pencil. She takes it in one hand and holds the folded paper in the other. ‘Will the letters fit?’ she asks. Elin points to the space above the fold and suggests making them short and wide. Salim offers his steady hand as a support, but Mina tries her own palm first."
       "You gave Elin's pencil to Mina for the small sign."
       :after #("fold-small")
       :carry #(pencil.id)
       :reveal #(#(pencil.id mina.id))
       :pattern "offer the small pencil to ?thing")

      (Beat "write-small" "write-small" mina.id
       "Mina writes COME IN on the folded paper, then adds a little door underneath. The last letter comes close to the edge. ‘It fits!’ she says. She opens the sheet and closes it again, pleased that the door comes back into view. Salim asks to see it; Mina turns the small sign toward him."
       "Mina made the small sign on the folded sheet."
       :after #("lend-small")
       :pattern "invite ?thing to make the small sign")

      (Beat "small-end" "finish-small" mina.id
       "Mina gives the pencil back to Elin and keeps the folded sign. She walks a few steps toward you, opens it, and says, ‘Come in.’ From across the street the little words would be hard to read, but she can carry them to someone and say them herself. Elin smiles. ‘I like hearing you invite me.’"
       "Mina holds the small sign; Elin has her pencil back."
       :after #("write-small")
       :reveal #(#(pencil.id elin.id))
       :pattern "finish the small welcome with ?thing")

      (Beat "ask-drawing" "hear-drawing" mina.id
       "Mina holds a finger in the air and traces a door without touching the sheet. ‘I like drawing things people can go through,’ she says. ‘A door can be open even if you can't see what's on the other side.’ She adds a round handle in the air, then smiles at how small her finger makes it."
       "Mina described the door she wants to draw."
       :after #("show-space")
       :pattern "ask ?thing about drawing doors")

      (Beat "ask-pencil" "hear-pencil" elin.id
       "‘It's my pencil,’ Elin says. ‘I usually keep it on my desk. The wood feels smooth, and I can write quite small with it.’ She shows you how she holds her fingers when she writes. ‘I don't mind lending it when someone asks. I do like knowing who has it, so I can ask for it back.’"
       "Elin described her pencil and how she lends it."
       :after #("bring-pencil")
       :pattern "ask ?thing about her pencil")

      (Beat "ask-board" "hear-board" salim.id
       "Salim taps the edge of the board. ‘This side is flat enough for a sheet. The crate gives us somewhere else to keep the paper while we talk.’ He squints along the board, then moves his head to try another view. ‘A wide sign could be seen from farther away. A small one would need someone to show it.’"
       "Salim compared the board with a sign held close."
       :after #("show-space")
       :pattern "ask ?thing about the board")

      (Beat "ask-early" "hear-early" mina.id
       "‘I wanted to be first,’ Mina admits. ‘Not first to finish. First to see what we could make.’ She twists one foot on the paving and glances at Elin. ‘When I thought I needed a picture already, I was going to stand here and wait.’ Elin says, ‘I'm glad you told us instead.’"
       "Mina explained why she came early."
       :after #("show-space")
       :pattern "ask ?thing about arriving early")

      (Beat "ask-invitation" "hear-invitation" elin.id
       "Elin repeats her earlier words: ‘Come when you're ready.’ She rolls the words around as if testing them. ‘I knew what I meant, but I didn't say ready to start. Next time I can say that part too.’ Mina asks if that means she can still come early. ‘Most of all then,’ Elin says, and Mina laughs."
       "Elin thought about the words she used in the invitation."
       :after #("show-space")
       :pattern "ask ?thing about the invitation")

      (Beat "ask-guess" "hear-guess" salim.id
       "‘I saw empty paper and made a guess,’ Salim says. ‘Then I spoke as if I'd asked Elin already.’ He looks at Mina as if to say sorry. ‘You had every reason to think I knew.’ Mina says she did. Salim nods once, not trying to turn his guess into a joke, and asks her what sort of door she likes."
       "Salim distinguished what he saw from what he guessed."
       :after #("show-space")
       :pattern "ask ?thing about his guess"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {elin.id street.id mina.id street.id salim.id street.id}
    :props {pencil.id home.id
            sheet crate
            crate street.id
            board street.id}
    :local {sheet (Entity "feature" "the invitation sheet" #("sheet" "paper")
                         "A sheet of paper with space for words and a drawing.")
            crate (Entity "feature" "the small crate" #("crate")
                         "A small crate beside the public path.")
            board (Entity "feature" "the sign board" #("board")
                         "A flat board with room for a sheet of paper.")}
    :fixtures [sheet crate board]
    :open-holders {crate "on" board "on"}
    :aliases {elin.id #("elin")
              mina.id #("mina")
              salim.id #("salim")
              pencil.id #("pencil")}
    :answers {"where is the sheet" sheet-place
              "where is elins pencil" pencil-place
              "what did mina understand" invitation-state
              "what is the plan" plan-state
              "what is on the sheet" writing-state
              "what happened to the pencil" pencil-state}
    :village v))

(setv common
  #("greet mina at the board"
    "what did mina understand"
    "ask elin what she meant"
    "ask salim what he said"
    "show the empty space to mina"
    "what did mina understand"
    "where is elins pencil"
    "where is the sheet"
    "ask elin to bring her pencil"
    "where is elins pencil"
    "where is the sheet"
    "borrow the pencil from elin"
    "where is elins pencil"
    "where is the sheet"
    "what is the plan"))

(setv wide-route
  #("choose the wide sign with mina"
    "where is the sheet"
    "what is the plan"
    "spread the wide sheet with elin"
    "where is the sheet"
    "where is elins pencil"
    "offer the wide pencil to mina"
    "where is the sheet"
    "where is elins pencil"
    "invite mina to make the wide sign"
    "what is on the sheet"
    "finish the wide welcome with salim"))

(setv small-route
  #("choose the small sign with mina"
    "where is the sheet"
    "what is the plan"
    "fold the small sheet with elin"
    "where is the sheet"
    "where is elins pencil"
    "offer the small pencil to mina"
    "where is the sheet"
    "where is elins pencil"
    "invite mina to make the small sign"
    "what is on the sheet"
    "finish the small welcome with mina"))

(setv extra-talk
  #("ask mina about drawing doors"
    "ask elin about her pencil"
    "ask salim about the board"
    "ask mina about arriving early"
    "ask elin about the invitation"
    "ask salim about his guess"))

(setv walkthroughs
  {"wide-end" (+ common wide-route)
   "small-end" (+ common small-route)})

(setv optional-walkthroughs
  {"wide-end" (+ common extra-talk wide-route)
   "small-end" (+ common extra-talk small-route)})
