"A paper pin gives Pio and Aki a reason to look twice."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pin (v.fact "paddock-lodge-gate-seat-gate-pin")
      lodge (v.fact "paddock-lodge")
      seat (v.fact "paddock-lodge-gate-seat")
      road (v.fact "long-paddock")
      clock (v.fact "clock-lane")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish"))

(assert (= (pin.one "owner") lodge.id))
(assert (and (pin.allowed? "shift" pio.id)
             (= (pin.attribute "base") "steel")))
(assert (= (get seat.fields "setting") "outside"))
(assert (and (= (road.attribute "access") "open")
             (in clock.id (road.targets "joins"))))
(assert (and (= (get pio.fields "pronouns") "he")
             (= (get aki.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("paddock-lodge-gate-seat-gate-pin"
                     "paddock-lodge" "paddock-lodge-gate-seat"
                     "long-paddock" "pio-kish" "aki-kish" "clock-lane")
      shelf "paper-pin-high-shelf"
      counter "paper-pin-counter"
      patch "paper-pin-stone-patch"
      joke "paper-pin-paper-oval"
      card "paper-pin-afternoon-card"
      stone "paper-pin-small-stone")

(defn pin-place [w]
  (at-item w pin.id))

(defn card-place [w]
  (at-item w card))

(defn joke-place [w]
  (at-item w joke))

(defn mistake-state [w]
  (cond
    (in "notice-edge" w.story)
      "Pio took the paper oval for the pin. Aki then showed him its thin edge."
    (in "mistake" w.story)
      "Pio took the paper oval for the pin and pushed it against the card."
    (in "show-joke" w.story)
      "Pio has seen Aki's paper oval, but he hasn't reached for it."
    True
      "Aki has a joke ready. Pio hasn't seen the paper oval yet."))

(defn card-hold [w]
  (cond
    (= (.get w.positions pin.id) card)
      "The steel pin is on the card."
    (= (.get w.positions stone) card)
      "The small stone is on the card."
    (in "choose-shelf" w.story)
      "Pio has agreed to return the pin, but the card has no weight on it yet."
    (in "choose-pin" w.story)
      "Pio has agreed to use the pin, but it isn't on the card yet."
    (in "rescue-card" w.story)
      "The card is on the counter without a weight."
    (in "mistake" w.story)
      "The card is on the stone patch without a weight."
    True
      "The card is on the counter without a weight."))

(defn pin-plan [w]
  (cond
    (= (.get w.positions pin.id) shelf)
      (if (in "return-pin" w.story)
        "Pio returned the pin to its high keeper shelf."
        "The pin is on its high keeper shelf.")
    (= (.get w.positions pin.id) pio.id)
      "Pio has the pin in his hand."
    (= (.get w.positions pin.id) card)
      "Pio has set the pin on the card."
    (in "choose-shelf" w.story)
      "Pio intends to return the pin; it is still on the counter."
    (in "choose-pin" w.story)
      "Pio intends to use the pin on the card; it is still beside the card."
    True
      "Pio has set the pin on the counter."))

(setv story-type
  (connected-story
    "Aki's Paper Pin"
    road.id
    "‘I've found your pin,’ Aki says, holding out a gray oval. Pio reaches toward it, then Aki pulls it back with a smile. Beside them, an afternoon card rests on the outside counter at Gate Seat. Pio wants it to stay there. Aki wants their joke to work. The real pin is kept on a high shelf."
    "Help Pio and Aki recover the card and decide what will hold it."
    {"pin-end" #("pin-on-card" "The card stays on the counter with the steel pin across it.")
     "stone-end" #("stone-on-card" "The card stays on the counter under the stone; the pin is back on its shelf.")}

    #((Beat "show-joke" "show-joke" aki.id
       "Aki lays the gray oval on the counter beside the card. From above it looks rather like a small pin. ‘There,’ they say softly. ‘All ready for your usual check.’ Pio bends over it, his hand already moving. Aki looks at you, trying not to smile. The paper lies flat enough that its edge is hard to see from where Pio stands."
       "Aki placed the paper oval beside the card."
       :reveal #(#(joke counter))
       :pattern "show the joke with ?thing")

      (Beat "mistake" "mistake" pio.id
       "Pio takes the oval for the pin and nudges it toward the card. The paper bends under his finger. He tries to catch it, but his sleeve brushes the card, and both pieces slide off the counter onto the stone patch. ‘Oh!’ Aki says. Pio looks at his empty hand. ‘That wasn't quite my usual check.’"
       "Pio thought the paper was the pin and pushed the card off the counter."
       :after #("show-joke")
       :reveal #(#(joke patch) #(card patch))
       :pattern "watch the reach with ?thing")

      (Beat "notice-edge" "notice-edge" aki.id
       "You point to the thin edge of the gray oval. Aki crouches beside it. ‘Paper,’ they admit. ‘I thought you'd see at once.’ Pio touches the edge and lets it spring back. ‘From above, I didn't,’ he says. He looks up at the counter, then toward the high shelf. The card and the joke are still on the patch."
       "The thin edge showed Pio that the oval was paper."
       :after #("mistake")
       :pattern "point out the edge to ?thing")

      (Beat "fetch-pin" "fetch-pin" pio.id
       "Pio goes to the high keeper shelf and brings out the real Gate Seat pin. It is small, with a plain gray surface and a rounded edge. He holds it in his left hand for you and Aki to see. ‘This one doesn't fold,’ he says. Aki nods. ‘I should have made mine thicker.’ Pio laughs and keeps hold of the pin."
       "Pio brought the steel pin down from its shelf."
       :after #("notice-edge")
       :reveal #(#(pin.id pio.id))
       :pattern "ask ?thing to fetch the pin")

      (Beat "set-pin" "set-pin" pio.id
       "Pio sets the pin on the counter, away from the edge. Its dull surface looks much like the paper from above, but its round edge catches a little light. ‘I use this to secure things here,’ he says. ‘We could use it on the card, or I could put it back.’ He leaves the pin where everyone can see it."
       "Pio placed the real pin on the counter."
       :after #("fetch-pin")
       :reveal #(#(pin.id counter))
       :pattern "ask ?thing to set out the pin")

      (Beat "rescue-card" "rescue-card" aki.id
       "You lift the afternoon card from the patch and set it back on the counter. Aki holds a hand near the edge while you straighten it. A little grit has caught in one fold; they brush it away with a finger. ‘It can still be read,’ they say. The paper oval remains on the patch, and the real pin lies beside the card."
       "The visitor returned the card to the counter."
       :after #("set-pin")
       :reveal #(#(card counter))
       :pattern "rescue the card with ?thing")

      (Beat "compare" "compare" pio.id
       "Pio points from the paper on the patch to the pin on the counter. ‘The edge told you,’ he says. ‘I only looked at the color.’ He wants the card to stay put while people read it this afternoon. Aki points to a small stone on the patch. ‘That could hold it too.’ Pio asks which weight you think they should use."
       "Pio and Aki offered two ways to hold the card."
       :after #("rescue-card")
       :pattern "compare the edges with ?thing")

      (Beat "choose-pin" "choose-pin" pio.id
       "You suggest using the real pin on the card. Pio considers the clear counter and agrees. ‘It's already out, and I can see it there,’ he says. Aki looks from the pin to their paper oval. ‘That one will be much harder to fold.’ Pio smiles, but doesn't move the pin yet. It remains beside the card."
       "Pio agreed to use the pin; it is still beside the card."
       :after #("compare") :group "weight-choice"
       :pattern "choose the pin with ?thing")

      (Beat "place-pin" "place-pin" pio.id
       "At your request, Pio lifts the steel pin and lays it across the top of the card. Its rounded edge rests on the paper without tearing it. The lower lines remain clear to read. Aki leans down until their eyes are level with the counter. ‘Now I can see the edge without having to crouch on the ground,’ they say."
       "Pio placed the pin on the card."
       :after #("choose-pin")
       :reveal #(#(pin.id card))
       :pattern "secure the card with ?thing")

      (Beat "test-pin" "test-pin" aki.id
       "Aki waves an open hand gently at the card. Its free corner lifts and settles, but the pin and the rest of the card stay where Pio placed them. ‘That was a small wind made by me,’ Aki says. ‘Not a storm.’ Pio looks at the clear lines below the pin and nods. The pin remains visible on the card."
       "Aki tested the card with a small movement of air."
       :after #("place-pin")
       :pattern "fan the card with ?thing")

      (Beat "read-pin" "read-pin" pio.id
       "You stand back while Pio reads the lower lines of the card from the path. He moves a little to one side and finds he can still see them. ‘Good. I don't have to lift the weight to read it.’ Aki points out the gray edge once more, and Pio gives them a look that makes them laugh."
       "Pio found the card readable with the pin across its top."
       :after #("test-pin")
       :pattern "read past the pin with ?thing")

      (Beat "pin-end" "pin-end" aki.id
       "Aki picks a bit of grit from their sleeve and looks at the pin on the card. ‘I wanted to surprise you,’ they tell Pio. ‘I didn't mean to send the card flying.’ Pio answers, ‘You did both.’ He leaves the pin in place, where its steel edge is visible, and Aki gives the card one last careful look."
       "The pin remains on the card."
       :after #("read-pin")
       :pattern "finish the pin plan with ?thing")

      (Beat "choose-shelf" "choose-shelf" pio.id
       "You suggest the small stone for the card and the shelf for the pin. Pio glances at the stone, then agrees. ‘I'd like the pin back in its place if we don't need it here.’ Aki offers to show you the stone they saw. The pin is still beside the card; Pio hasn't picked it up yet."
       "Pio agreed to return the pin; it is still on the counter."
       :after #("compare") :group "weight-choice"
       :pattern "choose the stone with ?thing")

      (Beat "return-pin" "return-pin" pio.id
       "Pio picks up the pin and returns it to the high keeper shelf. For a moment you see the gray steel in his hand; then it is out of sight on the shelf. ‘Now we need that other weight,’ he says. The card is still on the counter. Aki points down to the small stone on the patch."
       "Pio returned the pin to its shelf."
       :after #("choose-shelf")
       :reveal #(#(pin.id shelf))
       :pattern "return the pin with ?thing")

      (Beat "place-stone" "place-stone" aki.id
       "You lift the small stone from the patch and set it across the top of the card. Aki watches the lower lines stay clear. The stone is not as neat as the pin, but it has a flat side and doesn't roll. ‘There,’ Aki says. ‘A weight that doesn't look at all like my joke.’ The pin remains on its shelf."
       "The visitor placed the stone on the card."
       :after #("return-pin")
       :reveal #(#(stone card))
       :pattern "set the stone with ?thing")

      (Beat "test-stone" "test-stone" aki.id
       "Aki waves an open hand gently at the card. The free corner lifts, then drops back against the counter. The stone stays flat. ‘Only a little wind,’ they say, trying again from the side. Pio watches the card instead of reaching for it. After the second try, the stone is still on top and the lines below it are clear."
       "Aki tested the card under the stone."
       :after #("place-stone")
       :pattern "fan the stone with ?thing")

      (Beat "stone-end" "stone-end" pio.id
       "Pio reads the lower lines of the card from the path. ‘That will do for now,’ he says. Aki looks at the paper oval on the patch and makes a face. ‘My pin didn't hold anything.’ Pio smiles. ‘It held my attention.’ He leaves the stone on the card and the real pin on its high shelf."
       "The stone remains on the card and the pin remains on its shelf."
       :after #("test-stone")
       :pattern "finish the stone plan with ?thing")

      (Beat "joke-story" "joke-story" aki.id
       "Aki explains that they folded the paper edge under to make the oval look thicker. ‘I wanted Pio to pick it up and find out,’ they say. ‘I didn't think about the card beside it.’ Pio says he saw the gray top and made a guess before he touched it. Aki listens, then says their next joke may need a little more room."
       "Aki explained how they made the paper oval."
       :after #("mistake")
       :pattern "ask ?thing about the joke")

      (Beat "shelf-story" "shelf-story" pio.id
       "Pio describes taking the pin down from the high keeper shelf. ‘It's small enough to lose against a gray surface,’ he says, ‘so I like to know where I've set it.’ He holds his fingers a little apart to show its size. Aki says the paper oval was about the same length, which was part of the joke."
       "Pio described taking the small pin from its shelf."
       :after #("fetch-pin")
       :pattern "ask ?thing about the shelf")

      (Beat "card-story" "card-story" aki.id
       "Aki shows you how they brushed grit from the card's fold after you lifted it. ‘I thought the writing might have rubbed off,’ they say. ‘It hadn't.’ They trace a line in the air rather than touching the card again. Pio says he had been watching the paper oval when his sleeve caught the card; he hadn't seen the card begin to slide."
       "Aki described the grit and Pio described what he missed."
       :after #("rescue-card")
       :pattern "ask ?thing about the fold")

      (Beat "pin-story" "pin-story" pio.id
       "Pio describes the real pin: plain, small and steel, with a rounded edge. ‘It has no mark to read,’ he says. ‘The shape and the feel tell me more than the color did today.’ Aki says they only copied the view from above. Pio holds up a finger. ‘And that's the view I used. You had me there.’"
       "Pio described the real pin and the view that made him think the paper was the pin."
       :after #("compare")
       :pattern "ask ?thing about the steel")

      (Beat "stone-story" "stone-story" aki.id
       "Aki says they noticed the stone while in a crouch beside the paper. ‘One side looked flat against the patch,’ they explain. ‘I thought it might stay flat on the card too.’ Pio says that was worth noticing. Aki gives you a quick smile. ‘I can look for useful things as well as make a bad paper pin.’"
       "Aki explained where they noticed the stone."
       :after #("compare")
       :pattern "ask ?thing about the stone"))

    :rooms [road.id clock.id]
    :cast {pio.id road.id aki.id road.id}
    :props {pin.id shelf
            shelf road.id
            counter road.id
            patch road.id
            joke aki.id
            card counter
            stone patch}
    :local {shelf (Entity "feature" "the high keeper shelf" #("shelf")
                    "The high shelf at Gate Seat is kept for the keeper.")
            counter (Entity "feature" "the outside counter" #("counter")
                      "The public counter stands outside at Gate Seat.")
            patch (Entity "feature" "the stone patch" #("patch")
                    "A clear patch of stone lies beside the counter.")
            joke (Entity "feature" "the paper oval" #("paper" "oval")
                   "A gray paper oval has a thin, folded edge.")
            card (Entity "feature" "the afternoon card" #("card")
                   "The card has lines to read below its top edge.")
            stone (Entity "feature" "the small stone" #("stone")
                    "The small stone has one flat side.")}
    :fixtures [pin.id shelf counter patch joke card stone]
    :open-holders {counter "on" patch "on" card "on"}
    :aliases {pio.id #("pio")
              aki.id #("aki")
              pin.id #("pin" "gate pin")}
    :answers {"where is the pin" pin-place
              "where is the card" card-place
              "where is the paper oval" joke-place
              "what did pio mistake" mistake-state
              "what holds the card" card-hold
              "what is pios plan for the pin" pin-plan}
    :village v))

(setv common
  #("where is the paper oval"
    "show the joke with aki"
    "where is the paper oval"
    "where is the card"
    "watch the reach with pio"
    "where is the card"
    "point out the edge to aki"
    "where is the pin"
    "ask pio to fetch the pin"
    "where is the pin"
    "ask pio to set out the pin"
    "where is the pin"
    "where is the card"
    "rescue the card with aki"
    "where is the card"
    "compare the edges with pio"))

(setv pin-route
  #("choose the pin with pio"
    "what holds the card"
    "where is the pin"
    "secure the card with pio"
    "where is the pin"
    "what holds the card"
    "fan the card with aki"
    "read past the pin with pio"
    "finish the pin plan with aki"))

(setv stone-route
  #("choose the stone with pio"
    "what is pios plan for the pin"
    "where is the pin"
    "return the pin with pio"
    "where is the pin"
    "what holds the card"
    "set the stone with aki"
    "what holds the card"
    "fan the stone with aki"
    "finish the stone plan with pio"))

(setv walkthroughs
  {"pin-end" (+ common pin-route)
   "stone-end" (+ common stone-route)})

(setv optional-walkthroughs
  {"pin-end" (+ common
                #("ask aki about the joke"
                  "ask pio about the shelf"
                  "ask aki about the fold"
                  "ask pio about the steel"
                  "ask aki about the stone"
                  "go to clock lane"
                  "go to long paddock")
                pin-route)
   "stone-end" (+ common
                  #("ask aki about the joke"
                    "ask pio about the shelf"
                    "ask aki about the fold"
                    "ask pio about the steel"
                    "ask aki about the stone")
                  stone-route)})
