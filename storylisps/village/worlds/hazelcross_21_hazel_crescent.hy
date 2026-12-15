"A rattle finds a place in the Vega rehearsal."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      inez (v.fact "inez-vega")
      lena (v.fact "lena-vega")
      santi (v.fact "santi-vega")
      bindery (v.fact "clock-lane-bookbindery"))

(assert (and (= (get home.fields "access") "family")
             (= (get bindery.fields "access") "staff")))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get inez.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get santi.fields "pronouns") "he")))
(assert (and (in santi.id (lena.targets "child"))
             (in inez.id (home.targets "residents"))))
(assert (= (home.one "street") street.id))

(setv entry-room street.id
      anchor-facts #("hazelcross-21-hazel-crescent" "hazel-crescent"
                     "inez-vega" "lena-vega" "santi-vega"
                     "clock-lane-bookbindery")
      bead "vega-rattle-bead"
      tray "vega-rattle-tray"
      cloth "vega-rattle-cloth"
      patch "vega-rattle-patch")

(defn bead-place [w]
  (at-item w bead))

(defn prediction [w]
  (cond
    (in "rattle-test" w.story)
    "You predicted that Inez could keep her line through the rattle. In the test she stopped when the bead rolled away."
    (in "predict-line" w.story)
    "You predicted that Inez could keep her line through the rattle. The test has not happened yet."
    True
    "You have not made a prediction about Inez's line yet."))

(defn plan [w]
  (cond
    (in "choose-tray" w.story)
    (if (in "move-tray" w.story)
      "You chose the tray as a place for the bead, and moved it there."
      "You chose the tray as a place for the bead. You have not moved it there yet.")
    (in "choose-cloth" w.story)
    (if (in "move-cloth" w.story)
      "You chose the cloth as a place for the bead, and moved it there."
      "You chose the cloth as a place for the bead. You have not moved it there yet.")
    (in "compare-places" w.story)
    "Lena has offered the tray and the cloth. You have not chosen either place."
    True
    "No place has been chosen for the next part of the rehearsal."))

(defn line-state [w]
  (cond
    (in "cloth-practice" w.story)
    "Inez tried her line with the bead on the cloth. Santi heard her breath before the first word."
    (in "tray-practice" w.story)
    "Inez tried her line after the bead rattled on the tray. Santi heard the rattle and then her first word."
    (in "find-word" w.story)
    "Inez found the word she lost in the first test. She has not yet tried the new place."
    (in "rattle-test" w.story)
    "Inez stopped in the first test when the bead rolled away. She has not yet found her next word."
    True
    "Inez has not yet tried the line against your prediction."))

(defn sound-state [w]
  (cond
    (in "cloth-practice" w.story)
    "In the cloth practice, the bead made only a faint sound; Santi listened for Inez instead. The earlier tray rattle was much sharper."
    (in "tray-practice" w.story)
    "In the tray practice, the bead made a sharp rattle. Inez waited for it to stop before speaking."
    (in "rattle-test" w.story)
    "In the first test, the bead rattled on the tray and rolled onto the patch. Inez stopped speaking. That is what happened then, not a new sound now."
    True
    "The opening rattle interrupted the rehearsal. The planned test has not happened yet."))

(defn audience-state [w]
  (cond
    (in "cloth-end" w.story)
    "Santi listened for Inez's breath and first word; the bead remains on the cloth."
    (in "tray-end" w.story)
    "Santi listened for the rattle to finish and then for Inez's first word; the bead remains on the tray."
    (in "cloth-practice" w.story)
    "Santi heard Inez's breath before her word in the cloth practice."
    (in "tray-practice" w.story)
    "Santi heard a rattle followed by Inez's word in the tray practice."
    (in "rattle-test" w.story)
    "Santi saw Inez stop during the first test. He has not yet heard either new practice."
    True
    "Santi and Lena are listening to Inez rehearse. The new test has not happened yet."))

(setv story-type
  (connected-story
    "Inez and the Rattle Between Words"
    street.id
    "A sharp rattle cuts across Inez's words. A wooden bead is rolling in a small tray on the paving, and Santi has both hands over his ears. Inez stops with her mouth still open. Lena looks toward the house, then at the tray. The three have come outside 21 Hazel Crescent for a little rehearsal; the green trim catches the soft light."
    "Make a prediction, try the sound, and help the family find a way to listen."
    {"tray-end" #("rattle-before-words"
                  "The bead stays on the tray. Santi waits for its rattle before listening for Inez's first word.")
     "cloth-end" #("breath-before-words"
                   "The bead stays on the cloth. Santi listens for Inez's breath before her first word.")}
    #(
      (Beat "hear-rattle" "hear-rattle" santi.id
        "Santi uncovers one ear and points at the wooden bead. ‘It went clack clack!’ He tips his head toward Inez, who was saying a line for him and Lena to hear. The bead is still in the tray. ‘I wanted the sound to be small,’ he says. Lena kneels beside him; Inez waits with her hands at her sides."
        "Santi showed you the bead and described the interruption."
        :pattern "listen to the rattle with ?thing")

      (Beat "predict-line" "predict-line" inez.id
        "You tell Inez your prediction: she can keep saying her line even if the bead rattles again. She gives you a quick smile. ‘Then let's find out. Don't tell me when the sound is coming.’ Santi puts a finger on the edge of the tray, ready to make the bead move. Lena stands where she can see both him and Inez."
        "You predicted that Inez could keep speaking through the rattle."
        :after #("hear-rattle")
        :pattern "predict a steady line with ?thing")

      (Beat "rattle-test" "rattle-test" santi.id
        "Inez begins, ‘A little bird came down.’ Santi taps the tray. The bead rattles across it and rolls onto the clear patch beside it. Inez stops and watches the bead instead of saying the next word. ‘Oh,’ says Lena. ‘I thought that first sound was the clock inside. It was right here.’ Santi looks from the bead to Inez's open mouth."
        "The bead rolled to the patch and Inez stopped speaking."
        :after #("predict-line")
        :reveal #(#(bead patch))
        :pattern "test the rattle with ?thing")

      (Beat "find-word" "find-word" inez.id
        "Inez shuts her eyes for a moment, then laughs softly. ‘The bird came down to drink. That's the word I lost.’ She says the two lines again without a tap. Santi joins in on ‘drink’ and makes a little sound with his lips. Lena smiles, but Inez holds up a hand. ‘I still want to try it with the sound there.’"
        "Inez found the word she lost and wants another try."
        :after #("rattle-test")
        :pattern "find the lost word with ?thing")

      (Beat "sound-idea" "sound-idea" santi.id
        "Santi points first at the bead and then at Inez. ‘Sound first. Then bird?’ He waits while Inez thinks. ‘That could give me a moment,’ she says. Lena touches the cloth on the paving. ‘Or we could make the bead quieter and listen for your voice.’ Santi likes both ideas and asks you to help them choose where the bead should go."
        "Santi suggested listening for the sound before the line."
        :after #("find-word")
        :pattern "invite a sound idea from ?thing")

      (Beat "compare-places" "compare-places" lena.id
        "Lena taps the empty tray with a fingertip; it gives a bright little ring. She brushes the folded cloth beside it, and the sound is hardly there. ‘The bead could go on either,’ she says. ‘Let's choose one and actually move it before we try.’ Inez is ready to speak either way. Santi watches your hands, but the bead stays on the patch."
        "Lena compared the tray and the cloth without moving the bead."
        :after #("sound-idea")
        :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" santi.id
        "You choose the tray. Santi nods so hard that his hair falls across his glasses. ‘Clack first!’ he says. Inez asks him to let the rattle finish before she starts her line. Lena points to the bead on the patch: choosing the tray has not put it there. Santi keeps his hands by his sides and gives you room to move it."
        "You chose the tray; the bead has not moved."
        :after #("compare-places") :group "sound-place"
        :pattern "choose the ringing tray with ?thing")

      (Beat "move-tray" "move-tray" bead
        "You lift the wooden bead from the patch and set it in the tray. It gives one small click against the bottom and stays there. Santi leans close, then looks up at Inez. ‘Not yet,’ she says, with a smile. Lena steadies the tray with one hand while Santi puts a finger on its edge. The patch where the bead lay is clear."
        "You moved the bead from the patch to the tray."
        :after #("choose-tray")
        :reveal #(#(bead tray))
        :pattern "lift ?thing onto the tray")

      (Beat "tray-practice" "tray-practice" santi.id
        "Santi tips the tray a little. The bead rolls inside it with a sharp clatter, then stops in the tray. Inez waits until the sound is done. ‘A little bird came down to drink,’ she says. Santi says ‘drink’ with her, just as he did before. ‘I heard the end of the clack,’ he says, ‘and then you came in.’"
        "Santi made the tray rattle and Inez spoke after it stopped."
        :after #("move-tray")
        :pattern "rehearse after the rattle with ?thing")

      (Beat "tray-end" "tray-end" inez.id
        "Inez tries the line once more. This time Santi makes the tray sound first, and she lets the last little click pass before she speaks. Lena listens beside him and joins in on ‘drink.’ Inez gives them both a small bow. ‘I thought the sound had taken my word,’ she says. ‘Now it gives the word a place to start.’"
        "Inez finished the rehearsal with the bead on the tray."
        :after #("tray-practice")
        :pattern "finish after the clack with ?thing")

      (Beat "choose-cloth" "choose-cloth" lena.id
        "You choose the cloth. Lena smooths an edge of it on the paving. ‘Let's hear what happens when the bead has a softer place,’ she says. Inez draws a breath, but Lena shakes her head and points at the patch. The bead is still there. Santi waits beside the tray while you get ready to move the bead yourself."
        "You chose the cloth; the bead has not moved."
        :after #("compare-places") :group "sound-place"
        :pattern "choose the soft cloth with ?thing")

      (Beat "move-cloth" "move-cloth" bead
        "You pick up the wooden bead from the patch and set it on the folded cloth. It makes almost no sound as it comes to rest. Santi bends close and looks from the bead to the empty tray. ‘Where's the clack?’ he asks. Lena brushes the cloth beside the bead, and he hears only a soft rub. The patch is clear."
        "You moved the bead from the patch to the cloth."
        :after #("choose-cloth")
        :reveal #(#(bead cloth))
        :pattern "slide ?thing onto the cloth")

      (Beat "cloth-practice" "cloth-practice" santi.id
        "Santi gently rolls the bead across the cloth. It stays on the fold and makes only a faint sound. Inez takes a breath and says, ‘A little bird came down to drink.’ This time Santi hears her breath before the first word. He takes a breath too, then says ‘drink’ with her. ‘I heard you coming,’ he tells Inez."
        "Santi rolled the bead on the cloth and heard Inez's breath."
        :after #("move-cloth")
        :pattern "rehearse over the cloth with ?thing")

      (Beat "cloth-end" "cloth-end" inez.id
        "Inez tries the line once more, taking a breath where Santi can hear it. He breathes in with her and waits for the word they share. Lena speaks it with them: ‘Drink.’ Inez's eyes crinkle. ‘You found me before I began,’ she tells Santi. He points to the bead resting on the cloth and gives it a very gentle pat."
        "Inez finished the rehearsal with the bead on the cloth."
        :after #("cloth-practice")
        :pattern "finish after the breath with ?thing")

      (Beat "notice-street" "notice-street" lena.id
        "Lena shows you the clear stretch of paving beside the house. The street curves away, and there is room for the three of them to stand together without going into the home. ‘Inez wanted a little air for her line,’ Lena says. ‘Santi wanted to hear it outside.’ She looks along the path, then turns back to the rehearsal."
        "Lena explained why they brought the rehearsal outside."
        :after #("hear-rattle")
        :pattern "notice the paving with ?thing")

      (Beat "ask-voice" "ask-voice" inez.id
        "Inez speaks a word in her soft voice, then waits while Santi says it in his bright one. ‘He doesn't have to sound like me,’ she says. ‘I like hearing where his word comes in.’ Santi tries ‘bird’ twice, once very slowly and once all at once. Inez smiles at the second one and asks him which he likes."
        "Inez and Santi showed you their different voices."
        :after #("hear-rattle")
        :pattern "ask ?thing about the voices")

      (Beat "clock-mistake" "clock-mistake" lena.id
        "Lena smiles at her own mistake. ‘I heard a little sound and thought of the clock inside. I didn't see the bead until Santi pointed it out.’ She holds her hands apart to show how far the tray and the house are from each other. ‘Next time I hear a sound, I can look before I tell someone where it came from.’"
        "Lena described mistaking the sound of the bead for the clock."
        :after #("rattle-test")
        :pattern "ask ?thing about the clock")

      (Beat "ask-bird" "ask-bird" inez.id
        "‘The bird is only in the words,’ Inez tells you. She holds out a hand as if a very small bird could stand on it. ‘I like the bit where it comes down for a drink. Santi likes saying the last word with me.’ He makes a small beak with his fingers. Inez makes one too, and both beaks open at once."
        "Inez showed you the bird in her line."
        :after #("find-word")
        :pattern "ask ?thing about the bird")

      (Beat "ask-idea" "ask-idea" santi.id
        "Santi puts one hand up, then the other. ‘First sound, then bird,’ he says. He closes the first hand and opens the second. Inez follows his hands with her eyes and tries the movement herself. Lena asks whether the bird needs to be loud. ‘No,’ Santi says. ‘I can listen.’ He puts a hand behind one ear and grins."
        "Santi showed the order he imagined with his hands."
        :after #("sound-idea")
        :pattern "ask ?thing to show the order")

      (Beat "feel-fold" "feel-fold" cloth
        "You touch the edge of the folded cloth. It is soft and thick enough to make a little hollow under your fingertip. Lena says she brought it outside with the small tray. ‘I thought Santi might like something to rest his hands on,’ she says. Santi presses one corner and watches it rise again when he takes his hand away."
        "You felt the folded cloth and heard why Lena brought it."
        :after #("compare-places")
        :pattern "feel the edge of ?thing")

      (Beat "ask-listening" "ask-listening" lena.id
        "Lena says she likes the sound of Inez's first breath as well as the sound of the bead. ‘They're not the same sort of thing,’ she says. ‘I can listen for either one.’ Inez takes an easy breath to show what Lena means. Santi takes an enormous one, lets it out in a rush, and makes Inez and Lena laugh."
        "Lena showed another sound the listeners can notice."
        :after #("compare-places")
        :pattern "ask ?thing about listening")
      )
    :rooms [street.id home.id bindery.id]
    :closed [home.id bindery.id]
    :cast {inez.id street.id lena.id street.id santi.id street.id}
    :props {bead tray tray street.id cloth street.id patch street.id}
    :local
      {bead (Entity "feature" "the wooden bead" #("bead")
                    "A small wooden bead, smooth and round.")
       tray (Entity "feature" "the small tray" #("tray")
                    "A small tray with a hard bottom and a low edge.")
       cloth (Entity "feature" "the folded cloth" #("cloth")
                     "A soft cloth folded into a thick square.")
       patch (Entity "feature" "the clear patch" #("patch")
                     "A clear patch of paving beside the tray.")}
    :fixtures [bead tray cloth patch]
    :open-holders {tray "on" cloth "on" patch "on"}
    :aliases {inez.id #("inez") lena.id #("lena") santi.id #("santi")}
    :answers {"where is the bead" bead-place
              "what did i predict" prediction
              "what is the plan" plan
              "what happened to the line" line-state
              "what happened to the sound" sound-state
              "what did the audience hear" audience-state}
    :village v))

(setv common
  #("listen to the rattle with santi"
    "predict a steady line with inez"
    "what did i predict"
    "where is the bead"
    "test the rattle with santi"
    "where is the bead"
    "what did i predict"
    "find the lost word with inez"
    "invite a sound idea from santi"
    "compare the places with lena"
    "what is the plan"))

(setv walkthroughs
  {"tray-end"
   (+ common #("choose the ringing tray with santi"
               "what is the plan"
               "where is the bead"
               "lift bead onto the tray"
               "where is the bead"
               "rehearse after the rattle with santi"
               "what did the audience hear"
               "finish after the clack with inez"))
   "cloth-end"
   (+ common #("choose the soft cloth with lena"
               "what is the plan"
               "where is the bead"
               "slide bead onto the cloth"
               "where is the bead"
               "rehearse over the cloth with santi"
               "what did the audience hear"
               "finish after the breath with inez"))})

(setv optional-common
  #("listen to the rattle with santi"
    "notice the paving with lena"
    "ask inez about the voices"
    "predict a steady line with inez"
    "where is the bead"
    "test the rattle with santi"
    "where is the bead"
    "ask lena about the clock"
    "find the lost word with inez"
    "ask inez about the bird"
    "invite a sound idea from santi"
    "ask santi to show the order"
    "compare the places with lena"
    "feel the edge of cloth"
    "ask lena about listening"))

(setv optional-walkthroughs
  {"tray-end"
   (+ optional-common #("choose the ringing tray with santi"
                        "where is the bead"
                        "lift bead onto the tray"
                        "where is the bead"
                        "rehearse after the rattle with santi"
                        "what happened to the sound"
                        "finish after the clack with inez"))
   "cloth-end"
   (+ optional-common #("choose the soft cloth with lena"
                        "where is the bead"
                        "slide bead onto the cloth"
                        "where is the bead"
                        "rehearse over the cloth with santi"
                        "what happened to the sound"
                        "finish after the breath with inez"))})
