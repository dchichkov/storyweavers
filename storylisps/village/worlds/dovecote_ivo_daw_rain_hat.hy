"An answer for Ivo at the bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ivo-daw-rain-hat")
      ivo (v.fact "ivo-daw")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-23-church-spinney")
      spinney (v.fact "church-spinney")
      row (v.fact "pear-tree-row")
      patch "daw-reply-patch"
      stone "daw-reply-stone"
      note "daw-reply-note")

(assert (= (hat.one "owner") ivo.id))
(assert (and (= (hat.attribute "base") "nylon")
             (hat.allowed? "shift" ivo.id)))
(assert (and (= (get ivo.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (in row.id (spinney.targets "joins")))

(setv entry-room spinney.id
      anchor-facts #("ivo-daw-rain-hat" "ivo-daw" "em-daw" "nell-reed"
                     "dovecote-23-church-spinney" "church-spinney" "pear-tree-row"))

(defn hat-place [w]
  (at-item w hat.id))

(defn note-place [w]
  (at-item w note))

(defn reply-state [w]
  (cond
    (in "paper-relay" w.story)
      "Ivo has received Em's written answer: wait by the Church Spinney bend. Em will come to him."
    (in "voice-relay" w.story)
      "Ivo has heard the answer from you: wait by the Church Spinney bend. Em will come to him."
    (in "hear-em" w.story)
      "Em has told you that Ivo should wait by the Church Spinney bend. Em will come to him; Ivo has not heard that answer yet."
    True
      "You do not yet know whether Em wants Ivo to wait or come to them."))

(defn choice-state [w]
  (cond
    (in "paper-choice" w.story)
      "You and Em chose a written answer. Choosing it did not move Ivo's hat."
    (in "voice-choice" w.story)
      "You and Em chose a spoken answer. Choosing it did not move Ivo's hat."
    (in "compare" w.story)
      "Em has offered a spoken answer or a written one. Neither has been chosen."
    True
      "No way of carrying Em's answer has been chosen."))

(defn wave-state [w]
  (cond
    (in "hear-em" w.story)
      "Ivo thought Em's wave meant come. Em says they waved because they could not hear him; it was not a direction."
    (in "wave" w.story)
      "Ivo thought Em's wave meant come. Nell saw the wave too, but she could not tell what Em meant by it."
    (in "fall" w.story)
      "Ivo saw Em wave and thought it meant come. He has not checked that guess."
    True
      "Ivo saw Em wave, but you have not yet heard what he thought it meant."))

(defn call-state [w]
  (if (in "call" w.story)
      "Ivo called toward Pear Tree Row, but the cart made too much noise for him to hear an answer."
      "Ivo has not yet tried the new call with you."))

(setv story-type
  (connected-story
    "Ivo and the Answer at the Bend"
    spinney.id
    "A cart rattles past the Church Spinney bend, and Ivo calls after Em. Em raises a hand from the way to Pear Tree Row, then goes out of sight. Ivo has his small tan rain hat in his hand. Nell, their neighbor, stops beside him. The cart is still loud enough to make the paving seem to shake."
    "Find out where Em wants Ivo to wait, and bring him an answer he can use."
    {"voice-end" #("answer-spoken" "Ivo has the answer in his own words and his hat on his head.")
     "paper-end" #("answer-written" "Ivo has the written answer beside him, with his hat holding its edge.")}

    #((Beat "fall" "catch-wave" ivo.id
        "‘That means come!’ Ivo starts toward the bend, then stops at your raised hand. His hat slips from his fingers and lands on the paving. He looks after the cart instead of picking it up. ‘Em said something before they waved. Was it wait, or was it come?’ The cart gives another long rattle, and his bright voice is lost under it."
        "Ivo guessed what the wave meant and dropped his hat."
        :reveal #(#(hat.id patch))
        :pattern "catch the wave with ?thing")

      (Beat "suggest" "suggest-call" nell.id
        "You suggest one more loud call. Nell shakes her head. ‘I don't think louder will make the words clear. Listen to that cart.’ She is quiet, but she does not move out of the way when Ivo takes a breath. ‘You can try. Just don't turn a hand in the air into an answer that nobody has heard.’"
        "Nell didn't agree with the idea of another shout."
        :after #("fall")
        :pattern "suggest a shout to ?thing")

      (Beat "call" "test-call" ivo.id
        "Ivo cups his hands. ‘Em! Do I come to you?’ The cart clatters over the paving. A wheel makes a squeak, somebody calls to the driver, and the last word of Ivo's question disappears. He waits, but no reply reaches him from the row. ‘I was sure a shout would do it,’ he says, looking at Nell. ‘It didn't.’"
        "Ivo's call failed to bring back an audible reply."
        :after #("suggest")
        :pattern "call toward em with ?thing")

      (Beat "wave" "weigh-wave" nell.id
        "Nell points toward the bend, keeping her voice low now that Ivo is listening. ‘I saw Em's hand go up. I didn't hear what they said, and I couldn't tell which way they wanted you to go.’ Ivo looks down the road again. ‘I thought they were waving me on.’ Nell says, ‘That's a guess. Let's find out.’"
        "Nell distinguished the wave she saw from its unknown meaning."
        :after #("call")
        :pattern "weigh the wave with ?thing")

      (Beat "promise" "offer-carry" ivo.id
        "‘Will you go and ask them?’ Ivo says. ‘I can wait here with Nell, but I want to know if that's what Em wants.’ You agree to take his question to Pear Tree Row and bring the answer back. Nell stays beside Ivo. He does not follow you around the bend, and he leaves the fallen hat where it is for now."
        "Ivo asked the visitor to carry his question."
        :after #("wave")
        :pattern "offer to carry the question for ?thing")

      (Beat "hear-em" "find-answer" em.id
        "Em turns at your voice on Pear Tree Row. ‘I waved because I couldn't hear him,’ they say. ‘I wasn't telling him to come.’ They had meant to ask Ivo to wait by the Church Spinney bend while the cart passed. ‘I'll come to him there. Please tell him that, so he doesn't come looking for me at the same time.’"
        "Em gave the answer and explained the wave."
        :after #("promise")
        :pattern "ask ?thing where ivo should wait")

      (Beat "compare" "weigh-answer" em.id
        "Em looks back toward the bend. ‘You could tell him what I said, and ask him to say it back. Or I could write it for him to read.’ They take a small piece of paper from a pocket but leave it in their hand. ‘He likes to be sure of the words. Which way would you rather carry them?’"
        "Em offered spoken and written ways to carry the answer."
        :after #("hear-em")
        :pattern "weigh the answer with ?thing")

      (Beat "voice-choice" "choose-voice" em.id
        "‘I'll tell him,’ you say. Em nods and keeps the paper in their pocket. ‘Then use the place as well as the word wait. I don't want him waiting for me somewhere else.’ The choice is made, but neither Ivo nor his hat has moved because of it. Em waits while you get the words ready to carry back."
        "The visitor chose to carry the answer by voice."
        :after #("compare")
        :group "answer-choice"
        :pattern "choose a spoken answer with ?thing")

      (Beat "rehearse" "rehearse-answer" em.id
        "You say, ‘Wait by the Church Spinney bend. Em will come to you.’ Em listens and repeats the end: ‘I'll come to him.’ A cart wheel gives a last squeak farther down the road. ‘That's it,’ they say. ‘Please ask him what he heard, rather than just asking him if he heard you.’"
        "The visitor practiced Em's exact meaning."
        :after #("voice-choice")
        :pattern "rehearse the words with ?thing")

      (Beat "voice-relay" "relay-voice" ivo.id
        "Back at the bend, you give Ivo Em's answer. He frowns and tries it aloud: ‘I wait here, and Em comes to me.’ You nod. ‘Not me going after them?’ he asks. ‘Not this time,’ you say. His shoulders drop. Nell smiles at him, and Ivo looks toward the paving as if he has just remembered something."
        "Ivo heard and repeated Em's spoken answer."
        :after #("rehearse")
        :pattern "relay the spoken answer to ?thing")

      (Beat "wear-hat" "recover-hat" ivo.id
        "Ivo bends to the patch of paving and picks up his rain hat. He brushes its round edge with his hand and settles it on his head. ‘There. I can wait and keep my head dry if the rain starts.’ Nell looks up at the pale sky. ‘And you know which bend,’ she says. Ivo taps the brim once."
        "Ivo picked up his hat and put it on."
        :after #("voice-relay")
        :reveal #(#(hat.id ivo.id))
        :pattern "recover the rain hat with ?thing")

      (Beat "voice-end" "finish-voice" ivo.id
        "Ivo faces the way Em will come. ‘Church Spinney bend,’ he says, as though it is a good line in a story. Then he grins. ‘I nearly went the wrong way because of a wave.’ Nell stands with him while the sound of the cart grows quieter. Ivo keeps his hat on and waits where Em can find him."
        "Ivo waited at the bend wearing his hat."
        :after #("wear-hat")
        :pattern "wait for em with ?thing")

      (Beat "paper-choice" "choose-paper" em.id
        "‘Could you write it?’ you ask. ‘Ivo can read it again if he wants to.’ Em brings the paper out of their pocket. ‘Yes. I'll keep it short enough that the place doesn't get lost in the other words.’ They have not written yet. The choice has not moved Ivo's hat, either; he is still waiting with Nell."
        "The visitor chose to carry a written answer."
        :after #("compare")
        :group "answer-choice"
        :pattern "choose a written answer with ?thing")

      (Beat "write-note" "receive-note" em.id
        "Em writes against the palm of their hand: ‘Ivo, wait by the Church Spinney bend. I will come to you. Em.’ They read the line once and hand you the paper. ‘Please give it to him, not just the words you remember. He can ask Nell to read with him if he wants.’ You take the note for the walk back."
        "Em wrote the answer and gave the note to the visitor."
        :after #("paper-choice")
        :reveal #(#(note "pack"))
        :pattern "receive the note from ?thing")

      (Beat "paper-relay" "deliver-note" ivo.id
        "You give Em's note to Ivo. He reads it, moving a finger along the line, then reads the place again. ‘I wait at this bend. Em comes to me.’ Nell leans close enough to see when he shows her the paper. ‘That's what it says,’ she agrees. Ivo turns the note over, then back, keeping it in his hands."
        "Ivo received and read Em's written answer."
        :after #("write-note")
        :carry #(note)
        :reveal #(#(note ivo.id))
        :pattern "deliver the note to ?thing")

      (Beat "anchor-note" "anchor-paper" ivo.id
        "A little air lifts one corner of the paper. Ivo sets it on the flat stone beside the path, then picks up his hat from the paving and rests its edge over the note. The words are still visible. ‘Now I can read it again without holding it,’ he says. Nell watches the corner settle under the light nylon brim."
        "Ivo placed the note on the stone and held its edge with his hat."
        :after #("paper-relay")
        :reveal #(#(note stone) #(hat.id stone))
        :pattern "anchor the note with ?thing")

      (Beat "paper-end" "finish-paper" ivo.id
        "Ivo reads the line one more time from beside the stone. ‘Em will come to me,’ he says, and stays by the bend with Nell. His hat holds the edge of the note; he can pick both up when Em arrives. The cart has gone quiet enough for him to hear Nell say, ‘That's a much better answer than a wave.’"
        "Ivo waited with the written answer and his hat on the stone."
        :after #("anchor-note")
        :pattern "wait by the note with ?thing")

      (Beat "hat-memory" "ask-hat-fall" ivo.id
        "‘I had the hat in my hand when I called,’ Ivo says. ‘I brought it out from the hook at home myself. When I thought Em wanted me, I started to go and forgot I was holding it.’ He makes a little opening with his fingers to show how it slipped. ‘It didn't make much sound next to that cart.’"
        "Ivo described how his hat fell."
        :after #("fall")
        :pattern "ask ?thing how the hat fell")

      (Beat "nell-memory" "ask-wave-sight" nell.id
        "Nell shows you the quick lift of a hand that she saw earlier. ‘From here it could have meant hello, wait, or come. I couldn't see Em's face well enough to tell.’ She folds her hands again. ‘Ivo saw the same hand I did. I don't blame him for guessing; I just didn't want the guess to send him away.’"
        "Nell described the wave she saw earlier."
        :after #("wave")
        :pattern "ask ?thing about the raised hand")

      (Beat "em-memory" "ask-em-sight" em.id
        "‘I could see Ivo at the bend for a moment,’ Em says. ‘I heard him call, but not his question. I raised my hand to show I'd noticed him, then the cart came between us.’ They spread their fingers. ‘I didn't think about how that might look to him. I wish I'd had his question before I turned away.’"
        "Em described what they saw and heard earlier."
        :after #("hear-em")
        :pattern "ask ?thing what they saw")

      (Beat "bend-memory" "ask-bend" ivo.id
        "Ivo points to the curve in the paving. ‘This is the bend I meant when I asked you to carry the question. Nell and I can see along the way Em took from here.’ He makes a small curve in the air with one finger. ‘I don't want Em coming here while I'm on Pear Tree Row looking for them.’"
        "Ivo explained why the bend matters to him."
        :after #("promise")
        :pattern "ask ?thing about this bend"))

    :rooms [spinney.id row.id home.id]
    :closed [home.id]
    :cast {ivo.id spinney.id nell.id spinney.id em.id row.id}
    :props {hat.id ivo.id patch spinney.id stone spinney.id note None}
    :local {patch (Entity "feature" "the paving patch" #("patch")
                    "A clear patch of paving beside the bend.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the public path, with room for a small note.")
            note (Entity "item" "Em's note" #("note" "paper")
                   "A short written answer for Ivo.")}
    :details {spinney.id "Church Spinney curves past the front path of number 23. Pear Tree Row joins it at the bend."
              row.id "Pear Tree Row runs on from Church Spinney. The cart has gone farther along the road."
              ivo.id "Ivo Daw has a quick smile and a bright voice."
              em.id "Em Daw speaks with a bright voice and listens closely."
              nell.id "Nell Reed speaks quietly and watches the bend."
              hat.id "Ivo's small tan rain hat is made of nylon, with a gray trim and a round edge."}
    :aliases {ivo.id #("ivo") em.id #("em") nell.id #("nell")
              hat.id #("rain hat" "hat")}
    :fixtures [hat.id patch stone note]
    :open-holders {patch "on" stone "on"}
    :answers {"where is ivos hat" hat-place
              "where is ems note" note-place
              "what is ems answer" reply-state
              "how will the answer travel" choice-state
              "what did the wave mean" wave-state
              "did ivo get an answer by shouting" call-state}
    :village v))

(setv common
  #("what did the wave mean"
    "where is ivos hat"
    "catch the wave with ivo"
    "where is ivos hat"
    "suggest a shout to nell"
    "did ivo get an answer by shouting"
    "call toward em with ivo"
    "did ivo get an answer by shouting"
    "weigh the wave with nell"
    "offer to carry the question for ivo"
    "go to pear tree row"
    "what is ems answer"
    "ask em where ivo should wait"
    "what is ems answer"
    "weigh the answer with em"))

(setv walkthroughs
  {"voice-end"
    (+ common
      #("how will the answer travel"
        "where is ivos hat"
        "choose a spoken answer with em"
        "how will the answer travel"
        "where is ivos hat"
        "rehearse the words with em"
        "go to church spinney"
        "what is ems answer"
        "relay the spoken answer to ivo"
        "what is ems answer"
        "where is ivos hat"
        "recover the rain hat with ivo"
        "where is ivos hat"
        "wait for em with ivo"))
   "paper-end"
    (+ common
      #("how will the answer travel"
        "where is ivos hat"
        "choose a written answer with em"
        "how will the answer travel"
        "where is ivos hat"
        "where is ems note"
        "receive the note from em"
        "where is ems note"
        "go to church spinney"
        "what is ems answer"
        "deliver the note to ivo"
        "what is ems answer"
        "where is ems note"
        "where is ivos hat"
        "anchor the note with ivo"
        "where is ems note"
        "where is ivos hat"
        "wait by the note with ivo"))})

(setv optional-walkthroughs
  {"voice-end"
    (+ common
      #("ask em what they saw"
        "choose a spoken answer with em"
        "rehearse the words with em"
        "go to church spinney"
        "ask ivo how the hat fell"
        "ask nell about the raised hand"
        "ask ivo about this bend"
        "relay the spoken answer to ivo"
        "recover the rain hat with ivo"
        "wait for em with ivo"))})
