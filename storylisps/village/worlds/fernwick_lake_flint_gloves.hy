"A drawing on Cress Lane finds two surprising ways to go."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "lake-flint-gloves")
      lake (v.fact "lake-flint")
      sam (v.fact "sam-flint")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      library (v.fact "cress-steps-library")
      patch "flint-drawing-patch"
      ledge "flint-drawing-ledge"
      board "flint-drawing-board"
      sheet "flint-drawing-sheet"
      pebble "flint-drawing-pebble"
      ring "flint-drawing-ring")

(assert (and (= (gloves.one "owner") lake.id)
             (gloves.allowed? "shift" lake.id)
             (= (gloves.attribute "base") "wool")))
(assert (and (= (get lake.fields "pronouns") "they")
             (= (get sam.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (get library.fields "access") "public")
             (= (library.one "street") lane.id)))
(assert (in "school-brae" (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("lake-flint-gloves" "lake-flint" "sam-flint"
                     "fernwick-23-cress-lane" "cress-lane"
                     "cress-steps-library"))

(defn sheet-place [w]
  (at-item w sheet))

(defn glove-place [w]
  (at-item w gloves.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn promise-state [w]
  (if (in "promise" w.story)
    "Sam promised to ask Lake before moving Lake's gloves. Sam has not moved them."
    "You haven't heard Sam's promise yet."))

(defn choice-state [w]
  (cond
    (in "map-choice" w.story)
      "Lake chose a drawing to put on the board. The choice itself didn't move the sheet."
    (in "game-choice" w.story)
      "Lake chose a pebble game on the ground. The choice itself didn't move the sheet."
    True "Lake hasn't chosen between the drawing and the game."))

(defn line-state [w]
  (cond
    (in "draw-route" w.story)
      "The old loop is still there. You added an arrow to show where the imagined route starts."
    (in "play-pebble" w.story)
      "The old loop is still there. Lake used it to send the pebble toward the ring."
    (in "test-line" w.story)
      "The pebble has tested the line. It came back to the place where it started."
    (in "wrong-turn" w.story)
      "Sam followed the line and found that it loops back instead of reaching the library."
    True "Lake's dark line has an arrow and a loop. No one has tested it yet."))

(defn glove-plan [w]
  (cond
    (in "set-gloves" w.story)
      "Lake put their gloves on the display board so their fingers could draw."
    (in "warm-hands" w.story)
      "Lake put their gloves on for the ground game."
    (in "promise" w.story)
      "Lake wants to decide what happens to their gloves. They haven't set them on the board or put them on."
    True "Lake is holding their gloves."))

(setv story-type
 (connected-story
  "Lake's Arrow Comes Home"
  lane.id
  "A sheet of paper slides across Cress Lane and stops against a pebble. Lake Flint stands with a pencil in one hand and brown gloves in the other. Sam reaches for the paper, then stops as Lake calls, ‘My arrow came back!’ A dark line on the sheet curls toward its own beginning. A low drawing ledge and a display board stand nearby; Sam brought them outside for Lake."
  "Catch the drawing and help Lake make something of its unexpected turn."
  {"map-end" #("loop-on-display"
                "The drawing stays on the board, with Lake's gloves beside it. The loop is easy to see from the lane.")
   "game-end" #("loop-on-the-ground"
                 "The drawing stays on the ground beside the ring. Lake wears their gloves, and the pebble rests inside the ring.")}
  #(
   (Beat "listen" "listen-to-lake" lake.id
    "Lake holds up the pencil. ‘It was going to be a way to the library. Then my hand went round, and now it comes back to me.’ They laugh, but keep their eyes on the paper. Sam's boot is close to the edge, not on it. ‘I thought that was the library at the end,’ Sam says. ‘Maybe I should have looked longer.’"
    "Lake noticed that their line came back."
    :pattern "listen to ?thing about the arrow")

   (Beat "catch-sheet" "catch-sheet" sheet
    "You catch the corner before the sheet can slide any farther. Lake points to the low ledge. ‘There, please. I can reach it there.’ You lift the sheet onto the ledge and smooth it with your palm. The dark arrow points into a line that bends almost all the way around. Lake leans close, still holding the gloves."
    "You moved the sheet from the patch to the ledge."
    :after #("listen") :reveal #(#(sheet ledge))
    :pattern "catch ?thing by the corner")

   (Beat "arrow-story" "ask-arrow" lake.id
    "‘I wanted the arrow to go out,’ Lake says, tracing the air above the paper without touching it. ‘My pencil went round the pebble I drew. I kept going, and then I was home again.’ The loop is not neat; one side is wider than the other. Lake likes that part. ‘It looks as if it took a big step.’"
    "Lake explained how the loop began."
    :after #("catch-sheet") :pattern "ask ?thing about the arrow")

   (Beat "wrong-turn" "follow-line" sam.id
    "Sam follows the dark line with a finger. ‘Here is the library,’ they say, stopping at the arrow. Lake shakes their head. Sam goes around once more and arrives at the same arrow. ‘Oh. I took the beginning for the end.’ Lake grins. ‘It confused you!’ Sam grins back. ‘It did. We can test where it goes instead of guessing.’"
    "Sam discovered that the line returns to its beginning."
    :after #("arrow-story") :pattern "follow the line with ?thing")

   (Beat "test-line" "roll-pebble" pebble
    "You set the little pebble on the paper and guide it along the dark line. It goes around the wide bend and returns to the arrow. Lake taps the ledge. ‘A trip with no far end!’ Sam watches the pebble settle on the sheet. The stone has not made a real road; it has made the drawn turn easier to see."
    "You moved the pebble onto the sheet and tested the loop."
    :after #("wrong-turn") :reveal #(#(pebble sheet))
    :pattern "roll ?thing along the line")

   (Beat "promise" "recall-promise" lake.id
    "Lake shifts the gloves against their coat. ‘Sam promised to ask me before moving these,’ they say. Sam nods. ‘I nearly picked them up with the paper. I'm glad I stopped.’ Lake rubs one brown wool thumb. ‘I might need my fingers for drawing, or I might want warm hands for a game. Please let me decide.’"
    "Lake recalled Sam's promise and kept the decision about the gloves."
    :after #("test-line") :pattern "ask ?thing about the promise")

   (Beat "possibilities" "consider-loop" sam.id
    "Sam points from the ledge to the display board and then down to the little ring on the patch. ‘We could show the loop as a drawing. Or Lake could use it to send the pebble to that ring.’ Lake studies both. ‘The board is good for a picture. The ground is good for a game.’ The sheet and pebble stay where they are."
    "Sam and Lake considered a display and a ground game."
    :after #("promise") :pattern "consider the loop with ?thing")

   (Beat "map-choice" "choose-display" lake.id
    "‘The board,’ Lake says. ‘I want someone to see the big step in my line.’ They ask you to move the sheet there, but don't move it yet. Sam holds the board steady with one hand. Lake looks at the gloves, then at the pencil. ‘I can decide about these when the paper is in place.’"
    "Lake chose the display; the sheet has not moved yet."
    :after #("possibilities") :group "drawing-choice"
    :pattern "choose the display with ?thing")

   (Beat "display-sheet" "set-display" sheet
    "You lift the sheet from the ledge and lay it on the display board. The pebble goes with the paper and settles near the arrow. Sam lets go of the board when it stands steady. From here the wide bend looks almost like a path around a pond. Lake follows it with their eyes, then raises the pencil."
    "You moved the sheet, with the pebble on it, to the board."
    :after #("map-choice") :reveal #(#(sheet board))
    :pattern "set ?thing on the display")

   (Beat "set-gloves" "invite-gloves" lake.id
    "‘Can I set my gloves there too?’ Lake asks. Sam makes room at the edge of the board. Lake places the pair beside the sheet, brown wool against the pale wood. Their bare fingers curl around the pencil. ‘I want to draw a new arrow,’ they say. Sam watches Lake make the move and keeps their own hands on the board."
    "Lake placed their gloves on the board."
    :after #("display-sheet") :reveal #(#(gloves.id board))
    :pattern "invite ?thing to make room for drawing")

   (Beat "draw-route" "draw-route" sheet
    "Lake asks you to add a small arrow where their pencil first touched the paper. You draw it beside the old one, pointing into the loop. Lake adds a dot at the wide bend. ‘That's the place with the big step,’ they say. Sam reads the marks with a finger in the air and comes back to the beginning without mistaking it for a library."
    "You added a starting arrow and Lake added a dot."
    :after #("set-gloves") :pattern "draw a new arrow on ?thing")

   (Beat "map-end" "share-display" sam.id
    "Sam steps back so the whole sheet can be seen. Lake stands beside them and points out the dot. ‘You don't have to find the library on this one,’ they say. ‘You get to come back.’ Sam smiles. ‘I can do that trip.’ The pebble holds the paper near its arrow, and Lake leaves the gloves beside the drawing for now."
    "The loop is displayed, with Lake's gloves on the board."
    :after #("draw-route") :pattern "share the display with ?thing")

   (Beat "game-choice" "choose-game" lake.id
    "‘The game,’ Lake says. ‘I want the pebble to take the big step and then jump out.’ They point to the ring on the patch and ask you to move the sheet beside it. For now the paper remains on the ledge. Sam crouches to see the space. ‘I'll watch where it lands,’ they offer."
    "Lake chose the ground game; the sheet has not moved yet."
    :after #("possibilities") :group "drawing-choice"
    :pattern "choose the game with ?thing")

   (Beat "ground-sheet" "set-game" sheet
    "You lift the sheet from the ledge and lay it on the patch beside the ring. The pebble stays on the paper. Lake crouches on the other side, leaving a clear space between the drawn loop and the ring. ‘That's the jump,’ they say. Sam settles on their heels. The paper has a small curl at one corner, but the line is visible."
    "You moved the sheet, with the pebble on it, to the patch."
    :after #("game-choice") :reveal #(#(sheet patch))
    :pattern "set ?thing beside the ring")

   (Beat "warm-hands" "invite-warmth" lake.id
    "Lake opens their gloves and puts them on, one hand and then the other. The brown wool covers their fingers; the gray trim shows at their wrists. ‘Now I can stay down here a bit,’ they say. Sam offers the pencil, but Lake shakes their head. ‘Not for this. We only need the line I already made.’"
    "Lake put on their own gloves for the game."
    :after #("ground-sheet") :pattern "invite ?thing to warm their hands")

   (Beat "play-pebble" "send-pebble" pebble
    "Lake asks you to guide the pebble around the line, then give it a little push toward the ring. You do. It stops just short. ‘Again!’ Lake says. On the second try it crosses the edge and comes to rest inside. Sam gives a soft, happy shout. Lake holds both gloved hands above the ring as if catching the sound."
    "You moved the pebble from the sheet into the ring."
    :after #("warm-hands") :reveal #(#(pebble ring))
    :pattern "send ?thing around the loop")

   (Beat "game-end" "finish-game" lake.id
    "Lake counts the trip aloud: ‘Round, round, and out!’ They point to the pebble in the ring. Sam tries saying it with the same rhythm and gets the last word early. Lake laughs and says there can be another turn later. For now the pebble stays in the ring, the sheet lies beside it, and Lake keeps their gloves on."
    "The pebble rests in the ring and Lake wears their gloves."
    :after #("play-pebble") :pattern "finish the pebble game with ?thing")

   (Beat "why-promise" "ask-sam-promise" sam.id
    "Sam folds their hands. ‘Lake and I made that promise because it matters to them to decide about their own things. I can ask; I don't have to reach first.’ Lake gives a quick nod. ‘And I can say what I want.’ Sam smiles at them. ‘Even when I think I'm helping, I can wait for an answer.’"
    "Sam explained the promise to ask Lake."
    :after #("promise") :pattern "ask ?thing why they promised")

   (Beat "warm-wool" "ask-wool" lake.id
    "‘They're soft inside,’ Lake says of the gloves. ‘When my hands get cold, the pencil feels hard and small.’ They spread their fingers to show how they like to hold it. ‘Sometimes I want the wool. Sometimes I want to feel the paper.’ Sam listens without reaching. Lake's pencil has a dark mark near the end where their thumb goes."
    "Lake described choosing between warmth and the feel of paper."
    :after #("promise") :pattern "ask ?thing about the wool")

   (Beat "big-step" "ask-big-step" lake.id
    "Lake draws the shape of the wide bend in the air. ‘This part goes out farther than I meant. I thought I'd made it wrong.’ They make the shape again, slower. ‘But it gives the pebble a long way to go.’ Sam copies the motion and makes a much smaller bend. Lake shakes their head and shows them the bigger one."
    "Lake showed Sam the wide bend they call the big step."
    :after #("arrow-story") :pattern "ask ?thing about the big step")

   (Beat "sam-reading" "ask-sam-reading" sam.id
    "‘I saw the arrow and decided what the rest must be,’ Sam says. ‘Then I followed it and found the same arrow again.’ They hold up one finger and make a slow circle. ‘Next time I want to follow a line before I name its end.’ Lake gives Sam a sideways smile. ‘Even a line that doesn't go anywhere?’ ‘That one most of all.’"
    "Sam described their mistake and what they found."
    :after #("wrong-turn") :pattern "ask ?thing about the wrong end")

   (Beat "paper-mark" "study-mark" sheet
    "A dark mark sits where the line bends wide. Lake points to it. ‘That's where my pencil stopped for a little while. I thought about going back, but I kept drawing.’ The mark is thick enough to see even beside the arrow. Sam says it looks like a tiny pebble. Lake says it can be one in the drawing."
    "Lake described the dark mark at the bend."
    :after #("arrow-story") :pattern "study the dark mark on ?thing")
   )
  :rooms [lane.id home.id library.id]
  :closed [home.id]
  :cast {lake.id lane.id sam.id lane.id}
  :props {gloves.id lake.id
          patch lane.id ledge lane.id board lane.id
          sheet patch pebble patch ring patch}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                       "A clear patch beside the paved way.")
          ledge (Entity "feature" "the drawing ledge" #("ledge")
                       "A low ledge Sam brought outside for the drawing.")
          board (Entity "feature" "the display board" #("board")
                       "A pale board with room for a sheet and a pair of gloves.")
          sheet (Entity "feature" "the drawing sheet" #("sheet" "paper")
                       "Lake's sheet has a dark loop, a wide bend and an arrow.")
          pebble (Entity "feature" "the small pebble" #("pebble" "stone")
                        "A small, smooth pebble.")
          ring (Entity "feature" "the game ring" #("ring")
                       "A small ring on the clear patch.")}
  :fixtures [gloves.id patch ledge board sheet pebble ring]
  :open-holders {patch "on" ledge "on" board "on" sheet "on" ring "in"}
  :aliases {lake.id #("lake") sam.id #("sam") gloves.id #("gloves")}
  :answers {"where is the sheet" sheet-place
            "where are lakes gloves" glove-place
            "where is the pebble" pebble-place
            "what did sam promise" promise-state
            "what did lake choose" choice-state
            "what happened to the line" line-state
            "what is lakes glove plan" glove-plan}
  :village v))

(setv questions #("where is the sheet?"
                  "where are lakes gloves?"
                  "where is the pebble?"
                  "what did lake choose?"
                  "what happened to the line?")
      common (+ #("listen to lake about the arrow")
                questions
                #("catch sheet by the corner")
                questions
                #("ask lake about the arrow"
                  "follow the line with sam"
                  "roll pebble along the line")
                questions
                #("ask lake about the promise"
                  "what did sam promise?"
                  "consider the loop with sam"))
      map-path (+ #("choose the display with lake")
                  questions
                  #("set sheet on the display")
                  questions
                  #("invite lake to make room for drawing")
                  questions
                  #("draw a new arrow on sheet")
                  questions
                  #("share the display with sam"))
      game-path (+ #("choose the game with lake")
                   questions
                   #("set sheet beside the ring")
                   questions
                   #("invite lake to warm their hands")
                   questions
                   #("send pebble around the loop")
                   questions
                   #("finish the pebble game with lake"))
      extra #("ask sam why they promised"
              "ask lake about the wool"
              "ask lake about the big step"
              "ask sam about the wrong end"
              "study the dark mark on sheet")
      walkthroughs {"map-end" (+ common map-path)
                    "game-end" (+ common game-path)}
      optional-walkthroughs {"map-end" (+ common extra map-path)
                             "game-end" (+ common extra game-path)})
