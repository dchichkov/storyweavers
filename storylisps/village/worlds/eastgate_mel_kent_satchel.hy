"Mel and Ciro settle a question about a throw on Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "mel-kent-satchel")
      mel (v.fact "mel-kent")
      ciro (v.fact "ciro-lane")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row")
      court "kent-game-court"
      line "kent-game-line"
      center "kent-game-center"
      outside "kent-game-outside"
      tray "kent-game-tray"
      stool "kent-game-stool"
      pebble "kent-game-pebble"
      card "kent-game-card")

(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.one "owner") mel.id)
             (satchel.allowed? "shift" mel.id)))
(assert (and (= (get mel.fields "pronouns") "they")
             (= (get ciro.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("mel-kent-satchel" "mel-kent" "ciro-lane"
                     "eastgate-25-milk-row" "milk-row"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn card-place [w]
  (at-item w card))

(defn game-rule [w]
  (cond
    (in "choose-line" w.story)
      "They chose a new rule: a pebble touching the line counts as in."
    (in "choose-replay" w.story)
      "They chose a new rule: when players disagree about a line throw, both players replay the final round."
    (in "discuss-rules" w.story)
      "The old rule counts only throws inside the line. Mel and Ciro have offered two changes, but neither has been chosen."
    True
      "The old rule counts only throws inside the line. A tie goes to the player whose earlier throw was closest to the center."))

(defn game-score [w]
  (cond
    (in "replay-ciro" w.story)
      "Mel has one point and Ciro has two. Ciro's replay reached the center."
    (in "score-line" w.story)
      "Mel has two points and Ciro has one. Mel's line throw counted."
    (in "replay-mel" w.story)
      "Mel's replay missed. They still have one point each, and Ciro has a replay to make."
    True
      "They have one point each. Ciro's earlier throw was closest to the center; Mel's last throw is in question."))

(defn line-history [w]
  (cond
    (in "admit-touch" w.story)
      "The card showed that Mel's throw touched the chalk. Ciro first thought it had landed entirely outside."
    (in "test-edge" w.story)
      "The card is beside the pebble. It shows the pebble touching the chalk, though Ciro has not yet answered."
    True
      "Ciro called Mel's throw outside. Nobody has checked its edge with the card yet."))

(setv story-type
  (connected-story
    "The Pebble on Mel's Line"
    street.id
    "A pebble clicks against the edge of a chalk circle on Milk Row. ‘Outside. I win,’ Ciro says at once. Mel, holding their cream satchel, crouches for a closer view. ‘I think it touched.’ A small stool, a card and a shallow tray stand beside their street game. The two have one point each, and the last throw has not been settled."
    "Help Mel and Ciro settle the throw in question and play out a new rule."
    {"line-end" #("line-counts" "The pebble rests in the tray, and Mel holds their satchel.")
     "replay-end" #("round-replayed" "The pebble rests in the center, and Mel's satchel remains on the stool.")}
    #(
      (Beat "hear-mel" "hear-mel" mel.id
        "Mel points at the chalk without touching the pebble. ‘We each had one point. Ciro missed his last throw, and then I made this throw.’ Their boot is close to the circle, but they draw it back so you can see. ‘We said a throw had to be inside. We didn't say much about one that touches the line.’"
        "Mel showed you the throw in question."
        :pattern "ask ?thing what happened")

      (Beat "hear-ciro" "hear-ciro" ciro.id
        "Ciro folds his arms, then unfolds them. ‘I saw it land outside. Anyway, a line isn't inside.’ He says that if the score stays one each, his earlier throw was closer to the center, so he wins the tie. He wants to finish the game, but Mel asks him to wait while you check where the pebble actually landed."
        "Ciro claimed the tie and described the old rule."
        :after #("hear-mel")
        :pattern "hear ?thing claim the turn")

      (Beat "test-edge" "test-edge" card
        "You slide the straight edge of the card beside the pebble, careful not to move it. The card meets both the chalk and the pebble. There is a fine white mark against the gray stone; the stone is not entirely outside after all. Ciro kneels on the other side and brings his face close to the pavement."
        "The card showed the pebble touching the line."
        :after #("hear-ciro")
        :reveal #(#(card line))
        :pattern "slide ?thing beside the pebble")

      (Beat "admit-touch" "admit-touch" ciro.id
        "‘Oh,’ Ciro says. ‘I called that too quickly. It does touch.’ He rubs a finger across his own knee, leaving a pale streak. Under the old rule, though, touching is not inside, and the tie would still be his. Mel nods at the chalk. ‘Then the rule is the bit I want to change.’"
        "Ciro corrected what he said about the landing."
        :after #("test-edge")
        :pattern "ask ?thing about the white mark")

      (Beat "rest-satchel" "rest-satchel" mel.id
        "Mel shifts their satchel away from their knee and sets it on the small stool. The cream cloth clears the pavement, and the gray trim catches the light. ‘I brought it from home, and I don't want chalk all over it,’ they say. With both hands free, they can point out the edge without brushing the pebble."
        "Mel placed their satchel on the stool."
        :after #("admit-touch")
        :reveal #(#(satchel.id stool))
        :pattern "ask ?thing to rest the satchel")

      (Beat "discuss-rules" "discuss-rules" mel.id
        "Mel offers to count a throw that touches the line as inside. That would give them the point and the game. Ciro offers a different new rule: when players disagree about a line throw, both players replay the final round. ‘Even mine?’ Mel asks. ‘Both,’ he says. They ask you to choose between the two; the pebble stays where it landed."
        "Mel and Ciro offered two changes to the rule."
        :after #("rest-satchel")
        :pattern "weigh the rules with ?thing")

      (Beat "choose-line" "choose-line" mel.id
        "You choose Mel's line rule. Mel looks at Ciro before saying anything more. He gives a small nod. ‘All right. Touching counts as in, even if most of the pebble is outside.’ Mel opens their hand toward the tray but does not move the stone. The point still has to be marked, and the card remains beside the throw."
        "The players agreed on the touching counts rule."
        :after #("discuss-rules")
        :group "new-rule"
        :pattern "choose the line rule with ?thing")

      (Beat "score-line" "score-line" pebble
        "You slide the pebble from the chalk into the shallow tray, the place Mel and Ciro use for the throw that wins the game. It makes a little click. Mel's line throw now counts as a point: two for Mel, one for Ciro. Ciro watches the empty bit of chalk where the pebble had been, then looks into the tray."
        "The line throw counted and the pebble moved to the tray."
        :after #("choose-line")
        :reveal #(#(pebble tray))
        :pattern "slide ?thing to the tray")

      (Beat "lift-satchel" "lift-satchel" mel.id
        "Mel reaches to the stool and lifts their satchel by its firm grip. They look at the cream cloth and brush one small chalk mark from their sleeve, not from the bag. ‘It stayed clear,’ they say. The stool is empty now. Ciro leans toward the tray, still thinking about the white edge on the pebble."
        "Mel picked up their satchel from the stool."
        :after #("score-line")
        :reveal #(#(satchel.id mel.id))
        :pattern "invite ?thing to lift the satchel")

      (Beat "line-review" "line-review" ciro.id
        "Ciro points from the tray to the card on the line. ‘I would have won the tie under the old rule,’ he says. ‘Now Mel gets the point, so there isn't a tie.’ He gives Mel a quick smile. ‘Next time I'll look before I call it.’ Mel taps the satchel against their boot and smiles back."
        "Ciro accepted Mel's point that won the game."
        :after #("lift-satchel")
        :pattern "review the line point with ?thing")

      (Beat "line-end" "line-end" mel.id
        "Mel stands with the satchel in one hand and looks at the pebble in the tray. Ciro offers them the card to keep for the next game, but leaves it where it is until they answer. ‘You won that one,’ he says. Mel nods with a straight face. ‘My satchel says it was very close.’ Ciro laughs before they do."
        "Mel won under the touching counts rule."
        :after #("line-review")
        :pattern "finish the line game with ?thing")

      (Beat "choose-replay" "choose-replay" ciro.id
        "You choose Ciro's replay rule. ‘Both final throws again,’ he says, pointing first at Mel and then at himself. Mel agrees, though counting the line would have won them the game. The old pebble in question stays on the chalk for now. Ciro holds out a hand toward the court, waiting for you to clear the throw."
        "The players agreed on the replay rule for a throw in question."
        :after #("discuss-rules")
        :group "new-rule"
        :pattern "choose the replay rule with ?thing")

      (Beat "reset-pebble" "reset-pebble" pebble
        "You lift the pebble from the chalk and set it on the open part of the court. The card stays beside the white line, showing where you checked the throw in question. Mel crouches near the pebble. Ciro steps back to give them room, though he cannot help tracing the circle in the air with one finger."
        "The pebble in question moved from the line to the court."
        :after #("choose-replay")
        :reveal #(#(pebble court))
        :pattern "reset ?thing for the replay")

      (Beat "replay-mel" "replay-mel" mel.id
        "Mel takes the pebble and makes their replay. It skips past the circle and stops on the bare patch beyond it. ‘Well, that one was clearly outside,’ they say. Ciro starts to smile, then presses his lips together and goes to fetch the pebble for his own throw. The score is still one each."
        "Mel's replay missed and the pebble landed outside."
        :after #("reset-pebble")
        :reveal #(#(pebble outside))
        :pattern "invite ?thing to replay the throw")

      (Beat "replay-ciro" "replay-ciro" ciro.id
        "Ciro picks up the pebble from the bare patch. He holds it in his palm for a moment, then throws. It lands inside the chalk, close to the center, and stays there. ‘That's two for me,’ he says, surprised. Mel bends to see the space between the pebble and the line, then agrees that it is in."
        "Ciro's replay counted as a point and the pebble landed in the center."
        :after #("replay-mel")
        :reveal #(#(pebble center))
        :pattern "invite ?thing to make his replay")

      (Beat "replay-review" "replay-review" mel.id
        "Mel points at the clear space around the pebble. ‘No card needed for that one.’ Ciro gives a little bow, nearly loses his balance and catches himself. He says he likes the replay rule because both players get another turn. Mel says they liked their first throw better, but they can see why his new throw counts."
        "Mel accepted Ciro's replay that won the game."
        :after #("replay-ciro")
        :pattern "review the replay with ?thing")

      (Beat "replay-end" "replay-end" ciro.id
        "Ciro looks from the pebble in the center to Mel's satchel on the stool. ‘I thought you had me with that first throw,’ he says. Mel sits on the edge of the pavement beside the stool, leaving the satchel where it is. ‘My satchel says it was very close,’ they say. Ciro laughs before they do."
        "Ciro won the replay round."
        :after #("replay-review")
        :pattern "finish the replay game with ?thing")

      (Beat "satchel-talk" "satchel-talk" mel.id
        "Mel runs a finger along the gray trim of their satchel, then looks back at the chalk. ‘It's cloth, so I wanted it clear of the game. I can carry it myself.’ They explain that they brought it from home before meeting Ciro outside. ‘It doesn't need a turn, though it might like the stool.’"
        "Mel spoke about their satchel."
        :after #("rest-satchel")
        :pattern "ask ?thing about the satchel")

      (Beat "first-view" "first-view" ciro.id
        "Ciro holds his hands apart to show where he had been standing when Mel made their throw. ‘I saw the pebble hit and rise from there, not from right over the line. I thought the whole pebble was outside.’ He glances at the card. ‘You showed me the edge. I shouldn't have called the landing before I came closer.’"
        "Ciro described his first view of the throw."
        :after #("admit-touch")
        :pattern "ask ?thing about his first view")

      (Beat "chalk-talk" "chalk-talk" court
        "You trace the air above the chalk circle with a finger, without touching the game pieces. The line is broad enough for a small pebble to rest partly across it. Mel points to the open center; Ciro points to the bare patch beyond the edge. ‘Those two are easier,’ he says. ‘It's the chalk that started the argument.’"
        "You followed the shape of the court."
        :after #("admit-touch")
        :pattern "trace ?thing in the air")

      (Beat "tie-talk" "tie-talk" ciro.id
        "‘The closest earlier throw was mine,’ Ciro says. He holds a finger a short way from his thumb to show the distance he remembers. ‘That's why I said I'd win a tie. We agreed on that before the last round.’ Mel nods. They are not having an argument about that earlier throw; they want to settle the line."
        "Ciro explained the agreed tie break."
        :after #("admit-touch")
        :pattern "ask ?thing about the tie")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mel.id street.id ciro.id street.id}
    :props {satchel.id mel.id
            court street.id
            line court
            center court
            outside court
            tray street.id
            stool street.id
            pebble line
            card court}
    :local {court (Entity "feature" "chalk court" #("court")
                    "A chalk circle and the pavement around it make a small court.")
            line (Entity "feature" "chalk line" #("line")
                   "A broad white line marks the edge of the circle.")
            center (Entity "feature" "circle center" #("center")
                     "The open center is inside the chalk line.")
            outside (Entity "feature" "bare patch" #("patch")
                      "A bare patch of pavement lies beyond the chalk circle.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray stands beside the court.")
            stool (Entity "feature" "small stool" #("stool")
                    "A small stool stands beside the court.")
            pebble (Entity "item" "game pebble" #("pebble")
                     "A small gray pebble, used for the throws.")
            card (Entity "item" "edge card" #("card")
                   "A card with one straight edge.")}
    :fixtures [satchel.id court line center outside tray stool pebble card]
    :open-holders {court "on" line "on" center "on" outside "on"
                   tray "in" stool "on"}
    :aliases {mel.id #("mel") ciro.id #("ciro") satchel.id #("satchel")}
    :answers {"where is mels satchel" satchel-place
              "where is the pebble" pebble-place
              "where is the card" card-place
              "what is the rule" game-rule
              "what is the score" game-score
              "what happened at the line" line-history}
    :village v))

(setv common
  #("ask mel what happened"
    "hear ciro claim the turn"
    "where is the card"
    "slide card beside the pebble"
    "where is the card"
    "ask ciro about the white mark"
    "where is mels satchel"
    "ask mel to rest the satchel"
    "where is mels satchel"
    "weigh the rules with mel"))

(setv walkthroughs
  {"line-end"
   (+ common
      #("choose the line rule with mel"
        "where is the pebble"
        "slide pebble to the tray"
        "where is the pebble"
        "where is mels satchel"
        "invite mel to lift the satchel"
        "where is mels satchel"
        "review the line point with ciro"
        "finish the line game with mel"))
   "replay-end"
   (+ common
      #("choose the replay rule with ciro"
        "where is the pebble"
        "reset pebble for the replay"
        "where is the pebble"
        "invite mel to replay the throw"
        "where is the pebble"
        "invite ciro to make his replay"
        "where is the pebble"
        "review the replay with mel"
        "finish the replay game with ciro"))})

(setv optional-walkthroughs
  {"line-end"
   (+ common
      #("ask mel about the satchel"
        "ask ciro about his first view"
        "trace court in the air"
        "ask ciro about the tie"
        "choose the line rule with mel"
        "where is the pebble"
        "slide pebble to the tray"
        "where is the pebble"
        "where is mels satchel"
        "invite mel to lift the satchel"
        "where is mels satchel"
        "review the line point with ciro"
        "finish the line game with mel"))
   "replay-end"
   (+ common
      #("ask mel about the satchel"
        "ask ciro about his first view"
        "trace court in the air"
        "ask ciro about the tie"
        "choose the replay rule with ciro"
        "where is the pebble"
        "reset pebble for the replay"
        "where is the pebble"
        "invite mel to replay the throw"
        "where is the pebble"
        "invite ciro to make his replay"
        "where is the pebble"
        "review the replay with mel"
        "finish the replay game with ciro"))})
