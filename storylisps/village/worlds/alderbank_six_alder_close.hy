"A small game outside 6 Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      nora (v.fact "nora-vale"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (get mina.fields "pronouns") "she"))
(assert (= (mina.one "parent") salim.id))
(assert (in nora.id (salim.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("six-alder-close" "alder-close" "mina-dari"
                     "salim-dari" "nora-vale")
      tray "mina-dots-tray"
      clue "mina-dots-clue"
      blue "mina-dots-blue-counter"
      red "mina-dots-red-counter"
      patch "mina-dots-near-patch"
      line "mina-dots-chalk-line"
      end "mina-dots-finish"
      pebble "mina-dots-pebble")

(defn pieces [w]
  (+ (at-item w blue) " " (at-item w red) " " (at-item w clue)))

(defn clue-state [w]
  (cond
    (in "fold-clue" w.story)
      "Mina has the folded card. Earlier, you saw two blue dots and a short line on its face; you can't see that face now."
    (in "read-clue" w.story)
      "The card is face up on the tray. Its two blue dots and short line are still visible."
    (in "show-clue" w.story)
      "The card is face up on the tray, but you haven't looked closely at its marks yet."
    True
      "Mina has a folded card. Its marked face isn't visible."))

(defn trial-state [w]
  (cond
    (in "try-course" w.story)
      "Mina pushed the blue counter herself. It met the red counter, which Salim had placed in its way."
    (in "salim-hurries" w.story)
      "Salim has put the red counter on the line. Mina hasn't tried the course yet."
    True
      "Mina hasn't tried her course yet."))

(defn plan-state [w]
  (cond
    (in "line-finish" w.story)
      "Mina played the long line and left the blue counter at its far end."
    (in "tray-finish" w.story)
      "Mina played on the tray and left the blue counter there."
    (in "line-play" w.story)
      "Mina pushed the blue counter along the line to its far end."
    (in "tray-play" w.story)
      "Mina tried her small game on the tray and left the counter there."
    (in "choose-line" w.story)
      "Mina chose the long line. The choice itself didn't move the blue counter."
    (in "choose-tray" w.story)
      "Mina chose the tray game. The choice itself didn't move the blue counter."
    (in "compare-courses" w.story)
      "Mina is thinking about the long line and the tray. She hasn't chosen either."
    True
      "Mina hasn't chosen a course."))

(defn salim-state [w]
  (cond
    (in "try-course" w.story)
      "Salim saw that the counter he set on the line stopped Mina's first push. He has offered to let her direct the next move."
    (in "salim-hurries" w.story)
      "Salim has set a counter on the line, but Mina hasn't tested it."
    True
      "Salim hasn't moved a counter into Mina's course."))

(defn pebble-state [w]
  (if (in "place-pebble" w.story)
      "The small pebble is at the far end of the chalk line."
      "The small pebble is on the tray."))

(setv story-type
  (connected-story
    "Mina and the Two Blue Dots"
    street.id
    "A counter clicks across a tray outside 6 Alder Close. Mina catches it with one finger before it reaches the edge. ‘I made a game,’ she says, ‘and I want to play it myself.’ Salim is already reaching for the other counter. Nora stops on the paved street, curious. Mina keeps a folded card close to her chest."
    "Help Mina test her game, then let her choose where to play it."
    {"line-finish" #("long-line" "The blue counter rests at the far end of Mina's chalk line.")
     "tray-finish" #("tray-game" "The blue counter rests on the tray after Mina's small game.")}
    #(
      (Beat "greet-mina" "hear-game" mina.id
        "Mina steadies the tray on the low pavement beside the house. A blue counter, a red counter and a small pebble sit on it. ‘The card tells me where to start,’ she says. ‘I drew the marks myself.’ She wants to make the counter move without anyone taking her hand. Nora smiles. ‘I'll watch, if you want a watcher.’"
        "Mina wants to try her own counter game."
        :pattern "hear the game from ?thing")

      (Beat "show-clue" "show-marks" mina.id
        "Mina opens her folded card and sets it face up on the tray. The breeze lifts one corner, so she holds that corner with a fingertip. ‘You can see it for a moment,’ she says. ‘Then I want it folded again. It's my clue, not a sign for everybody.’ Salim keeps his hand above the counters and waits."
        "Mina opened her clue on the tray."
        :after #("greet-mina")
        :reveal #(#(clue tray))
        :pattern "ask ?thing to show the marks")

      (Beat "read-clue" "study-marks" clue
        "Two blue dots sit beside a short line. The dots are not quite the same size, and the line bends at one end. Mina points without covering them. ‘Two touches, then a push,’ she says. She taps the tray twice to show what she means. The card stays open while you have this chance to study her drawing."
        "The clue shows two dots and a short line."
        :after #("show-clue")
        :pattern "study the marks on ?thing")

      (Beat "fold-clue" "fold-marks" mina.id
        "Mina folds the card with the marks inside and takes it back. She slips it into her pocket, leaving the counters and pebble visible on the tray. ‘Now I can remember it,’ she says. Nora turns her head away as the card closes. ‘I saw enough,’ she says, ‘and I won't need to see it again to watch you play.’"
        "Mina put the clue away after showing it."
        :after #("read-clue")
        :reveal #(#(clue mina.id))
        :pattern "ask ?thing to fold the clue")

      (Beat "salim-hurries" "offer-shortcut" salim.id
        "Salim sees the chalk line beside the tray and puts the red counter halfway along it. ‘There. A place to aim for,’ he says, pleased with the quick idea. Mina's mouth opens, but she waits. The red counter sits across the narrow line. Salim has mistaken a path for a place where he should set a target."
        "Salim put the red counter in Mina's path."
        :after #("fold-clue")
        :reveal #(#(red line))
        :pattern "offer a shortcut through ?thing")

      (Beat "try-course" "watch-first-push" mina.id
        "Mina taps the blue counter twice and pushes it from the tray toward the line. It reaches the near patch, then bumps the red counter instead of passing along the chalk. Her push moved the blue counter, but the course didn't work. ‘I can do the pushing,’ she says. ‘I didn't want that one in front.’ Salim pulls his hand back."
        "Mina pushed the blue counter, but the red counter stopped it."
        :after #("salim-hurries")
        :reveal #(#(blue patch))
        :pattern "watch the first push with ?thing")

      (Beat "clear-line" "lift-red" red
        "At Mina's request, you lift the red counter from the chalk line and set it on the tray. The chalk beneath it is intact. The blue counter remains on the near patch, where Mina's push left it. ‘Thank you,’ she says. ‘I can tell you where I want things. Then I want to try the pushing myself.’"
        "The visitor moved the red counter from the line to the tray."
        :after #("try-course")
        :reveal #(#(red tray))
        :pattern "lift ?thing clear of the line")

      (Beat "compare-courses" "compare-games" mina.id
        "Mina studies the long chalk line, then the flat tray. ‘I could push all the way along there,’ she says. ‘Or I could play a smaller game on the tray and keep the counters close.’ Nora likes the long line because she can watch the counter travel. Salim likes the tray because it won't roll away. Mina hasn't chosen yet."
        "Mina considered two places to play."
        :after #("clear-line")
        :pattern "compare the games with ?thing")

      (Beat "choose-line" "choose-long" mina.id
        "Mina points along the chalk. ‘The long one. I want to see how far my push goes.’ Nora steps back from the far end so Mina can see it. Salim leaves the red counter on the tray. Mina's pointing hasn't moved the blue counter; it is still on the near patch, waiting for her to say where it should start."
        "Mina chose the long line without moving the blue counter."
        :after #("compare-courses") :group "course-choice"
        :pattern "choose the long line with ?thing")

      (Beat "set-line" "set-blue-line" blue
        "Mina points to the beginning of the chalk line. You slide the blue counter from the near patch to that place. It makes a little dry sound on the pavement and stops under her finger. The far end is clear, and the red counter is still on the tray. ‘That's my start,’ Mina says. ‘Please let me do the next part.’"
        "The visitor moved the blue counter to the start of the line."
        :after #("choose-line")
        :reveal #(#(blue line))
        :pattern "slide ?thing to the line")

      (Beat "line-play" "play-long" mina.id
        "Mina taps the blue counter twice. She pushes; it travels along the chalk, slows, and stops at the far end. Her fingertip follows it for only the first part. ‘I did it!’ she says, louder than before. Salim starts to reach for the counter, then stops himself. Nora grins at Mina rather than moving it back."
        "Mina pushed the blue counter to the far end."
        :after #("set-line")
        :reveal #(#(blue end))
        :pattern "watch the long game with ?thing")

      (Beat "line-finish" "leave-long" mina.id
        "Mina walks to the far end and crouches beside the counter. ‘It went farther than my hand,’ she says. She leaves it where it stopped, with the chalk line between it and the tray. Salim asks whether she wants another turn. ‘Soon,’ she says. ‘First I want to look at where it finished.’ Nora waits beside him."
        "Mina left the blue counter at the far end of the line."
        :after #("line-play")
        :pattern "finish the long game with ?thing")

      (Beat "choose-tray" "choose-small" mina.id
        "Mina touches the edge of the tray. ‘The small game. I want the counter close enough to try again without walking after it.’ Salim nods, but keeps his hands to himself. Nora crouches where she can see the tray. The choice hasn't moved the blue counter: it remains on the near patch until Mina asks for a start."
        "Mina chose the tray without moving the blue counter."
        :after #("compare-courses") :group "course-choice"
        :pattern "choose the tray game with ?thing")

      (Beat "set-tray" "set-blue-tray" blue
        "Mina points to a clear part of the tray. You slide the blue counter from the near patch onto it, leaving space between the blue and red counters. The tray gives a small wooden clack. Mina checks the space with her finger. ‘There. I can reach both sides,’ she says. Salim holds the tray steady at its edge."
        "The visitor moved the blue counter onto the tray."
        :after #("choose-tray")
        :reveal #(#(blue tray))
        :pattern "slide ?thing to the tray")

      (Beat "tray-play" "play-small" mina.id
        "Mina taps the blue counter twice and gives it a short push across the tray. It stops before the other edge. She draws it back with one finger and tries again, making a softer click. ‘I can get it back myself here,’ she says. Salim keeps the tray steady but doesn't touch either counter. Nora watches the second push."
        "Mina played on the tray and left the blue counter there."
        :after #("set-tray")
        :pattern "watch the tray game with ?thing")

      (Beat "tray-finish" "leave-small" mina.id
        "Mina leaves the blue counter on the tray beside the red one. She puts her hands in her lap for a moment and looks from one to the other. ‘Next time the red one can be the start,’ she says. Nora asks if she may watch again. ‘Yes,’ says Mina, ‘but I get to make up what happens.’"
        "Mina left both counters on the tray."
        :after #("tray-play")
        :pattern "finish the tray game with ?thing")

      (Beat "ask-secret" "hear-secret" mina.id
        "‘If everybody can see the clue all the time, they start telling me what to do,’ Mina says. She pats the pocket holding her folded card. ‘I wanted you to see my drawing, though. The little dots took me a long time.’ She smiles at the bent line. ‘That part was meant to be straight, but I like it now.’"
        "Mina explained why she folded her clue."
        :after #("fold-clue")
        :pattern "hear the secret from ?thing")

      (Beat "ask-nora" "hear-watcher" nora.id
        "Nora points to a place on the pavement where she can see the tray without standing over it. ‘I like watching games,’ she says, ‘but sometimes I want to tell people the answer before they ask.’ She folds her hands behind her back. ‘Today I'll try watching first.’ Mina gives her a quick smile and keeps her place beside the tray."
        "Nora wants to watch without giving Mina an answer."
        :after #("greet-mina")
        :pattern "hear the watcher from ?thing")

      (Beat "ask-salim" "hear-mistake" salim.id
        "‘I thought the red one was a target,’ Salim says. ‘I didn't ask before I put it down.’ He traces the air above the place where Mina's blue counter met it. ‘Her hand did what she wanted. My idea was in the way.’ He looks at Mina. ‘You can tell me if you want help with the next start.’"
        "Salim understood what stopped Mina's first push."
        :after #("try-course")
        :pattern "hear the mistake from ?thing")

      (Beat "ask-push" "hear-push" mina.id
        "Mina holds up her pushing finger. ‘It moved when I pushed it,’ she says. ‘I want to do that bit again.’ She does not claim that the first course worked: the red counter stopped her blue one. ‘If someone helps me set the start, that's different from someone pushing it for me.’ Salim listens without reaching for her hand."
        "Mina described the part of the game she wants to do herself."
        :after #("try-course")
        :pattern "hear about the push from ?thing")

      (Beat "place-pebble" "mark-far-end" pebble
        "Mina asks for the little pebble to mark the far end of the chalk line. You carry it from the tray and set it beside the end, leaving room for a counter. ‘Now I can see the end from here,’ she says. Nora looks down the line and nods. The pebble marks a place; it doesn't move either counter."
        "The visitor placed the pebble beside the far end."
        :after #("clear-line")
        :reveal #(#(pebble end))
        :pattern "mark the far end with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mina.id street.id salim.id street.id nora.id street.id}
    :props {tray street.id clue mina.id blue tray red tray
            patch street.id line street.id end street.id pebble tray}
    :local {
      tray (Entity "feature" "the wooden tray" #("tray")
        "A small wooden tray rests on the pavement.")
      clue (Entity "feature" "the clue card" #("clue" "card")
        "The open card shows two blue dots beside a short line.")
      blue (Entity "feature" "the blue counter" #("blue counter")
        "A small blue counter for Mina's game.")
      red (Entity "feature" "the red counter" #("red counter")
        "A small red counter for Mina's game.")
      patch (Entity "feature" "the near patch" #("near patch" "patch")
        "A patch of pavement beside the beginning of the chalk line.")
      line (Entity "feature" "the chalk line" #("chalk line" "line")
        "A long chalk line leads across the pavement from the near patch.")
      end (Entity "feature" "the far end" #("far end")
        "The far end of the chalk line, clear enough for a counter.")
      pebble (Entity "feature" "the small pebble" #("pebble")
        "A small pebble that can mark a place in the game.")
    }
    :fixtures [tray clue blue red patch line end pebble]
    :open-holders {tray "on" patch "on" line "on" end "on"}
    :aliases {mina.id #("mina") salim.id #("salim") nora.id #("nora")}
    :answers {
      "where are the game pieces" pieces
      "what does the clue show" clue-state
      "what did mina try" trial-state
      "what is minas plan" plan-state
      "what did salim learn" salim-state
      "where is the pebble" pebble-state
    }
    :village v))

(setv q "where are the game pieces"
      common #("hear the game from mina"
               q
               "ask mina to show the marks"
               q
               "study the marks on clue card"
               "ask mina to fold the clue"
               q
               "offer a shortcut through salim"
               q
               "watch the first push with mina"
               q
               "lift red counter clear of the line"
               q
               "compare the games with mina")
      long-path #("choose the long line with mina"
                  q
                  "slide blue counter to the line"
                  q
                  "watch the long game with mina"
                  q
                  "finish the long game with mina")
      tray-path #("choose the tray game with mina"
                  q
                  "slide blue counter to the tray"
                  q
                  "watch the tray game with mina"
                  q
                  "finish the tray game with mina")
      extra #("hear the secret from mina"
              "hear the watcher from nora"
              "hear the mistake from salim"
              "hear about the push from mina"
              "mark the far end with pebble"))

(setv walkthroughs
  {"line-finish" (+ common long-path)
   "tray-finish" (+ common tray-path)})

(setv optional-walkthroughs
  {"line-finish" (+ common extra long-path)
   "tray-finish" (+ common extra tray-path)})
