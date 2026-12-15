"A paper mat sends a reply to Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "northmere-21-northmere-lane-doormat")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      pavel (v.fact "pavel-cruz")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      turn "mirror-turn"
      paper "cruz-reply-paper-oval"
      patch "cruz-reply-lane-patch"
      elm-side "cruz-reply-elm-side"
      rail "cruz-reply-rail")

(assert (= (mat.one "owner") home.id))
(assert (and (= (mat.attribute "base") "coir")
             (= (get mat.fields "portable") False)
             (= (mat.attribute "move") "no")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (lane.attribute "access") "open")
             (in turn (lane.targets "joins"))))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")))

(setv entry-room lane.id
      anchor-facts #("northmere-21-northmere-lane-doormat"
                     "northmere-21-northmere-lane"
                     "northmere-lane"
                     "pavel-cruz"
                     "celia-cruz"
                     "bea-cruz"
                     "mirror-turn"))

(defn paper-place [w]
  (at-item w paper))

(defn real-mat [w]
  "The real mat is kept at 21 Northmere Lane. The paper oval is Bea's joke, not the family's coir mat.")

(defn call-state [w]
  (cond
    (in "notice-mistake" w.story)
      "Bea called from Mirror Turn, but the noise covered the reply. Pavel first thought he heard Elm; he has since seen his mistake."
    (in "wrong-side" w.story)
      "Bea called from Mirror Turn, but the noise covered the reply. Pavel thought he heard Elm and moved the paper toward that side."
    (in "call-across" w.story)
      "Bea called from Mirror Turn. Celia answered, but the noise covered her words, and Bea did not hear them."
    True
      "Bea has not yet called from Mirror Turn."))

(defn plan-state [w]
  (cond
    (in "carry-choice" w.story)
      "Celia chose to send the written reply with you."
    (in "signal-choice" w.story)
      "Celia chose to show the written reply on the rail."
    (in "make-message" w.story)
      "Celia wants Bea to wait at Mirror Turn for her. The way to send that reply is not chosen yet."
    True
      "Celia has not yet settled on a reply to send."))

(defn reply-state [w]
  (cond
    (in "relay-answer" w.story)
      "You told Celia that Bea will wait at Mirror Turn."
    (in "hear-answer" w.story)
      "Bea said she will wait at Mirror Turn. You have not yet told Celia."
    (in "deliver-paper" w.story)
      "Bea has the written reply. She has not yet given you an answer to carry back."
    (in "read-wave" w.story)
      "Bea raised two hands: the signal she agreed would mean she read the reply and will wait."
    (in "raise-paper" w.story)
      "The written reply is on the rail. Celia has not yet seen Bea's answer."
    True
      "Celia has not yet received an answer from Bea."))

(defn message-state [w]
  (cond
    (in "deliver-paper" w.story)
      "The paper says to wait at Mirror Turn for Celia. Bea has it."
    (in "lift-paper" w.story)
      "The paper says to wait at Mirror Turn for Celia. You are carrying it."
    (in "raise-paper" w.story)
      "The paper says to wait at Mirror Turn for Celia. It is on the rail."
    (in "wrong-side" w.story)
      "The paper still has Bea's joke on it. Pavel moved it toward the Elm side, but Celia's reply is not on it yet."
    True
      "The paper has Bea's joke on it. Celia's reply is not on it yet."))

(setv story-type
  (connected-story
    "Bea's Paper Mat and the Missing Reply"
    lane.id
    "A boot comes down on a mat that goes crackle. Pavel looks at his foot, then at Bea. She has laid a tan paper oval on the public path, with WIPE HERE in big letters. Celia laughs so hard that her soft voice disappears under the clatter of a passing cart. The real coir doormat is still kept at 21 Northmere Lane."
    "Help Celia get a useful reply to Bea across the noisy stretch, and find out whether Bea will wait."
    {"signal-end" #("reply-on-rail"
                    "The paper stays on the rail while Celia sets off toward Bea.")
     "carry-end" #("reply-in-hand"
                   "Bea keeps the paper at Mirror Turn while Celia sets off to join her.")}
    #((Beat "joke" "uncover-joke" bea.id
       "Bea points at Pavel's boot. ‘It was meant to make a sound! Our real mat is much better at wiping.’ Pavel lifts his foot from the paper and gives her a quick smile. Celia asks Bea to go as far as Mirror Turn and wait there while she finishes talking. ‘Two hands up means I read it and I'll wait,’ Bea says, making the signal."
       "Bea explained her paper joke and agreed on a signal."
       :pattern "ask ?thing about the paper joke")

      (Beat "call-across" "hear-failed-call" bea.id
       "Bea walks to Mirror Turn and calls back, ‘Which turn, and should I wait?’ Celia calls, ‘Mirror Turn! Wait for me!’ A cart rattles between them just then. Bea cups a hand to her ear, shakes her head and stays where she is. Celia's reply has not reached her. Pavel turns toward Celia, trying to make out the words himself."
       "Bea moved to Mirror Turn; the noise covered Celia's reply."
       :after #("joke")
       :reveal #(#(bea.id turn))
       :pattern "listen to the call with ?thing")

      (Beat "wrong-side" "follow-mistake" pavel.id
       "‘Elm?’ Pavel says. He picks up Bea's paper oval and lays it at the Elm side of the path, its arrow pointing that way. He thinks Celia meant the other turn and hopes Bea will see. Celia catches his sleeve. ‘No, Mirror!’ she says, close enough for him to hear this time. The paper remains at the wrong side."
       "Pavel heard wrong and moved the paper toward the Elm side."
       :after #("call-across")
       :reveal #(#(paper elm-side))
       :pattern "watch the turn with ?thing")

      (Beat "notice-mistake" "correct-turn" pavel.id
       "You point from the paper toward Mirror Turn. Pavel follows your finger, then looks back at the arrow he set down. ‘Oh. I heard the end of the word and made the rest up.’ He leaves the paper where it is for the moment. Celia can see Bea at the turn, but Bea is still waiting for a reply she can understand."
       "Pavel recognized that the paper points toward the wrong turn."
       :after #("wrong-side")
       :pattern "show the mistake to ?thing")

      (Beat "make-message" "settle-reply" celia.id
       "Celia speaks close to you and Pavel. ‘Please tell Bea: wait at Mirror Turn for me. I'm coming there.’ She does not want Bea to try another turn on the strength of a half-heard word. Pavel offers the back of Bea's paper for a large written reply. Celia likes that idea, but wants to know whether Bea can see it from where she stands."
       "Celia settled the words she wants Bea to receive."
       :after #("notice-mistake")
       :pattern "settle the reply with ?thing")

      (Beat "test-view" "test-sight" pavel.id
       "Pavel holds up his empty hands beside the low rail and spreads his fingers. At Mirror Turn, Bea lifts one hand in answer. ‘She can see a big sign from here,’ he says. Celia looks along the same clear stretch. The paper has not moved. She could show Bea the reply on the rail, or you could carry it to her."
       "Pavel tested the sightline without moving the paper."
       :after #("make-message")
       :pattern "test the view with ?thing")

      (Beat "signal-choice" "choose-signal" celia.id
       "Celia points to the rail. ‘Let's write it large and show her here. Then I can see her answer before I start.’ Pavel finds room on the back of the paper for the few words she needs. Nobody has lifted the paper yet. Bea is still at Mirror Turn, and the arrow on the other face still points toward the Elm side."
       "Celia chose a written signal; the paper has not moved."
       :after #("test-view") :group "reply-choice"
       :pattern "choose the rail with ?thing")

      (Beat "raise-paper" "raise-reply" pavel.id
       "You bring the paper from the Elm side. Pavel writes WAIT AT MIRROR TURN FOR CELIA in big dark letters on its back, and you set it on the rail with those words facing Bea. The paper's old arrow is hidden against the rail. Celia stands beside you, looking toward the turn. No answer has come back yet."
       "You moved the written reply from the Elm side to the rail."
       :after #("signal-choice")
       :reveal #(#(paper rail))
       :pattern "raise the paper with ?thing")

      (Beat "read-wave" "read-signal" celia.id
       "Bea leans to see around a passing cart. Her lips move as she reads; then both hands go up above her head. Celia lifts both of hers in answer. ‘She said that would mean she had read it and would wait,’ Celia says. Pavel lets out a breath. The paper stays on the rail, its written side toward Bea."
       "Bea gave the agreed signal that she read the reply and would wait."
       :after #("raise-paper")
       :pattern "watch for the signal with ?thing")

      (Beat "signal-end" "finish-signal" pavel.id
       "Pavel holds the rail while Celia gives Bea one more wave. ‘I nearly sent her toward Elm,’ he says. ‘I'm glad you pointed before she tried to follow that arrow.’ Celia starts along the lane toward Mirror Turn. The paper remains on the rail, with the useful words showing and the joke face turned away."
       "Celia starts toward Bea; the written paper remains on the rail."
       :after #("read-wave")
       :pattern "leave the sign with ?thing")

      (Beat "carry-choice" "choose-carry" celia.id
       "Celia looks toward Bea and shakes her head. ‘I'd rather she had the words right in her hand. Would you take them to her, and bring me her answer?’ Pavel offers to write on the back of the paper. You agree to carry it, but neither of you has picked it up yet. It remains at the Elm side."
       "Celia chose to send the reply with the visitor; the paper has not moved."
       :after #("test-view") :group "reply-choice"
       :pattern "choose the walk with ?thing")

      (Beat "lift-paper" "carry-reply" pavel.id
       "You pick up the paper from the Elm side and hold it while Pavel writes WAIT AT MIRROR TURN FOR CELIA on the back. The pencil makes a soft rasp under the cart noise. You fold nothing over the words, so Bea can read them at once. Pavel points out Mirror Turn along the lane; you have the paper ready to carry."
       "You took the written paper from the Elm side to carry it."
       :after #("carry-choice")
       :reveal #(#(paper "pack"))
       :pattern "carry the paper for ?thing")

      (Beat "deliver-paper" "deliver-reply" bea.id
       "At Mirror Turn you hand the paper to Bea, written side up. She reads the big letters slowly, then turns it over and sees her WIPE HERE joke on the other side. ‘That's mine!’ she says with a big smile. She keeps hold of the paper. The old arrow no longer points anyone down the lane; Bea has not yet given you her answer."
       "You handed the actual paper and Celia's written reply to Bea."
       :after #("lift-paper") :carry #(paper)
       :reveal #(#(paper bea.id))
       :pattern "hand the reply to ?thing")

      (Beat "hear-answer" "hear-bea" bea.id
       "Bea folds the paper so she can keep it in her hand. ‘Yes. I'll wait here at Mirror Turn for Celia. Please tell her that.’ She looks back along the lane, where a cart is still making a fine clatter. ‘I thought she might have said Elm. I'm glad I didn't start walking there.’ Her answer is yours to take back."
       "Bea said she would wait at Mirror Turn for Celia."
       :after #("deliver-paper")
       :pattern "hear the answer from ?thing")

      (Beat "relay-answer" "relay-bea" celia.id
       "Back on Northmere Lane, you give Celia Bea's answer: she will wait at Mirror Turn. Celia smiles and repeats the words to Pavel, who had been watching the wrong end of the lane. ‘That is just what I needed to know,’ she says. Bea kept the paper at the turn; you did not bring the joke back with you."
       "You passed Bea's answer to Celia."
       :after #("hear-answer")
       :pattern "bring the answer to ?thing")

      (Beat "carry-end" "finish-carry" celia.id
       "Celia sets off toward Mirror Turn. Pavel calls after her, ‘I'll ask again next time instead of guessing!’ She turns and gives him a quick wave. From here you can see the way she is going, though Bea and her paper are at the turn. The Elm side of the path is clear where Pavel had left the oval."
       "Celia starts toward Bea, who keeps the paper at Mirror Turn."
       :after #("relay-answer")
       :pattern "send celia onward with ?thing")

      (Beat "mat-memory" "remember-mat" pavel.id
       "Pavel rubs his boot against the paving and laughs again. ‘The one at home is coir, not paper. It stays on the floor and does a good deal more wiping than this one.’ He remembers Bea setting out her joke, not a change to the mat at home. ‘The sound under my foot was a surprise, I'll give her that.’"
       "Pavel remembered the real mat and Bea's paper joke."
       :after #("joke")
       :pattern "ask ?thing about the real mat")

      (Beat "noise-detail" "discuss-noise" celia.id
       "‘I heard the cart, and I saw Bea put her hand to her ear,’ Celia says. ‘I couldn't tell her the words had reached her, because they hadn't.’ She has a soft voice, and the hard wheels made a great deal of noise on the paving. She would rather have an answer she can understand than guess at one from a distance."
       "Celia described the failed call and what she saw."
       :after #("call-across")
       :pattern "ask ?thing about the noise")

      (Beat "mistake-detail" "recall-elm" pavel.id
       "Pavel taps his ear. ‘I caught something that sounded like Elm. I should have asked Celia before I used the arrow.’ He is talking about what he thought he heard then, not claiming that the paper is still at the Elm side now. He gives you a small smile. ‘A very short word can send someone a long way.’"
       "Pavel recalled why he first chose the wrong turn."
       :after #("notice-mistake")
       :pattern "ask ?thing about the wrong turn")

      (Beat "waiting-detail" "discuss-waiting" celia.id
       "‘I want Bea to wait for me at Mirror Turn,’ Celia says. ‘I can go to her once I know she has the message. I don't want her to have to guess where I'm going.’ She glances along the lane. The route is familiar to her, but the sound of the cart makes a short reply harder to catch."
       "Celia explained why she wants an answer before setting off."
       :after #("make-message")
       :pattern "ask ?thing about waiting")

      (Beat "wave-detail" "recall-wave" bea.id
       "Bea lifts her hands for a moment to show you. ‘Both hands mean I read the words and I'll wait. One hand was only me saying I could see Pavel.’ She lowers them again. ‘I made the paper mat for a laugh, not to send anyone to Elm.’ She looks toward the lane, where the rail is in sight."
       "Bea explained the difference between her two signals."
       :after #("call-across")
       :pattern "ask ?thing about the hands"))
    :rooms [lane.id turn home.id]
    :closed [home.id]
    :cast {pavel.id lane.id celia.id lane.id bea.id lane.id}
    :props {mat.id home.id paper patch patch lane.id elm-side lane.id rail lane.id}
    :local {paper (Entity "feature" "the paper oval" #("paper" "oval")
                    "A tan paper oval, with Bea's joke and an arrow on one face.")
            patch (Entity "feature" "the lane patch" #("patch")
                    "A clear patch of paving on the public path.")
            elm-side (Entity "feature" "the Elm side" #("elm side")
                       "The side of the path where an arrow points toward Elm.")
            rail (Entity "feature" "the low rail" #("rail")
                   "A low rail beside the lane, in sight of Mirror Turn.")}
    :details {mat.id "The family's plain tan coir doormat is kept on the floor at 21 Northmere Lane."}
    :aliases {pavel.id #("pavel")
              celia.id #("celia")
              bea.id #("bea")
              mat.id #("real mat" "doormat")
              turn #("mirror turn")}
    :fixtures [mat.id paper patch elm-side rail]
    :open-holders {patch "on" elm-side "on" rail "on"}
    :answers {"where is the paper" paper-place
              "where is the real mat" real-mat
              "what happened to the call" call-state
              "what is celias plan" plan-state
              "what did bea answer" reply-state
              "what is written on the paper" message-state}
    :village v))

(setv common
  #("ask bea about the paper joke"
    "listen to the call with bea"
    "watch the turn with pavel"
    "show the mistake to pavel"
    "settle the reply with celia"
    "test the view with pavel"))

(setv walkthroughs
  {"signal-end"
    (+ common #("choose the rail with celia"
                "raise the paper with pavel"
                "watch for the signal with celia"
                "leave the sign with pavel"))
   "carry-end"
    (+ common #("choose the walk with celia"
                "carry the paper for pavel"
                "go to mirror turn"
                "hand the reply to bea"
                "hear the answer from bea"
                "go to northmere lane"
                "bring the answer to celia"
                "send celia onward with celia"))})

(setv optional-walkthroughs
  {"carry-end"
    (+ #("ask bea about the paper joke"
         "ask pavel about the real mat"
         "listen to the call with bea"
         "ask celia about the noise"
         "watch the turn with pavel"
         "show the mistake to pavel"
         "ask pavel about the wrong turn"
         "settle the reply with celia"
         "ask celia about waiting"
         "test the view with pavel"
         "choose the walk with celia"
         "carry the paper for pavel")
       #("go to mirror turn"
         "ask bea about the hands"
         "hand the reply to bea"
         "hear the answer from bea"
         "go to northmere lane"
         "bring the answer to celia"
         "send celia onward with celia"))})
