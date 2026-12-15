"A signal at the pond, an independent Coppermead scene."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])

(setv v (Village) hut (v.fact "pond-watch-hut") green (v.one hut.id "street")
      june (v.one hut.id "stewards") window (v.fact "pond-watch-hut-watch-window")
      bell (v.fact "pond-watch-hut-watch-window-desk-bell")
      card (v.fact "pond-watch-hut-kit-route-card") steps (v.fact "pond-watch-hut-reed-steps")
      bench (v.fact "pond-watch-hut-log-bench") brush (v.fact "pond-watch-hut-log-bench-bench-brush")
      gauge (v.fact "pond-watch-hut-water-gauge") gauge-marker (v.fact "pond-watch-hut-water-gauge-location-marker")
      selma (v.fact "selma-kaur") marker (v.fact "pond-watch-hut-reed-steps-location-marker")
      note "window-signal-note" board "window-signal-board" fold "window-signal-fold")
(assert (= (get hut.fields "access") "public"))
(assert (hut.allowed? "manage" june.id))
(for [x [bell card marker brush gauge-marker]]
  (assert (= (x.one "owner") hut.id))
  (assert (x.allowed? "shift" june.id))
  (assert (not (x.allowed? "take" selma.id))))
(assert (= (v.initial-placement card.id) #(hut.id "hook")))
(assert (= (window.one "building") hut.id))
(assert (= (steps.one "building") hut.id))

(defn signal-answer [w]
 (cond (in "rest-and-call" w.story) "The bench offers a rest. Selma will walk to the window and ask June for a visitor who wants help."
       (in "show-card" w.story) "June's card at the window asks walkers to raise a hand. Selma watches from the top step."
       (in "sound-bell" w.story) "One tap on the window bell tells June a walker is ready. Selma waits beside the window."
       True "June and Selma have not chosen a signal yet."))
(defn place-answer [w]
 (cond (in "rest-and-call" w.story) "Selma is at the bench, ready to walk a visitor's question to June."
       (in "show-card" w.story) "Selma is at the dry top of Reed Steps, watching the window."
       (in "sound-bell" w.story) "Selma is beside the Watch Window, ready to hear the bell."
       True "Selma is at the Watch Window."))
(setv story-type
 (connected-story "A Signal Across the Pond" green.id
  (+ "You are a visitor on " green.name ". At " (get hut.fields "address") ", June and Selma are trying to make a simple signal for walkers who want to ask about the pond. June is writing at the window; Selma wants to show where to wait without making anyone guess. The little bell is already there, but a sound is not the only way to ask for a turn.")
  "Help June and Selma try the view, then agree on a signal for visitors."
  {"rest-and-call" #("a-rest-and-a-question" "The first visitor sits down and takes a moment. Selma waits until the visitor is ready, then carries the question to June. The answer comes back with her, and nobody has to hurry to the window.")
   "show-card" #("hand-at-the-steps" "Selma raises her hand from the top step. June raises hers in reply. A walker stops between them, sees both hands and smiles before asking a question.")
   "sound-bell" #("one-tap-at-the-window" "Selma taps once and June looks up. They leave enough space beside the window for the next visitor to try it too.")}
  #((Beat "ask-june" "ask-june-about-turns" june.id
      "‘I keep looking up just as someone walks away,’ June says. ‘I don't want people to think the window is shut.’ Selma points toward the steps. ‘And I don't want anyone to come down the wet ones just to get your eye.’ You ask if they have tried a sign. ‘Not one we can both see,’ June says."
      "June wants a clear way for a visitor to ask for a turn." :pattern "ask ?thing about turns")
    (Beat "read-route" "read-hut-route" card.id
      (+ "The " (card.attribute "hue" "spring-morning") " route card hangs inside the hut. It shows the window and the top of the steps. Selma reads over your shoulder. ‘We can point to those two places without moving the card,’ she says. June agrees: ‘It belongs here for everyone who comes in.’")
      "The hut's route card identifies the window and the steps; it stays on its hook." :after #("ask-june") :pattern "read ?thing")
    (Beat "try-view" "try-step-view" marker.id
      "You stand by the marker at the dry top step. Selma stays by the window and holds one hand up. The hand is easy to see, but her pencil is not. ‘So a little mark on paper won't do from here,’ you call. ‘A whole hand will,’ she calls back. You make room for a walker coming past."
      "A raised hand can be seen from the marked top step." :after #("read-route") :pattern "try the view at ?thing")
    (Beat "hear-bell" "listen-to-bell" bell.id
      (+ "June taps the " (bell.attribute "base" "spring-morning") " bell once. Selma hears it from beside the window, though the reeds make a soft sound outside. ‘One tap is enough for me here,’ she says. June rests her hand beside the bell. ‘I'll keep it on its shelf, where people expect to find it.’")
      "One tap is audible beside the window; the bell remains at its shelf." :after #("try-view") :pattern "listen to ?thing")
    (Beat "ask-selma" "ask-selma-about-signal" selma.id
      "‘Would you rather watch from the step or wait here for the bell?’ you ask. Selma thinks for a moment. ‘Either would work, as long as the instructions say which. If I'm at the step I can greet people before they reach the hut. If I'm here, I can hear the bell and show them the window.’ June says, ‘Let's test one properly.’"
      "Selma offers to greet people at the steps or wait at the window." :after #("hear-bell") :pattern "ask ?thing about the signal")
    (Beat "visit-bench" "ask-about-bench" selma.id
      "Selma notices you looking at the bench. ‘It is a good place to wait if you don't want to stand at the window,’ she says. ‘But from there I can't see June's hand through the edge of the frame. Would you try it with me?’ You agree to meet her at the bench. June offers to stay by the window and be the visitor for once. ‘I'll do my best to be difficult,’ she says. Selma says, ‘You've been practicing.’"
      "Selma invites you to test whether the bench has a clear view of the window." :after #("ask-june") :reveal #(#(selma.id bench.id)) :pattern "ask ?thing about the bench")
    (Beat "bench-view" "test-bench-view" bench.id
      "You sit at the dry end of the log bench while Selma stands beside it. June raises her hand in the window. You see her fingers, then lose them when a visitor passes the doorway. Selma moves to the other end. ‘I can see her now, but I would have to lean past you.’ You swap places and get the same result. June lowers her hand. ‘I was being a very quiet difficult visitor,’ she says. You tell her she was excellent at it."
      "The bench is comfortable, but the doorway can hide a hand at the window." :after #("visit-bench") :pattern "test the view from ?thing")
    (Beat "bench-brush" "ask-about-brush" brush.id
      (+ "The bench brush is on its shelf. Its " (brush.attribute "base" "spring-morning") " handle is easy to see against the wall. Selma asks June whether she can use it. June comes over and brushes a few leaves off the seat herself, then puts it back. ‘It stays here so the next person can find it,’ she says. Selma sits without leaning over the damp patch. You notice that the clean end still faces away from the window.")
      "June cleared a seat and returned the hut's brush to its shelf; a clean seat does not fix the view." :after #("bench-view") :pattern "ask june about ?thing")
    (Beat "gauge-view" "check-gauge-view" gauge-marker.id
      (+ "From the " (gauge.attribute "ground" "spring-morning") " floor behind the gauge marker, you look back toward the window. The frame hides the bench altogether. Selma joins you and points out that a person reading the gauge should not have to watch the window at the same time. ‘We could use a signal for asking,’ she says, ‘and let the route card say where to go.’ You both return to June with that distinction: the signal is a request, not an order to leave the gauge.")
      "The marked gauge position is for reading the water; a signal should not make someone leave it." :after #("bench-brush") :reveal #(#(selma.id window.id)) :pattern "check the view from ?thing")
    (Beat "bench-report" "tell-june-bench-result" june.id
      "‘The bench is a good place to rest,’ you tell June, ‘but it is not a reliable place to watch the window.’ Selma adds that someone at the gauge may be busy reading the water. June draws a small gap between two marks on her scrap paper. ‘Then I won't write that everyone must watch me. We'll say how to ask when they're ready.’ She folds the scrap away and asks you to try the two signals before choosing."
      "June agrees that visitors can rest or read the gauge without watching the window." :after #("gauge-view") :pattern "tell ?thing about the bench test")
    (Beat "rest-and-call" "arrange-bench-help" selma.id
      "‘What if someone needs the bench and doesn't want to shout?’ you ask. Selma sits at the clean end. ‘They can tell me when they're ready. I'll walk to June and bring the answer back.’ June tries being the visitor again. She asks where to see the water. Selma walks to the window, asks you the same question, and returns with your answer: the indoor gauge is marked on the route card. June nods. ‘I didn't have to watch you or get up before I was ready.’ Selma leaves a little note beside the seat saying ASK ME WHEN YOU'RE READY. They agree Selma will stay while the morning walk is busy; after that the note comes down, so it won't promise help from an empty seat."
      "Selma stays by the bench for the busy morning, carrying questions to June when asked." :after #("bench-report") :group "signal" :reveal #(#(selma.id bench.id) #(note bench.id)) :pattern "arrange bench help with ?thing")
    (Beat "june-remembers" "ask-june-about-visitors" june.id
      "‘Did people always use the bell?’ you ask. June smiles. ‘A boy once rang it through a whole story about a heron. I heard every word except the story. Now I ask for one tap, and then I listen.’ Selma says, ‘That boy still comes by. He tells the stories without the bell now.’ June says she is glad he does."
      "June remembers a visitor whose story taught her to ask for one tap, then listen." :after #("ask-june") :pattern "ask ?thing about visitors")
    (Beat "show-card" "make-hand-signal" june.id
      "You write RAISE YOUR HAND on a separate card and draw a large hand below it. June puts it on a board by the window, leaving the route card on its hook. Selma goes to the dry top step and raises her hand. June sees it and replies. ‘I can see yours too,’ Selma calls. The two of them take turns being the visitor."
      "A separate card explains the hand signal; Selma watches from the top step." :after #("ask-selma") :group "signal" :reveal #(#(note board) #(selma.id steps.id)) :pattern "agree on a hand signal with ?thing")
    (Beat "sound-bell" "make-bell-signal" june.id
      "You write ONE TAP PLEASE on a small folded card. June sets it beside the bell and asks Selma to stand where a visitor would wait. Selma taps once. June looks up and says, ‘You're next.’ ‘Good,’ Selma says. ‘Now I'll be here to show the next person.’ The route card stays on its hook for people looking for the steps."
      "A folded note asks for one tap; Selma waits by the window." :after #("ask-selma") :group "signal" :reveal #(#(fold window.id)) :pattern "agree on a bell signal with ?thing"))
  :rooms [green.id hut.id window.id steps.id bench.id gauge.id] :cast {june.id window.id selma.id window.id}
  :props {card.id None bell.id None marker.id None brush.id None gauge-marker.id None board window.id note None fold None}
  :local {board (Entity "feature" "the window board" #("board") "A small board faces the window.")
          note (Entity "item" "the hand signal card" #("signal card") "A large hand shows what to do.")
          fold (Entity "item" "the bell note" #("bell note") "The folded note asks for one tap.")}
  :fixtures [card.id bell.id marker.id brush.id gauge-marker.id note fold] :open-holders {board "on"}
  :aliases {june.id #("june") selma.id #("selma") card.id #("route card") bell.id #("bell") marker.id #("steps marker") brush.id #("bench brush") gauge-marker.id #("gauge marker")}
  :details {green.id (+ green.name " leads to the public hut at " (get hut.fields "address") ".")
            hut.id "The route card hangs inside the public shelter." window.id "June is writing beside the little bell." steps.id "The marker is beside the dry top step."}
  :answers {"what is the signal" signal-answer "where is selma" place-answer
            "where is the route card" (fn [w] (at-item w card.id))
            "where is the bell" (fn [w] (at-item w bell.id))
            "what did the bench test show" (fn [w] (if (in "bench-report" w.story) "The bench offers a rest, but the doorway can hide a hand at the window." "The bench test has not been reported to June."))} :village v))
(setv entry-room green.id anchor-facts #( "pond-watch-hut" "pond-watch-hut-kit-route-card" "pond-watch-hut-watch-window-desk-bell" "pond-watch-hut-reed-steps-location-marker" "pond-watch-hut-log-bench-bench-brush" "pond-watch-hut-water-gauge-location-marker" "june-cope"))
(setv walkthroughs {"rest-and-call" #("Go to Pond Watch Hut." "Go to Watch Window." "Ask June Cope about turns." "Ask Selma Kaur about the bench." "Go to Pond Watch Hut." "Go to Log Bench." "Test the view from Log Bench." "Ask june about Log Bench bench brush." "Go to Pond Watch Hut." "Go to Water Gauge." "Check the view from Water Gauge location marker." "Go to Pond Watch Hut." "Go to Watch Window." "Tell June Cope about the bench test." "Arrange bench help with Selma Kaur.")
                    "show-card" #("Go to Pond Watch Hut." "Go to Watch Window." "Ask June Cope about turns." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Reed Steps." "Try the view at Reed Steps location marker." "Go to Pond Watch Hut." "Go to Watch Window." "Listen to Watch Window desk bell." "Ask Selma Kaur about the signal." "Agree on a hand signal with June Cope.")
                    "sound-bell" #("Go to Pond Watch Hut." "Go to Watch Window." "Ask June Cope about turns." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Reed Steps." "Try the view at Reed Steps location marker." "Go to Pond Watch Hut." "Go to Watch Window." "Listen to Watch Window desk bell." "Ask Selma Kaur about the signal." "Agree on a bell signal with June Cope.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
