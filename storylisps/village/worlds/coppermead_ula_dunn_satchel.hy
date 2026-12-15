"Selma gives a lost voice a delivery of its own."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "ula-dunn-satchel")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-31-bell-green")
      street (v.fact "bell-green")
      stool "lost-voice-stool"
      card "lost-voice-card")

(assert (= (satchel.one "owner") ula.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")))
(assert (satchel.allowed? "lend" ula.id))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")
             (in ula.id (selma.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("ula-dunn-satchel" "ula-dunn" "ren-tan" "selma-kaur"
                     "coppermead-31-bell-green" "bell-green"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn heard-answer [w]
  (cond
    (in "selma-heard" w.story)
      "Selma heard a call for help and thought a person needed her. She has since explained what she heard."
    (in "answer-voice" w.story)
      "Selma answered a call for help. She has not yet told you exactly what she thought it meant."
    True
      "Selma has just heard a call for help and answered it. She thinks a person needs her."))

(defn voice-answer [w]
  (cond
    (in "ren-confess" w.story)
      "Ren made the call as a voice for Ula's satchel. He meant Ula to hear the joke, not Selma."
    (in "answer-voice" w.story)
      "Ren is by the stool, but he has not yet explained the call."
    True
      "A call came from beside the stool. Ren is there, but he has not explained it."))

(defn plan-answer [w]
  (cond
    (in "stool-end" w.story)
      "Selma's note led Ren to expect a delivery. The satchel is now in his hands, with Ula's leave."
    (in "hand-end" w.story)
      "Selma led Ren to expect the satchel, then passed it to you instead, with Ula's leave."
    (in "stool-call" w.story)
      "Ren has read Selma's note. Ula has not yet handed him the satchel."
    (in "hand-call" w.story)
      "Ren has turned around and seen the satchel with Selma. She has not yet passed it to you."
    (in "choose-stool" w.story)
      "Selma chose a note and a delivery for Ren. The choice itself did not move the satchel."
    (in "choose-hand" w.story)
      "Selma chose to let Ren expect the satchel, then pass it to you instead. The choice itself did not move it."
    (in "design" w.story)
      "Selma has two plans for a return joke in mind: a delivery for Ren, or a handoff that goes to you instead."
    (in "selma-invites" w.story)
      "Selma wants Ren to be surprised without thinking anyone is in trouble. She has not settled on a trick yet."
    True
      "Selma has not yet made a plan for a return trick."))

(defn card-place [w]
  (at-item w card))

(defn delivery-answer [w]
  (cond
    (in "stool-end" w.story)
      "Ren received the satchel from Ula. He knows it is a loan."
    (in "hand-end" w.story)
      "You received the satchel from Selma. Ula agreed to the loan."
    (or (in "stool-call" w.story) (in "hand-call" w.story))
      "Ren has seen Selma's return trick, but the last handoff has not happened."
    (in "design" w.story)
      "The last handoff has not happened. Its receiver depends on Selma's choice."
    True
      "Nobody has received a satchel as part of a return trick yet."))

(setv story-type
 (connected-story
  "Selma and the Lost Voice"
  street.id
  "‘Help! I'm lost!’ The small tan satchel on a stool seems to call out. Selma stops so suddenly that her boots scrape the paving. ‘Where are you?’ she calls. Ren is in a crouch behind the stool, and Ula stands close by. Selma looks past them, searching for someone who needs help."
  "Help Selma answer the wrong kind of surprise with a return trick of her own."
  {"stool-end" #("delivery-for-ren" "Ren holds Ula's satchel for the short loan she offered.")
   "hand-end" #("delivery-for-visitor" "You hold Ula's satchel for the short loan she offered.")}
  #(
   (Beat "answer-voice" "answer-voice" ren.id
    "You answer the call from beside the stool. Ren lifts his head, and the voice stops. Selma looks at you, then at the small satchel, then back along Bell Green. ‘I thought somebody was asking for help,’ she says. Ula's quick smile disappears as she sees Selma still searching. Ren stands up, with his hands empty."
    "The visitor answered; Ren stopped the voice."
    :pattern "reply to ?thing about the call")

   (Beat "selma-heard" "selma-heard" selma.id
    "‘I couldn't see who called,’ Selma says. ‘I heard help, so I answered. I thought someone might be behind the stool.’ She speaks in a warm voice, but her hand is still at her coat. You look with her: there is nobody there now. Ren shifts one boot. Ula stays beside the stool, giving Selma time to finish."
    "Selma explained why she answered."
    :after #("answer-voice") :pattern "ask ?thing what she heard")

   (Beat "ren-confess" "ren-confess" ren.id
    "Ren rubs his chin. ‘It was me. I was giving the satchel a voice. I meant Ula to hear it say it was lost, while she could see it right there.’ He glances at Selma. ‘I didn't see you coming. Sorry.’ Selma lets out a breath. ‘Well, I did find you,’ she says, and he manages a small smile."
    "Ren admitted that he made the voice and said sorry."
    :after #("selma-heard") :pattern "invite ?thing to explain the voice")

   (Beat "ula-answer" "ula-answer" ula.id
    "Ula bends to look at the satchel on the stool. ‘I might have begun to laugh,’ she says in her low voice. ‘But Selma couldn't see your face, Ren. She heard a person asking for help.’ Ren nods. Selma's fingers leave her coat. ‘I don't mind a joke,’ she says, ‘once I know nobody needs me.’ Ula smiles at her."
    "Ula understood why Selma answered."
    :after #("ren-confess") :pattern "show ?thing what selma noticed")

   (Beat "selma-invites" "selma-invites" selma.id
    "‘A voice for a satchel,’ Selma says. ‘Then perhaps the voice needs a delivery.’ Her smile comes back. She asks whether you will help her make a return trick for Ren. ‘Nothing that sounds like trouble. I want him to be surprised, not worried.’ Ren hears that much and agrees to play, though Selma keeps the rest to herself."
    "Selma invited the visitor to help with a return trick."
    :after #("ula-answer") :pattern "offer ?thing the next turn")

   (Beat "lift-satchel" "lift-satchel" ula.id
    "Ula picks her satchel up from the stool. The tan cloth bends softly in her hand, and the seat is left clear. ‘It's mine,’ she says. ‘You may ask me to lend it for the trick. I'll decide who gets it and when.’ Selma looks at the empty seat. ‘That gives me an idea,’ she says."
    "Ula picked up her satchel; the stool is clear."
    :after #("selma-invites")
    :reveal #(#(satchel.id ula.id))
    :pattern "invite ?thing to lift the satchel")

   (Beat "design" "design" selma.id
    "Selma asks Ren to face away while she makes her plan. ‘We could write him a delivery note and leave the satchel on the stool,’ she tells you. ‘He'll think the delivery is only a note, and Ula can hand him the bag. Or I could hold the bag, let him expect it, and pass it to you instead.’ Ula says either loan is acceptable."
    "Selma designed two possible plans for a return joke."
    :after #("lift-satchel") :pattern "plan the return trick with ?thing")

   (Beat "choose-stool" "choose-stool" selma.id
    "You point to the stool. Selma nods. ‘A delivery for Ren, then. I'll write to the lost voice, not to a person who needs help.’ Ren keeps facing away, though his shoulders lift with a quiet laugh. Ula still holds the satchel. Selma's choice has not placed it anywhere, and the stool is still clear."
    "Selma chose a delivery for Ren; Ula still holds the satchel."
    :after #("design") :group "return-choice"
    :pattern "choose the stool delivery with ?thing")

   (Beat "stool-place" "stool-place" ula.id
    "At your invitation, Ula sets her satchel on the stool. Its round edge rests on the flat seat, with room beside it for Selma's note. Ula keeps a hand close until it is steady, then steps back. Ren is still facing away. ‘I won't look,’ he says. Selma tells him that listening is allowed."
    "Ula placed the satchel on the stool."
    :after #("choose-stool") :reveal #(#(satchel.id stool))
    :pattern "invite ?thing to set out the satchel")

   (Beat "stool-note" "stool-note" selma.id
    "Selma writes on a small card: ‘A delivery for the voice that got lost.’ She sets the card beside the satchel on the stool. ‘He knows he's playing,’ she says quietly, ‘but he doesn't know what he'll receive.’ You read the words with her. They do not claim that a person or a bag is missing."
    "Selma placed the delivery card beside the satchel."
    :after #("stool-place") :reveal #(#(card stool))
    :pattern "help ?thing write the delivery")

   (Beat "stool-call" "stool-call" ren.id
    "You call Ren back to the stool. He reads the card aloud, his soft voice giving the last word a long sound. ‘For the voice? I thought I was only delivering things.’ Selma answers from beside Ula, ‘This time you're receiving.’ Ren looks from the note to the satchel, but he leaves it on the stool."
    "Ren read the delivery card and left the satchel on the stool."
    :after #("stool-note") :pattern "call ?thing to read the delivery")

   (Beat "stool-end" "stool-end" ula.id
    "Ula lifts the satchel from the stool and hands it to Ren. ‘A short loan for the voice,’ she says. Selma adds, in a very low voice, ‘Please don't lose me again.’ Ren looks down at the bag and laughs. ‘I'll deliver it back to you,’ he tells Ula. The card remains on the stool; Ren holds the actual satchel."
    "Ula handed her satchel to Ren for a short loan."
    :after #("stool-call") :reveal #(#(satchel.id ren.id))
    :pattern "ask ?thing to make the delivery")

   (Beat "choose-hand" "choose-hand" selma.id
    "You suggest the handoff instead. Selma looks pleased. ‘Ren can expect the bag, and I'll give it to you. He'll see where it goes at once.’ Ula agrees to lend the satchel to you for a short time through Selma. She still holds it herself; choosing the trick has not yet put it in Selma's hands."
    "Selma chose the changed handoff; Ula still holds the satchel."
    :after #("design") :group "return-choice"
    :pattern "choose the changed handoff with ?thing")

   (Beat "hand-lend" "hand-lend" ula.id
    "Ula passes the satchel to Selma. Selma takes its firm grip and holds it close to her side while Ren faces away. ‘You can give it to our helper when it's time,’ Ula says. The stool remains clear. Selma tries to keep a straight face, but her quick smile returns when Ren asks whether he is allowed to turn yet."
    "Ula lent the satchel through Selma for the handoff."
    :after #("choose-hand") :reveal #(#(satchel.id selma.id))
    :pattern "invite ?thing to lend the satchel")

   (Beat "hand-clue" "hand-clue" selma.id
    "Selma writes a card and sets it on the stool: ‘A delivery for the one who found the voice.’ She reads it to you under her breath. ‘Ren knows he made the voice,’ she says. ‘He may think that makes him the one.’ You point out that you answered it. Selma gives you a warm, quiet smile."
    "Selma placed a clue card on the stool."
    :after #("hand-lend") :reveal #(#(card stool))
    :pattern "help ?thing write the clue")

   (Beat "hand-call" "hand-call" ren.id
    "You invite Ren to turn. He reads the card, sees Selma holding the satchel and puts out a hand. ‘A delivery for me?’ he asks. ‘Nearly,’ says Selma. She points to you. ‘Our helper answered your lost voice. The delivery is for them.’ Ren draws back his hand and laughs. Selma still holds the bag."
    "Ren expected the satchel; Selma named the visitor instead."
    :after #("hand-clue") :pattern "call ?thing to read the clue")

   (Beat "hand-end" "hand-end" selma.id
    "Selma passes the satchel into your hands. The cloth is light, and its grip is firm. ‘A short loan,’ Ula reminds you with a smile. Ren gives the bag a little bow. ‘I'm glad you found my voice,’ he says. Selma points to the card still resting on the stool. ‘And now he knows who gets the delivery.’"
    "Selma passed Ula's satchel to the visitor for a short loan."
    :after #("hand-call") :reveal #(#(satchel.id "pack"))
    :pattern "receive the satchel from ?thing")

   (Beat "ask-owner" "ask-owner" ula.id
    "‘The satchel is mine,’ Ula says. ‘I brought it out from home, where I keep it on a hook. It carries what I need, and today it can help with a joke too.’ She looks at Selma. ‘A loan is something to ask about first. I'm happy to say yes to the plans we've discussed.’"
    "Ula described her satchel and its loan."
    :after #("design") :pattern "ask ?thing about the satchel")

   (Beat "ask-cloth" "ask-cloth" ula.id
    "Ula describes the satchel's plain tan cloth and gray trim. ‘It's light, and the edge is round,’ she says. ‘I can wipe it when it needs care.’ Ren says that none of those details gave him a reason to invent a voice. ‘No,’ Ula replies, ‘that part came from you.’ Even Ren has to agree."
    "Ula described the satchel's cloth."
    :after #("design") :pattern "ask ?thing about the cloth")

   (Beat "ask-first-voice" "ask-first-voice" ren.id
    "‘I wanted Ula to hear a bag call out about being lost while it was right in front of her,’ Ren says. ‘I didn't mean to call Selma over.’ He speaks softly, without trying the voice again. ‘She heard the words before she saw me. I should have thought of that.’ Selma thanks him for explaining."
    "Ren described the joke he first intended."
    :after #("ren-confess") :pattern "ask ?thing about the first voice")

   (Beat "ask-return" "ask-return" selma.id
    "‘I like a surprise when I know I'm playing,’ Selma says. ‘Ren agreed to that much. He doesn't need to know the little turn at the end yet.’ She taps the stool lightly. ‘A delivery can go to the person expecting it, or to someone else. The fun is in finding out which.’ Her voice is warm rather than loud."
    "Selma explained what she likes about the return trick."
    :after #("design") :pattern "ask ?thing about the surprise")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {ula.id street.id ren.id street.id selma.id street.id}
  :props {satchel.id stool stool street.id card None}
  :local {stool (Entity "feature" "the low stool" #("stool")
                       "A low stool with a flat seat.")
          card (Entity "feature" "the small card" #("card")
                      "A small card for Selma's words.")}
  :details {street.id "Bell Green has a paved public way. Steps sound on the paving."
            home.id "Ula's home stands off Bell Green."
            ula.id "Ula Dunn has a low voice and a quick smile."
            ren.id "Ren Tan speaks softly."
            selma.id "Selma Kaur has a warm voice and a quick smile."
            satchel.id "Ula's small satchel is tan cloth with gray trim and a round edge."}
  :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma")
            satchel.id #("satchel")}
  :fixtures [satchel.id stool card]
  :open-holders {stool "on"}
  :answers {"where is ulas satchel" satchel-place
            "what did selma hear" heard-answer
            "who made the voice" voice-answer
            "what is selmas plan" plan-answer
            "where is the card" card-place
            "who received the delivery" delivery-answer}
  :village v))

(setv common
 #("reply to ren about the call"
   "ask selma what she heard"
   "invite ren to explain the voice"
   "show ula what selma noticed"
   "offer selma the next turn"
   "where is ulas satchel"
   "invite ula to lift the satchel"
   "where is ulas satchel"
   "plan the return trick with selma"))

(setv stool-route
 #("choose the stool delivery with selma"
   "where is ulas satchel"
   "invite ula to set out the satchel"
   "where is ulas satchel"
   "where is the card"
   "help selma write the delivery"
   "where is the card"
   "call ren to read the delivery"
   "where is ulas satchel"
   "ask ula to make the delivery"
   "where is ulas satchel"))

(setv hand-route
 #("choose the changed handoff with selma"
   "where is ulas satchel"
   "invite ula to lend the satchel"
   "where is ulas satchel"
   "where is the card"
   "help selma write the clue"
   "where is the card"
   "call ren to read the clue"
   "where is ulas satchel"
   "receive the satchel from selma"
   "where is ulas satchel"))

(setv walkthroughs
 {"stool-end" (+ common stool-route)
  "hand-end" (+ common hand-route)})

(setv extra
 #("ask ula dunn about the satchel"
   "ask ula about the cloth"
   "ask ren tan about the first voice"
   "ask selma kaur about the surprise"
   "what did selma hear"
   "who made the voice"
   "what is selmas plan"
   "who received the delivery"))

(setv optional-walkthroughs
 {"stool-end" (+ common extra stool-route)
  "hand-end" (+ common extra hand-route)})
