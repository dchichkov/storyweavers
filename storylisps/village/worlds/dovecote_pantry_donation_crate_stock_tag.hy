"A disputed edge on Stone Arch."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tag (v.fact "dovecote-pantry-donation-crate-stock-tag")
      pantry (v.fact "dovecote-pantry")
      crate (v.fact "dovecote-pantry-donation-crate")
      street (v.fact "stone-arch")
      row (v.fact "pear-tree-row")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      ivo (v.fact "ivo-daw"))

(assert (and (= (tag.one "owner") pantry.id)
             (= (tag.one "kept-at") crate.id)))
(assert (and (tag.allowed? "shift" anna.id)
             (tag.allowed? "lend" anna.id)
             (= (tag.attribute "base") "wood")))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (= (get ivo.fields "pronouns") "he")))
(assert (and (= (get pantry.fields "access") "staff")
             (= (get crate.fields "access") "staff")
             (= (get crate.fields "setting") "inside")))
(assert (and (in row.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("dovecote-pantry-donation-crate-stock-tag"
                     "dovecote-pantry" "dovecote-pantry-donation-crate"
                     "stone-arch" "pear-tree-row" "anna-yu" "cora-yu" "ivo-daw")
      bean "arch-turn-bean"
      start-patch "arch-turn-start-patch"
      edge "arch-turn-chalk-edge"
      cora-square "arch-turn-cora-square"
      ivo-square "arch-turn-ivo-square"
      board "arch-turn-board"
      stone "arch-turn-winner-stone"
      chip "arch-turn-practice-chip"
      practice "arch-turn-practice-patch")

(defn bean-place [w]
  (at-item w bean))

(defn tag-place [w]
  (cond
    (or (in "finish-inside" w.story) (in "finish-outside" w.story))
      "Anna returned the stock tag to the Donation Crate inside the pantry."
    (in "show-tag" w.story)
      "The stock tag is on the little board outside."
    (in "fetch-tag" w.story)
      "Anna has the stock tag. She has not set it on the board yet."
    True
      "The stock tag is kept at the Donation Crate inside the pantry."))

(defn edge-rule [w]
  (cond
    (in "choose-inside" w.story)
      "For this game, a bean touching the line counts inside for the player making the throw."
    (in "choose-outside" w.story)
      "For this game, a bean touching the line counts outside and gives the other player the point."
    (in "offer-rules" w.story)
      "Cora and Ivo have offered two rules. Neither has been chosen yet."
    True
      "The players had no rule for a bean touching the line."))

(defn winner-state [w]
  (cond
    (in "stone-inside" w.story)
      "Ivo has won. The winner stone is on Ivo's square."
    (in "stone-outside" w.story)
      "Cora has won. The winner stone is on Cora's square."
    (in "award-inside" w.story)
      "Ivo has won the point. The bean is on his square; the winner stone has not been moved."
    (in "award-outside" w.story)
      "Cora has won the point. The bean is on her square; the winner stone has not been moved."
    (in "choose-inside" w.story)
      "The inside rule has been chosen, but the point the players disagree about has not yet been given to either player."
    (in "choose-outside" w.story)
      "The outside rule has been chosen, but the point the players disagree about has not yet been given to either player."
    True
      "The players disagree about the last point. No winner has been named."))

(defn witness-state [w]
  (cond
    (in "trace-edge" w.story)
      "The players saw the bean touch the line. They did not agree what that touch should mean."
    (in "bounce" w.story)
      "The bean has come to rest at the line. The players have not followed its edge together yet."
    True
      "Ivo's throw is still being played."))

(defn chip-place [w]
  (at-item w chip))

(setv story-type
  (connected-story
    "Cora and Ivo at the Chalk Edge"
    street.id
    "Ivo's bean is already in the air. Cora bends toward the chalk square, then calls, ‘Wait! Is that on the line?’ Ivo's mouth is open to claim the point. Anna stands by a little board outside the pantry, with a green stock tag still inside at the Donation Crate. On the paved street, one small turn may decide the whole game."
    "Help the players settle the edge rule and finish their game."
    {"finish-inside" #("ivo-wins" "Ivo's square holds the bean and the winner stone.")
     "finish-outside" #("cora-wins" "Cora's square holds the bean and the winner stone.")}
    #(
      (Beat "call-turn" "call-turn" cora.id
        "‘Don't move it yet,’ Cora says, so softly that Ivo nearly speaks over her. You call for a pause. His hand stops in the air; the bean is just coming down at the chalk edge. ‘I thought it was going to land right in the square,’ he says. Anna turns from the little board, interested in the sound of their voices."
        "The visitor called a pause during Ivo's throw."
        :pattern "call ?thing through the turn")

      (Beat "bounce" "bounce" ivo.id
        "The bean taps the paving, skips once, and comes to rest across the white chalk line. Ivo throws both hands up. ‘That's in! I win!’ Cora points at the bit of cloth beyond the line. ‘But that's out.’ Ivo reaches for the bean, then stops when you ask him to leave it where it landed."
        "Ivo's bean came to rest across the line."
        :after #("call-turn") :reveal #(#(bean edge))
        :pattern "watch the bounce with ?thing")

      (Beat "hear-ivo" "hear-ivo" ivo.id
        "Ivo crouches without touching the bean. ‘Cora had one point, and I had one. This was my last throw. If any of it is in, that's my second point.’ He is bright with the thought that he might win. Cora folds her arms. ‘We said inside the square. We didn't say a bit inside.’ The chalk has rubbed away in one small place."
        "Ivo and Cora gave different readings of the final throw."
        :after #("bounce") :pattern "hear the claim from ?thing")

      (Beat "trace-edge" "trace-edge" edge
        "You follow the chalk with a finger beside the bean, not under it. The cloth lies on both sides of the line; a little white dust clings to its seam. Cora leans close. ‘Oh. It isn't all outside either.’ Ivo grins, but she shakes her head. Seeing the landing does not tell them which part of it should count."
        "The visitor followed the line beside the bean at the edge the players disagree about."
        :after #("hear-ivo") :pattern "trace beside ?thing")

      (Beat "ask-anna" "ask-anna" anna.id
        "Anna crouches beside the chalk. ‘You both saw a real part of it,’ she says. ‘You just didn't settle what to do with the edge.’ She has come to check the pantry stock tag and points toward the closed pantry. ‘It's a plain wooden oval. I could bring it out to show you an edge that isn't a chalk line.’"
        "Anna offered to bring the pantry stock tag out for a comparison."
        :after #("trace-edge") :pattern "ask ?thing about an edge")

      (Beat "fetch-tag" "fetch-tag" anna.id
        "Anna goes inside the pantry and brings the small green stock tag out from the Donation Crate. She holds it in her hand, with its plain face turned toward herself. ‘This belongs to the pantry,’ she says. ‘I'm checking it before it goes back. You can look when I set it down, but it isn't our game piece.’"
        "Anna brought the stock tag outside and holds it."
        :after #("ask-anna") :reveal #(#(tag.id anna.id))
        :pattern "invite ?thing to fetch the tag")

      (Beat "show-tag" "show-tag" anna.id
        "Anna sets the tag on the little board beside the winner stone. Its green face is plain, its gray trim round, and the wood smells slightly warm in her hand. Ivo bends to see without picking it up. ‘It hasn't got a line down the middle,’ he says. ‘No,’ says Anna. ‘But you can still point to its edge.’"
        "Anna set the stock tag on the board for the players to see."
        :after #("fetch-tag") :reveal #(#(tag.id board))
        :pattern "ask ?thing to show the tag")

      (Beat "compare-edges" "compare-edges" board
        "You point to the round edge of the tag, then to the chalk line. The edge of the tag is part of the piece itself; the chalk is a border the players drew on the ground. Cora follows your finger. ‘So we have to say what the border does,’ she says. Anna leaves the tag on the board and lets the children think."
        "The visitor compared the edge of the tag with the chalk border."
        :after #("show-tag") :pattern "compare the edges at ?thing")

      (Beat "test-claim" "test-claim" ivo.id
        "Ivo holds one finger over the bean and another over the open part of the square. ‘If the line is in, this part gets me the point.’ He moves his second finger to the paving outside. ‘If it's out, this part doesn't.’ He looks up at Cora. ‘I was sure the answer was on the ground. It isn't, is it?’"
        "Ivo found that the landing alone did not settle the rule."
        :after #("compare-edges") :pattern "test the claim with ?thing")

      (Beat "offer-rules" "offer-rules" cora.id
        "Cora points first inside, then outside. ‘We could say the line is in. Then Ivo gets the point.’ Ivo offers the other way: ‘Or touching it is out, and a miss gives the other player the point. Then Cora wins.’ They each want a different answer, but both agree to let you choose a rule for this game."
        "The players offered two different edge rules and invited a choice."
        :after #("test-claim") :pattern "hear the rules from ?thing")

      (Beat "choose-inside" "choose-inside" cora.id
        "You choose the inside rule: a bean touching the line counts inside for the player making the throw. Cora lets out a long breath. ‘Then his throw counts,’ she says, looking at Ivo. ‘I wish I'd thought of the line before.’ Ivo smiles but keeps his hands at his sides. The bean is still across the chalk; the point has not been moved yet."
        "The visitor chose to count the line as inside."
        :after #("offer-rules") :group "edge-rule"
        :pattern "choose the inside rule with ?thing")

      (Beat "award-inside" "award-inside" ivo.id
        "At Ivo's nod, you lift the bean from the chalk and set it on his square. ‘Two to one,’ he says, and this time Cora agrees. Ivo starts to hop, then looks back at the empty line. ‘I nearly picked it up before you could see it.’ Cora gives him a small smile. ‘Then we'd still disagree.’"
        "The visitor moved the bean to Ivo's square for his point."
        :after #("choose-inside") :reveal #(#(bean ivo-square))
        :pattern "award the inside point to ?thing")

      (Beat "stone-inside" "stone-inside" cora.id
        "Cora points to the smooth winner stone on the board. You move it to Ivo's square beside the bean. She presses her boot beside her own chalk square and says, ‘Next game, let's say the rule before we throw.’ Ivo taps the stone, pleased. The tag remains apart on the board; no chalk or score has been put on it."
        "The winner stone was moved to Ivo's square."
        :after #("award-inside") :reveal #(#(stone ivo-square))
        :pattern "set the winner stone with ?thing")

      (Beat "finish-inside" "finish-inside" anna.id
        "Anna picks up the pantry tag and takes it back inside to the Donation Crate. When she comes out, Ivo is trying to balance on one boot beside his square. ‘I won that one,’ he says, and laughs. Cora draws her toe near the chalk without rubbing it out. ‘I'm going first next time.’ Anna gives her a warm nod."
        "Anna returned the tag; Ivo won under the inside rule."
        :after #("stone-inside") :reveal #(#(tag.id crate.id))
        :pattern "return the tag with ?thing")

      (Beat "choose-outside" "choose-outside" ivo.id
        "You choose the outside rule: touching the line counts as a miss, and a miss gives the other player the point. Ivo's smile goes away. He studies the bean for a moment. ‘Then Cora gets it,’ he says. ‘All right. I did offer that rule.’ She nods but does not move the bean; the point has not been given to either player yet."
        "The visitor chose to count the line as outside."
        :after #("offer-rules") :group "edge-rule"
        :pattern "choose the outside rule with ?thing")

      (Beat "award-outside" "award-outside" cora.id
        "At Cora's nod, you lift the bean from the chalk and set it on her square. ‘Two to one,’ she says, almost too quietly to hear. Ivo gives the empty line a long look. ‘I really thought that was the throw that would win.’ Cora offers him a hand up from his crouch. He takes it and gives a small, sorry smile."
        "The visitor moved the bean to Cora's square for her point."
        :after #("choose-outside") :reveal #(#(bean cora-square))
        :pattern "award the outside point to ?thing")

      (Beat "stone-outside" "stone-outside" ivo.id
        "Ivo points to the smooth winner stone on the board. You move it to Cora's square beside the bean. ‘Next time I'll aim away from the line,’ he says. Cora taps the stone with one finger and smiles at him. The tag remains apart on the board, plain and green; no chalk or score has been put on it."
        "The winner stone was moved to Cora's square."
        :after #("award-outside") :reveal #(#(stone cora-square))
        :pattern "place the winner stone with ?thing")

      (Beat "finish-outside" "finish-outside" anna.id
        "Anna picks up the pantry tag and takes it back inside to the Donation Crate. When she comes out, Cora is looking at the bean and stone in her square as if she wants to keep the moment there. Ivo hops on his toes. ‘Another game?’ Cora laughs. ‘Yes, but you're going first.’ Anna watches them take their places."
        "Anna returned the tag; Cora won under the outside rule."
        :after #("stone-outside") :reveal #(#(tag.id crate.id))
        :pattern "send the tag back with ?thing")

      (Beat "cora-memory" "cora-memory" cora.id
        "‘I saw the bit outside first,’ Cora says. ‘I was so sure I nearly told him to take it away.’ She rubs white chalk from one fingertip with her thumb. ‘Then I saw the other bit too. I still wanted the point, though.’ Her voice is small, but she meets your eyes and gives a quick smile."
        "Cora described what she first noticed about the throw."
        :after #("hear-ivo") :pattern "ask ?thing what she noticed")

      (Beat "ivo-memory" "ivo-memory" ivo.id
        "Ivo shows you how his hand was held when he made his throw. ‘I wanted it right in the middle. I let go too late and it went sideways.’ He makes the movement again without a bean. ‘When it stopped, I saw the bit inside and thought I'd won. I didn't look at the other side until Cora spoke.’"
        "Ivo described his throw and what he first thought."
        :after #("hear-ivo") :pattern "ask ?thing how he threw")

      (Beat "anna-tag" "anna-tag" anna.id
        "‘The pantry uses that tag for stock,’ Anna says. ‘It's small, and the two faces are plain. I can shift it from the crate and bring it back; I'd rather not use it as a counter in a game.’ She points to the winner stone. ‘That one can get dusty. The tag has its own work to do.’"
        "Anna explained the stock tag and distinguished it from the game stone."
        :after #("ask-anna") :pattern "ask ?thing about the stock tag")

      (Beat "practice-chip" "practice-chip" chip
        "You slide the little practice counter from the starting patch onto its own chalk patch. Its round edge stops just short of the border. ‘That one's clear,’ Ivo says. Cora leans over to check and agrees. Anna smiles. ‘A different landing can be easier to read. It doesn't change what happened to Ivo's throw.’"
        "The visitor moved the practice counter to its patch."
        :after #("compare-edges") :reveal #(#(chip practice))
        :pattern "slide ?thing to the practice patch")
    )
    :rooms [street.id row.id pantry.id crate.id]
    :closed [pantry.id crate.id]
    :cast {anna.id street.id cora.id street.id ivo.id street.id}
    :props {tag.id crate.id
            bean start-patch
            start-patch street.id
            edge street.id
            cora-square street.id
            ivo-square street.id
            board street.id
            stone board
            chip start-patch
            practice street.id}
    :local {
      bean (Entity "feature" "the game bean" #("bean")
             "A little cloth bean for the chalk game.")
      start-patch (Entity "feature" "the starting patch" #("start patch")
                    "A clear patch beside the chalk game.")
      edge (Entity "feature" "the chalk line" #("line" "edge")
             "A white chalk border on the paving.")
      cora-square (Entity "feature" "Cora's square" #("cora square")
                    "A chalk square for Cora's game pieces.")
      ivo-square (Entity "feature" "Ivo's square" #("ivo square")
                   "A chalk square for Ivo's game pieces.")
      board (Entity "feature" "the little board" #("board")
              "A small, clean board beside the game.")
      stone (Entity "feature" "the winner stone" #("stone")
              "A smooth stone used to show the winner.")
      chip (Entity "feature" "the practice chip" #("chip")
             "A little round counter for trying a landing.")
      practice (Entity "feature" "the practice patch" #("practice patch")
                 "A separate chalk patch for trying a landing.")}
    :fixtures [tag.id bean start-patch edge cora-square ivo-square board stone chip practice]
    :open-holders {start-patch "on" edge "on" cora-square "on"
                   ivo-square "on" board "on" practice "on"}
    :aliases {anna.id #("anna") cora.id #("cora") ivo.id #("ivo")
              tag.id #("stock tag" "tag")}
    :answers {"where is the bean" bean-place
              "where is the stock tag" tag-place
              "what is the edge rule" edge-rule
              "who has won" winner-state
              "what did the players see" witness-state
              "where is the practice chip" chip-place}
    :village v))

(setv common
  #("call cora through the turn"
    "where is the bean"
    "what did the players see"
    "watch the bounce with ivo"
    "where is the bean"
    "what did the players see"
    "hear the claim from ivo"
    "trace beside chalk line"
    "what did the players see"
    "ask anna about an edge"
    "where is the stock tag"
    "invite anna to fetch the tag"
    "where is the stock tag"
    "ask anna to show the tag"
    "where is the stock tag"
    "compare the edges at board"
    "test the claim with ivo"
    "what is the edge rule"
    "hear the rules from cora"
    "what is the edge rule"
    "who has won"))

(setv inside-route
  #("choose the inside rule with cora"
    "what is the edge rule"
    "who has won"
    "where is the bean"
    "award the inside point to ivo"
    "where is the bean"
    "who has won"
    "set the winner stone with cora"
    "who has won"
    "where is the stock tag"
    "return the tag with anna"
    "where is the stock tag"))

(setv outside-route
  #("choose the outside rule with ivo"
    "what is the edge rule"
    "who has won"
    "where is the bean"
    "award the outside point to cora"
    "where is the bean"
    "who has won"
    "place the winner stone with ivo"
    "who has won"
    "where is the stock tag"
    "send the tag back with anna"
    "where is the stock tag"))

(setv walkthroughs
  {"finish-inside" (+ common inside-route)
   "finish-outside" (+ common outside-route)})

(setv optional-common
  #("call cora through the turn"
    "where is the bean"
    "watch the bounce with ivo"
    "where is the bean"
    "hear the claim from ivo"
    "ask cora what she noticed"
    "ask ivo how he threw"
    "trace beside chalk line"
    "ask anna about an edge"
    "ask anna about the stock tag"
    "where is the stock tag"
    "invite anna to fetch the tag"
    "where is the stock tag"
    "ask anna to show the tag"
    "where is the stock tag"
    "compare the edges at board"
    "where is the practice chip"
    "slide practice chip to the practice patch"
    "where is the practice chip"
    "go to pear tree row"
    "go to stone arch"
    "test the claim with ivo"
    "hear the rules from cora"
    "what is the edge rule"
    "who has won"))

(setv optional-walkthroughs
  {"finish-inside" (+ optional-common inside-route)
   "finish-outside" (+ optional-common outside-route)})
