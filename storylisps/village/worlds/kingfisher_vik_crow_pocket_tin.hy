"A pocket tin and Pike's next turn on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "vik-crow-pocket-tin")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run"))

(assert (= (tin.attribute "base") "tin"))
(assert (= (tin.one "owner") vik.id))
(assert (and (tin.allowed? "shift" vik.id)
             (in "kingfisher-pike" (vik.targets "pets"))))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (in "dock-end" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("vik-crow-pocket-tin" "vik-crow" "tara-crow"
                     "kingfisher-25-willow-run" "willow-run")
      pike "pocket-try-pike"
      cloth "pocket-try-cloth"
      patch "pocket-try-patch"
      box-patch "pocket-try-box-patch"
      tray "pocket-try-tray"
      box "pocket-try-box")

(defn tin-place [w]
  (at-item w tin.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn pike-place [w]
  (at-item w pike))

(defn prediction [w]
  (cond
    (in "predict-tin" w.story)
    "You predicted that Pike would go to the tin on the low tray."
    (in "predict-cloth" w.story)
    "You predicted that Pike would go to the cloth on the tray."
    True
    "You haven't made a prediction for the next try."))

(defn pike-choice [w]
  (cond
    (in "watch-cloth" w.story)
    "On the next try, Pike went to the cloth on the patch, not the tin."
    (in "watch-box" w.story)
    "On the next try, Pike went to the tall box, not the cloth."
    True
    "Pike went to the tin on the first try. The next try hasn't happened yet."))

(defn setup [w]
  (+ (at-item w tin.id) " " (at-item w cloth) " " (at-item w pike)))

(defn first-try [w]
  "Tara waved the cloth, but Pike went to Vik's tin and pushed it off the low tray. The tin rolled onto the clear patch. That was the first try, before the next setup.")

(setv story-type
  (connected-story
    "Pike and the Rolling Pocket Tin"
    street.id
    "Clack! Pike noses Vik's pocket tin off a low tray, and the gray oval rolls onto a clear patch of Willow Run. Tara still has the cloth she waved for Pike. ‘I thought Pike would follow this,’ she says. Vik reaches out a hand. ‘The tin is shut, but I don't want it rolling into the road. Will you catch it for me?’"
    "Help Vik recover his tin, predict Pike's next choice, and prepare a different try."
    {"cloth-end" #("cloth-on-patch"
                    "Pike stays by the cloth while the tin remains on the low tray.")
     "box-end" #("tin-on-box"
                  "Pike stays beside the tall box while the tin remains on top.")}

    #(
      (Beat "catch-tin" "catch-tin" vik.id
        "You stop the tin at the edge of the patch and pass it to Vik, who asked you to catch it. Its round edge is cool against your palm. He closes his fingers around it and gives it a small shake; the lid stays shut. ‘Thank you. I brought it out from my shelf, and I nearly watched it roll away.’ Tara lets out a breath."
        "You caught the tin and handed it to Vik."
        :reveal #(#(tin.id vik.id))
        :pattern "catch the tin with ?thing")

      (Beat "trace-roll" "trace-roll" tara.id
        "Tara crouches and traces the short path of the tin with one finger. ‘I put it on the low tray so Pike could see it. Then I waved the cloth over here. I thought the moving cloth would be more interesting.’ She points to the patch where the tin stopped. ‘Pike went the other way, and the tin rolled. That part was my mistake.’"
        "Tara showed where the tin rolled and named her mistake."
        :after #("catch-tin")
        :pattern "trace the roll with ?thing")

      (Beat "weigh-plans" "weigh-plans" vik.id
        "Vik sets an empty tall box beside the path and leaves the low tray clear. ‘We could put my tin back on the tray and spread the cloth on the patch,’ he says. Tara offers another plan: ‘Or put the tin high on the box and the cloth on the tray.’ Vik nods. ‘Pick one and tell us what you think Pike will choose.’"
        "Vik and Tara offered two different arrangements."
        :after #("catch-tin" "trace-roll")
        :pattern "weigh the next try with ?thing")

      (Beat "predict-tin" "predict-tin" tara.id
        "You predict that Pike will go to the tin on the low tray. Tara grins. ‘Then let's give the cloth its own place on the patch, not wave it about.’ Vik agrees to put the tin on the tray for this try. He still has it in his hand; Tara still holds the folded cloth. Your prediction hasn't moved either thing."
        "You predicted the tin and chose the low-tray setup."
        :after #("catch-tin" "trace-roll" "weigh-plans")
        :group "next-setup"
        :pattern "predict the tin with ?thing")

      (Beat "tray-tin" "tray-tin" vik.id
        "Vik kneels and sets his tin flat in the middle of the low tray. He turns its oval edge away from the rim, then lifts his hand. ‘There. I can reach it before it rolls far.’ Tara keeps the cloth folded for the moment. Pike watches Vik's hand, then turns toward Tara. The tin stays on the tray."
        "Vik placed his tin on the low tray."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-tin")
        :reveal #(#(tin.id tray))
        :pattern "set the tin on the tray with ?thing")

      (Beat "patch-cloth" "patch-cloth" tara.id
        "At your suggestion, Tara opens the cloth and spreads it on the clear patch. A corner curls up; she presses it flat with her palm, then steps back. The pale cloth lies apart from the tray, where Vik's gray tin is easy to see. ‘No waving this time,’ she says. Pike has room to approach either place."
        "Tara spread the cloth on the patch."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-tin" "tray-tin")
        :reveal #(#(cloth patch))
        :pattern "spread the cloth with ?thing")

      (Beat "watch-cloth" "watch-cloth" tara.id
        "Tara keeps her hands still. Pike looks from the tray to the patch, then goes straight to the cloth. ‘Oh!’ Tara says, so softly that the word is nearly lost. Your guess was the tin, but Pike is standing by the cloth instead. The tin hasn't moved. Tara waits a moment rather than waving the cloth or calling Pike back."
        "Pike went to the cloth rather than the predicted tin."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-tin" "tray-tin" "patch-cloth")
        :reveal #(#(pike patch))
        :pattern "watch the patch with ?thing")

      (Beat "cloth-end" "finish-patch" vik.id
        "Vik looks at the tin, still flat on its tray, and then at Pike beside the cloth. ‘I was ready to catch the tin again,’ he says. Tara smiles. ‘And I was ready not to wave.’ They leave the two things where they are for a quiet moment. Pike stays at the patch while Tara sits down nearby."
        "The tin remains on the tray and the cloth on the patch."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-tin" "tray-tin" "patch-cloth" "watch-cloth")
        :pattern "finish the patch try with ?thing")

      (Beat "predict-cloth" "predict-cloth" vik.id
        "You predict that Pike will go to the cloth on the low tray. Vik likes the sound of a place for his tin above the tray. ‘I'll set it on the tall box,’ he says. Tara will fold the cloth onto the tray. For now Vik still holds the tin and Tara still holds the cloth; they wait for you to begin the setup."
        "You predicted the cloth and chose the tall-box setup."
        :after #("catch-tin" "trace-roll" "weigh-plans")
        :group "next-setup"
        :pattern "predict the cloth with ?thing")

      (Beat "box-tin" "box-tin" vik.id
        "Vik sets the tin on top of the tall box, well back from its edge. The box stands on a separate patch of pavement. He presses one corner of the box to see that it stays steady, then takes his hand away. The tin is visible above the tray, but it isn't in his hand. Tara holds the cloth ready."
        "Vik placed his tin on the tall box."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-cloth")
        :reveal #(#(tin.id box))
        :pattern "set the tin on the box with ?thing")

      (Beat "tray-cloth" "tray-cloth" tara.id
        "You hold the tray steady while Tara folds the cloth into a soft square and lays it in the middle. She leaves a little of the pale edge showing over the side. ‘Pike can see it from here,’ she says. Vik steps away from the box. Neither of them points, and the cloth stays on the tray."
        "Tara placed the folded cloth on the low tray."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-cloth" "box-tin")
        :reveal #(#(cloth tray))
        :pattern "fold the cloth with ?thing")

      (Beat "watch-box" "watch-box" vik.id
        "Pike pauses by the tray, then moves past it to the foot of the tall box. Vik follows where Pike looks, up toward the tin. ‘I thought the cloth might win too,’ he says. Your prediction was the cloth, but Pike has chosen the box. The tin remains on top, and the folded cloth is still on the tray."
        "Pike went to the box rather than the predicted cloth."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-cloth" "box-tin" "tray-cloth")
        :reveal #(#(pike box-patch))
        :pattern "watch the box with ?thing")

      (Beat "box-end" "finish-box" tara.id
        "Tara sits beside the tray and looks up at the tin. ‘The cloth didn't move, and neither did the tin,’ she says. Vik stands near the box, where he can reach his pocket tin when he wants it. Pike remains at its foot. Tara taps her own knee, smiles at Pike, and leaves the folded cloth on the tray."
        "The tin remains on the box and the cloth on the tray."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-cloth" "box-tin" "tray-cloth" "watch-box")
        :pattern "finish the box try with ?thing")

      (Beat "tin-story" "tell-tin" vik.id
        "‘It's my pocket tin,’ Vik says. ‘I keep it on the shelf at home. I brought it outside today because I wanted to show Tara how the round edge lets it roll.’ He holds up a finger and turns it in a small circle. ‘Showing her was a good idea. Leaving the tin where Pike could reach it was less good.’"
        "Vik explained why he brought his pocket tin outside."
        :pattern "ask ?thing about the tin")

      (Beat "cloth-story" "tell-cloth" tara.id
        "Tara rubs a finger and thumb together. ‘I wanted Pike to notice the cloth when I moved it. I didn't think the tin would matter at all.’ She laughs at herself. ‘The clack made me jump nearly as much as the roll did.’ She points to the place where she had been standing for that first try."
        "Tara explained what she expected on the first try."
        :after #("catch-tin")
        :pattern "ask ?thing about the first try")

      (Beat "tin-shape" "tell-shape" vik.id
        "Vik draws an oval in the air with his left hand. ‘The edge is round, the sides are gray, and the top is plain. It's light enough for me to carry in a pocket.’ He smiles. ‘On a flat side it rests; on that edge it can roll. The clack was the tin striking the tray, not the lid coming off.’"
        "Vik described the shape and the sound."
        :after #("catch-tin")
        :pattern "ask ?thing about the shape")

      (Beat "sound-story" "tell-sound" tara.id
        "‘I heard the clack before I saw the tin roll,’ Tara says. She makes a much smaller clack with her tongue. ‘Pike was already at the tray. I was watching the cloth, so I missed the first bit of the approach.’ She tips her head toward Vik. ‘He saw more than I did, but I saw where the tin stopped.’"
        "Tara distinguished what she heard from what she saw."
        :after #("catch-tin")
        :pattern "ask ?thing about the clack")

      (Beat "vik-saw" "tell-view" vik.id
        "‘I saw Pike go toward the tray,’ Vik says. ‘Then the tin tipped. I didn't see exactly which part of Pike touched it, and I won't pretend I did.’ He makes a short rolling motion with his hand. ‘I saw enough to ask you to catch the tin before it reached the road. Tara saw where it stopped.’"
        "Vik described his view of the first roll."
        :after #("catch-tin")
        :pattern "ask ?thing what he saw")

      (Beat "why-wait" "tell-wait" tara.id
        "Tara folds her hands together to show you. ‘If I wave or call, I might change where Pike goes. I want to see what Pike does with the things still.’ She opens her hands again. ‘That doesn't mean Pike will make the same choice another time. I just want to notice this one before I do something else.’"
        "Tara explained why she wants to keep her hands still."
        :after #("catch-tin" "trace-roll" "weigh-plans")
        :pattern "ask ?thing why she waits")

      (Beat "patch-after" "tell-patch" tara.id
        "Tara points to the patch without touching the cloth. ‘Pike came here while my hands were still. I expected the tin to be interesting after that first clack, so I was surprised too.’ She leans back on her heels. ‘Next time I might try the cloth somewhere else, but I want to leave it here for a little while first.’"
        "Tara described Pike's choice of the cloth."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-tin" "tray-tin" "patch-cloth" "watch-cloth")
        :pattern "ask ?thing about the patch choice")

      (Beat "box-after" "tell-box" vik.id
        "Vik looks from the tall box to Pike. ‘I thought putting the tin higher might make the cloth the easy thing to notice. Pike went to the box instead.’ He rests a hand against the side of the box without touching the tin. ‘I'm glad we tried it rather than deciding what Pike would do before we watched.’"
        "Vik described Pike's choice of the box."
        :after #("catch-tin" "trace-roll" "weigh-plans" "predict-cloth" "box-tin" "tray-cloth" "watch-box")
        :pattern "ask ?thing about the box choice")
    )

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {vik.id street.id
           tara.id street.id}
    :props {tin.id patch
            pike street.id
            cloth tara.id
            patch street.id
            box-patch street.id
            tray street.id
            box street.id}
    :local {pike (Entity "feature" "Pike" #("pike")
                   "Pike is Vik's pet.")
            cloth (Entity "feature" "the pale cloth" #("cloth" "pale cloth")
                    "A soft pale cloth with a curling corner.")
            patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                    "A clear patch of pavement beside the path.")
            box-patch (Entity "feature" "the place by the box" #("place by the box")
                        "A clear place on the pavement beside the tall box.")
            tray (Entity "feature" "the low tray" #("tray" "low tray")
                   "A low tray with a shallow rim.")
            box (Entity "feature" "the tall box" #("box" "tall box")
                  "A tall box with a flat top.")}
    :details {tin.id "Vik's pocket tin is a light gray oval with a plain, dull face and a round edge."}
    :aliases {vik.id #("vik")
              tara.id #("tara")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id pike cloth patch box-patch tray box]
    :open-holders {patch "on" box-patch "on" tray "on" box "on"}
    :answers {"where is viks pocket tin" tin-place
              "where is the cloth" cloth-place
              "where is pike" pike-place
              "what is the setup" setup
              "what is the prediction" prediction
              "what did pike choose" pike-choice
              "what happened on the first try" first-try}
    :village v))

(setv common
  #("ask vik about the tin"
    "what is the setup"
    "catch the tin with vik"
    "what is the setup"
    "trace the roll with tara"
    "weigh the next try with vik"))

(setv walkthroughs
  {"cloth-end"
   (+ common
      #("predict the tin with tara"
        "what is the prediction"
        "what is the setup"
        "set the tin on the tray with vik"
        "what is the setup"
        "spread the cloth with tara"
        "what is the setup"
        "what did pike choose"
        "watch the patch with tara"
        "what is the setup"
        "what did pike choose"
        "finish the patch try with vik"))
   "box-end"
   (+ common
      #("predict the cloth with vik"
        "what is the prediction"
        "what is the setup"
        "set the tin on the box with vik"
        "what is the setup"
        "fold the cloth with tara"
        "what is the setup"
        "what did pike choose"
        "watch the box with vik"
        "what is the setup"
        "what did pike choose"
        "finish the box try with tara"))})

(setv optional-walkthroughs
  {"cloth-end"
   (+ common
      #("ask tara about the first try"
        "ask vik about the shape"
        "ask tara about the clack"
        "ask vik what he saw"
        "ask tara why she waits"
        "predict the tin with tara"
        "what is the setup"
        "set the tin on the tray with vik"
        "what is the setup"
        "spread the cloth with tara"
        "what is the setup"
        "watch the patch with tara"
        "what is the setup"
        "ask tara about the patch choice"
        "finish the patch try with vik"))
   "box-end"
   (+ common
      #("ask tara about the first try"
        "ask vik about the shape"
        "ask tara about the clack"
        "ask vik what he saw"
        "ask tara why she waits"
        "predict the cloth with vik"
        "what is the setup"
        "set the tin on the box with vik"
        "what is the setup"
        "fold the cloth with tara"
        "what is the setup"
        "watch the box with vik"
        "what is the setup"
        "ask vik about the box choice"
        "finish the box try with tara"))})
