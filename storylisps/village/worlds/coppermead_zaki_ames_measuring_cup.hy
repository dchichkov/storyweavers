"A small cup gives a very large goose two possible endings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cup (v.fact "zaki-ames-measuring-cup")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      june (v.fact "june-cope")
      home (v.fact "coppermead-25-pond-walk")
      pond (v.fact "pond-walk")
      green (v.fact "bell-green")
      crate "cup-story-crate"
      cloth "cup-story-cloth"
      patch "cup-story-patch")

(assert (= (cup.one "owner") zaki.id))
(assert (and (cup.allowed? "shift" zaki.id) (cup.allowed? "lend" zaki.id)))
(assert (= (cup.attribute "base") "steel"))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (pond.attribute "access") "open")
             (in green.id (pond.targets "joins"))
             (in safa.id (zaki.targets "child"))))

(setv entry-room pond.id
      anchor-facts #("zaki-ames-measuring-cup" "zaki-ames" "safa-ames"
                     "june-cope" "coppermead-25-pond-walk" "pond-walk"
                     "bell-green"))

(defn cup-place [w]
  (at-item w cup.id))

(defn cup-action [w]
  (cond
    (in "bell-move" w.story)
      "The cup is upside down on the clear patch. It is the bell in Safa's story."
    (in "boat-move" w.story)
      "The cup is upright on the blue cloth. It is the boat in Safa's story."
    (in "bell-choice" w.story)
      "You chose a bell, but the cup has not been moved for that ending yet."
    (in "boat-choice" w.story)
      "You chose a boat, but the cup has not been moved for that ending yet."
    (in "recover-cup" w.story)
      "The cup is back on the crate after its short roll."
    (in "roll-cup" w.story)
      "The cup rolled onto the clear patch. It has not been brought back yet."
    (in "set-stage" w.story)
      "Zaki placed the cup on the crate for the story."
    True "Zaki has the cup. He has not placed it on the crate yet."))

(defn crown-answer [w]
  (if (in "offer-crown" w.story)
    "You suggested a crown. Safa said no: she wants the goose to have a surprise, not a crown."
    "Nobody has suggested a crown to Safa yet."))

(defn tale-answer [w]
  (cond
    (in "bell-end" w.story)
      "The goose rang the soup bell, and the baker came out with an empty spoon."
    (in "boat-end" w.story)
      "The goose sailed away in the cup, with the baker waving an empty spoon."
    (in "bell-voice" w.story)
      "The goose has rung the bell. Safa has not given the baker his last line yet."
    (in "boat-voice" w.story)
      "The goose is in the boat. Zaki has not given the baker his last line yet."
    (in "bell-move" w.story)
      "The cup is the bell. The goose has not rung it in the story yet."
    (in "boat-move" w.story)
      "The cup is the boat. The goose has not sailed in the story yet."
    (in "two-endings" w.story)
      "A goose has the soup that belongs to the baker. It could leave by boat or call the baker with a bell."
    (in "baker-line" w.story)
      "A goose has asked a baker for soup, and the baker has offered an empty spoon."
    (in "begin-tale" w.story)
      "Safa has begun a story about a goose with very large feet."
    True "Safa has not begun her goose story yet."))

(defn june-answer [w]
  (cond
    (in "hear-june" w.story)
      "June made a tiny bell sound for the story. Earlier, she heard the cup tap the patch."
    (in "roll-cup" w.story)
      "June heard the cup tap the patch when it rolled off the crate."
    True "June has not heard the cup roll."))

(defn choice-answer [w]
  (cond
    (in "boat-choice" w.story)
      "The boat was chosen. The bell ending is no longer available."
    (in "bell-choice" w.story)
      "The bell was chosen. The boat ending is no longer available."
    (in "two-endings" w.story)
      "You can choose a boat on the blue cloth or a bell on the clear patch."
    True "Safa has not offered the two endings yet."))

(setv story-type
  (connected-story
    "Safa and the Goose Sized Cup"
    pond.id
    "A goose has taken the soup without asking. That is what Safa says, anyway, as Zaki steps onto Pond Walk with a small cream cup in his hand. June stops beside them. A crate, a blue cloth and a clear patch make a little stage on the pavement. Safa wants a story with a surprise; Zaki wants his measuring cup back in one piece. June is trying not to laugh."
    "Help Safa tell her goose story, then use the cup to give it an ending."
    {"boat-end" #("goose-in-boat" "The cup stays on the blue cloth while the goose sails away in the story.")
     "bell-end" #("goose-at-bell" "The cup stays upside down on the clear patch while the bell in the story is still.")}
    #(
      (Beat "offer-crown" "offer-crown" safa.id
        "You suggest that the cup could be a crown for the goose. Safa folds her arms. ‘No. A crown means the goose is a king, and then everyone has to listen to him. I want him to be surprised instead.’ June covers a smile. Zaki raises the cup. ‘A surprise I can measure?’ he asks. ‘A very small one,’ says Safa."
        "Safa rejected the crown and asked for a surprise."
        :pattern "offer ?thing a crown")

      (Beat "set-stage" "set-stage" zaki.id
        "Zaki shows you his small cream measuring cup. ‘I brought it out from home. You can move it for our story, but please leave it here with me afterward.’ He sets it upright on the crate. ‘That oval base won't roll off a flat top,’ he says. June looks at the round edge and lifts one eyebrow. Safa asks you to try."
        "Zaki lent the cup for the story and set it on the crate."
        :after #("offer-crown")
        :reveal #(#(cup.id crate))
        :pattern "ask ?thing for the cup")

      (Beat "roll-cup" "roll-cup" cup.id
        "You give the cup a little push. It tips onto its round edge, rolls across the crate and drops onto the clear patch with a sharp tap. Zaki opens his mouth, then shuts it. June says quietly, ‘You were right about the flat top. It was the edge that moved.’ Safa laughs so hard that she has to hold her knees."
        "The cup rolled off the crate onto the patch."
        :after #("set-stage")
        :reveal #(#(cup.id patch))
        :pattern "try the roll with ?thing")

      (Beat "recover-cup" "recover-cup" cup.id
        "You lift the cup from the patch and set it upright on the crate again. Its steel base is still whole. Zaki runs a finger around the edge. ‘I forgot that a cup can tip before it rolls,’ he says. ‘I don't think the goose should be in charge of my cooking things.’ Safa says the goose is already in charge of the soup."
        "You returned the cup to the crate."
        :after #("roll-cup")
        :reveal #(#(cup.id crate))
        :pattern "rescue ?thing from the patch")

      (Beat "begin-tale" "begin-tale" safa.id
        "Safa puts one hand on the crate and begins in a deep voice. ‘Once there was a goose with feet so big that he had to turn sideways to go through a door. One morning he smelled soup.’ She pauses. ‘He knocked in a polite way with one foot. The door opened. His other foot was still outside.’ June makes a soft knocking sound."
        "Safa began a story about a goose with very large feet."
        :after #("recover-cup")
        :pattern "invite ?thing to begin")

      (Beat "baker-line" "baker-line" zaki.id
        "Zaki takes the next part. ‘The baker said, “Do come in.” The goose said, “I can't. My feet are having an argument.”’ He holds out an imaginary spoon. ‘So the baker offered him a taste of soup through the door. But the spoon was empty. The goose had already eaten the soup while the baker was looking at his feet.’"
        "Zaki added a baker, an empty spoon and missing soup."
        :after #("begin-tale")
        :pattern "add a baker with ?thing")

      (Beat "hear-june" "hear-june" june.id
        "June makes a small, clear ‘clink’ with her voice. ‘That could be a bell,’ she says. Safa asks why a goose would need a bell. ‘To tell the baker where the soup went.’ Zaki shakes his head. ‘I'd know where it went. I'd want to know where the goose went.’ June answers, ‘Then it may need a boat instead.’"
        "June suggested a bell or a boat for the goose."
        :after #("baker-line")
        :pattern "hear the noise from ?thing")

      (Beat "two-endings" "two-endings" safa.id
        "Safa points first at the blue cloth and then at the clear patch. ‘The cup can be a boat on the blue water, or a bell for the goose to ring. You decide, because you're listening.’ She glances at Zaki. ‘The cup stays real, though. The water and the goose are only in the story.’ Zaki nods, still watching the crate."
        "Safa offered the listener a boat or a bell."
        :after #("hear-june")
        :pattern "ask ?thing for two endings")

      (Beat "boat-choice" "boat-choice" safa.id
        "You choose the boat. Safa spreads her fingers like the feet of a goose. ‘He'll need all of it,’ she says. Zaki peers at the cup on the crate. ‘Even that may be a tight fit.’ June offers to be the sound of the water. Nobody moves the cup yet; the blue cloth waits beside the crate."
        "You chose the boat ending; the cup is still on the crate."
        :after #("two-endings") :group "story-ending"
        :pattern "ask ?thing to choose the boat")

      (Beat "boat-move" "boat-move" cup.id
        "You lift the cup and set it upright on the blue cloth. The cloth folds a little under its base, making a small wave. Safa leans close. ‘There! One goose, two enormous feet, and not much room for a seat.’ June makes a gentle sound of moving water. Zaki watches the cup settle and decides that this water looks quite dry enough."
        "You placed the cup upright on the blue cloth as a boat."
        :after #("boat-choice")
        :reveal #(#(cup.id cloth))
        :pattern "sail ?thing to the cloth")

      (Beat "boat-voice" "boat-voice" safa.id
        "Safa puts her hands beside the cup and walks two fingers from side to side toward it. ‘The goose got in backward so his feet could see where they were going.’ She stops to consider. ‘No, the feet got in first and the rest of him followed.’ June gives a long, low splash. ‘That's better,’ Safa says. ‘Now he can sail.’"
        "Safa put the goose and his feet into the story boat."
        :after #("boat-move")
        :pattern "send the goose with ?thing")

      (Beat "boat-end" "boat-end" zaki.id
        "Zaki raises his imaginary spoon. ‘The baker stood at the door and waved. “Next time,” he called, “bring your own bowl!”’ Safa has the goose wave one enormous foot back. June makes a last soft splash. Zaki grins at the cup on the cloth. ‘I can collect my boat when the goose gets where he's going,’ he says."
        "The goose sailed away while the baker waved his spoon."
        :after #("boat-voice")
        :pattern "finish the voyage with ?thing")

      (Beat "bell-choice" "bell-choice" safa.id
        "You choose the bell. Safa gives the goose a voice so low that Zaki has to bend down to hear it. ‘I have something to announce,’ she says. June waits with a finger raised, ready to make the bell sound. The cup is still upright on the crate; the clear patch is waiting for it."
        "You chose the bell ending; the cup is still on the crate."
        :after #("two-endings") :group "story-ending"
        :pattern "ask ?thing to choose the bell")

      (Beat "bell-move" "bell-move" cup.id
        "You lift the cup from the crate, turn it upside down and set it on the clear patch. Its cream side makes a small bell, though there is nothing inside to strike it. Safa crouches beside it. June offers another quiet ‘clink’ rather than striking the cup. Zaki looks pleased. ‘A bell that doesn't need a spoon,’ he says."
        "You placed the cup upside down on the patch as a bell."
        :after #("bell-choice")
        :reveal #(#(cup.id patch))
        :pattern "settle ?thing as a bell")

      (Beat "bell-voice" "bell-voice" zaki.id
        "Zaki gives the goose a very important voice. ‘Clink! I wish to report that the soup has gone inside a goose.’ June makes the bell sound again, a little louder. Safa points at the upside down cup. ‘He has to ring it with his foot,’ she says. Zaki tries to stand on one foot and nearly loses his balance."
        "Zaki had the goose ring the story bell and report the soup."
        :after #("bell-move")
        :pattern "ring the story with ?thing")

      (Beat "bell-end" "bell-end" safa.id
        "Safa speaks for the baker. ‘He came out with his empty spoon and said, “Thank you. I was about to report a missing goose inside my soup.”’ June laughs first, then Zaki. Safa takes a bow to the little bell on the patch. ‘The goose took another bow,’ she says, ‘and both his feet fell over.’ Zaki offers him the imaginary spoon."
        "The baker answered the goose, and the cup remains a bell."
        :after #("bell-voice")
        :pattern "finish the bell tale with ?thing")

      (Beat "cafe-talk" "cafe-talk" zaki.id
        "Zaki rubs his hands together. ‘At the cafe I measure things before they go into a pan. A goose is harder to measure. You'd have to ask it to stand still, and then its feet might be somewhere else.’ He smiles at Safa. ‘I can make soup without a goose, thank you. I think I'd rather keep it that way.’"
        "Zaki compared measuring for cooking with measuring a goose."
        :after #("offer-crown")
        :pattern "ask ?thing about cooking")

      (Beat "roll-memory" "roll-memory" safa.id
        "Safa holds her hands apart to show how far she thinks the cup rolled. Then she moves them much farther apart. ‘It went all the way to the pond!’ June says, ‘It reached the clear patch.’ Safa considers this. ‘In my story it went to the pond.’ She agrees that June is talking about the real roll they saw earlier."
        "Safa made the earlier roll larger in her story."
        :after #("roll-cup")
        :pattern "ask ?thing about the roll")

      (Beat "june-listens" "june-listens" june.id
        "June taps one finger against her own palm, then makes a ‘clink’ so faint it can barely be heard. ‘A small sound can be funny if everyone is waiting for a great big one,’ she says. Safa gives a great big honk in answer. June jumps, then laughs at herself. ‘Or you can do that. I should have seen those feet coming.’"
        "June tried a small sound and Safa surprised her."
        :after #("offer-crown")
        :pattern "ask ?thing for a sound")

      (Beat "feel-rim" "feel-rim" cup.id
        "With Zaki's permission you trace the cup's round edge with a finger. The surface feels smooth, and the cup is light enough to lift in one hand. ‘That's the edge I didn't think about,’ Zaki says. Safa asks if the goose has a round edge too. ‘Only when he's eaten all the soup,’ June replies. The cup stays where it is."
        "You felt the cup's round edge without moving it."
        :after #("recover-cup")
        :pattern "trace the edge of ?thing")

      (Beat "baker-talk" "baker-talk" safa.id
        "You ask what sort of baker lives in the story. Safa thinks for a moment. ‘He makes bread shaped like feet. Not goose feet. His own feet.’ Zaki looks down at his boots. ‘Would anyone buy that?’ he asks. ‘The goose would,’ Safa says. ‘He'd think the baker had made a friend for each of his feet.’ June asks for the heel of a loaf."
        "Safa gave the story baker a taste for foot shaped bread."
        :after #("begin-tale")
        :pattern "ask ?thing about the baker")
    )
    :rooms [pond.id green.id home.id]
    :closed [home.id]
    :cast {zaki.id pond.id safa.id pond.id june.id pond.id}
    :props {cup.id zaki.id crate pond.id cloth pond.id patch pond.id}
    :local {
      crate (Entity "feature" "the story crate" #("crate")
        "A low crate with a flat top, used as a small stage.")
      cloth (Entity "feature" "the blue cloth" #("cloth")
        "A blue cloth spread beside the crate.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of pavement beside the little stage.")}
    :fixtures [cup.id crate cloth patch]
    :open-holders {crate "on" cloth "on" patch "on"}
    :aliases {zaki.id #("zaki") safa.id #("safa") june.id #("june")
              cup.id #("cup" "measuring cup")}
    :answers {"where is zakis measuring cup" cup-place
              "what is the cup doing" cup-action
              "what did safa say about the crown" crown-answer
              "what is the story so far" tale-answer
              "what did june hear" june-answer
              "which ending can i choose" choice-answer}
    :village v))

(setv common
  #("offer safa a crown"
    "where is zakis measuring cup"
    "ask zaki for the cup"
    "where is zakis measuring cup"
    "try the roll with cup"
    "where is zakis measuring cup"
    "rescue cup from the patch"
    "where is zakis measuring cup"
    "invite safa to begin"
    "add a baker with zaki"
    "hear the noise from june"
    "ask safa for two endings"))

(setv walkthroughs
  {"boat-end"
    (+ common #("ask safa to choose the boat"
                "where is zakis measuring cup"
                "sail cup to the cloth"
                "where is zakis measuring cup"
                "send the goose with safa"
                "finish the voyage with zaki"))
   "bell-end"
    (+ common #("ask safa to choose the bell"
                "where is zakis measuring cup"
                "settle cup as a bell"
                "where is zakis measuring cup"
                "ring the story with zaki"
                "finish the bell tale with safa"))})

(setv optional-walkthroughs
  {"boat-end"
    (+ common #("ask zaki about cooking"
                "ask safa about the roll"
                "ask june for a sound"
                "trace the edge of cup"
                "ask safa about the baker"
                "go to bell green"
                "go to pond walk"
                "ask safa to choose the boat"
                "where is zakis measuring cup"
                "sail cup to the cloth"
                "where is zakis measuring cup"
                "send the goose with safa"
                "finish the voyage with zaki"))
   "bell-end"
    (+ common #("ask safa to choose the bell"
                "where is zakis measuring cup"
                "settle cup as a bell"
                "where is zakis measuring cup"
                "ask zaki about cooking"
                "ask safa about the roll"
                "ask june for a sound"
                "trace the edge of cup"
                "ask safa about the baker"
                "ring the story with zaki"
                "finish the bell tale with safa"))})
