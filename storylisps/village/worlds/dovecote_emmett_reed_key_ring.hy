(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "emmett-reed-key-ring")
      emmett (v.fact "emmett-reed")
      tari (v.fact "tari-okoro")
      home (v.fact "dovecote-31-church-spinney")
      street (v.fact "church-spinney"))

(assert (= (ring.one "owner") emmett.id))
(assert (and (ring.allowed? "shift" emmett.id)
             (ring.allowed? "take" emmett.id)
             (ring.allowed? "lend" emmett.id)))
(assert (= (ring.attribute "base") "steel"))
(assert (and (= (get emmett.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("emmett-reed-key-ring" "emmett-reed" "tari-okoro"
                     "dovecote-31-church-spinney" "church-spinney")
      em-side "ring-round-emmett-side"
      tari-side "ring-round-tari-side"
      middle "ring-round-middle"
      waiting "ring-round-waiting"
      em-stones "ring-round-two-stones"
      tari-stones "ring-round-three-stones"
      card "ring-round-card")

(defn ring-place [w]
  (at-item w ring.id))

(defn card-place [w]
  (at-item w card))

(defn rule-state [w]
  (cond
    (in "choose-things" w.story)
      "The final round counts each loose thing on a side once, including the key ring."
    (in "choose-holes" w.story)
      "The final round counts holes all the way through things on each side."
    (in "ready" w.story)
      "Both players have offered a rule. The visitor has not chosen which one to use."
    True
      "There is no agreed rule for the final round yet."))

(defn prediction-state [w]
  (cond
    (in "predict-things" w.story)
      "You predicted that Tari would win by counting loose things."
    (in "predict-holes" w.story)
      "You predicted that Tari would win by counting holes."
    True
      "You have not made a prediction for the final round."))

(defn result-state [w]
  (cond
    (in "count-emmett-things" w.story)
      "The loose things count is three on Tari's side and three on Emmett's: a tie."
    (in "count-emmett-holes" w.story)
      "The holes count is none on Tari's side and one on Emmett's: Emmett wins."
    (in "count-tari-things" w.story)
      "Tari's side has three loose things. Emmett's side has not been counted for this round."
    (in "count-tari-holes" w.story)
      "Tari's stones have no holes all the way through. Emmett's side has not been counted for this round."
    (or (in "choose-things" w.story) (in "choose-holes" w.story))
      "The final count has not been completed."
    (in "notice" w.story)
      "Emmett's earlier four counted the two edges of his ring as two things. That result is in doubt."
    True
      "Emmett has called four against Tari's three, but his count has not been checked."))

(defn earlier-state [w]
  (if (in "notice" w.story)
    "You pointed out that Emmett counted both edges of one ring as separate things."
    "Emmett has just called the two edges of his ring two things."))

(setv story-type
  (connected-story
    "Emmett's Ring and the Wrong Four"
    street.id
    "‘Four! I win!’ Emmett says, and Tari's smile stops halfway. On the paving of Church Spinney, a cloth has two marked sides. Three stones sit on Tari's side. Two stones and Emmett's small steel key ring sit on his. He has counted the inside and outside edges of the ring as two things. A white card waits in Tari's hand. The last round is still to be played."
    "Help the players agree what to count, predict the result, and play the last round."
    {"things-end" #("a-tie" "The card rests between the sides. Emmett has his key ring again.")
     "holes-end" #("one-hole" "The card rests on Emmett's side, beside the ring with its one open hole.")}
    #(
      (Beat "notice" "notice-four" emmett.id
        "You point to the ring. ‘That is one ring, isn't it?’ Emmett bends close, his silver hair falling forward. He follows the inner edge with a finger, then the outer edge. ‘I called each edge a thing. Oh.’ Tari lets out the breath she was holding. Neither the stones nor the ring moves; the four is a count, not a change to the things on the cloth."
        "Emmett sees that he counted two edges as two things."
        :pattern "point out the four to ?thing")

      (Beat "tari-wish" "hear-tari" tari.id
        "Tari turns the card over in her hand. ‘I don't mind losing,’ she says softly. ‘I do mind finding out afterward that we weren't counting the same thing.’ She had counted each loose stone once. Emmett had counted edges as well. He starts to offer her the win, but she shakes her head. She wants a last round they can both understand."
        "Tari wants a final round with an agreed count."
        :after #("notice")
        :pattern "hear what ?thing wants")

      (Beat "emmett-wish" "hear-emmett" emmett.id
        "Emmett gives a quick, uncomfortable smile. ‘I wanted a surprising win. I seem to have made one up.’ He lifts his hand away from the cloth without touching the ring. The keys are his, and he brought the ring out himself; he wants it back at the end. Until then he is willing to let it stay on his side for the game."
        "Emmett wants a real result and his ring back afterward."
        :after #("tari-wish")
        :pattern "hear what ?thing hopes")

      (Beat "offer-rules" "offer-rules" tari.id
        "Tari suggests two ways to play. They could count every loose thing on a side once, ring included. Or they could count holes that go all the way through the things. ‘A dent doesn't go through,’ she says, touching the shallow dark mark on one stone. Emmett likes both ideas. He asks you to choose one, after they have a way to show the result."
        "Tari offers a count of loose things or through holes."
        :after #("emmett-wish")
        :pattern "invite a rule from ?thing")

      (Beat "ready-card" "set-card" tari.id
        "Tari holds out the white card. At her nod, you set it on the waiting square beside the cloth. It is blank on both faces. ‘Move it to the side that wins when we know,’ she says. Emmett points to the middle square. ‘And there, if we tie.’ The card is waiting; it does not yet say who has won."
        "The visitor set the result card on the waiting square."
        :after #("offer-rules")
        :reveal #(#(card waiting))
        :pattern "set the card beside ?thing")

      (Beat "ready" "settle-round" emmett.id
        "Emmett rests his hands on his knees. ‘Same things, new count,’ he says. Tari agrees: the three stones, the two stones, and the ring stay where they are until the count is over. They will not add their earlier scores. You get to choose which of her two rules is used for this final round, and then say what you think the result will be."
        "The players agree to one final count without adding earlier scores."
        :after #("ready-card")
        :pattern "settle the last round with ?thing")

      (Beat "choose-things" "choose-things" tari.id
        "‘Count the loose things,’ you say. Tari nods toward the cloth. Each separate stone counts once, and the ring counts once because it is a loose thing on Emmett's side. Its two edges do not count separately. ‘Good,’ Emmett says. ‘Now let's see whether I can keep my edges and my things apart.’ The card stays on its waiting square."
        "The visitor chose to count each loose thing once."
        :after #("ready")
        :group "round-rule"
        :pattern "choose loose things with ?thing")

      (Beat "predict-things" "predict-things" emmett.id
        "You predict that Tari will win. The three stones on her side look like more game pieces than the two on Emmett's. ‘I think of the ring as your keys, not a piece,’ you say. Emmett looks surprised but does not give the answer away. Tari points out that the agreed rule includes every loose thing on the side. You keep your prediction."
        "The visitor predicted a win for Tari under the loose things rule."
        :after #("choose-things")
        :pattern "predict a stones win to ?thing")

      (Beat "count-tari-things" "count-tari-things" tari.id
        "You point as Tari counts: ‘One, two, three.’ Each stone gets one count, though one has a dark dent and another is pale on one side. She spreads her fingers above them to keep her place, careful not to move them. ‘Three things here,’ she says. Emmett looks at his own side and presses his lips together, waiting for his turn."
        "Tari's side has three loose things."
        :after #("predict-things")
        :pattern "count the stones with ?thing")

      (Beat "count-emmett-things" "count-emmett-things" emmett.id
        "Emmett counts his stones first. ‘One, two.’ He pauses at the ring. You point out that it is on his side and is one loose thing, just as they agreed. ‘Three,’ he says, and laughs. Three against three is a tie, not the win you predicted for Tari. Your prediction left out the ring; his earlier four counted part of it twice."
        "Emmett's three loose things make the final round a tie."
        :after #("count-tari-things")
        :pattern "count the other things with ?thing")

      (Beat "mark-tie" "mark-tie" card
        "You slide the white card from the waiting square to the middle square. Tari watches its corner cross the line. ‘Between us, then,’ she says. The card does not cover either player's things, and the ring is still on Emmett's side. Emmett leans back on his heels. ‘A tie I can count is better than a win I can't,’ he says."
        "The visitor moved the result card to the middle."
        :after #("count-emmett-things")
        :reveal #(#(card middle))
        :pattern "slide ?thing to the middle")

      (Beat "things-end" "finish-things" emmett.id
        "Emmett picks up his key ring from his side of the cloth and closes his hand around it. The small steel ring gives a faint sound against his keys. Tari leaves the white card in the middle while she gathers the edge of the cloth without moving the stones. ‘Next time,’ Emmett says, ‘I'll ask what counts before I call the winner.’"
        "Emmett picked up his ring after the tied round."
        :after #("mark-tie")
        :reveal #(#(ring.id emmett.id))
        :pattern "close the tied round with ?thing")

      (Beat "choose-holes" "choose-holes" tari.id
        "‘Count the holes,’ you say. Tari makes a circle with her thumb and finger. A hole must go all the way through a thing, not merely make a dark mark on its surface. Each through hole counts once, even if it has an edge on each side. Emmett grins at his ring, but neither player touches anything. The card is still waiting."
        "The visitor chose to count holes all the way through."
        :after #("ready")
        :group "round-rule"
        :pattern "choose through holes with ?thing")

      (Beat "predict-holes" "predict-holes" tari.id
        "You predict that Tari will win. From your place, the dark mark on one of her stones looks like a tiny hole, and you think there may be another on its far side. Tari crouches beside you. ‘It could look like that from here,’ she says. Emmett keeps quiet, though his smile grows. The stones and the ring remain where they are."
        "The visitor predicted a win for Tari under the holes rule."
        :after #("choose-holes")
        :pattern "predict a holes win to ?thing")

      (Beat "count-tari-holes" "count-tari-holes" tari.id
        "Tari turns the dark-marked stone in place with one finger. The mark is a shallow dent; the other face is solid. She turns it back where it was, then checks the other two stones without taking them off her side. None has a hole through it. ‘None for me,’ she says. Your prediction was based on a mark that only looked like a hole."
        "Tari's stones have no holes all the way through."
        :after #("predict-holes")
        :pattern "check the stone holes with ?thing")

      (Beat "count-emmett-holes" "count-emmett-holes" emmett.id
        "Emmett holds a finger above the open center of his ring. ‘One hole, all the way through.’ His two stones have no through holes. Tari peers at the ring from the side and agrees: its inner and outer edges belong to one opening, not two. One against none gives Emmett the round. This time his surprised laugh comes after the count."
        "The ring has one through hole, so Emmett wins."
        :after #("count-tari-holes")
        :pattern "check the ring hole with ?thing")

      (Beat "mark-win" "mark-win" card
        "You slide the white card from the waiting square to Emmett's side, beside the ring and clear of the stones. Tari touches the card's corner. ‘That is a win I can see,’ she says. Emmett starts to reach for his ring, then stops. He wants one more look at the open center before he takes it back. The card stays where you put it."
        "The visitor moved the result card to Emmett's side."
        :after #("count-emmett-holes")
        :reveal #(#(card em-side))
        :pattern "slide ?thing to the winning side")

      (Beat "holes-end" "finish-holes" emmett.id
        "Emmett bends until he can see a patch of white card through the ring. ‘One opening,’ he says, pleased. Tari laughs and moves her hand away so the light falls on it. He leaves the ring beside the card for this last look; he has not yet picked it up. The three stones on Tari's side catch the light, their surfaces intact."
        "The ring remains beside the card for the winner for a last look."
        :after #("mark-win")
        :pattern "close the holes round with ?thing")

      (Beat "why-ring" "ask-ring" emmett.id
        "‘It came off my hook with the keys,’ Emmett says. ‘I brought it out, and it slipped onto my side when I bent down.’ He had meant to keep it in his hand, not make it a prize. ‘Then I saw two bright edges and counted too fast.’ He laughs at himself, not at Tari. The ring belongs to him whether or not it is part of a count."
        "Emmett explains how his ring entered the game."
        :after #("notice")
        :pattern "ask ?thing how the ring arrived")

      (Beat "why-count" "ask-count" tari.id
        "Tari remembers hearing ‘four’ and looking at the cloth again. ‘I could see two stones and a ring on his side, but I couldn't see a fourth thing. I thought perhaps I had missed a stone.’ She is pleased they stopped to compare their counts. Her voice stays soft, though her finger makes a sharp tap on the paving as she says ‘one ring.’"
        "Tari recalls why the earlier four confused her."
        :after #("tari-wish")
        :pattern "ask ?thing about the surprising four")

      (Beat "why-card" "ask-card" tari.id
        "Tari says she brought the blank card for the result, not as another thing to count. It has its own waiting square outside both sides of the cloth. ‘When it moves, it shows what we found,’ she says. ‘It doesn't make the count come out that way.’ Emmett likes the middle square because a tie can have a place too."
        "Tari explains how the card shows the result."
        :after #("ready-card")
        :pattern "ask ?thing about the white card")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {emmett.id street.id tari.id street.id}
    :props {ring.id em-side
            em-side street.id tari-side street.id
            middle street.id waiting street.id
            em-stones em-side tari-stones tari-side
            card None}
    :local {
      em-side (Entity "feature" "Emmett side" #("emmett side")
                "One marked side of the cloth, nearest Emmett.")
      tari-side (Entity "feature" "Tari side" #("tari side")
                  "One marked side of the cloth, nearest Tari.")
      middle (Entity "feature" "middle square" #("middle square")
               "A square between the two sides of the cloth.")
      waiting (Entity "feature" "waiting square" #("waiting square")
                "A square beside the cloth, outside both sides.")
      em-stones (Entity "feature" "two stones" #("two stones")
                  "Two small stones on Emmett's side.")
      tari-stones (Entity "feature" "three stones" #("three stones")
                    "Three small stones on Tari's side; one has a dark dent.")
      card (Entity "feature" "white card" #("card" "white card")
             "A blank white card for showing the result.")
    }
    :details {ring.id "A small, plain steel key ring. Its open center has an inner edge and an outer edge."
              street.id "Paving runs past the houses on Church Spinney. A cloth lies beside the path, leaving room to pass."
              home.id "Emmett's home stands off Church Spinney."
              emmett.id "Emmett has silver hair and a quick smile."
              tari.id "Tari speaks softly and watches the things on the cloth."}
    :aliases {emmett.id #("emmett") tari.id #("tari")
              ring.id #("ring" "key ring")}
    :fixtures [ring.id em-side tari-side middle waiting em-stones tari-stones card]
    :open-holders {em-side "on" tari-side "on" middle "on" waiting "on"}
    :answers {"where is the key ring" ring-place
              "where is the card" card-place
              "what is the rule" rule-state
              "what did i predict" prediction-state
              "what is the result" result-state
              "what was wrong with four" earlier-state}
    :village v))

(setv common #(
  "point out the four to emmett"
  "hear what tari wants"
  "hear what emmett hopes"
  "invite a rule from tari"
  "where is the card"
  "where is the key ring"
  "set the card beside tari"
  "where is the card"
  "where is the key ring"
  "settle the last round with emmett"))

(setv things-route #(
  "choose loose things with tari"
  "predict a stones win to emmett"
  "count the stones with tari"
  "count the other things with emmett"
  "where is the card"
  "where is the key ring"
  "slide card to the middle"
  "where is the card"
  "where is the key ring"
  "close the tied round with emmett"
  "where is the card"
  "where is the key ring"))

(setv holes-route #(
  "choose through holes with tari"
  "predict a holes win to tari"
  "check the stone holes with tari"
  "check the ring hole with emmett"
  "where is the card"
  "where is the key ring"
  "slide card to the winning side"
  "where is the card"
  "where is the key ring"
  "close the holes round with emmett"
  "where is the card"
  "where is the key ring"))

(setv walkthroughs {
  "things-end" (+ common things-route)
  "holes-end" (+ common holes-route)})

(setv optional-common #(
  "point out the four to emmett"
  "ask emmett how the ring arrived"
  "hear what tari wants"
  "ask tari about the surprising four"
  "hear what emmett hopes"
  "invite a rule from tari"
  "where is the card"
  "where is the key ring"
  "set the card beside tari"
  "where is the card"
  "where is the key ring"
  "ask tari about the white card"
  "settle the last round with emmett"
  "what is the rule"
  "what was wrong with four"))

(setv optional-walkthroughs {
  "things-end" (+ optional-common things-route)
  "holes-end" (+ optional-common holes-route)})
