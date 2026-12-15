"An odd line crosses Oona's view on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "oona-bell-rain-hat")
      oona (v.fact "oona-bell")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      stand "oona-sight-low-stand"
      tray "oona-sight-dry-tray"
      rear "oona-sight-rear-rest"
      side "oona-sight-side-rest"
      card "oona-sight-line-card"
      spot "oona-sight-view-spot"
      pebble "oona-sight-pebble")

(assert (and (= (hat.one "owner") oona.id)
             (hat.allowed? "shift" oona.id)))
(assert (and (= (hat.attribute "mark") "none")
             (= (hat.attribute "trim") "gray")))
(assert (and (= (get oona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("oona-bell-rain-hat" "oona-bell" "lee-bell"
                     "birchfield-21-birch-walk" "birch-walk"))

(defn hat-place [w]
  (at-item w hat.id))

(defn card-place [w]
  (at-item w card))

(defn pebble-place [w]
  (at-item w pebble))

(defn line-answer [w]
  (cond
    (in "test-view" w.story)
      "The dark line is on the card. Lee first saw its two ends beside the hat and thought it went across the crown; the moved card showed the whole line."
    (in "change-sight" w.story)
      "The card has been moved to the side. Lee has not yet checked the whole line from there."
    (in "low-look" w.story)
      "Lee saw two dark ends beside the hat and thought a line crossed the crown. That first guess has not yet been checked."
    True
      "Lee has called out about a dark line. Oona has not yet set her hat down for a closer look."))

(defn plan-answer [w]
  (cond
    (in "lift-hat" w.story)
      "Oona picked up her hat. She chose to keep it in her hand."
    (in "place-tray" w.story)
      "Oona moved her hat onto the dry tray. She chose to leave it there for a little while."
    (in "choose-hand" w.story)
      "Oona chose to hold her hat, but she has not picked it up yet."
    (in "choose-tray" w.story)
      "Oona chose the dry tray, but she has not moved her hat onto it yet."
    (in "offer-choice" w.story)
      "Oona is deciding whether to hold her hat or leave it on the dry tray."
    True
      "Oona wants to know what Lee saw before she decides where to keep her hat."))

(defn test-answer [w]
  (cond
    (in "test-view" w.story)
      "After the card was moved, Lee saw its whole dark line. The line was on the card, not a new mark on the hat."
    (in "change-sight" w.story)
      "You moved the card sideways. Lee has not yet made the second check."
    (in "low-look" w.story)
      "Lee made a first guess from the low view. The card has not yet been moved for the second check."
    True
      "The two views have not yet been compared."))

(setv story-type
  (connected-story
    "Oona and the Line That Moved" street.id
    "‘Your hat has a line on it!’ Lee calls. Oona stops on Birch Walk with her cream rain hat in her hand. A card with a dark line stands behind it. From where Lee crouches, the ends of the line seem to belong to the hat. Oona looks down at the gray edge. ‘It didn't have one before,’ she says."
    "Help Oona and Lee change the view, check the line, and decide where Oona wants her hat."
    {"hand-end" #("hat-in-hand" "Oona keeps her hat in her hand as the two of them get ready to go.")
     "tray-end" #("hat-on-tray" "Oona leaves her hat on the dry tray while she and Lee stay beside it.")}
    #(
      (Beat "notice" "notice-surprise" oona.id
        "Oona holds the little hat away from her coat. ‘I only brought it out a moment ago,’ she says. Lee points from their low place on the paving, but Oona can't see what they mean. The card behind the hat has a dark line on it. Oona wants a closer look; she doesn't want anyone drawing on her hat to test a guess."
        "Oona wants to see what Lee means."
        :pattern "ask ?thing about the surprise")

      (Beat "set-hat" "set-hat-on-stand" oona.id
        "You point to a low stand by the path. Oona sets her own hat on it, with the crown up and the round edge clear. The card remains on its rest behind the stand. Lee crouches again and holds up a finger. ‘There! It looks like the line goes right over the top.’ Oona bends down beside them, careful not to touch the card."
        "Oona put her hat on the low stand."
        :after #("notice")
        :reveal #(#(hat.id stand))
        :pattern "suggest the low stand to ?thing")

      (Beat "low-look" "hear-low-guess" lee.id
        "Lee closes one eye. Dark ends show on either side of the cream crown, and the line seems to continue between them. ‘A stripe,’ they say, quite sure. Oona turns the hat a little on the stand, but the dark ends are still there. Her quick smile goes. ‘I like it plain,’ she says. Lee looks at the card, then back at the hat."
        "Lee guessed that the dark line crossed the hat."
        :after #("set-hat")
        :pattern "hear the low guess from ?thing")

      (Beat "ask-line" "ask-about-edge" oona.id
        "Oona touches the gray trim at the round edge. ‘This bit was already gray. I don't remember a dark stripe on the crown.’ She lets go and leans back. Lee admits they can see the ends of a line, but not the part they think is on top. ‘Maybe the middle is very thin,’ they say. Oona asks you to help them find out."
        "Oona distinguished the gray trim from Lee's guessed stripe."
        :after #("low-look")
        :pattern "ask ?thing about the edge")

      (Beat "change-sight" "slide-line-card" lee.id
        "You slide the card from the back rest onto the side rest. Its dark line comes into the open beside the hat. Lee's finger follows it through the air, then stops. ‘Oh. The card moved, but the hat didn't.’ Oona stays back so that Lee can see both things at once. The hat remains on the low stand, just where she set it."
        "You moved the line card to the side rest."
        :after #("ask-line")
        :reveal #(#(card side))
        :pattern "slide the line card beside ?thing")

      (Beat "test-view" "compare-two-views" lee.id
        "You crouch with Lee and compare the view with the one they had before. The whole dark line is on the card; there is no matching line across the cream crown. Lee rubs their eye. ‘I joined the ends up in my head,’ they say. Oona laughs, softly at first, then louder when Lee tries to look cross with the card."
        "Lee checked the moved card and changed their mind."
        :after #("change-sight")
        :pattern "compare the two views with ?thing")

      (Beat "offer-choice" "offer-hat-places" oona.id
        "Oona looks at the hat and then at a dry tray beside the stand. ‘I could hold it while we talk, or leave it on the tray where I can see it,’ she says. Lee wants to keep looking at the card. Oona wants her hat ready when they go. She asks which place you think she should use; for now, the hat stays on the stand."
        "Oona offered two places for her hat."
        :after #("test-view")
        :pattern "discuss the hat places with ?thing")

      (Beat "choose-hand" "choose-oona-hand" oona.id
        "You suggest that Oona hold the hat. She puts out her hand, then waits. ‘All right. I can keep it with me,’ she says. Lee gives the stand a little more room and moves their feet out of her way. Oona hasn't picked the hat up yet; she is still looking at the crown from where she stands."
        "Oona chose to hold her hat."
        :after #("offer-choice") :group "hat-place-choice"
        :pattern "suggest holding the hat to ?thing")

      (Beat "lift-hat" "lift-hat-together" oona.id
        "Oona reaches to the stand and picks up her hat by its gray edge. She cups the crown in her other hand. The stand is empty now, and the line card is still at the side. Lee leans in, but doesn't take the hat. ‘No stripe,’ they say. Oona turns the plain crown toward them so they can see for themselves."
        "Oona picked her hat up from the stand."
        :after #("choose-hand")
        :reveal #(#(hat.id oona.id))
        :pattern "invite ?thing to lift her hat")

      (Beat "hand-space" "check-hand-space" lee.id
        "Lee steps back from Oona's hand and looks down the path. ‘You can carry it without me walking into it,’ they say. Oona gives the hat a small turn, checking the edge herself. A breeze lifts a corner of the card, but it stays on the side rest. Lee presses the corner flat and grins at the confusing line."
        "Lee made room for Oona to hold the hat."
        :after #("lift-hat")
        :pattern "check the carrying space with ?thing")

      (Beat "hand-end" "finish-with-hat-in-hand" oona.id
        "Oona holds the hat against her coat. Lee takes one last look at the card and shakes their head. ‘I was so sure,’ they say. Oona's smile returns. She lowers her voice as if the hat might hear. ‘If it starts to write, it can do my sums.’ Lee laughs, and Oona keeps a firm hand on the round edge."
        "Oona kept her hat in her hand."
        :after #("hand-space")
        :pattern "finish with the held hat beside ?thing")

      (Beat "choose-tray" "choose-dry-tray" oona.id
        "You suggest the dry tray. Oona looks at its clear surface and nods. ‘Then I can see it while Lee shows me that line again.’ Lee offers to keep the card to the side, away from the tray. The hat is still on the low stand. Oona points to the middle of the tray, where she wants to place it."
        "Oona chose the dry tray."
        :after #("offer-choice") :group "hat-place-choice"
        :pattern "suggest the dry tray to ?thing")

      (Beat "place-tray" "place-hat-on-tray" oona.id
        "Oona lifts the hat from the low stand and sets it in the middle of the dry tray. She leaves the crown up and the gray edge resting flat. The stand is empty. Lee crouches by the tray, then looks across at the card on its side rest. ‘I can see the gap between them now,’ they say. Oona smiles at the plain crown."
        "Oona moved her hat from the stand to the tray."
        :after #("choose-tray")
        :reveal #(#(hat.id tray))
        :pattern "invite ?thing to use the tray")

      (Beat "tray-view" "view-hat-on-tray" lee.id
        "Lee moves to the other side of the tray and looks back. The card's line and the hat are apart from this place too. ‘I can make them line up if I move my head,’ they say, trying it without moving either object. Oona watches their careful steps. She likes being able to see her hat while Lee tries the view."
        "Lee tried another view without moving the hat or card."
        :after #("place-tray")
        :pattern "try the tray view with ?thing")

      (Beat "tray-end" "finish-with-hat-on-tray" oona.id
        "Oona leaves her hat on the tray and sits down beside it. Lee stays near the card, moving their head from side to side until the two dark ends seem to meet again. ‘There it is, almost,’ they say. Oona gives the plain crown a warm look. ‘If it starts to write, it can do my sums,’ she says quietly."
        "Oona left her hat on the dry tray."
        :after #("tray-view")
        :pattern "finish by the tray with ?thing")

      (Beat "mark-view" "mark-first-view" lee.id
        "Lee points out the place where they first bent down. You set a small pebble there so you can find the low view again. It rests on the paving, away from the stand and tray. ‘My well known place,’ Lee says, making room for you beside it. From there, they explain how the two dark ends first caught their eye."
        "You marked Lee's first viewing place with a pebble."
        :after #("low-look")
        :reveal #(#(pebble spot))
        :pattern "mark the first view with ?thing")

      (Beat "first-memory" "ask-first-memory" lee.id
        "‘I saw one dark bit on each side,’ Lee says. They hold their fingers apart to show the gap. ‘I thought the part in the middle was on the hat. I didn't actually see that part.’ They make a face at their own fingers. ‘I said stripe before I checked.’ Oona listens without asking Lee to take the words back."
        "Lee described the first view and the mistaken guess."
        :after #("low-look")
        :pattern "ask ?thing about the first view")

      (Beat "trim-detail" "ask-trim-detail" oona.id
        "Oona traces a round shape in the air. ‘The gray is at the edge,’ she says. ‘The crown is cream. I like it like that.’ Lee asks whether gray counts as a line. ‘It's trim,’ Oona says, with the care of someone naming a favorite thing. ‘And it goes round, not straight across the top.’ Lee accepts the difference."
        "Oona described the hat's gray trim."
        :after #("ask-line")
        :pattern "ask ?thing to describe the trim")

      (Beat "card-memory" "ask-card-memory" lee.id
        "Lee shows with both hands how the card moved from behind the stand to the side. ‘The line came with it,’ they say. ‘That was the bit I needed to see.’ They pause, then add, ‘The card didn't make a stripe on the hat. I only thought it did.’ Oona gives them a quiet nod, which makes them both smile."
        "Lee explained what the moved card showed."
        :after #("test-view")
        :pattern "ask ?thing what the card showed")

      (Beat "rain-wish" "ask-rain-wish" oona.id
        "‘I brought it in case of rain,’ Oona says. She looks up at the wide sky through her glasses. ‘I don't want to look for it when the first drop comes.’ Lee holds out a hand to test the air, then shows her an empty palm. Oona says that is good for now, but she'd still like her hat ready."
        "Oona explained why she wants her hat ready."
        :after #("offer-choice")
        :pattern "ask ?thing about the rain")

      (Beat "side-memory" "ask-side-memory" lee.id
        "‘When you slid the card sideways, I could see more of it,’ Lee says. They hold a hand up like a little card, then move it away from their other hand. ‘Before that, the hat was in the middle of my view.’ Oona copies the movement and makes the two hands into a bird. Lee laughs and tries it too."
        "Lee recalled how the sideways move changed the view."
        :after #("change-sight")
        :pattern "ask ?thing about the sideways move")

      (Beat "line-ends" "ask-line-ends" lee.id
        "Lee draws two short lines in the air, one on each side of an imaginary hat. ‘These were the ends I saw first. I thought there had to be a middle on the crown.’ They leave a gap between their hands. ‘But there was a card behind it, and I couldn't see all of that either.’ Oona peers through the gap and waves."
        "Lee separated the visible ends from the guessed middle."
        :after #("low-look")
        :pattern "ask ?thing about the line ends")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {oona.id street.id lee.id street.id}
    :props {hat.id oona.id
            stand street.id tray street.id rear street.id side street.id
            card rear spot street.id pebble street.id}
    :local {stand (Entity "feature" "the low stand" #("stand")
                    "A low stand with room for Oona's hat.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A dry tray beside the stand.")
            rear (Entity "feature" "the rear rest" #("rear rest")
                   "A rest behind the low stand.")
            side (Entity "feature" "the side rest" #("side rest")
                   "A rest to one side of the low stand.")
            card (Entity "feature" "the line card" #("card")
                   "A light card with one dark straight line.")
            spot (Entity "feature" "the first viewing place" #("viewing place")
                   "A small place on the paving for a low view.")
            pebble (Entity "feature" "the sighting pebble" #("pebble")
                     "A small pebble, useful for marking a place.")}
    :details {street.id "The paved walk has a low curb and room to stand. A low stand, a tray and two small rests are beside the path."
              home.id "The Bell home stands back from Birch Walk. Its front path leads to the closed door."
              oona.id "Oona has a quick smile and speaks softly."
              lee.id "Lee watches closely and speaks in a bright voice."
              hat.id "Oona's small cream nylon rain hat has gray trim and a plain crown."}
    :aliases {oona.id #("oona") lee.id #("lee") hat.id #("rain hat" "hat")}
    :fixtures [hat.id stand tray rear side card spot pebble]
    :open-holders {stand "on" tray "on" rear "on" side "on" spot "on"}
    :answers {"where is oonas hat" hat-place
              "where is the line card" card-place
              "where is the sighting pebble" pebble-place
              "what is the dark line" line-answer
              "what has oona chosen" plan-answer
              "what did the test show" test-answer}
    :village v))

(setv common
  #("ask oona about the surprise"
    "suggest the low stand to oona"
    "hear the low guess from lee"
    "ask oona about the edge"
    "slide the line card beside lee"
    "compare the two views with lee"
    "discuss the hat places with oona"))

(setv walkthroughs
  {"hand-end"
    (+ common #("suggest holding the hat to oona"
                "invite oona to lift her hat"
                "check the carrying space with lee"
                "finish with the held hat beside oona"))
   "tray-end"
    (+ common #("suggest the dry tray to oona"
                "invite oona to use the tray"
                "try the tray view with lee"
                "finish by the tray with oona"))})

(setv optional-common
  (+ common #("mark the first view with lee"
              "ask lee about the first view"
              "ask oona to describe the trim"
              "ask lee what the card showed"
              "ask oona about the rain"
              "ask lee about the sideways move"
              "ask lee about the line ends"
              "where is the sighting pebble"
              "what is the dark line"
              "what did the test show")))

(setv optional-walkthroughs
  {"hand-end"
    (+ optional-common #("suggest holding the hat to oona"
                         "what has oona chosen"
                         "invite oona to lift her hat"
                         "where is oonas hat"
                         "check the carrying space with lee"
                         "finish with the held hat beside oona"))
   "tray-end"
    (+ optional-common #("suggest the dry tray to oona"
                         "what has oona chosen"
                         "invite oona to use the tray"
                         "where is oonas hat"
                         "where is the line card"
                         "try the tray view with lee"
                         "finish by the tray with oona"))})
