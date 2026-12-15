"Liv, Mo, and the Third Stone."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "willow-fuel-shed-scoop-shelf-stock-slip")
      shed (v.fact "willow-fuel-shed")
      shelf (v.fact "willow-fuel-shed-scoop-shelf")
      street (v.fact "willow-run")
      road (v.fact "leat-road")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster"))

(assert (and (= (slip.one "owner") shed.id)
             (= (slip.one "kept-at") shelf.id)
             (= (slip.attribute "base") "paper")))
(assert (and (= (get slip.fields "count") 3)
             (= (get slip.fields "unit") "item")
             (slip.allowed? "shift" liv.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (get shelf.fields "access") "staff")
             (= (shelf.one "building") shed.id)))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (in liv.id (mo.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("willow-fuel-shed-scoop-shelf-stock-slip"
                     "willow-fuel-shed" "willow-fuel-shed-scoop-shelf"
                     "willow-run" "liv-aster" "mo-aster" "leat-road")
      mat "third-stone-game-mat"
      tray "third-stone-slip-tray"
      box "third-stone-stone-box"
      blue "third-stone-blue-stone"
      white "third-stone-white-stone"
      flat "third-stone-flat-stone")

(defn pieces-and-slip [w]
  (+ (at-item w blue) " " (at-item w white) " "
     (at-item w flat) " " (at-item w slip.id)))

(defn turn-state [w]
  (cond
    (in "test-memory" w.story)
      "Mo was about to play the third stone when Liv reached for the mat. Liv remembered saying one more, and Mo still had the stone."
    (in "reconstruct" w.story)
      "The two accounts point to Mo's turn, but Liv has not yet tested her memory."
    (in "mo-account" w.story)
      "Mo says their turn was not finished. Liv has not yet tested her memory."
    True "The turn has not yet been worked out."))

(defn plan-state [w]
  (cond
    (in "row-end" w.story)
      "Liv chose to keep the row. Mo has finished their interrupted turn."
    (in "new-end" w.story)
      "Liv chose a new round and has played its first stone."
    (in "finish-turn" w.story)
      "Liv chose to keep the row, and Mo has placed the last stone."
    (in "first-stone" w.story)
      "Liv chose a new round and has placed its first stone."
    (in "choose-row" w.story)
      "Liv chose to keep the row and let Mo finish their turn."
    (in "choose-new" w.story)
      "Liv chose to begin a new round, with Mo's agreement."
    (in "offer-choice" w.story)
      "Mo has offered Liv the choice. Liv has not chosen yet."
    True "Liv has not been asked to choose how the game will resume."))

(defn slip-state [w]
  (cond
    (in "return-slip" w.story)
      "Liv returned the stock slip to the Scoop Shelf. Its count is for items at the shed, not for the game."
    (in "compare-counts" w.story)
      "Liv put the stock slip on the tray. Mo noticed that its count and the game's three stones are different counts."
    (in "bring-slip" w.story)
      "Liv brought the stock slip out and set it on the tray. Its count is three items."
    True "The stock slip is kept at the Scoop Shelf. Liv has not brought it out."))

(defn mat-state [w]
  (setv p w.positions
        names (lfor [id name] #(#(blue "blue") #(white "white") #(flat "flat"))
                    :if (= (.get p id) mat) name))
  (if names
    (+ "On the game mat: " (.join ", " names) ".")
    "There are no stones on the game mat."))

(setv story-type
 (connected-story
  "Liv, Mo, and the Third Stone" street.id
  "‘That's not your turn!’ Mo says. Liv's hand is over the edge of a little game mat on Willow Run. A blue stone rocks at the edge, a white one rests near the middle, and Mo has a flat stone in their hand. Liv stops, but the mat is still moving. She and Mo need to work out what happened before either decides what to do with the game."
  "Help Liv and Mo find whose turn was interrupted, then let Liv decide how to resume."
  {"row-end" #("row-finished" "The three stones make a row on the mat.")
   "new-end" #("new-round" "The white stone begins a new round; the other two are in the box.")}
  #((Beat "warn" "warn-mat" liv.id
     "‘The blue one is moving,’ you tell Liv. She stops with her hand just above the mat. Mo watches the stone wobble once, then catches their breath. ‘I wasn't finished,’ they say. Liv looks from Mo's closed hand to the mat. ‘I thought you were. Let me get my hand away before I make it worse.’"
     "You warned Liv about the moving stone."
     :pattern "warn ?thing about the mat")

    (Beat "jolt" "free-mat" liv.id
     "Liv pulls her sleeve back. Its cuff catches the corner of the mat, and the blue stone tips onto the pavement with a small click. The white stone stays where it was. ‘Oh,’ says Liv. ‘I thought I could lift the mat for you.’ Mo keeps their hand shut. They look at the stone, then at Liv."
     "Liv's cuff knocked the blue stone onto the pavement."
     :after #("warn") :reveal #(#(blue street.id))
     :pattern "free the mat with ?thing")

    (Beat "mo-account" "hear-mo" mo.id
     "Mo opens their hand just enough to show the flat stone. ‘I had this one. I was going to make the row long.’ They close their fingers again. ‘Liv said something, and I looked up. Then her hand came down.’ They can remember holding the stone, but not every word Liv said. The pavement is cool under your hand."
     "Mo remembers holding the flat stone when Liv reached down."
     :after #("jolt") :pattern "hear the turn from ?thing")

    (Beat "liv-account" "hear-liv" liv.id
     "Liv bends beside the mat, careful to keep her cuff clear. ‘I saw two stones together and thought Mo had finished,’ she says. ‘I reached for the mat so we could start again. I didn't look at their hand.’ She glances at Mo. ‘I may have made the end of the game up in my head.’"
     "Liv explains why she reached for the mat."
     :after #("jolt") :pattern "hear the reach from ?thing")

    (Beat "reconstruct" "reconstruct-turn" mat
     "You point to the white stone, then to the blue one on the pavement, and finally to Mo's hand. The blue and white stones were together before Liv's cuff caught the mat. Mo had the flat stone ready. ‘So I reached in while you were still playing,’ Liv says. Mo nods, but waits while she thinks about the words."
     "You put the two accounts together."
     :after #("mo-account" "liv-account")
     :pattern "reconstruct the turn with ?thing")

    (Beat "test-memory" "test-memory" liv.id
     "Liv holds up two fingers, then a third. ‘I said, “One more, Mo.” I remember now because I was counting with my fingers.’ Mo smiles and opens their hand again. The flat stone is still there. Liv had taken the two on the mat for a finished row, but her own words fit Mo's account: it was Mo's turn."
     "Liv remembered asking Mo for one more stone."
     :after #("reconstruct") :pattern "test the memory with ?thing")

    (Beat "bring-slip" "bring-slip" liv.id
     "Liv says she has just finished a count at the fuel shed. She goes inside and returns with the Scoop Shelf stock slip, laying the gray paper on a small tray. ‘That count was three items,’ she says. ‘I was still thinking about it when I saw your stones.’ The slip has a plain face and a rounded edge."
     "Liv brought the stock slip out onto the tray."
     :after #("test-memory") :reveal #(#(slip.id tray))
     :pattern "ask ?thing to show the slip")

    (Beat "compare-counts" "compare-counts" mo.id
     "Mo looks at the slip without touching it. ‘Three there and three here,’ they say, opening the hand with the flat stone. ‘But those aren't the same three.’ Liv laughs. ‘No. The slip is for the shed count. Your stones are for our game.’ Mo points between the paper and the mat, pleased to have caught the difference."
     "Mo distinguished the shed count from the game."
     :after #("bring-slip") :pattern "compare the counts with ?thing")

    (Beat "return-slip" "return-slip" liv.id
     "Liv lifts the slip from the tray by its rounded edge. ‘I'll take this back before we play,’ she says. She carries it inside to the Scoop Shelf and returns to the street with empty hands. Mo watches the shed door close. The tray is clear again, and the blue stone is still on the pavement by the mat."
     "Liv returned the slip to its shelf."
     :after #("compare-counts") :reveal #(#(slip.id shelf.id))
     :pattern "ask ?thing to return the slip")

    (Beat "offer-choice" "offer-choice" mo.id
     "Mo looks down at their flat stone. ‘I was going to finish, but we know that now,’ they say. ‘Liv can choose. We can make the row as it was and I can finish it, or we can start a new round.’ Liv looks surprised. ‘You're sure?’ Mo nods. ‘You can choose. I'll play either way.’"
     "Mo offered Liv the choice of how to resume."
     :after #("return-slip") :pattern "hear the offer from ?thing")

    (Beat "choose-row" "choose-row" liv.id
     "Liv studies the space beside the white stone. ‘Let's keep your row,’ she says. ‘I'd like to see where you meant to put the last one.’ Mo holds the flat stone over their palm and grins. Liv points to the place the blue stone came from, but leaves it on the pavement for you to move."
     "Liv chose to keep the row; no stone has moved."
     :after #("offer-choice") :group "resume-choice"
     :pattern "choose the row with ?thing")

    (Beat "restore-blue" "restore-blue" mat
     "You pick up the blue stone and set it beside the white one, where Liv and Mo show you it had been. Its cool, smooth side catches a little light. Mo leans close, keeping the flat stone in their hand. ‘Yes, there,’ they say. Liv draws her cuff back from the edge and gives Mo room."
     "You restored the blue stone to the mat."
     :after #("choose-row") :reveal #(#(blue mat))
     :pattern "restore the blue stone with ?thing")

    (Beat "finish-turn" "finish-turn" mo.id
     "Mo sets the flat stone beyond the white one. It makes a soft tap against the mat, and the three stones form a crooked row. They move a finger along it without pushing the stones. ‘This one was going to be the end,’ they say. Liv looks along the row from Mo's side and sees the line they meant."
     "Mo placed the flat stone to finish their turn."
     :after #("restore-blue") :reveal #(#(flat mat))
     :pattern "finish the turn with ?thing")

    (Beat "row-end" "admire-row" liv.id
     "Liv puts her hand beside the mat, not on it. ‘I see it now. The flat one makes the end look like a little boat.’ Mo gets down low and looks along the row. Liv lowers her voice. ‘It's a very slow boat,’ she says. Mo waits a moment, then whispers, ‘It's still faster than you.’"
     "Liv and Mo enjoy the finished row."
     :after #("finish-turn") :pattern "admire the row with ?thing")

    (Beat "choose-new" "choose-new" liv.id
     "Liv looks at the scattered stones, then at Mo. ‘Could we start a new round? I'd like to watch your next idea from the beginning.’ Mo thinks, rolling the flat stone across their palm. ‘Yes. You can play first this time.’ The blue stone remains on the pavement; choosing has not put anything away."
     "Liv chose a new round; no stone has moved."
     :after #("offer-choice") :group "resume-choice"
     :pattern "choose a new round with ?thing")

    (Beat "box-blue" "box-blue" box
     "You lift the blue stone from the pavement and put it into the little box. It lands with a clear click against the bottom. Mo tips their head to listen. ‘That one sounds like a bell with a cold,’ they say. Liv holds the box steady while you take your hand away; the white stone remains on the mat."
     "You put the blue stone in the box."
     :after #("choose-new") :reveal #(#(blue box))
     :pattern "box the blue stone with ?thing")

    (Beat "gather-stones" "gather-stones" mo.id
     "Mo lifts the white stone from the mat and sets it in the box beside the blue one. Then they add the flat stone from their own hand. The three make different little sounds. ‘Now it's empty,’ Mo says, smoothing the mat with their palm. Liv turns the box so Mo can see all three stones inside."
     "Mo gathered the white and flat stones into the box."
     :after #("box-blue") :reveal #(#(white box) #(flat box))
     :pattern "gather the stones with ?thing")

    (Beat "first-stone" "first-stone" liv.id
     "Liv takes the white stone from the box and places it at one end of the mat. ‘Just one,’ she says, holding up one finger. Mo looks at the stone and then at the blue and flat ones still in the box. ‘I can go next,’ they say. Liv moves her hand away and waits for them."
     "Liv played the white stone to begin the new round."
     :after #("gather-stones") :reveal #(#(white mat))
     :pattern "begin the new round with ?thing")

    (Beat "new-end" "welcome-turn" mo.id
     "Mo considers the two stones in the box. They hold a finger over the blue one, then over the flat one, without picking either up. Liv waits beside the mat. ‘Take your time,’ she says. Mo looks up with a small smile. ‘I am,’ they whisper. ‘My finger has a very important job.’"
     "Mo considers the next move in the new round."
     :after #("first-stone") :pattern "welcome the next turn with ?thing")

    (Beat "mat-edge" "trace-mat" mat
     "You trace the edge of the mat with one finger. A bit of the corner curls upward where Liv's cuff caught it. Mo presses it flat for a moment, then lifts their hand; the corner curls again. ‘It likes being up,’ they say. Liv smiles. The little mat has a dark stripe along each short edge."
     "You noticed the curled corner of the mat."
     :after #("jolt") :pattern "trace the edge of ?thing")

    (Beat "mo-sound" "hear-stones" mo.id
     "Mo tells you they chose the stones partly for their sounds. ‘The flat one goes tap. The blue one goes click. The white one is quiet if I put it down slowly.’ They say the words softly, one after another, as if trying out a song. Liv listens and makes a small click with her tongue."
     "Mo described the sounds of the game stones."
     :after #("test-memory") :pattern "ask ?thing about the sounds")

    (Beat "liv-mistake" "hear-mistake" liv.id
     "‘I saw two stones and decided the row was done,’ Liv says. ‘I didn't notice Mo's hand until they spoke.’ She turns her palm upward. ‘Next time I can ask before I move the mat.’ Mo points at her cuff and smiles. Liv looks down at it. ‘And perhaps ask my sleeve to wait too.’"
     "Liv described the mistake she made earlier."
     :after #("test-memory") :pattern "ask ?thing about the mistake"))
  :rooms [street.id road.id shed.id shelf.id]
  :closed [shed.id shelf.id]
  :cast {liv.id street.id mo.id street.id}
  :props {slip.id shelf.id
          mat street.id tray street.id box street.id
          blue mat white mat flat mo.id}
  :local {mat (Entity "feature" "game mat" #("mat")
                 "A small mat with a dark stripe along each short edge.")
          tray (Entity "feature" "slip tray" #("tray")
                  "A shallow tray beside the game mat.")
          box (Entity "feature" "stone box" #("box")
                 "A small open box with room for the game stones.")
          blue (Entity "feature" "blue stone" #("blue")
                  "A smooth blue game stone.")
          white (Entity "feature" "white stone" #("white")
                   "A pale game stone.")
          flat (Entity "feature" "flat stone" #("flat")
                  "A flat game stone with a rounded end.")}
  :fixtures [slip.id mat tray box blue white flat]
  :open-holders {mat "on" tray "on" box "in"}
  :aliases {liv.id #("liv") mo.id #("mo") slip.id #("stock slip" "slip")}
  :answers {"where are the pieces and the slip" pieces-and-slip
            "whose turn was interrupted" turn-state
            "how will the game resume" plan-state
            "what happened to the stock slip" slip-state
            "what is on the mat" mat-state
            "where is the blue stone" (fn [w] (at-item w blue))
            "where is the flat stone" (fn [w] (at-item w flat))
            "where is the stock slip" (fn [w] (at-item w slip.id))}
  :village v))

(setv common #("warn liv about the mat"
               "where are the pieces and the slip"
               "free the mat with liv"
               "where are the pieces and the slip"
               "hear the turn from mo"
               "hear the reach from liv"
               "reconstruct the turn with mat"
               "test the memory with liv")
      bridge #("where are the pieces and the slip"
               "ask liv to show the slip"
               "where are the pieces and the slip"
               "compare the counts with mo"
               "where are the pieces and the slip"
               "ask liv to return the slip"
               "where are the pieces and the slip"
               "hear the offer from mo")
      row-route #("choose the row with liv"
                  "where are the pieces and the slip"
                  "restore the blue stone with mat"
                  "where are the pieces and the slip"
                  "finish the turn with mo"
                  "where are the pieces and the slip"
                  "admire the row with liv")
      new-route #("choose a new round with liv"
                  "where are the pieces and the slip"
                  "box the blue stone with box"
                  "where are the pieces and the slip"
                  "gather the stones with mo"
                  "where are the pieces and the slip"
                  "begin the new round with liv"
                  "where are the pieces and the slip"
                  "welcome the next turn with mo")
      extras #("trace the edge of mat"
               "ask mo about the sounds"
               "ask liv about the mistake"))

(setv walkthroughs
      {"row-end" (+ common bridge row-route)
       "new-end" (+ common bridge new-route)}
      optional-walkthroughs
      {"row-end" (+ common extras bridge row-route)
       "new-end" (+ common extras bridge new-route)})
