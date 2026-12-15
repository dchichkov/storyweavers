"A yellow thread on School Brae."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      loop (v.fact "bracken-bothy-lost-mittens-hook-loop")
      bothy (v.fact "bracken-bothy")
      hook (v.fact "bracken-bothy-lost-mittens-hook")
      street (v.fact "school-brae")
      mara (v.fact "mara-gill")
      sam (v.fact "sam-flint")
      ledge "thread-scene-ledge"
      board "thread-scene-board"
      puddle "thread-scene-puddle"
      mitten "thread-scene-mitten"
      thread "thread-scene-thread"
      wet "thread-scene-wet")

(assert (and (= (loop.attribute "base") "cotton")
             (= (loop.one "owner") bothy.id)))
(assert (and (loop.allowed? "shift" mara.id)
             (not (loop.allowed? "take" mara.id))))
(assert (and (= (hook.one "building") bothy.id)
             (= (get hook.fields "access") "public")))
(assert (and (= (street.attribute "access") "open")
             (in "cress-lane" (street.targets "joins"))))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("bracken-bothy-lost-mittens-hook-loop"
                     "bracken-bothy" "bracken-bothy-lost-mittens-hook"
                     "school-brae" "mara-gill" "sam-flint"))

(defn mitten-place [w]
  (at-item w mitten))

(defn loop-place [w]
  (at-item w loop.id))

(defn cuff-answer [w]
  (if (in "open-cuff" w.story)
    "The inside of the cuff showed yellow thread, not the red thread both Mara and Sam expected. That didn't settle who owns the mitten."
    "The cuff is folded. Mara and Sam both remember red thread, but nobody has looked inside this cuff yet."))

(defn decision-answer [w]
  (cond
    (in "hang-mitten" w.story)
      "The mitten is on the green loop, where someone may recognize it."
    (in "lower-loop" w.story)
      "Mara has set out the loop; the mitten hasn't been hung on it yet."
    (in "choose-hang" w.story)
      "You chose to leave the mitten on the loop, but it hasn't been hung yet."
    (in "dry-mitten" w.story)
      "The wet mitten is on the board to dry. Its owner is still uncertain."
    (in "pocket-slip" w.story)
      "The mitten fell into the puddle after Sam tried to put it in their pocket."
    (in "hand-mitten" w.story)
      "Sam has the mitten for a comparison, but its owner is still uncertain."
    (in "choose-compare" w.story)
      "You chose to let Sam take the mitten for a comparison, but it hasn't changed hands yet."
    True
      "No plan has been chosen. The mitten's owner is uncertain."))

(defn wet-answer [w]
  (if (in "pocket-slip" w.story)
    "Yes. The mitten fell into the puddle; the wet patch is still there."
    "The mitten hasn't fallen into the puddle."))

(defn memory-answer [w]
  (cond
    (in "reconsider" w.story)
      "Sam remembers a blue mitten with red thread. The yellow thread they saw today made them unsure."
    (in "sam-claim" w.story)
      "Sam thinks the blue mitten may be theirs. They haven't seen inside its cuff yet."
    True
      "Sam hasn't explained their claim yet."))

(setv story-type
 (connected-story
  "The Yellow Thread on School Brae"
  street.id
  "A blue mitten slides along a low ledge on School Brae. Sam catches its edge with one finger. ‘That's mine,’ they say. Mara, holding a green cotton loop she has brought from the bothy, looks again. ‘Tom lost one like that.’ A puddle shines below the ledge. Neither of them reaches for the mitten while you decide how to keep it from falling."
  "Test the two memories, then decide what to do with the mitten."
  {"hang-end" #("mitten-on-loop"
                 "The blue mitten hangs on the green loop, with its yellow thread visible.")
   "dry-end" #("mitten-drying"
                "The wet mitten rests on the board. Sam's comparison will have to wait.")}
  #(
    (Beat "steady" "steady-mitten" mara.id
     "You slide the mitten from the ledge onto a small board beside Mara. Its blue wool catches for a moment on the edge, then comes free. Sam pulls their hand back from the puddle. ‘Thank you. I nearly let it go,’ they say. Mara holds the green loop against her coat and looks at the mitten without touching it. The cuff is folded over."
     "You moved the mitten from the ledge to the board."
     :reveal #(#(mitten board))
     :pattern "steady the mitten with ?thing")

    (Beat "sam-claim" "hear-sam" sam.id
     "Sam leans close to the board. ‘I lost a blue mitten on my way past here. I was in a hurry, and I only noticed when my hand got cold.’ They smile at being so sure, then look less sure. ‘I didn't see this one fall. I saw it on the ledge, and it looked just like the one I had.’"
     "Sam explained why they think the mitten may be theirs."
     :after #("steady")
     :pattern "hear the first claim from ?thing")

    (Beat "mara-claim" "hear-mara" mara.id
     "Mara shakes her head, not sharply. ‘Tom lost a blue mitten too. He told me about it this morning.’ She holds up her free hand beside the mitten. ‘About this size, he said. I thought I'd found it for him.’ Sam looks from her hand to the board. ‘Then blue and small won't tell us much, will they?’"
     "Mara explained why the mitten might be Tom's."
     :after #("sam-claim")
     :pattern "hear the other claim from ?thing")

    (Beat "sam-memory" "ask-sam-thread" sam.id
     "‘Mine had red thread inside the cuff,’ Sam says. They turn their own sleeve back to show where they mean, without moving the mitten. ‘I remember the thread because it caught on my finger. If this has it too, I'd feel much better about taking it.’ A little breeze lifts the edge of the cuff, but not enough to show the inside."
     "Sam predicted red thread inside the cuff."
     :after #("mara-claim")
     :pattern "ask ?thing about the cuff")

    (Beat "mara-memory" "ask-mara-thread" mara.id
     "Mara gives a short laugh. ‘Tom said red thread as well. I remember because he held out his finger and told me it had caught there.’ She looks at Sam. ‘Perhaps we both remember the same sort of mitten. I don't know what we'll find in this one.’ The two of them wait while you put a fingertip at the folded edge."
     "Mara also remembered red thread inside Tom's mitten."
     :after #("sam-memory")
     :pattern "ask ?thing what tom remembered")

    (Beat "open-cuff" "unfold-cuff" mara.id
     "You turn the cuff back on the board. Inside, a short line of yellow thread crosses the blue wool. Mara bends down until her hair slips over her shoulder. ‘Yellow! I was so sure he said red.’ Sam makes a small sound and looks again. The thread is clear in the light; neither person has to take the mitten to see it."
     "You opened the cuff and exposed yellow thread."
     :after #("mara-memory")
     :reveal #(#(thread mitten))
     :pattern "unfold the cuff with ?thing")

    (Beat "reconsider" "reconsider-claim" sam.id
     "‘I was ready to put it straight in my pocket,’ Sam says. ‘Now I don't know. Maybe I remember another mitten, or maybe this isn't mine.’ Mara nods. ‘Tom might have been mistaken too. I can't ask him just now.’ Sam touches the board rather than the wool. ‘Could we make a plan that leaves room for both of us to be wrong?’"
     "Sam reconsidered their claim after seeing the yellow thread."
     :after #("open-cuff")
     :pattern "reconsider the claim with ?thing")

    (Beat "choose-hang" "choose-loop" mara.id
     "You suggest leaving the mitten where it can be seen, on the green loop. Mara lifts the loop a little. ‘I can set this out. Someone who knows the mitten might come past and recognize it.’ Sam agrees to wait for a better answer rather than claim it now. The mitten remains on the board; Mara still holds the loop."
     "You chose to display the mitten; nothing moved yet."
     :after #("reconsider")
     :group "mitten-plan"
     :pattern "choose the loop with ?thing")

    (Beat "lower-loop" "set-loop" mara.id
     "Mara lays the green cotton loop on the board, clear of the mitten. Its plain oval lies flat, and a little smell of wood comes with it from the bothy. ‘It's kept at the Lost Mittens Hook,’ she says. ‘I can shift it.’ She leaves enough of the loop free for the mitten and keeps her hand close while you see how it lies."
     "Mara shifted the bothy's loop onto the board."
     :after #("choose-hang")
     :reveal #(#(loop.id board))
     :pattern "set out the loop with ?thing")

    (Beat "hang-mitten" "hang-blue-mitten" mara.id
     "You slip the mitten onto the loop while Mara steadies the cotton. The blue wool hangs over one side of the green oval, and the turned cuff stays open. Sam can still see the yellow thread. Mara lets the loop rest on the board. ‘There,’ she says. ‘It's in sight, and we haven't had to say whose it is.’"
     "You placed the mitten on the loop."
     :after #("lower-loop")
     :reveal #(#(mitten loop.id))
     :pattern "hang the blue mitten with ?thing")

    (Beat "loop-view" "check-loop-view" sam.id
     "Sam steps back and then comes near again. ‘I can see the blue from here, and the thread when I get close.’ They point to the open cuff without putting a hand through the loop. Mara moves her hand away from the board. The mitten stays where you hung it. Sam looks as if they are thinking now, rather than sure."
     "Sam checked that the mitten and thread can be seen."
     :after #("hang-mitten")
     :pattern "check the hanging view with ?thing")

    (Beat "hang-end" "finish-loop" sam.id
     "‘I'll ask again when I've had a chance to look for my other mitten,’ Sam says. They leave the blue one on the loop. Mara stands beside the board, watching the cuff move in the breeze. ‘And I'll ask Tom what he remembers,’ she says. Sam smiles. ‘Perhaps one of us will be surprised twice today.’"
     "Sam left the mitten on the loop for now."
     :after #("loop-view")
     :pattern "leave the hanging mitten with ?thing")

    (Beat "choose-compare" "choose-comparison" sam.id
     "You suggest letting Sam compare the mitten with the one they remember at home. Sam puts a hand out, then stops short. ‘I'll bring it back if it doesn't match. I won't say it's mine just because it fits.’ Mara agrees to the trial. The blue mitten is still on the board, its yellow thread showing; Sam hasn't picked it up yet."
     "You chose a comparison; nothing moved yet."
     :after #("reconsider")
     :group "mitten-plan"
     :pattern "choose a comparison with ?thing")

    (Beat "hand-mitten" "lend-mitten" sam.id
     "You lift the mitten from the board and pass it to Sam. They hold it by the cuff, looking at the yellow thread once more. ‘I thought I knew,’ they say, ‘but I'll check before I call it mine.’ Mara keeps the green loop in her own hand. The board is bare where the mitten had been resting."
     "You passed the mitten to Sam for comparison."
     :after #("choose-compare")
     :reveal #(#(mitten sam.id))
     :pattern "pass the mitten to ?thing")

    (Beat "pocket-slip" "watch-pocket" sam.id
     "Sam tucks the mitten into a coat pocket. ‘That'll leave my hands free,’ they say. The mitten slips through a hole in the pocket and drops into the puddle with a soft splash. Sam looks hard at their coat, then at the blue wool in the water. ‘Oh. I knew the pocket was worn. I didn't know it had opened all the way.’"
     "The mitten fell through Sam's pocket into the puddle."
     :after #("hand-mitten")
     :reveal #(#(mitten puddle) #(wet mitten))
     :pattern "watch the pocket with ?thing")

    (Beat "dry-mitten" "lift-wet-mitten" sam.id
     "You lift the mitten from the puddle by its cuff and spread it on the board. A dark wet patch runs across the blue wool. Sam turns the coat pocket inside out and puts a finger through the hole. ‘I can't take it like that,’ they say. Mara holds the board steady while you leave the mitten with the wet side up."
     "You moved the wet mitten from the puddle to the board."
     :after #("pocket-slip")
     :reveal #(#(mitten board))
     :pattern "lift the wet mitten with ?thing")

    (Beat "dry-end" "finish-drying" mara.id
     "Mara leaves the mitten spread on the board, with its wet side in the air. Sam folds their coat pocket back in. ‘I'll have to mend that before I try carrying anything in it,’ they say. They look at the yellow thread again. ‘And the comparison will have to wait.’ Mara gives them a quick smile. ‘I'll ask Tom in the meantime.’"
     "The wet mitten remains on the board while Sam waits."
     :after #("dry-mitten")
     :pattern "leave the wet mitten with ?thing")

    (Beat "detail-sam" "ask-sam-earlier" sam.id
     "‘I saw the blue before I saw anything else,’ Sam says. ‘It was on the ledge, just above the puddle, and I thought of my cold hand.’ They rub their thumb along the side of their coat. ‘I didn't see who left it there. That part isn't a memory I can fill in by looking harder at the mitten.’"
     "Sam described what they saw on the ledge."
     :after #("reconsider")
     :pattern "ask ?thing what they saw earlier")

    (Beat "detail-mara" "ask-mara-tom" mara.id
     "‘Tom told me he had lost one mitten,’ Mara says. ‘I didn't see him lose it. I remembered what he said about the thread, but I may have got that wrong.’ She brushes her hair back over her shoulder. ‘When I see him, I can ask what else he remembers. I won't tell him this one is his just because it's blue.’"
     "Mara distinguished Tom's account from what she saw."
     :after #("reconsider")
     :pattern "ask ?thing what tom told her")

    (Beat "detail-loop" "ask-loop-purpose" mara.id
     "Mara runs a finger along the edge of her sleeve. ‘The loop is cotton. It belongs to the bothy, and I brought it out from the Lost Mittens Hook. It's for hanging things, not for deciding who owns them.’ Her bright voice grows softer. ‘Someone may know a mitten at a glance, but a glance wasn't enough for us today.’"
     "Mara explained the purpose and owner of the loop."
     :after #("reconsider")
     :pattern "ask ?thing why the loop is here")

    (Beat "detail-thread" "discuss-yellow-thread" sam.id
     "‘Yellow is a good thing to remember,’ Sam says, ‘but I wouldn't want to turn it into a secret test. Someone might have seen the thread without the mitten belonging to them.’ They trace a short line in the air. ‘I'd rather compare more than one thing: the wool, the size, and where the other mitten is. Even then, I might need to ask.’"
     "Sam described a possible comparison without claiming proof."
     :after #("reconsider")
     :pattern "discuss the yellow thread with ?thing")
   )
  :rooms [street.id]
  :cast {mara.id street.id sam.id street.id}
  :props {loop.id mara.id
          ledge street.id board street.id puddle street.id
          mitten ledge thread None wet None}
  :local {ledge (Entity "feature" "the low ledge" #("ledge")
                 "A low ledge above a puddle on School Brae.")
          board (Entity "feature" "the small board" #("board")
                 "A small board beside the ledge, with room for a mitten.")
          puddle (Entity "feature" "the puddle" #("puddle")
                  "A shallow puddle below the ledge.")
          mitten (Entity "feature" "the blue mitten" #("mitten")
                  "A small blue wool mitten with a cuff.")
          thread (Entity "feature" "the yellow thread" #("thread")
                  "A short line of yellow thread inside the cuff.")
          wet (Entity "feature" "the wet patch" #("wet patch")
               "A dark wet patch across the blue wool.")}
  :fixtures [loop.id ledge board puddle mitten thread wet]
  :open-holders {ledge "on" board "on" puddle "in"
                 loop.id "on" mitten "on"}
  :aliases {mara.id #("mara") sam.id #("sam") loop.id #("loop")}
  :answers {"where is the mitten" mitten-place
            "where is the loop" loop-place
            "what did the cuff show" cuff-answer
            "what has been decided" decision-answer
            "is the mitten wet" wet-answer
            "what does sam remember" memory-answer}
  :village v))

(setv common
  #("steady the mitten with mara"
    "hear the first claim from sam"
    "hear the other claim from mara"
    "ask sam about the cuff"
    "ask mara what tom remembered"
    "unfold the cuff with mara"
    "reconsider the claim with sam"))

(setv hang-route
  #("choose the loop with mara"
    "set out the loop with mara"
    "hang the blue mitten with mara"
    "check the hanging view with sam"
    "leave the hanging mitten with sam"))

(setv compare-route
  #("choose a comparison with sam"
    "pass the mitten to sam"
    "watch the pocket with sam"
    "lift the wet mitten with sam"
    "leave the wet mitten with mara"))

(setv walkthroughs
  {"hang-end" (+ common hang-route)
   "dry-end" (+ common compare-route)})

(setv optional-walkthroughs
  {"hang-end"
    (+ common
       #("ask sam what they saw earlier"
         "ask mara what tom told her"
         "ask mara why the loop is here"
         "discuss the yellow thread with sam")
       hang-route)
   "dry-end"
    (+ common
       #("ask sam what they saw earlier"
         "ask mara what tom told her"
         "ask mara why the loop is here"
         "discuss the yellow thread with sam")
       compare-route)})
