"Roar and the Blue Scoop"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "basin-edge-locker-catch-tray-sorting-scoop")
      locker (v.fact "basin-edge-locker")
      catch-tray (v.fact "basin-edge-locker-catch-tray")
      road (v.fact "mirror-turn")
      kim (v.fact "kim-ross")
      gita (v.fact "gita-sen")
      lane (v.fact "northmere-lane")
      roar "scoop-choice-roar"
      tray "scoop-choice-tray"
      patch "scoop-choice-patch"
      mat "scoop-choice-mat"
      board "scoop-choice-board"
      disc "scoop-choice-disc"
      guide "scoop-choice-guide"
      cloth "scoop-choice-cloth"
      stone "scoop-choice-stone")

(assert (and (= (scoop.one "owner") locker.id)
             (= (scoop.one "kept-at") catch-tray.id)))
(assert (and (= (scoop.attribute "base") "wood")
             (= (scoop.attribute "edge") "round")
             (= (scoop.attribute "hue") "blue")))
(assert (and (scoop.allowed? "shift" kim.id)
             (scoop.allowed? "take" kim.id)))
(assert (and (= (get kim.fields "pronouns") "they")
             (= (get gita.fields "pronouns") "she")
             (in "northmere-roar" (kim.targets "pets"))))
(assert (and (= (road.attribute "access") "open")
             (= (get locker.fields "access") "staff")
             (in lane.id (road.targets "joins"))
             (in road.id (catch-tray.targets "street"))))

(setv entry-room road.id
      anchor-facts #("basin-edge-locker-catch-tray-sorting-scoop"
                     "basin-edge-locker"
                     "basin-edge-locker-catch-tray"
                     "mirror-turn"
                     "kim-ross"
                     "gita-sen"
                     "northmere-lane"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn disc-place [w]
  (at-item w disc))

(defn guide-place [w]
  (at-item w guide))

(defn roar-choice [w]
  (cond
    (in "roar-chooses" w.story)
      "Roar chose the paper circle, not the scoop, and pushed the circle off the tray. That was the first try."
    (in "scoop-test" w.story)
      "Kim has set out the scoop, but Roar hasn't made a choice yet."
    True
      "Roar hasn't been offered the first choice yet."))

(defn next-try [w]
  (cond
    (in "board-end" w.story)
      "The measured board is ready. Roar looked at the circle there; the circle, guide and scoop remain on the board."
    (in "mat-end" w.story)
      "The colour try is ready. Roar looked at the circle on the mat; the circle, guide and scoop remain on the mat."
    (in "board-scoop" w.story)
      "Kim has placed the scoop on the measured board. Roar hasn't been invited to look yet."
    (in "mat-scoop" w.story)
      "Kim has placed the scoop on the mat for the colour try. Roar hasn't been invited to look yet."
    (in "board-guide" w.story)
      "The circle and guide are on the board. Kim hasn't moved the scoop there yet."
    (in "mat-guide" w.story)
      "The circle and guide are on the mat. Kim hasn't moved the scoop there yet."
    (in "board-disc" w.story)
      "The circle is on the board; the guide and scoop haven't been placed beside it yet."
    (in "mat-disc" w.story)
      "The circle is on the mat; the guide and scoop haven't been placed beside it yet."
    (in "choose-board" w.story)
      "Kim and Gita have chosen to measure a board arrangement. The choice hasn't moved the circle."
    (in "choose-mat" w.story)
      "Kim and Gita have chosen a colour arrangement on the mat. The choice hasn't moved the circle."
    (in "compare" w.story)
      "A colour try on the mat and a measured try on the board are both possible. Neither has been chosen."
    True
      "The next try hasn't been arranged."))

(defn mistake-state [w]
  (cond
    (in "roar-chooses" w.story)
      "Kim thought the scoop would be the interesting thing. Roar chose the circle instead, and the circle fell from the tray."
    (in "scoop-test" w.story)
      "Kim expects the scoop to draw Roar's attention. Roar hasn't chosen yet."
    True
      "Kim hasn't set out the first try yet."))

(defn cloth-state [w]
  (cond
    (in "weight-cloth" w.story)
      (+ "The stone is on the cloth. " (at-item w cloth))
    (in "spread-cloth" w.story)
      (+ "The cloth is spread beside the tray, without the stone on it. " (at-item w stone))
    True
      "The folded cloth and the small stone are on the clear patch."))

(setv story-type
  (connected-story
    "Roar and the Blue Scoop"
    road.id
    "A paper circle slides across a small tray as Roar reaches for it. Kim catches the tray before it tips, but the circle is still close to the edge. ‘I thought the blue scoop would be the interesting thing,’ they say. Gita grins. ‘Then let's see what Roar thinks.’ Kim has brought the scoop outside from the locker; a mat and a low board wait on the paving."
    "Watch Roar's first choice, then help Kim and Gita prepare a different next try."
    {"mat-end" #("colour-on-the-mat"
                 "The circle, guide and scoop stay on the mat after Roar's look.")
     "board-end" #("space-on-the-board"
                   "The circle, guide and scoop stay on the board after Roar's look.")}
    #(
      (Beat "scoop-test" "test-scoop" kim.id
        "Kim lowers the blue scoop onto the small tray beside the paper circle. Its round wooden edge makes a soft tap. Roar comes closer, and Kim smiles. ‘There. I thought the shape and that little sound might draw Roar's eye.’ Gita holds the tray steady with one hand. The scoop and circle are both out in the open, with room between them."
        "Kim set the scoop beside the circle for the first try."
        :reveal #(#(scoop.id tray))
        :pattern "watch ?thing test the scoop")

      (Beat "roar-chooses" "watch-choice" roar
        "Roar goes straight past the blue scoop and noses the paper circle. It slides over the edge and lands on the clear patch with a faint scrape. Kim blinks, then laughs. ‘I was watching the wrong thing.’ Gita keeps hold of the tray while Roar looks down at the circle. Neither person moves it back; the scoop remains on the tray."
        "Roar chose the circle and pushed it onto the patch."
        :after #("scoop-test")
        :reveal #(#(disc patch))
        :pattern "watch ?thing make a choice")

      (Beat "notice-fall" "notice-fall" gita.id
        "Gita crouches beside the patch, keeping her hands clear of the circle. ‘It moved as soon as Roar touched it. Perhaps that was part of the fun.’ Kim says the tray was too smooth for the first try they had in mind. Gita shakes her head. ‘We saw the slide. We don't know which part Roar liked. Let's change what we set out, not guess for Roar.’"
        "Gita separated the slide she saw from a guess about Roar."
        :after #("roar-chooses")
        :pattern "talk over the fall with ?thing")

      (Beat "compare" "compare-tries" kim.id
        "Kim points to the mat and then the low board. ‘We could sort by colour on the mat, with the blue side of the guide next to the blue scoop. Or we could use the guide to measure a little space on the board.’ Gita likes the bright mat; Kim wants to know how much room the things need. They ask you which try to prepare. The circle stays on the patch."
        "Kim offered a colour try and a measured try."
        :after #("notice-fall")
        :pattern "compare the next tries with ?thing")

      (Beat "choose-mat" "choose-colour" gita.id
        "‘The mat first,’ you say. Gita's eyes shine. ‘Let's make the blue easy to see, then leave the circle where Roar can choose it or leave it alone.’ Kim agrees to bring the scoop across when the other pieces are ready. Gita points to the circle on the patch; she hasn't picked it up. The guide and scoop are still where they were."
        "The colour try was chosen; nothing was moved."
        :after #("compare")
        :group "next-try"
        :pattern "choose the colour try with ?thing")

      (Beat "mat-disc" "slide-disc" disc
        "You slide the paper circle from the clear patch onto the mat. Its pale face shows against the darker cloth. Gita presses one corner of the mat flat, then lets go. ‘There's our pale one,’ she says. Roar watches your hand for a moment before looking at the circle. The guide is still on the patch, and Kim's scoop is still on the tray."
        "The visitor moved the circle onto the mat."
        :after #("choose-mat")
        :reveal #(#(disc mat))
        :pattern "slide ?thing onto the mat")

      (Beat "mat-guide" "place-colour-guide" guide
        "You turn the guide blue side up and lay it on the mat beside the pale circle. Gita points from one colour to the other. ‘Good. Now the scoop has a blue place of its own, and the paper doesn't look like part of it.’ Kim watches the space between the pieces. Nothing is touching the circle, so it can still move if Roar nudges it."
        "The visitor placed the blue guide beside the pale circle."
        :after #("mat-disc")
        :reveal #(#(guide mat))
        :pattern "match ?thing to the mat")

      (Beat "mat-scoop" "set-mat-scoop" kim.id
        "Kim lifts the scoop from the tray and sets it on the mat beside the blue guide, leaving a gap between the scoop and the circle. The wooden edge rests flat. ‘Blue with blue,’ Gita says, pleased, though she doesn't move the paper closer. Kim steps back. Roar can see the pale circle and the blue scoop as separate things in the open."
        "Kim placed the scoop on the mat beside the guide."
        :after #("mat-guide")
        :reveal #(#(scoop.id mat))
        :pattern "ask ?thing to set the mat scoop")

      (Beat "mat-end" "invite-mat-look" roar
        "You invite Roar to look at the mat. Roar comes near, pauses at the pale circle and sniffs its edge without moving it. Gita lets out a little breath. ‘I wanted to see the colours apart. Now I can.’ Kim crouches beside her, leaving the scoop where it is. Roar's look belongs to this try; the three pieces remain on the mat."
        "Roar looked at the separated colours; the pieces remain on the mat."
        :after #("mat-scoop")
        :pattern "invite ?thing to see the colours")

      (Beat "choose-board" "choose-measure" kim.id
        "‘Let's measure the space,’ you say. Kim nods at once. ‘I can see whether the circle has room to slide without meeting the scoop.’ Gita agrees, though she still likes the look of the mat. She points to the guide on the patch and asks you to start with the circle. The choice hasn't moved it; it is still where Roar left it."
        "The measured try was chosen; nothing was moved."
        :after #("compare")
        :group "next-try"
        :pattern "choose the measured try with ?thing")

      (Beat "board-disc" "raise-disc" disc
        "You lift the paper circle from the patch and lay it on the low board. Its pale face stands out against the wood. Kim bends close, looking from the circle to the board's edge. ‘Not right at the edge this time,’ they say. Gita keeps the board steady until your hand is clear. The scoop remains on the tray and the guide remains on the patch."
        "The visitor moved the circle onto the board."
        :after #("choose-board")
        :reveal #(#(disc board))
        :pattern "raise ?thing onto the board")

      (Beat "board-guide" "measure-guide" guide
        "You lay the guide along the board, with one end near the circle and the other pointing toward the open space. Kim compares that length with the width of the scoop. ‘Enough room for the paper to move a little,’ they say, ‘and still not touch the scoop.’ Gita watches your finger mark the end of the guide. You leave the guide on the board."
        "The visitor used the guide to measure space on the board."
        :after #("board-disc")
        :reveal #(#(guide board))
        :pattern "measure the board with ?thing")

      (Beat "board-scoop" "set-board-scoop" kim.id
        "Kim lifts the scoop from the tray and sets it on the board beyond the end of the guide. They check the gap with a finger, then move their hand away. ‘I would have put it too close without that length,’ they admit. Gita looks along the board and smiles. The circle has an open stretch in front of it; the scoop rests on the other side."
        "Kim placed the scoop beyond the measured gap."
        :after #("board-guide")
        :reveal #(#(scoop.id board))
        :pattern "ask ?thing to set the board scoop")

      (Beat "board-end" "invite-board-look" roar
        "You invite Roar to look at the board. Roar approaches the pale circle, then pauses with a nose just above it. The paper stays still. Kim holds a finger over the measured gap without touching either piece. ‘We can see the space even when nothing slides,’ they say. Gita nods. The circle, guide and scoop remain on the board after Roar's look."
        "Roar looked at the measured arrangement; the pieces remain on the board."
        :after #("board-scoop")
        :pattern "invite ?thing to see the space")

      (Beat "scoop-detail" "ask-scoop-detail" kim.id
        "Kim turns a hand as if holding the scoop. ‘The wood is light, and the edge is round. I use it for sorting at the Catch Tray. I brought it out for this little try, and I'll take care of it myself.’ Gita says the blue is easy to see against pale paper. Kim's quick smile returns. ‘That was what I hoped Roar would notice first.’"
        "Kim described the sorting scoop and their first hope."
        :after #("scoop-test")
        :pattern "ask ?thing about the wooden scoop")

      (Beat "gita-saw" "ask-gita-saw" gita.id
        "‘I saw Roar go past the scoop and touch the circle,’ Gita says. ‘Then the circle went over the edge. I was holding the tray, so I felt the little shake as well.’ She opens her hand to show the movement. ‘I can't tell you what Roar was thinking. I can tell you the paper moved much more quickly than I expected.’"
        "Gita described the first choice and the falling circle."
        :after #("roar-chooses")
        :pattern "ask ?thing what she saw")

      (Beat "kim-mistake" "ask-kim-mistake" kim.id
        "Kim rubs a thumb over one palm. ‘I set out the scoop because I thought Roar would go to it. I didn't give the paper much thought at all.’ They laugh softly. ‘Gita was right to watch both things. When the circle slid off, I nearly reached for it before I'd seen where Roar was looking.’ Gita says she nearly did the same."
        "Kim described their mistaken thought during the first try."
        :after #("roar-chooses")
        :pattern "ask ?thing about the surprise")

      (Beat "gita-paper" "ask-gita-paper" gita.id
        "Gita holds a hand flat, then tips it a little. ‘That paper is light. On a smooth tray, a small touch can send it a long way.’ She doesn't claim that the mat or board will stop it. ‘A different place may make the movement easier to see. I like being able to tell the pale circle from the blue scoop at a glance.’"
        "Gita explained what she noticed about the light paper."
        :after #("notice-fall")
        :pattern "ask ?thing about the paper")

      (Beat "spread-cloth" "spread-cloth" cloth
        "You spread the folded cloth on the paving beside the tray. Gita smooths a corner with her fingertips. ‘If the breeze comes up, this gives us a place to rest a hand without brushing the tray,’ she says. The cloth doesn't cover the tray or any of its contents. Kim notices a small stone on the patch and suggests it could hold one corner."
        "The visitor spread the cloth beside the tray."
        :after #("roar-chooses")
        :reveal #(#(cloth road.id))
        :pattern "spread ?thing beside the tray")

      (Beat "weight-cloth" "weight-cloth" stone
        "You set the small stone on a corner of the cloth. It makes a quiet tap, and the corner stays flat when Gita lifts her hand. ‘That will do,’ she says. Kim tests the other edge with a finger and leaves it loose. The stone holds only the cloth; it is not on the paper circle, the guide or the scoop."
        "The visitor placed the stone on the cloth."
        :after #("spread-cloth")
        :reveal #(#(stone cloth))
        :pattern "weight the cloth with ?thing")

      (Beat "kim-tries" "ask-kim-tries" kim.id
        "Kim holds two fingers a little way apart. ‘Measuring gives us a gap we can see. Matching the blue gives us two things we can sort by sight. Either way, Roar can look without us moving the paper for Roar.’ They lower their hand. ‘I don't expect a particular choice now. I want to see what happens with the pieces set out differently.’"
        "Kim explained the different skills in the two preparations."
        :after #("compare")
        :pattern "ask ?thing about the two tries")
     )
    :rooms [road.id lane.id locker.id catch-tray.id]
    :closed [locker.id catch-tray.id]
    :cast {kim.id road.id gita.id road.id}
    :props {scoop.id kim.id
            roar road.id
            tray road.id
            patch road.id
            mat road.id
            board road.id
            disc tray
            guide patch
            cloth patch
            stone patch}
    :local {roar (Entity "feature" "Roar" #("roar")
                   "Kim's pet Roar is watching the things set out on the paving.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small, smooth tray set out on the paving.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the tray.")
            mat (Entity "feature" "the dark mat" #("mat")
                  "A dark mat with room for the paper circle and the scoop.")
            board (Entity "feature" "the low board" #("board")
                    "A flat wooden board on a low stand, with space to arrange the pieces.")
            disc (Entity "feature" "the paper disc" #("disc" "paper disc")
                   "A light, pale paper circle.")
            guide (Entity "feature" "the blue guide" #("guide")
                    "A narrow guide with a blue face and straight ends.")
            cloth (Entity "feature" "the spare cloth" #("cloth")
                    "A spare cloth with room for a small stone on one corner.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small, smooth stone.")}
    :details {scoop.id "A light blue wooden sorting scoop with a round edge."}
    :aliases {kim.id #("kim")
              gita.id #("gita")
              scoop.id #("scoop" "blue scoop")}
    :fixtures [scoop.id roar tray patch mat board disc guide cloth stone]
    :open-holders {tray "on" patch "on" mat "on" board "on" cloth "on"}
    :answers {"where is the blue scoop" scoop-place
              "where is the paper disc" disc-place
              "where is the guide" guide-place
              "what did roar choose" roar-choice
              "how are they preparing" next-try
              "what was kims mistake" mistake-state
              "where is the cloth" cloth-state}
    :village v))

(setv common #("watch kim test the scoop"
               "watch roar make a choice"
               "talk over the fall with gita"
               "compare the next tries with kim")
      mat-route #("choose the colour try with gita"
                  "slide disc onto the mat"
                  "match guide to the mat"
                  "ask kim to set the mat scoop"
                  "invite roar to see the colours")
      board-route #("choose the measured try with kim"
                    "raise disc onto the board"
                    "measure the board with guide"
                    "ask kim to set the board scoop"
                    "invite roar to see the space")
      walkthroughs {"mat-end" (+ common mat-route)
                    "board-end" (+ common board-route)}
      optional-walkthroughs
        {"mat-end" (+ common
                       #("ask kim about the wooden scoop"
                         "ask gita what she saw"
                         "ask kim about the surprise"
                         "ask gita about the paper"
                         "spread cloth beside the tray"
                         "weight the cloth with stone"
                         "ask kim about the two tries")
                       mat-route)
         "board-end" (+ common
                         #("go to northmere lane"
                           "go to mirror turn"
                           "ask gita what she saw"
                           "spread cloth beside the tray"
                           "weight the cloth with stone"
                           "ask kim about the two tries")
                         board-route)})
