"A wind lesson at the pavilion: who gets to decide what the kite does?"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      pavilion (village.fact "kite-field-pavilion")
      bench (village.fact "kite-field-pavilion-string-bench")
      brush (village.fact "kite-field-pavilion-string-bench-bench-brush")
      post (village.fact "kite-field-pavilion-wind-post")
      marker (village.fact "kite-field-pavilion-wind-post-location-marker")
      danny (village.one pavilion.id "stewards")
      oona (village.fact "oona-bell")
      lee (village.fact "lee-bell")
      rise (village.one pavilion.id "street")
      kite "lesson-kite" line "lesson-line" card "wind-card")
(assert (pavilion.allowed? "manage" danny.id))
(assert (brush.allowed? "shift" danny.id))
(assert (marker.allowed? "shift" danny.id))
(assert (= (get (village.initial-placement brush.id) 0) bench.id))
(assert (= (get (village.initial-placement marker.id) 0) post.id))
(assert (in oona.id (danny.targets "child")))
(assert (in lee.id (oona.targets "sibling")))

(defn lesson-answer [w]
  (cond (in "shared-flight" w.story) "Lee and Oona flew one kite together, taking turns at the line."
        (in "two-tests" w.story) "Oona tested a short line first; Lee will try the long line after her."
        (in "heard-choice" w.story) "Both children have proposed a way to try the wind. Danny is waiting for their choice."
        True "The wind lesson has not yet been agreed."))
(defn practice-answer [w]
  (cond (in "practiced-passing" w.story)
          "Lee and Oona practiced passing the line at the bench. Oona chose the word ready as their signal."
        (in "tested-knot" w.story)
          "The children tested the knot, but have not practiced passing the line."
        (in "examined-bench" w.story)
          "Danny cleared the bench so the children can inspect the line."
        True "The children have not prepared a practice at the bench."))
(defn promise-answer [w]
  (cond (in "recorded-promise" w.story)
          "The card names the signal and says Danny will watch for both children to have a turn."
        (in "practiced-passing" w.story)
          "Oona chose ready as a signal; nobody has written the promise on the card yet."
        True "There is no written promise about turns yet."))
(defn line-answer [w]
  (cond (in "shared-flight" w.story) "The line is with both children at the field."
        (in "two-tests" w.story) "The short line is with Oona; the long part is still wound at the bench."
        (in "tested-wind" w.story) "The line is wound on the bench after the wind test."
        True "Danny has kept the line by the bench."))
(defn card-answer [w]
  (cond (in "shared-flight" w.story) "The card records the shared flight and both children's turns."
        (in "two-tests" w.story) "The card records Oona's short test and leaves space for Lee's longer one."
        (in "tested-wind" w.story) "The card shows the direction of the wind, but has no flight result yet."
        True "The card is blank."))
(setv story-type
  (connected-story "A Line in the Wind" pavilion.id
    "You are Lee Bell. Danny is preparing a kite lesson at the pavilion. Your sister Oona has a kite she wants to fly by herself; you want to see how high it will go. The wind keeps pulling at the loose end of the line, and Dad has asked you both to decide what to try before anyone runs."
    "Hear both plans, test the wind, and agree on a flight."
    {"shared-flight" #("shared-flight" "The kite rises steadily while Lee and Oona trade the line. They have one shared flight to remember, and neither has had a separate test today.")
     "two-tests" #("two-tests" "Oona makes the first short test. Lee's longer turn is saved for later, when Danny can watch again.")}
    #((Beat "oona-memory" "ask-memory" oona.id
        "You ask Oona why she wants a short line. She holds her hands a little way apart. ‘Last time the kite went so far away that everyone watched it and nobody heard me say I wanted a turn.’ You say, ‘I'll listen this time.’ She looks at the tail and smiles. ‘Good. I like the bit when it first lifts best.’"
        "Oona remembered being left out of an earlier flight, and Lee promised to listen." :pattern "ask ?thing about last time")
      (Beat "danny-memory" "ask-lesson" danny.id
        "‘Did you always know how to fly one?’ you ask. Danny laughs. ‘I once tied mine to a fence and went home for lunch. By the time I came back, the fence was flying better than the kite.’ He checks the knot with you. ‘I'd rather you learn what the line tells your hand than just watch me do it.’"
        "Danny wants the children to feel the line for themselves." :pattern "ask ?thing about learning")
      (Beat "heard-danny" "ask-wind" danny.id
        "You ask, ‘Is it too windy?’ Danny holds the line against his sleeve. ‘Not too windy for a small test. Too windy for me to guess what either of you wants.’ He points to the covered Wind Post. ‘Check it with Oona, then come back and tell me what you found.’"
        "Danny asked the children to check the wind together." :pattern "ask ?thing about the wind")
      (Beat "heard-oona" "ask-plan" oona.id
        "‘I want to feel it pull before it goes so high I can't see it,’ Oona says. You say you had hoped to let out the whole line. ‘Then please don't start with all of it,’ she says. ‘We can test a little first.’ You agree to ask Danny to keep the kite still while you look."
        "Oona wants to feel a short line before Lee tries a longer flight." :after #("heard-danny") :pattern "ask ?thing about her plan")
      (Beat "tested-wind" "test-wind" post.id
        (+ "At the " (marker.attribute "base" "autumn-afternoon") " marker you hold a loose end of line above your hand. It lifts towards the open side and then drops. Oona turns the card in the same direction. ‘It isn't pulling all the time,’ she says. You draw an arrow and tell Danny to keep hold of the kite until you are ready.")
        "The children tested the wind and drew its direction on the card." :after #("heard-oona") :pattern "test the wind at ?thing" :reveal #(#(card bench.id) #(line bench.id)))
      (Beat "heard-choice" "discuss-flight" danny.id
        "You show Danny the arrow. ‘We could hold the line together and swap hands,’ you say. Oona pulls a face. ‘Or I could try the short bit myself first, and Lee could have a longer turn later.’ Danny asks, ‘Would you both accept either plan?’ You look at one another. ‘Yes,’ says Oona. ‘But write down whose turn comes next.’"
        "Danny heard both plans and the children agreed either would be fair." :after #("tested-wind") :pattern "discuss the flight with ?thing")
      (Beat "examined-bench" "prepare-bench" danny.id
        "You ask Danny if there is somewhere to practice before the kite lifts. He looks at the String Bench. A little dirt and a loose bit of string lie across the seat. He reaches for the bench brush himself. ‘This belongs here, and I can shift it,’ he says. He sweeps the seat and puts the brush back where he found it. Oona gathers the loose string into a coil. ‘Can we use the seat to pretend the kite is pulling?’ she asks. Danny nods. ‘As long as the real kite stays on the floor until you're ready.’ You follow them to the bench."
        "Danny used the pavilion brush and put it back; the bench is clear for practice." :after #("heard-choice") :pattern "ask ?thing to prepare the bench")
      (Beat "tested-knot" "test-knot" bench.id
        "The line lies along the clean bench. You take the near end; Oona holds the other. Danny asks you to pull slowly rather than jerk. The knot holds, but the coil rolls toward the edge. Oona catches it before it falls. ‘If I hold this part, I can feel the pull without losing the rest,’ she says. You try her way and find that a hand on the coil leaves the running end free. Danny asks you to show him once more. This time neither end falls off the bench."
        "The children tested the knot and learned to steady the coil." :after #("examined-bench") :pattern "test the knot at ?thing")
      (Beat "practiced-passing" "practice-pass" oona.id
        "You bring the coil back to Oona. ‘I can count to five and give it to you,’ you say. She takes the end and shakes her head. ‘What if I'm still finding my grip when you get to five?’ You try again. This time you wait until she says ‘ready,’ and only then open your hand. She passes it back the same way. Danny gives the line a gentle tug while you practice, so you can tell when the other person has it. ‘Ready is better than a number,’ Oona says. You agree."
        "Oona chose ready as the signal for passing the line; both children practiced it." :after #("tested-knot") :pattern "practice passing with ?thing")
      (Beat "checked-tail" "check-tail" kite
        "The tail has folded under one corner of the kite. Oona draws it out along the floor, counting its little cloth ties as she goes. One tie catches on another. You hold the frame while she frees it; pulling the whole tail would only tighten the tangle. Danny asks whether it will drag when the kite rises. Oona holds it up, and the loose end hangs clear. ‘I can see which way it's pointing now,’ she says. You agree to watch the tail as well as the line."
        "Oona freed the kite's tail so both children can see its direction." :after #("heard-choice") :pattern "check the tail on ?thing")
      (Beat "checked-signal" "ask-signal" oona.id
        "You ask Oona what she would do if the pull became too strong. She opens her hand and then closes it again. ‘I'd say stop, but I might be looking up at the kite.’ You agree to listen for the word as well as watch her hand. Danny tries a quiet ‘stop’ from beside the bench, and you both turn toward him. He says there is no prize for keeping a kite in the air longer than either person wants. Oona tries the word herself and you lower your hands at once."
        "The children practiced stopping on Oona's spoken signal." :after #("heard-choice") :pattern "ask ?thing about stopping")
      (Beat "recorded-promise" "record-promise" danny.id
        "You tell Danny about the word. He starts to write ONLY PASS ON READY, but Oona asks him to add something. ‘If I do the short one, Lee still gets a turn later. I don't want us to forget just because mine went first.’ Danny writes both names and leaves a space beside each. You add a small arrow to the wind card. Danny reads the promise back, including your name, and puts the card where you can both reach it. The writing is a reminder, not a choice of flight: that still belongs to the two of you."
        "The wind card records the ready signal and Danny's promise to watch both children's turns." :after #("practiced-passing") :pattern "record the promise with ?thing")
      (Beat "shared-flight" "share-line" oona.id
        "You offer Oona the first hold and keep your hand below hers. ‘Tell me when you're ready,’ you say. ‘Now,’ she says, and you let the kite rise. When the line pulls, she passes it to you; you pass it back when she is ready. Danny writes both names on the card. The kite stays low enough for you both to see its tail."
        "Oona and Lee shared one flight and recorded both turns." :after #("heard-choice") :group "flight" :pattern "share the line with ?thing" :reveal #(#(line oona.id) #(kite oona.id)))
      (Beat "two-tests" "short-test" oona.id
        "‘You first, with the short line,’ you say. Oona takes it while Danny holds the rest wound on the bench. She walks until the kite lifts, stops, and laughs when it dips towards her. ‘I felt that!’ she says. You mark her test on the card and leave a blank line for yours. Danny promises to watch your longer turn after the next lesson."
        "Oona made a short test; Lee's longer test is recorded for later." :after #("heard-choice") :group "flight" :pattern "offer the short test to ?thing" :reveal #(#(line oona.id) #(kite oona.id))))
    :rooms [pavilion.id rise.id post.id bench.id]
    :cast {danny.id pavilion.id oona.id pavilion.id}
    :props {marker.id None brush.id None kite pavilion.id line pavilion.id card pavilion.id}
    :local {kite (Entity "feature" "the lesson kite" #("kite") "A small kite with a long tail.")
            line (Entity "feature" "the kite line" #("line") "The line is wound for a short test.")
            card (Entity "feature" "the wind card" #("card") "There is space for a direction and two results.")}
    :fixtures [marker.id brush.id kite line card]
    :aliases {danny.id #("danny") oona.id #("oona") post.id #("wind post") bench.id #("bench")}
    :answers {"what happened to the lesson" lesson-answer "where is the line" line-answer "what is on the card" card-answer "what did we practice" practice-answer "what promise is written" promise-answer}
    :village village))
(setv entry-room pavilion.id
      anchor-facts #( "kite-field-pavilion" "kite-field-pavilion-string-bench" "kite-field-pavilion-string-bench-bench-brush" "kite-field-pavilion-wind-post" "kite-field-pavilion-wind-post-location-marker" "danny-bell" "oona-bell" "lee-bell")
      walkthroughs {"shared-flight" #("ask danny about the wind" "ask oona about her plan" "go to wind post" "test the wind at wind post" "go to kite field pavilion" "discuss the flight with danny" "share the line with oona")
                    "two-tests" #("ask danny about the wind" "ask oona about her plan" "go to wind post" "test the wind at wind post" "go to kite field pavilion" "discuss the flight with danny" "offer the short test to oona")})
(setv optional-walkthroughs
  {"shared-flight" #("ask danny about the wind" "ask oona about her plan" "go to wind post" "test the wind at wind post" "go to kite field pavilion" "discuss the flight with danny" "ask danny to prepare the bench" "go to string bench" "test the knot at bench" "go to kite field pavilion" "practice passing with oona" "record the promise with danny" "share the line with oona")
   "two-tests" #("ask danny about the wind" "ask oona about her plan" "go to wind post" "test the wind at wind post" "go to kite field pavilion" "discuss the flight with danny" "ask danny to prepare the bench" "go to string bench" "test the knot at bench" "go to kite field pavilion" "practice passing with oona" "record the promise with danny" "offer the short test to oona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
