"Asha's gift is too wide for its journey."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "asha-finn-pencil")
      asha (v.fact "asha-finn")
      orla (v.fact "orla-finn")
      home (v.fact "northmere-25-dock-leaf")
      road (v.fact "dock-leaf")
      turn (v.fact "mirror-turn")
      bryn (v.fact "bryn-lake")
      asha-pronoun (get asha.fields "pronouns")
      orla-pronoun (get orla.fields "pronouns")
      bryn-pronoun (get bryn.fields "pronouns")
      road-access (road.attribute "access")
      ground "gift-journey-ground"
      bag "gift-journey-bag"
      board "gift-journey-board"
      tray "gift-journey-tray"
      card "gift-journey-card"
      stand "gift-journey-stand"
      ledge "gift-journey-ledge")

(assert (= (pencil.one "owner") asha.id))
(assert (pencil.allowed? "lend" asha.id))
(assert (= (pencil.attribute "base") "wood"))
(assert (= (get home.fields "access") "family"))
(assert (and (= road-access "open")
             (in turn.id (road.targets "joins"))
             (= asha-pronoun "she")
             (= orla-pronoun "she")
             (= bryn-pronoun "they")
             (in "nell-lake" (bryn.targets "child"))))

(setv entry-room road.id
      anchor-facts #("asha-finn-pencil" "asha-finn" "orla-finn"
                     "northmere-25-dock-leaf" "dock-leaf" "bryn-lake"
                     "mirror-turn"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn gift-place [w]
  (at-item w board))

(defn card-place [w]
  (at-item w card))

(defn bag-result [w]
  (if (in "try-bag" w.story)
    "Asha tried the gift across the bag. Its corners would not fit, and the gift stayed on the ground."
    "Asha has not tried the gift against the bag yet."))

(defn card-words [w]
  (if (in "write-card" w.story)
    "The card says that Asha has a painted boat for Nell and asks Bryn to come and see it."
    "The card is still blank."))

(defn travel-plan [w]
  (cond
    (in "send-bryn" w.story)
    "Bryn has gone to Dock Leaf; Asha stayed there."
    (in "send-asha" w.story)
    "Asha has gone to Mirror Turn with the card; Bryn was there."
    (in "choose-bryn" w.story)
    "The plan is to invite Bryn to Dock Leaf. Bryn has not set off yet."
    (in "choose-asha" w.story)
    "The plan is for Asha to take the card to Mirror Turn. She has not set off yet."
    True "Nobody has chosen who will travel."))

(defn bryn-news [w]
  (cond
    (in "see-gift" w.story)
    "Bryn has seen the painted boat on Dock Leaf."
    (in "read-card" w.story)
    "Bryn has read Asha's card on Mirror Turn, but has not seen the gift."
    (in "invite-bryn" w.story)
    "Bryn has heard that Asha has a gift for Nell, but has not seen it."
    True "Bryn has not yet heard about Asha's gift in this visit."))

(defn arrangement [w]
  (cond
    (in "raise-gift" w.story)
    "The gift is on the stand. The bag is still beside the clear patch."
    (in "try-bag" w.story)
    "The gift is on the clear patch, not in the bag."
    True "The gift is on the clear patch beside the bag."))

(setv story-type
  (connected-story
    "A Boat Too Wide for the Bag"
    road.id
    "A corner of a painted boat sticks out of a bag on Dock Leaf. Asha gives the handle a lift, full of hope; the other corner slides straight out. Orla catches the bag, and the broad painted board settles on a clear patch of paving. It is Asha's planned gift for Bryn's child, Nell. Bryn is on the adjoining street, Mirror Turn. Asha looks at you. ‘Could you help me work this out?’"
    "Try an arrangement for the gift, then decide who should travel."
    {"card-end" #("card-on-mirror-turn"
                  "Asha stays with Bryn for a moment beside the card. The painted boat waits on Dock Leaf.")
     "gift-end" #("gift-on-dock-leaf"
                  "Bryn has come to the painted boat. The card and pencil remain on the tray.")}
    #(
      (Beat "try-bag" "try-bag" asha.id
        "Asha lays the bag flat while you hold one handle open. She turns the board, first one way and then the other. The painted boat fits through the opening, but both ends of the board stick out. When she lifts the handle, the board slips back onto the patch. ‘I thought the wide side was the short side,’ she says. Orla gives her a quick, surprised smile."
        "The bag arrangement they tried failed; the board stayed on the patch."
        :pattern "try the bag with ?thing")

      (Beat "notice-corner" "notice-corner" orla.id
        "Orla crouches beside the board and follows its long edge with one finger. ‘It isn't heavy,’ she says softly, ‘but that corner needs more room than the bag gives it.’ Asha had hoped to carry it to Nell as a surprise. Orla suggests asking Bryn first instead of taking the broad board along the street. Asha considers the green boat and nods."
        "Orla noticed why the board would not fit."
        :after #("try-bag")
        :pattern "study the corner with ?thing")

      (Beat "fetch-pencil" "fetch-pencil" asha.id
        "‘I can write what it is,’ Asha says, ‘but Bryn won't see the boat yet.’ She goes inside her home and comes back with her own green pencil from the desk. Its plain wooden side feels smooth when she turns it in her hand. She looks at the blank card on the tray and asks whether you would like to write while she thinks of the words."
        "Asha brought her pencil from her desk."
        :after #("notice-corner")
        :reveal #(#(pencil.id asha.id))
        :pattern "ask ?thing to fetch her pencil")

      (Beat "lend-pencil" "lend-pencil" asha.id
        "Asha agrees to lend you her pencil for the card. She sets it on the tray beside the blank card rather than putting it into your hand. ‘Write big enough for Bryn to read without guessing,’ she says. Orla turns the tray so its long side faces you. The pencil is ready to take; Asha has not asked you to keep it."
        "Asha lent her pencil for writing the card."
        :after #("fetch-pencil")
        :reveal #(#(pencil.id tray))
        :pattern "ask ?thing to lend the pencil")

      (Beat "write-card" "write-card" card
        "You write as Asha speaks: ‘I have a painted boat for Nell. Please come and see it.’ She asks you to add her name at the bottom, then leans over the tray to read. ‘That sounds like me,’ she says. You set the pencil back beside the card. A breeze lifts one corner of the card, and Orla turns the tray until it lies flat."
        "The card now names the gift and asks Bryn to come."
        :after #("lend-pencil")
        :carry #(pencil.id)
        :reveal #(#(pencil.id tray))
        :pattern "write the message on ?thing")

      (Beat "compare-journeys" "compare-journeys" orla.id
        "Orla points along the paving toward Mirror Turn. ‘Asha could take the card to Bryn, or you could invite Bryn here. The board can stay where it is while we decide.’ Asha wants Bryn to know the boat is for Nell, but she also wants them to see the painted side. Orla leaves the choice to you. Neither the card nor the board moves."
        "Orla offered two ways to tell Bryn about the gift."
        :after #("write-card")
        :pattern "weigh the journeys with ?thing")

      (Beat "choose-asha" "choose-asha" asha.id
        "You suggest that Asha take the card to Bryn. She likes the idea of saying the words herself, even if the painted boat must wait here. Orla offers to remain beside the board and bag. Asha holds out her hand, then waits for you to give her the card. For now it is still on the tray beside her pencil."
        "Asha agreed to travel with the card."
        :after #("compare-journeys")
        :group "traveler-choice"
        :pattern "choose the card journey with ?thing")

      (Beat "hand-card" "hand-card" card
        "You lift the card from the tray and give it to Asha. She reads the name at the bottom once more, then holds the card by its dry edge. Orla stays beside the painted board; the bag lies open where the first try left it. ‘I'll tell Bryn the boat is green,’ Asha says, ‘but I won't tell Nell before they do.’"
        "Asha received the card."
        :after #("choose-asha")
        :reveal #(#(card asha.id))
        :pattern "hand ?thing to asha")

      (Beat "send-asha" "send-asha" asha.id
        "Asha sets off toward Mirror Turn with the card in her hand. At the end of Dock Leaf she looks back and lifts it so Orla can see. Orla lifts one hand in reply. The gift stays on the clear patch; Asha is not trying to carry it with her. You can follow her along the adjoining street and meet Bryn there."
        "Asha went to Mirror Turn with the card."
        :after #("hand-card")
        :reveal #(#(asha.id turn.id))
        :pattern "send ?thing toward mirror turn")

      (Beat "tell-bryn" "tell-bryn" bryn.id
        "You find Bryn on Mirror Turn with Asha. They listen as she explains that the gift would not fit in her bag. ‘A boat that can't fit in a bag?’ Bryn says. ‘Nell will want to know whether it can fit in the water.’ Asha laughs and says the boat is painted on a board. She still holds the card, ready for Bryn to read."
        "Bryn heard about the gift from Asha."
        :after #("send-asha")
        :pattern "tell the boat story to ?thing")

      (Beat "read-card" "read-card" bryn.id
        "Asha gives Bryn the card. They read the words, then place it on the low ledge beside them so she can see the writing too. ‘I'll come and see it,’ they say. Asha points out the little space after Nell's name where she paused to think. The board is still on Dock Leaf; Bryn has heard about it, not seen it."
        "Bryn read the card and set it on the ledge."
        :after #("tell-bryn")
        :reveal #(#(card ledge))
        :pattern "show the card to ?thing")

      (Beat "card-end" "card-end" asha.id
        "Asha rests her hand beside the card, leaving its words open to the light. She says she would like to walk back with Bryn when they are ready. For now, Orla is with the board on Dock Leaf, and Bryn has the invitation. Asha looks toward the turn and says, very quietly, ‘Still, the card fits in a bag.’"
        "Asha delivered her message to Bryn."
        :after #("read-card")
        :pattern "finish the card journey with ?thing")

      (Beat "choose-bryn" "choose-bryn" orla.id
        "You suggest inviting Bryn to the gift instead. Asha looks less worried now that the painted boat can stay close to home, and Orla offers to wait with her. ‘If Bryn comes here, they can see the whole thing,’ Asha says. The card remains on the tray; the board remains on the patch. You will need to find Bryn on Mirror Turn and ask them."
        "Orla agreed to wait while the visitor invites Bryn."
        :after #("compare-journeys")
        :group "traveler-choice"
        :pattern "choose the invitation journey with ?thing")

      (Beat "invite-bryn" "invite-bryn" bryn.id
        "On Mirror Turn you find Bryn and tell them that Asha has a gift for Nell on Dock Leaf. You explain that it is too wide for the bag and ask whether they would come to see it. Bryn's face lights up. ‘I can come,’ they say. ‘Please don't tell me every bit yet. I'd like Asha to show me.’ They have not left the turn."
        "Bryn accepted the invitation to see Asha's gift."
        :after #("choose-bryn")
        :pattern "invite ?thing to see the gift")

      (Beat "send-bryn" "send-bryn" bryn.id
        "Bryn sets off along the adjoining street, leaving you a little way behind. ‘I know the turn,’ they say, and lift a hand in thanks. You can follow them to Dock Leaf. Asha and Orla have been waiting there with the gift; Bryn has not yet had a chance to see its painted side. The card remains beside the pencil."
        "Bryn went from Mirror Turn to Dock Leaf."
        :after #("invite-bryn")
        :reveal #(#(bryn.id road.id))
        :pattern "send ?thing toward dock leaf")

      (Beat "raise-gift" "raise-gift" board
        "Back on Dock Leaf, you lift the broad board from the clear patch and set its lower edge on the little stand. Orla steadies the stand while Asha guides the upper edge. The painted boat now faces the people beside it, with the green hull above a blue line. Bryn stops just short of the stand and waits for Asha to turn toward them."
        "The visitor moved the gift from the patch to the stand."
        :after #("send-bryn")
        :reveal #(#(board stand))
        :pattern "raise ?thing onto the stand")

      (Beat "see-gift" "see-gift" bryn.id
        "Asha shows Bryn the painted boat. They bend to see the little white marks along its side. ‘Nell will count those,’ they say. ‘Then she'll count them again to see if any have sailed away.’ Asha points to the blue line and explains that she made it uneven on purpose. Bryn smiles at her, then looks once more at the boat."
        "Bryn saw the gift and noticed its painted marks."
        :after #("raise-gift")
        :pattern "show the painted boat to ?thing")

      (Beat "gift-end" "gift-end" asha.id
        "Asha leaves the board on the stand for Bryn to see. Orla closes the empty bag and sets it beside the patch, while the card and pencil stay on the tray. Bryn says they will tell Nell that Asha has something to show her. Asha studies the wide board and says, in a small voice, ‘The bag can carry the card instead.’"
        "Bryn came to see the gift on its stand."
        :after #("see-gift")
        :pattern "finish the boat visit with ?thing")

      (Beat "ask-corner" "ask-corner" orla.id
        "Orla remembers the first try: Asha turned the board across the bag, and both ends still showed. ‘I nearly said to pull the handles higher,’ she admits. ‘Then the corner came out and I caught the bag instead.’ She rubs a finger along her sleeve where the handle brushed it. ‘That was a better way to learn its size than guessing again.’"
        "Orla described what she saw during the bag test."
        :after #("try-bag")
        :pattern "ask ?thing about the corner")

      (Beat "ask-paint" "ask-paint" asha.id
        "Asha says she chose green for the boat because she wanted it to be easy for Nell to find against the blue. ‘There are white marks too,’ she says. ‘I made them small so there would be something to find after the big boat.’ She smiles at the thought of Nell looking closely, then asks you not to count the marks for her."
        "Asha described the colors she chose for Nell."
        :after #("try-bag")
        :pattern "ask ?thing about the paint")

      (Beat "ask-nell" "ask-nell" bryn.id
        "Bryn says Nell likes to count things more than once. ‘The second count is important,’ they say, with a warm smile. ‘That's when she tells me I got the first one wrong.’ They hold up a hand and count their fingers with great care. ‘Five. I think.’ They leave the hand open for you to check, looking as if they mean it until you answer."
        "Bryn described how Nell likes counting."
        :pattern "ask ?thing about nell")
      )
    :rooms [road.id turn.id home.id]
    :closed [home.id]
    :cast {asha.id road.id orla.id road.id bryn.id turn.id}
    :props {pencil.id home.id
            ground road.id bag road.id board ground
            tray road.id card tray stand road.id ledge turn.id}
    :local {
      ground (Entity "feature" "clear patch" #("patch")
                     "A clear patch of paving beside the bag.")
      bag (Entity "feature" "wide bag" #("bag")
                  "A bag with two handles and a wide opening.")
      board (Entity "feature" "painted boat" #("boat" "gift" "board")
                    "A broad board with a green boat painted above a blue line.")
      tray (Entity "feature" "writing tray" #("tray")
                   "A small tray with room for a card and a pencil.")
      card (Entity "feature" "message card" #("card")
                   "A small card for Asha's message.")
      stand (Entity "feature" "boat stand" #("stand")
                    "A low stand with a place for the edge of a broad board.")
      ledge (Entity "feature" "turn ledge" #("ledge")
                    "A low ledge beside the way on Mirror Turn.")}
    :fixtures [ground bag board tray card stand ledge]
    :open-holders {ground "on" tray "on" stand "on" ledge "on"}
    :aliases {asha.id #("asha") orla.id #("orla") bryn.id #("bryn")
              pencil.id #("pencil")}
    :answers {"where is the pencil" pencil-place
              "where is the gift" gift-place
              "where is the card" card-place
              "what happened to the bag" bag-result
              "what is written on the card" card-words
              "who will travel" travel-plan
              "what does bryn know" bryn-news
              "what is the arrangement" arrangement
              "where is asha" (fn [w] (at-item w asha.id))
              "where is bryn" (fn [w] (at-item w bryn.id))}
    :village v))

(setv common
  #("try the bag with asha"
    "what happened to the bag"
    "study the corner with orla"
    "where is the pencil"
    "ask asha to fetch her pencil"
    "where is the pencil"
    "ask asha to lend the pencil"
    "where is the pencil"
    "take pencil"
    "where is the pencil"
    "what is written on the card"
    "write the message on card"
    "where is the pencil"
    "what is written on the card"
    "weigh the journeys with orla"))

(setv card-route
  #("choose the card journey with asha"
    "where is the card"
    "hand card to asha"
    "where is the card"
    "where is asha"
    "send asha toward mirror turn"
    "where is asha"
    "who will travel"
    "go to mirror turn"
    "tell the boat story to bryn"
    "where is the card"
    "show the card to bryn"
    "where is the card"
    "what does bryn know"))

(setv gift-route
  #("choose the invitation journey with orla"
    "go to mirror turn"
    "invite bryn to see the gift"
    "where is bryn"
    "send bryn toward dock leaf"
    "where is bryn"
    "who will travel"
    "go to dock leaf"
    "where is the gift"
    "raise gift onto the stand"
    "where is the gift"
    "what is the arrangement"
    "show the painted boat to bryn"
    "what does bryn know"))

(setv walkthroughs
  {"card-end" (+ common card-route #("finish the card journey with asha"))
   "gift-end" (+ common gift-route #("finish the boat visit with asha"))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("ask orla about the corner" "ask asha about the paint")
      card-route
      #("ask bryn about nell" "finish the card journey with asha"))
   "gift-end"
   (+ common
      #("ask orla about the corner" "ask asha about the paint"
        "choose the invitation journey with orla"
        "go to mirror turn"
        "ask bryn about nell"
        "invite bryn to see the gift"
        "where is bryn"
        "send bryn toward dock leaf"
        "where is bryn"
        "go to dock leaf"
        "where is the gift"
        "raise gift onto the stand"
        "where is the gift"
        "show the painted boat to bryn"
        "finish the boat visit with asha"))})
