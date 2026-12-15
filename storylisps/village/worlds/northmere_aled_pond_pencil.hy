"Two Ends on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "aled-pond-pencil")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      kim (v.fact "kim-ross")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      store (v.fact "dock-leaf-food-store")
      mat "pond-ends-work-mat"
      slips "pond-ends-slips"
      trial "pond-ends-trial-board"
      pair "pond-ends-two-counters"
      four "pond-ends-four-counters"
      board "pond-ends-sign-board"
      tray "pond-ends-tray")

(assert (and (= (pencil.one "owner") aled.id)
             (pencil.allowed? "shift" aled.id)
             (pencil.allowed? "lend" aled.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (get pencil.fields "slot") "desk")))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")
             (= (get kim.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (get store.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (in aled.id (kim.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("aled-pond-pencil" "aled-pond" "luka-pond" "kim-ross"
                     "northmere-27-basin-edge" "basin-edge" "dock-leaf-food-store"))

(defn slips-place [w]
  (at-item w slips True))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn counter-state [w]
  (cond
    (in "show-four" w.story)
      "Kim's two blue counters are with Kim. Luka's four yellow counters are on the trial board, one at each end of each drawn strip."
    (in "show-two" w.story)
      "Kim's two blue counters are on the trial board, at the outer ends of the two drawn strips. Luka still has the four yellow counters."
    True
      "Kim has two blue counters and Luka has four yellow counters. The trial board has no counters on it yet."))

(defn mark-state [w]
  (cond
    (in "mark-separate" w.story)
      "There is a pencil mark at each end of each slip: four marks in all."
    (in "mark-long" w.story)
      "There is a pencil mark at each outer end of the pair: two marks in all."
    True
      "The two slips have no pencil marks at their ends yet."))

(defn choice-state [w]
  (cond
    (in "choose-long" w.story)
      "The visitor chose one long sign. That choice did not itself move or mark the slips."
    (in "choose-separate" w.story)
      "The visitor chose two separate notes. That choice did not itself move or mark the slips."
    (in "compare" w.story)
      "Both readings have been shown. The visitor has not chosen what to make."
    True
      "The readings have not both been shown, and there is no choice yet."))

(defn cost-state [w]
  (cond
    (in "fold-long" w.story)
      "The fold joining the long sign covers part of a word. The sign is on the board."
    (in "place-separate" w.story)
      "The two notes are apart on the tray. No fold covers their words."
    (in "choose-long" w.story)
      "A long sign has been chosen, but the slips have not yet been folded together."
    (in "choose-separate" w.story)
      "Separate notes have been chosen, but the slips have not yet been set apart on the tray."
    True
      "No sign has been made, so there is no covered word yet."))

(setv story-type
 (connected-story
  "The Ends of Aled's Slips"
  street.id
  "A slip of paper jumps on a mat beside Basin Edge. Luka catches its corner just before it can reach the curb. Another slip lies beside it, end to end. ‘Mark the ends of the slips,’ Aled had said. Kim has heard him too, but each of them points to a different set of ends. Aled wants the words to be easy to use; Luka wants a sign people can see."
  "Show both readings, then use Aled's pencil to make either a long sign or two separate notes."
  {"long-end" #("long-sign" "The long sign stays on the board, with part of one word under its fold.")
   "separate-end" #("separate-notes" "The two marked notes stay apart on the tray, ready to be used separately.")}
  #(
   (Beat "hear-call" "hear-call" luka.id
    "‘Catch that end!’ Luka calls. You press the corner of the slip against the mat, and the breeze passes over it. He points to the two slips lying in a line. ‘Dad said to mark their ends. I thought he meant the ends of the whole line.’ Kim has two blue counters in one hand and looks from the middle of the line to the outside."
    "Luka caught the slip and gave his first reading."
    :pattern "hear ?thing call")

   (Beat "hear-phrase" "hear-phrase" aled.id
    "Aled touches the mat beside the paper. ‘I said, mark the ends of the slips. I didn't say whether I wanted the slips joined.’ His quiet voice nearly disappears under the sound of steps on the pavement. He has written one short word on each slip already. He wants them to be readable, and he would like to be able to use them apart later."
    "Aled repeated his instruction and explained what he wanted."
    :after #("hear-call") :pattern "hear the phrase from ?thing")

   (Beat "show-two" "show-two" kim.id
    "Kim draws two long shapes end to end on the trial board. Then they set their two blue counters at the far ends of the line, leaving the place where the shapes meet bare. ‘Two ends if we treat them as one length,’ they say. Luka nods at once. The counters are on the board; the real slips are still on the mat."
    "Kim showed the two outer ends."
    :after #("hear-phrase") :reveal #(#(pair trial))
    :pattern "show the outer ends with ?thing")

   (Beat "show-four" "show-four" luka.id
    "Luka takes Kim's blue counters off the board and gives them back. He sets his four yellow counters down, one at each end of each drawn strip. Two sit close together in the middle. ‘Oh! Those ends count too,’ he says. Kim taps the gap between the middle counters. The paper slips have not been marked during either test."
    "Luka showed all four ends of the separate strips."
    :after #("show-two") :reveal #(#(pair kim.id) #(four trial))
    :pattern "show each strip with ?thing")

   (Beat "compare" "compare-ends" aled.id
    "Aled studies the four yellow counters. ‘I meant each end of each slip,’ he says. ‘Then either note can go on its own.’ Luka holds his hands apart, then brings them together. He likes the idea of a single long sign, even if it cannot be used as two notes without being opened. Aled lets you choose which to make today."
    "Aled identified his intended reading and offered the choice."
    :after #("show-four") :pattern "compare the readings with ?thing")

   (Beat "kim-reading" "recall-outer" kim.id
    "‘I heard a single line,’ Kim says, with a small smile. ‘I put blue at its two outside ends. Luka's yellow counters showed me the ends I had left out.’ They spread two fingers, then four. ‘Both fit the words Aled said. The use he has in mind is what tells us which reading fits him better.’"
    "Kim explained their first reading."
    :after #("compare") :pattern "ask ?thing about the outer reading")

   (Beat "luka-reading" "recall-each" luka.id
    "Luka holds up four fingers. ‘I thought the middle didn't count because the paper touched there. But each bit of paper still has an end.’ He brings two fingers together without letting either disappear. ‘I like the long sign. You can see it from farther along the pavement.’ He looks at the two yellow counters in the middle of the trial board."
    "Luka explained why the middle ends surprised him."
    :after #("compare") :pattern "ask ?thing about the middle ends")

   (Beat "fetch-pencil" "fetch-pencil" aled.id
    "‘I'll get my pencil,’ Aled says. He goes home, takes the small blue wooden pencil from his desk, and returns to the others on Basin Edge. He holds it out in his open hand, but does not pass it over yet. Luka watches the pencil rather than the paper. ‘It's only a pencil,’ Aled says with a smile, ‘not a magic tool for finding ends.’"
    "Aled brought his pencil from his desk and holds it."
    :after #("compare") :reveal #(#(pencil.id aled.id))
    :pattern "ask ?thing to fetch his pencil")

   (Beat "lend-pencil" "lend-pencil" aled.id
    "Aled puts his pencil in your hand. ‘Please use this one, then give it back to me.’ The wood feels light, and the oval body is easy to hold. Luka steadies the mat with a fingertip while Kim makes room beside it. The slips are still blank at their ends; Aled has lent the pencil, not decided which marks you should make."
    "Aled lent his pencil to the visitor."
    :after #("fetch-pencil") :reveal #(#(pencil.id "pack"))
    :pattern "ask ?thing to lend the pencil")

   (Beat "pencil-talk" "pencil-talk" aled.id
    "Aled turns his hand as if holding the pencil again. ‘I use it for writing. The blue is easy for me to find on my desk.’ He looks at the paper and holds up a finger. ‘A small mark will do. We don't need to make the words darker just to see where an end is.’ Luka makes a tiny dot in the air."
    "Aled described his pencil and the small marks he wants."
    :after #("lend-pencil") :pattern "ask ?thing about his pencil")

   (Beat "choose-long" "choose-long" luka.id
    "You choose the long sign. Luka's face lights up. ‘One line, then! I can hold it up and you can see it all at once.’ Aled glances at the words near the meeting ends. He is willing to try it, though he would still like to keep the words readable. Nobody has moved or marked the slips just by choosing."
    "The visitor chose a long sign."
    :after #("lend-pencil") :group "slip-choice"
    :pattern "choose one long sign with ?thing")

   (Beat "mark-long" "mark-long" aled.id
    "With Aled's pencil, you make a small mark at the far end of each slip. Together those are the two outer ends of the line. The meeting ends stay unmarked. Aled bends to see, keeping his hands clear of the paper. ‘That is Kim's first reading,’ he says. Luka points along the full length without touching the fresh marks."
    "The visitor marked the two outer ends."
    :after #("choose-long") :carry #(pencil.id)
    :pattern "mark the outer ends with ?thing")

   (Beat "fold-long" "fold-long" luka.id
    "Luka lifts both slips from the mat. He folds the meeting ends together and sets the joined sign on the sign board. ‘There! One long line.’ Then he sees that the fold lies over part of the word on the second slip. He had expected the fold to fit in the blank space. The hidden part does not show through the paper."
    "Luka joined the slips on the board; the fold covers part of a word."
    :after #("mark-long") :reveal #(#(slips board))
    :pattern "join the slips with ?thing")

   (Beat "long-cost" "notice-fold" kim.id
    "Kim leans toward the board. ‘The fold is wider than the space between the words,’ they say. Luka tries reading the sign and stops at the covered part. He had wanted a long line, but he hadn't meant to hide a word. Aled asks you to return his pencil before he helps Luka read it. You hand the pencil back to him."
    "Kim noticed the covered word; Aled has his pencil back."
    :after #("fold-long") :carry #(pencil.id)
    :reveal #(#(pencil.id aled.id))
    :pattern "read the folded sign with ?thing")

   (Beat "long-end" "finish-long" aled.id
    "Aled reads the covered word aloud for Luka. Luka repeats it, then looks again at the fold. ‘I can see the whole line from here, but I can't see that whole word.’ Aled keeps his pencil in his hand. For now they leave the sign on the board; opening the fold would let the slips come apart again."
    "Aled read the covered word and left the sign on the board."
    :after #("long-cost") :pattern "leave the long sign with ?thing")

   (Beat "choose-separate" "choose-separate" luka.id
    "You choose two separate notes. Luka looks at the long line on the mat, then at the four yellow counters. ‘Four little marks, and each one can go somewhere else,’ he says. Aled nods; that is the use he had in mind. The choice has not moved or marked either slip. Luka holds the mat while you get ready."
    "The visitor chose two separate notes."
    :after #("lend-pencil") :group "slip-choice"
    :pattern "choose separate notes with ?thing")

   (Beat "mark-separate" "mark-separate" aled.id
    "You use Aled's pencil to mark both ends of the first slip, then both ends of the second. The two marks in the middle are close together but belong to different pieces of paper. Aled counts softly: ‘One, two; one, two.’ Luka follows with his finger in the air. Neither slip has left the mat yet."
    "The visitor marked both ends of each slip."
    :after #("choose-separate") :carry #(pencil.id)
    :pattern "mark each slip with ?thing")

   (Beat "place-separate" "place-separate" luka.id
    "Luka lifts the first slip onto the tray, then sets the second beside it with a clear space between them. The two words and all four end marks face up. ‘Now they don't even look like one long thing,’ he says. Aled can pick either note without having to unfold the other. The work mat is clear of paper."
    "Luka set the two marked notes apart on the tray."
    :after #("mark-separate") :reveal #(#(slips tray))
    :pattern "set the notes apart with ?thing")

   (Beat "separate-check" "read-separate" kim.id
    "Kim reads the two words from the tray, pausing between them. ‘I can see both, and I can see where each slip ends.’ Luka reads them too, then gives one end mark a little nod. Aled asks for his pencil back; you pass it to him. Kim leaves the notes where Luka set them, with a space between the pieces."
    "Kim read both notes; Aled has his pencil back."
    :after #("place-separate") :carry #(pencil.id)
    :reveal #(#(pencil.id aled.id))
    :pattern "read the separate notes with ?thing")

   (Beat "separate-end" "finish-separate" aled.id
    "Aled looks from one note to the other. ‘I can use either one without taking the other along.’ He holds his pencil and lets Luka read the words once more. Luka stretches his arms wide as though holding a long sign, then brings them in and grins. The two notes remain apart on the tray, their words visible."
    "Aled left the two notes apart and readable."
    :after #("separate-check") :pattern "leave the separate notes with ?thing")

   (Beat "counter-talk" "counter-talk" kim.id
    "Kim rolls an imaginary counter under one finger. ‘The blue ones stood for the ends of the whole line. The yellow ones stood for the ends of the two pieces. The counters weren't pencil marks; we could move them without changing the paper.’ They laugh. ‘Good thing, too. I was quite sure two would be enough.’"
    "Kim distinguished the counter test from marking the slips."
    :after #("show-four") :pattern "ask ?thing about the counters")

   (Beat "luka-wish" "luka-wish" luka.id
    "‘I like things people can see from far away,’ Luka says. He holds his arms out along the pavement, then checks that nobody is coming before he turns. ‘A long sign looked like a good way. I didn't think about how the pieces would join.’ He points to the trial board. ‘Those little counters made the middle worth looking at.’"
    "Luka explained why he wanted a long sign."
    :after #("show-four") :pattern "ask ?thing why he likes a long sign")
  )
  :rooms [street.id home.id store.id]
  :closed [home.id store.id]
  :cast {aled.id street.id luka.id street.id kim.id street.id}
  :props {pencil.id home.id
          mat street.id slips mat trial street.id pair kim.id four luka.id
          board street.id tray street.id}
  :local {mat (Entity "feature" "the work mat" #("mat")
                      "A small mat for the paper, beside the pavement.")
          slips (Entity "feature" "the two slips" #("slips" "paper")
                        "Two slips of paper, each with a short word on it.")
          trial (Entity "feature" "the trial board" #("trial board")
                        "A board with space to draw two strips end to end.")
          pair (Entity "feature" "the two blue counters" #("blue counters")
                       "Two small blue counters.")
          four (Entity "feature" "the four yellow counters" #("yellow counters")
                       "Four small yellow counters.")
          board (Entity "feature" "the sign board" #("sign board")
                        "A board with room for a long paper sign.")
          tray (Entity "feature" "the note tray" #("tray" "note tray")
                       "A shallow tray with room for two separate slips.")}
  :fixtures [mat slips trial pair four board tray]
  :open-holders {mat "on" trial "on" board "on" tray "on"}
  :aliases {aled.id #("aled") luka.id #("luka") kim.id #("kim")
            pencil.id #("pencil")}
  :answers {"where are the slips" slips-place
            "where is aleds pencil" pencil-place
            "what do the counters show" counter-state
            "what marks are on the slips" mark-state
            "what has been chosen" choice-state
            "is a word covered" cost-state}
  :village v))

(setv common
 #("hear luka call"
   "where are the slips"
   "hear the phrase from aled"
   "what do the counters show"
   "show the outer ends with kim"
   "what do the counters show"
   "show each strip with luka"
   "what do the counters show"
   "compare the readings with aled"
   "where is aleds pencil"
   "ask aled to fetch his pencil"
   "where is aleds pencil"
   "ask aled to lend the pencil"
   "where is aleds pencil"))

(setv long-route
 #("what has been chosen"
   "choose one long sign with luka"
   "what has been chosen"
   "what marks are on the slips"
   "mark the outer ends with aled"
   "what marks are on the slips"
   "where are the slips"
   "is a word covered"
   "join the slips with luka"
   "where are the slips"
   "is a word covered"
   "where is aleds pencil"
   "read the folded sign with kim"
   "where is aleds pencil"
   "leave the long sign with aled"))

(setv separate-route
 #("what has been chosen"
   "choose separate notes with luka"
   "what has been chosen"
   "what marks are on the slips"
   "mark each slip with aled"
   "what marks are on the slips"
   "where are the slips"
   "is a word covered"
   "set the notes apart with luka"
   "where are the slips"
   "is a word covered"
   "where is aleds pencil"
   "read the separate notes with kim"
   "where is aleds pencil"
   "leave the separate notes with aled"))

(setv walkthroughs
 {"long-end" (+ common long-route)
  "separate-end" (+ common separate-route)})

(setv optional-walkthroughs
 {"long-end" (+ common
   #("ask kim about the outer reading"
     "ask luka about the middle ends"
     "ask aled about his pencil"
     "ask kim about the counters"
     "ask luka why he likes a long sign")
   long-route)
  "separate-end" (+ common
   #("ask luka why he likes a long sign"
     "ask kim about the counters"
     "ask aled about his pencil"
     "ask luka about the middle ends"
     "ask kim about the outer reading")
   separate-route)})
