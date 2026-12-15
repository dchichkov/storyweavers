"The blank side of a sheet gives Erin and Sami an idea for a small show."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "erin-muir-cloth-bag")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      home (v.fact "maplefold-29-maple-drive")
      drive (v.fact "maple-drive")
      sill (v.fact "red-sill")
      sheet "erin-show-sheet"
      board "erin-show-board"
      patch "erin-show-patch"
      tray "erin-show-tray"
      card "erin-show-card")

(assert (and (= (bag.one "owner") erin.id)
             (bag.allowed? "shift" erin.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "face") "plain")
             (= (bag.attribute "back") "plain")))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get sami.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") drive.id)
             (in sami.id (erin.targets "neighbor"))))
(assert (and (in sill.id (drive.targets "joins"))
             (= (drive.attribute "access") "open")))

(setv entry-room drive.id
      anchor-facts #("erin-muir-cloth-bag" "erin-muir" "sami-park"
                     "maplefold-29-maple-drive" "maple-drive" "red-sill"))

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-face [w]
  (cond
    (in "star-place" w.story)
    "The blue stars are facing up on the board."
    (in "blank-place" w.story)
    "The blank back is facing up on the tray; the stars are underneath."
    (in "catch-sheet" w.story)
    "The blank back is facing up on the patch; the stars are underneath."
    True
    "The blue stars are facing up on the board."))

(defn star-history [w]
  (cond
    (in "peek-sheet" w.story)
    "You lifted a corner and saw that the stars were still on the other side. You set the corner back down."
    (in "catch-sheet" w.story)
    "The sheet turned over as it fell. You haven't looked underneath it yet."
    True
    "The blue stars are showing on the sheet."))

(defn bag-place [w]
  (at-item w bag.id))

(defn bag-face [w]
  (if (in "turn-bag" w.story)
    "Erin turned her bag over. Both sides are plain green cloth."
    "The bag has a plain face and a plain back. Erin hasn't turned it over for this show yet."))

(defn show-plan [w]
  (cond
    (in "choose-blank" w.story)
    "You chose the blank side first, with the stars underneath for a later surprise."
    (in "choose-stars" w.story)
    "You chose the stars first, with the plain bag nearby for a contrast."
    (in "make-plan" w.story)
    "Erin and Sami have two ideas: show the blank side first or show the stars at once. You haven't chosen."
    True
    "Erin and Sami haven't made their two plans for the show yet."))

(defn card-place [w]
  (at-item w card))

(defn card-words [w]
  (cond
    (in "blank-card" w.story)
    "The card says: Look again."
    (in "star-card" w.story)
    "The card says: First look."
    True
    "No words have been put on the little show card yet."))

(setv story-type
  (connected-story
    "Erin's Stars Underneath"
    drive.id
    "A gust catches a sheet of blue stars on Erin's little board. Sami reaches for it, misses, and laughs in surprise. Erin has brought her green cloth shopping bag outside, and a tray waits beside the board. They want to make a small show on Maple Drive, but the sheet is already lifting at one edge. You are close enough to catch it."
    "Find out what happened to the stars, then make one of the two small shows."
    {"blank-end" #("stars-underneath" "The blank side waits on the tray, with the stars underneath.")
     "star-end" #("stars-in-sight" "The stars are in sight on the board, beside a plain green contrast.")}
    #(
      (Beat "catch-sheet" "catch-sheet" erin.id
        "You catch the sheet just before the gust can carry it away. It turns over against your hand and lands on a clear patch beside the board. The blue stars have gone from sight; the side facing up is white. ‘Oh!’ says Erin. Sami bends to look but keeps his hands back. The sheet lies still, and the board is empty."
        "You caught the sheet; it landed blank side up on the patch."
        :reveal #(#(sheet patch))
        :pattern "catch the sheet with ?thing")

      (Beat "sami-guess" "sami-guess" sami.id
        "Sami looks from the white sheet to Erin's green bag. ‘Perhaps the stars went onto the other side of that,’ he says, pointing at the bag. ‘Give it a turn and we might have our picture back.’ Erin raises an eyebrow, but she doesn't laugh at him. She holds the bag out where both of you can see its plain green face."
        "Sami guessed that the other side of the bag might show the stars."
        :after #("catch-sheet")
        :pattern "hear the guess from ?thing")

      (Beat "turn-bag" "turn-bag" erin.id
        "Erin turns her own bag over in her hands. Its back is as plain and green as its face. Sami blinks. ‘That was a bad guess. I was thinking about the sheet, not the bag.’ Erin smiles. ‘A useful bad guess. Now we have two things to compare.’ She keeps hold of the bag while you all look toward the sheet."
        "Erin turned her bag; both sides are plain."
        :after #("sami-guess")
        :pattern "ask ?thing to turn her bag")

      (Beat "peek-sheet" "peek-sheet" sami.id
        "You lift one corner of the sheet. Underneath, a blue star appears, then another; you lower the corner again without turning the whole sheet. Sami lets out a long ‘Ah.’ The stars didn't leave the paper after all. He points to the empty board. ‘I saw them up there before the wind. Now I know where that side went.’"
        "You saw stars under the sheet and lowered its corner."
        :after #("turn-bag")
        :pattern "lift a corner with ?thing")

      (Beat "make-plan" "make-plan" erin.id
        "Erin taps the edge of the empty board. ‘We could let people see the white side first and invite them to look again. The stars would be a surprise.’ Sami points to the board. ‘Or show the stars at once, with the plain bag beside them. I like a picture you can see from farther away.’ Erin asks you to choose."
        "Erin and Sami offered two different ways to make the show."
        :after #("peek-sheet")
        :pattern "make a show plan with ?thing")

      (Beat "choose-blank" "choose-blank" erin.id
        "‘The white side first,’ you say. Erin's eyes brighten. ‘Then the part that looked worse gives us a surprise.’ Sami nods, though he still likes the bright stars. He suggests a tray for the sheet and the board for the bag. You have chosen the order of the show; the sheet and the bag are still where they were."
        "You chose the blank side first; nothing moved yet."
        :after #("make-plan") :group "show-choice"
        :pattern "choose the quiet face with ?thing")

      (Beat "blank-place" "blank-place" erin.id
        "You slide both hands under the sheet and carry it to the low tray. You keep its white back uppermost and set it down flat. No blue shows at the edges. Erin watches the corner settle. ‘Someone might think there is nothing to find,’ she says. Sami grins. ‘That gives me a reason to ask them to look again.’"
        "You placed the sheet blank side up on the tray."
        :after #("choose-blank")
        :reveal #(#(sheet tray))
        :pattern "slide the quiet sheet with ?thing")

      (Beat "blank-bag" "blank-bag" erin.id
        "Erin sets her green bag on the board, with its plain face toward the street. She lets go and steps back so you can see the whole oval shape. Beside it, the sheet's white back looks empty in a different way. ‘My bag really is plain on both sides,’ she says. ‘The paper only looks plain from here.’"
        "Erin placed her bag on the board beside the blank-sided sheet."
        :after #("blank-place")
        :reveal #(#(bag.id board))
        :pattern "set the green contrast with ?thing")

      (Beat "blank-card" "blank-card" sami.id
        "Sami writes ‘Look again’ on a small card and lays it on the board beside the bag. He tilts his head to read it from the pavement. ‘Not a promise that every plain thing has stars underneath,’ he says. Erin laughs. ‘Good. Let them try the bag in their minds first, then ask about the paper.’"
        "Sami placed the Look again card on the board."
        :after #("blank-bag")
        :reveal #(#(card board))
        :pattern "letter the quiet card with ?thing")

      (Beat "blank-end" "blank-end" erin.id
        "A passerby slows at the white sheet. You point to Sami's little card, and the passerby bends closer without touching anything. Erin asks, ‘What do you think is underneath?’ The answer is a cheerful guess about more white paper. Sami holds his smile. There is time for the visitor to find out; the stars are still hidden on the tray."
        "The blank side invites a guess while the stars remain underneath."
        :after #("blank-card")
        :pattern "invite a second look with ?thing")

      (Beat "choose-stars" "choose-stars" erin.id
        "‘The stars first,’ you say. Sami makes a little sound of delight. ‘I want people to see them as soon as they come along the street.’ Erin suggests setting the bag on the tray, where its plain cloth can stand beside the bright paper. You have chosen the order of the show; neither the sheet nor the bag has moved yet."
        "You chose to show the stars first; nothing moved yet."
        :after #("make-plan") :group "show-choice"
        :pattern "choose the bright face with ?thing")

      (Beat "star-place" "star-place" erin.id
        "You lift the sheet from the patch, turn it over, and lay it on the board. The blue stars are in sight again, from one corner to the other. Sami takes a few steps back and sees them from the pavement. ‘There they are!’ he calls. Erin holds the board steady until the sheet lies flat in the soft light."
        "You turned the sheet stars up and placed it on the board."
        :after #("choose-stars")
        :reveal #(#(sheet board))
        :pattern "raise the bright sheet with ?thing")

      (Beat "star-bag" "star-bag" erin.id
        "Erin places her green bag on the low tray beside the board. Its plain cloth makes the blue stars look brighter by contrast. Sami crouches, then stands back up. ‘Even from here I can tell which is which.’ Erin touches the round edge of her bag and smiles. ‘And this one doesn't have a secret picture on its back.’"
        "Erin placed her plain bag on the tray beside the stars."
        :after #("star-place")
        :reveal #(#(bag.id tray))
        :pattern "set the plain contrast with ?thing")

      (Beat "star-card" "star-card" sami.id
        "Sami writes ‘First look’ on a small card and sets it on the tray beside the bag. ‘The stars call people over,’ he says. ‘Then they can notice the quiet green cloth.’ Erin reads the words from the pavement and moves her head to one side. She can see both the card and the paper without reaching across the tray."
        "Sami placed the First look card on the tray."
        :after #("star-bag")
        :reveal #(#(card tray))
        :pattern "letter the bright card with ?thing")

      (Beat "star-end" "star-end" erin.id
        "A passerby spots the blue stars and stops. ‘I saw those from the corner,’ she says. You point out the green bag beside them, and she traces its oval shape in the air. Erin asks which side of the bag might have a picture. The passerby smiles at the plain cloth and has a guess; the stars remain open to view."
        "The stars attract a passerby while the plain bag offers a contrast."
        :after #("star-card")
        :pattern "invite a first look with ?thing")

      (Beat "remember-stars" "remember-stars" sami.id
        "Sami shuts his eyes for a moment. ‘Before that gust, I saw blue stars on the board. Then I saw white paper on the ground. I was too quick to say where the picture had gone.’ He opens his eyes and points at his own head. ‘I can remember what I saw without calling my guess a sighting.’"
        "Sami separated what he saw from what he guessed."
        :after #("peek-sheet")
        :pattern "ask ?thing what he remembers")

      (Beat "trace-shape" "trace-shape" erin.id
        "Erin traces a round shape in the air with one finger. You try it too, making a wide oval rather than a sharp corner. ‘That's the edge of my bag,’ she says. ‘A shape can be easy to know even when there isn't a picture on it.’ Sami makes a much smaller oval and calls it a bag for an acorn."
        "You and Erin traced the bag's oval shape in the air."
        :after #("turn-bag")
        :pattern "trace the oval with ?thing")

      (Beat "test-light" "test-light" sami.id
        "You hold a hand over the pavement and watch its shadow move as your fingers spread. Sami copies you, making a dark shape that opens and closes. ‘A shadow can hide a bit of a picture too,’ he says, ‘but it goes with the hand.’ Erin waves her fingers through the light. This time no paper needs to be moved."
        "You and Sami tested a moving shadow on the pavement."
        :after #("catch-sheet")
        :pattern "test the light with ?thing")

      (Beat "ask-material" "ask-material" erin.id
        "Erin rubs her thumb against a fingertip, remembering the feel of the bag. ‘It's cloth, and it's light. I use it for shopping,’ she says. ‘The sheet is paper. I wouldn't expect them to feel the same, even if both looked plain from one side.’ Sami says he will use his eyes before making another guess about a hidden picture."
        "Erin described the bag's cloth and its use."
        :after #("turn-bag")
        :pattern "ask ?thing about the materials")

      (Beat "ask-distance" "ask-distance" sami.id
        "Sami walks a short way along the pavement and calls back, ‘Big blue shapes catch my eye before little words do.’ He returns to Erin's side. ‘But a close look can be fun too. I don't have to see everything from the corner.’ He cups a hand beside his mouth and adds in a quiet voice, ‘Especially a surprise.’"
        "Sami tried looking from farther away and liked both kinds of show."
        :after #("make-plan")
        :pattern "try the long view with ?thing")

      (Beat "ask-question" "ask-question" erin.id
        "‘What do you think is on the other side?’ Erin asks you, as if you were coming upon the show for the first time. Sami offers three blue acorns and makes her laugh. ‘A guess is welcome,’ she says, ‘and then the person can look.’ You try the question aloud. It works without giving away which thing you mean."
        "You practiced a question that invites a guess."
        :after #("make-plan")
        :pattern "practice a question with ?thing")
    )
    :rooms [drive.id sill.id home.id]
    :closed [home.id]
    :cast {erin.id drive.id sami.id drive.id}
    :props {bag.id erin.id
            sheet board
            board drive.id
            patch drive.id
            tray drive.id
            card None}
    :local {sheet (Entity "feature" "the star sheet" #("sheet" "paper")
                    "A sheet of paper with blue stars on one side and a blank back. Ask what can be seen on the sheet for its current face.")
            board (Entity "feature" "the show board" #("board")
                    "A small board set out for the show.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the board.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with a flat surface.")
            card (Entity "feature" "the show card" #("card")
                   "A small card for words about the show.")}
    :details {drive.id "Maple Drive is paved. A little board and a low tray stand beside the public path."
              sill.id "Red Sill joins Maple Drive."
              bag.id "Erin's small green cloth bag has a plain face and a plain back."}
    :aliases {erin.id #("erin") sami.id #("sami") bag.id #("green bag" "cloth bag")}
    :fixtures [bag.id sheet board patch tray card]
    :open-holders {board "on" patch "on" tray "on"}
    :answers {"where is the sheet" sheet-place
              "what can be seen on the sheet" sheet-face
              "what happened to the stars" star-history
              "where is erins bag" bag-place
              "what can be seen on the bag" bag-face
              "what is the show plan" show-plan
              "where is the card" card-place
              "what does the card say" card-words}
    :village v))

(setv common
  #("catch the sheet with erin"
    "hear the guess from sami"
    "ask erin to turn her bag"
    "lift a corner with sami"
    "make a show plan with erin"))

(setv walkthroughs
  {"blank-end"
   (+ common
      #("choose the quiet face with erin"
        "slide the quiet sheet with erin"
        "set the green contrast with erin"
        "letter the quiet card with sami"
        "invite a second look with erin"))
   "star-end"
   (+ common
      #("choose the bright face with erin"
        "raise the bright sheet with erin"
        "set the plain contrast with erin"
        "letter the bright card with sami"
        "invite a first look with erin"))})

(setv optional-walkthroughs
  {"blank-end"
   (+ common
      #("ask sami what he remembers"
        "trace the oval with erin"
        "test the light with sami"
        "ask erin about the materials"
        "try the long view with sami"
        "practice a question with erin"
        "choose the quiet face with erin"
        "slide the quiet sheet with erin"
        "set the green contrast with erin"
        "letter the quiet card with sami"
        "invite a second look with erin"))
   "star-end"
   (+ common
      #("choose the bright face with erin"
        "raise the bright sheet with erin"
        "set the plain contrast with erin"
        "letter the bright card with sami"
        "ask sami what he remembers"
        "trace the oval with erin"
        "test the light with sami"
        "ask erin about the materials"
        "try the long view with sami"
        "practice a question with erin"
        "invite a first look with erin"))})
