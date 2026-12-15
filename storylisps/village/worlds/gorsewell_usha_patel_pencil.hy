"A pencil gives Lou's small notice two ways to stay open."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "usha-patel-pencil")
      usha (v.fact "usha-patel")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      patch "notice-patch"
      card "notice-card"
      board "notice-board"
      tray "notice-tray")

(assert (= (pencil.one "owner") usha.id))
(assert (and (pencil.allowed? "take" usha.id)
             (pencil.allowed? "shift" usha.id)
             (pencil.allowed? "lend" usha.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get lou.fields "pronouns") "they")
             (in lou.id (usha.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("usha-patel-pencil" "usha-patel" "lou-hart"
                     "gorsewell-23-well-steps" "well-steps"))

(defn card-place [w]
  (at-item w card))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn promise-state [w]
  (cond
    (in "fetch-pencil" w.story)
      "Lou remembered their promise to ask. Usha agreed to use her pencil herself and brought it outside."
    (in "remember-promise" w.story)
      "Lou remembered promising to ask before using Usha's pencil. Usha has not brought it outside yet."
    True
      "Lou has not yet said what they promised Usha about the pencil."))

(defn card-shape [w]
  (cond
    (in "smooth-card" w.story)
      "The card has been pressed flatter with the side of Usha's pencil."
    (in "wind-card" w.story)
      "The card was curled around Usha's pencil; its writing faces outward."
    (in "trace-crease" w.story)
      "Lou's first fold left a sharp crease across the card."
    (in "slip-card" w.story)
      "The card fell after Lou tried to fold it under the band."
    True
      "Lou is holding the curled card."))

(defn plan-state [w]
  (cond
    (in "board-end" w.story)
      "The card is on the board, with its writing showing through the band."
    (in "tray-end" w.story)
      "The flattened card is on the tray, held at its corners."
    (in "thread-card" w.story)
      "The card is on the board. Usha has drawn her pencil out of the roll."
    (in "seat-card" w.story)
      "The flattened card is on the tray, under the corner tabs."
    (in "choose-board" w.story)
      "Lou chose the board. The card has not yet been moved there."
    (in "choose-tray" w.story)
      "Lou chose the tray. The card has not yet been moved there."
    (in "compare-places" w.story)
      "Lou is deciding between the band on the board and the tabs on the tray."
    True
      "Lou has not chosen a place for the card."))

(defn mistake-state [w]
  (cond
    (in "trace-crease" w.story)
      "Lou saw that the fold crossed the writing. The card fell before they could get it under the band."
    (in "slip-card" w.story)
      "Lou tried to fold the card under the band, but it slipped onto the paving."
    True
      "Lou has not yet tried the fold."))

(setv story-type
  (connected-story
    "Lou's Card and Usha's Pencil"
    street.id
    "A card jumps open in Lou's hands, and a corner taps their nose. ‘Oh, come on,’ they say. The card says BACK AT NOON, but it curls so tightly that the words disappear. Lou has brought a little board and a tray to the edge of Well Steps. Usha is nearby, on her way out. A breeze lifts the card again."
    "Help Lou make the notice readable, using Usha's pencil only with her agreement."
    {"board-end" #("notice-on-board" "The card stays on Lou's board, with the words facing the street.")
     "tray-end" #("notice-on-tray" "The card stays flat on Lou's tray, with the words facing up.")}
    #(
      (Beat "slip-card" "catch-card" lou.id
        "You reach for the card as Lou tries to fold one edge under the board's band. The fold goes across the words instead. The stiff card jumps free, brushes your fingers and lands on a clear patch of paving. ‘That was my best idea,’ Lou says, looking at it. ‘It was not quite good enough.’ Usha bends to see the crease."
        "The fold Lou tried sent the card onto the paving."
        :reveal #(#(card patch))
        :pattern "catch the card with ?thing")

      (Beat "trace-crease" "trace-crease" card
        "You follow the new crease with a finger. It cuts through the middle of NOON, and the card lifts at both ends when you let go. Lou crouches beside you. ‘Someone standing up would see half a word and a fold,’ they say. Usha points to the curl. ‘The card wants a round shape. Perhaps we can use that.’"
        "You found the crease across the writing."
        :after #("slip-card")
        :pattern "trace the crease on ?thing")

      (Beat "remember-promise" "recall-promise" lou.id
        "Lou's face lights up. ‘Your pencil! We could roll the card around it.’ Their hand starts toward Usha's pocket, then stops. ‘No. I promised I'd ask before using it, even for a moment.’ Usha smiles. ‘And I promised to listen when you ask.’ Lou turns to her instead. The card stays on the paving between you."
        "Lou remembered to ask Usha before using her pencil."
        :after #("trace-crease")
        :pattern "recall the promise with ?thing")

      (Beat "fetch-pencil" "fetch-pencil" usha.id
        "‘May we use your pencil?’ Lou asks. ‘For the card, not for writing.’ Usha considers the curl, then nods. ‘I'll hold it and try. It's on my desk; wait here.’ She goes home and returns outside with the gray pencil. It is smooth wood, light in her hand. She has agreed to use it herself, not passed it to anyone."
        "Usha agreed to help and brought her pencil outside."
        :after #("remember-promise")
        :reveal #(#(pencil.id usha.id))
        :pattern "ask ?thing to fetch the pencil")

      (Beat "invent-use" "invent-use" usha.id
        "Usha holds the pencil beside the curl without touching the card. ‘It can be a little round stick as well as a pencil,’ she says. She turns it between her fingers. Its smooth side could press the card flatter, or the card could roll around it and pass through the board's band. Lou's eyes go wide. ‘Two ways out of one bad fold.’"
        "Usha proposed using the pencil as a rolling stick or rolling the card around it."
        :after #("fetch-pencil")
        :pattern "try an idea with ?thing")

      (Beat "compare-places" "compare-places" lou.id
        "Lou shows you the board's wide band and the tray's two corner tabs. ‘The board stands up, so the words will face the street. The tray lies flat, but its tabs will hold the corners down.’ They look at the card on the paving. ‘Tell me which you think will work here. We haven't moved it to either one yet.’"
        "Lou compared the board and the tray."
        :after #("invent-use")
        :pattern "compare the places with ?thing")

      (Beat "choose-board" "choose-board" lou.id
        "You point to the standing board. Lou holds it steady and looks along the band. ‘Let's use that one. I like the words facing out where somebody can see them from the path.’ Usha sets the pencil beside the card but keeps it in her hand. The card remains on the paving; choosing the board has not threaded it through the band."
        "Lou chose the standing board."
        :after #("compare-places")
        :group "notice-choice"
        :pattern "choose the board with ?thing")

      (Beat "wind-card" "wind-card" usha.id
        "You hold the card's edge while Usha turns her pencil under it. The card curls around the wood, writing outward, until it makes a loose roll. ‘Not too tight,’ Usha says in her low voice. Lou holds the board close, their thumb on the band. The card is still over the clear patch, supported by Usha's hand and the pencil."
        "You and Usha curled the card around her pencil."
        :after #("choose-board")
        :pattern "wind the card with ?thing")

      (Beat "thread-card" "thread-card" usha.id
        "Lou lifts the band. You guide the loose edge while Usha slides the pencil and its paper roll beneath it. The band catches the card, not the pencil. Usha draws her pencil out, leaving the card on the board with the writing turned outward. ‘It went through without another fold!’ Lou says. The clear patch is empty now."
        "The card moved from the paving to the board."
        :after #("wind-card")
        :reveal #(#(card board))
        :pattern "thread the card with ?thing")

      (Beat "read-board" "read-board" lou.id
        "You step back with Lou. From the path, BACK AT NOON is visible through the band. One end of the card still curls, but the band holds the middle and the words face outward. Lou moves their head from side to side to test the view. ‘There. You can read it without taking hold of it,’ they say, pleased."
        "You and Lou read the card on the board."
        :after #("thread-card")
        :pattern "read the board with ?thing")

      (Beat "board-end" "finish-board" lou.id
        "Lou leaves the board standing at the edge of the path. The card stays under its band, with the words facing out. Usha turns her pencil once in her hand and smiles at the curl it helped to make. ‘I would have folded it again,’ Lou admits. ‘And maybe again after that.’ The breeze moves the free end, but not the middle."
        "Lou left the readable card on the board."
        :after #("read-board")
        :pattern "finish the board notice with ?thing")

      (Beat "choose-tray" "choose-tray" lou.id
        "You point to the tray. Lou kneels beside it and taps its two corner tabs. ‘Flat, then. The card can stay close to the ground, and the tabs won't cover the words.’ Usha holds her pencil ready above the paving. The card has not moved to the tray yet; its curled ends still lift away from the clear patch."
        "Lou chose the flat tray."
        :after #("compare-places")
        :group "notice-choice"
        :pattern "choose the tray with ?thing")

      (Beat "smooth-card" "smooth-card" usha.id
        "You hold the card at its ends. Usha lays the side of her pencil across the curl and rolls it gently along the paper. Once, then back again. The pencil makes a soft sound over the crease. When you lift your fingers, the ends rise a little less. ‘That's better,’ Lou says. The card is still on the paving."
        "You and Usha pressed the card flatter with her pencil."
        :after #("choose-tray")
        :pattern "smooth the card with ?thing")

      (Beat "seat-card" "seat-card" lou.id
        "Lou picks up the flatter card and slides its corners beneath the tray's tabs. You hold the tray steady while they settle the second corner. The words face up, with the crease between them. Usha keeps her pencil in her own hand. Lou lifts one finger from the card, then the other; the tabs keep both corners down."
        "Lou moved the flattened card from the paving to the tray."
        :after #("smooth-card")
        :reveal #(#(card tray))
        :pattern "seat the card with ?thing")

      (Beat "read-tray" "read-tray" lou.id
        "You and Lou stand over the tray. The words can be read from above, and neither corner covers a letter. Lou gives the tray a small turn, leaving it at the edge of the path. ‘Someone will have to look down,’ they say, ‘but they won't have to hold the card open.’ Usha watches the ends stay beneath the tabs."
        "You and Lou read the card on the tray."
        :after #("seat-card")
        :pattern "read the tray with ?thing")

      (Beat "tray-end" "finish-tray" lou.id
        "Lou leaves the tray flat at the edge of the path. The card rests under both tabs, and BACK AT NOON faces up. Usha lifts her pencil and runs a finger along its wooden side. ‘A tiny rolling stick,’ she says. Lou laughs. ‘And no more folds across the words.’ A breeze touches the card, but its corners stay where Lou placed them."
        "Lou left the readable card on the tray."
        :after #("read-tray")
        :pattern "finish the tray notice with ?thing")

      (Beat "card-purpose" "ask-purpose" lou.id
        "‘I'm going out until noon,’ Lou says. ‘I want the person coming for a clean cloth to know when I'll be back.’ They point to the big letters they wrote on the card. ‘I made them large, then the card curled up and hid them. I didn't think I'd have to work so hard just to let the words be seen.’"
        "Lou explained why the notice matters."
        :pattern "ask ?thing about the notice")

      (Beat "fold-memory" "recall-fold" lou.id
        "Lou rubs a thumb against a fingertip. ‘I thought a sharp fold would make the card easy to push under the band. Instead it crossed the writing, and the card jumped away before I could get it in.’ They smile at you. ‘I was already imagining it neatly held there. My hands hadn't caught up with my idea.’"
        "Lou described the failed fold."
        :after #("trace-crease")
        :pattern "recall the fold with ?thing")

      (Beat "promise-origin" "ask-promise" usha.id
        "‘Lou and I once went looking for this pencil at the same time,’ Usha says. ‘It wasn't lost; Lou had borrowed it and I hadn't known. We agreed they'd ask first. I said I'd listen, even if I was busy.’ She smiles. ‘A promise can be small and still save two people a long search.’"
        "Usha explained the promise about her pencil."
        :after #("remember-promise")
        :pattern "ask ?thing about the promise")

      (Beat "feel-band" "test-band" lou.id
        "Lou shows you the board's band. You lift it with one finger; it stretches just enough for a loose roll, then pulls back against the board. ‘I put that on for a card,’ Lou says. ‘I didn't allow for this one curling so much.’ The band does not tear or come away. Lou lets it settle back into place."
        "You tested the board's band."
        :after #("compare-places")
        :pattern "test the band with ?thing")

      (Beat "feel-tabs" "test-tabs" usha.id
        "Usha points out the little tabs at opposite corners of the tray. You touch one; it lifts, then rests close against the tray again. ‘A flat card could sit under those,’ she says. ‘A curled one might pull a corner free before the other is in.’ Lou nods. The tray itself stays where it is while you try the tab."
        "You tested a corner tab on the tray."
        :after #("compare-places")
        :pattern "test the tabs with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {usha.id street.id lou.id street.id}
    :props {pencil.id home.id
            patch street.id
            card lou.id
            board street.id
            tray street.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving at the edge of Well Steps.")
      card (Entity "feature" "the curled card" #("card" "notice")
                   "A card with BACK AT NOON written in large letters.")
      board (Entity "feature" "the notice board" #("board")
                    "Lou's small standing board has a wide band across its face.")
      tray (Entity "feature" "the notice tray" #("tray")
                   "Lou's flat tray has a tab at each of two opposite corners.")}
    :fixtures [pencil.id patch card board tray]
    :open-holders {patch "on" board "on" tray "on"}
    :aliases {usha.id #("usha") lou.id #("lou") pencil.id #("pencil")}
    :answers {"where is the card" card-place
              "where is ushas pencil" pencil-place
              "what was the promise" promise-state
              "what shape is the card" card-shape
              "what is lous plan" plan-state
              "what went wrong" mistake-state}
    :village v))

(setv common
  #("catch the card with lou"
    "where is the card"
    "trace the crease on card"
    "recall the promise with lou"
    "where is ushas pencil"
    "ask usha to fetch the pencil"
    "where is ushas pencil"
    "try an idea with usha"
    "compare the places with lou"))

(setv board-route
  #("where is the card"
    "choose the board with lou"
    "where is the card"
    "wind the card with usha"
    "where is the card"
    "thread the card with usha"
    "where is the card"
    "read the board with lou"
    "finish the board notice with lou"))

(setv tray-route
  #("where is the card"
    "choose the tray with lou"
    "where is the card"
    "smooth the card with usha"
    "where is the card"
    "seat the card with lou"
    "where is the card"
    "read the tray with lou"
    "finish the tray notice with lou"))

(setv extra
  #("ask lou about the notice"
    "recall the fold with lou"
    "ask usha about the promise"
    "test the band with lou"
    "test the tabs with usha"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"board-end" (+ common extra board-route)
   "tray-end" (+ common extra tray-route)})
