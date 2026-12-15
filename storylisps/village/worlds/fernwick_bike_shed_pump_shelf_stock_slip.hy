"Beth and Sam have a small break to study on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "fernwick-bike-shed-pump-shelf-stock-slip")
      shed (v.fact "fernwick-bike-shed")
      shelf (v.fact "fernwick-bike-shed-pump-shelf")
      road (v.fact "bracken-hill")
      beth (v.fact "beth-knox")
      sam (v.fact "sam-flint")
      board "pump-break-board"
      clip "pump-break-clip"
      chip "pump-break-chip"
      patch "pump-break-patch"
      tray "pump-break-tray")

(assert (and (= (get slip.fields "count") 9)
             (= (slip.attribute "base") "paper")))
(assert (and (= (slip.one "owner") shed.id)
             (= (slip.one "kept-at") shelf.id)
             (slip.allowed? "shift" beth.id)
             (slip.allowed? "take" beth.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (get shelf.fields "access") "staff")
             (= (get shelf.slots "shelf") {"access" "keeper" "cover" "full" "height" "high"})))
(assert (and (= (road.attribute "access") "open")
             (in "school-brae" (road.targets "joins"))
             (= (shed.one "street") road.id)))
(assert (and (= (get beth.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")
             (in beth.id (shed.targets "stewards"))
             (in sam.id (shed.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("fernwick-bike-shed-pump-shelf-stock-slip"
                     "fernwick-bike-shed"
                     "fernwick-bike-shed-pump-shelf"
                     "bracken-hill"
                     "beth-knox"
                     "sam-flint"))

(defn slip-place [w]
  (at-item w slip.id))

(defn chip-place [w]
  (at-item w chip))

(defn clip-state [w]
  (cond
    (in "fit-chip" w.story)
      "Sam fitted the piece back into the clip. The fit may not last."
    (in "save-chip" w.story)
      "The clip and the piece are separate. The piece is on the tray."
    (in "press-clip" w.story)
      "Sam's press separated a piece from the cracked clip."
    True
      "The wooden clip has a crack, but no piece has come away yet."))

(defn promise-state [w]
  (cond
    (in "point-break" w.story)
      "Beth promised Sam a clear look at a break before she flattened it. Sam has seen this break."
    (in "remember-promise" w.story)
      "Beth promised Sam a clear look at a break before she flattened it. They have not seen this break clearly yet."
    True
      "Beth has not yet told you what she promised Sam."))

(defn count-state [w]
  (if (in "check-count" w.story)
    "Beth says the count linked to the plain slip is nine items. That is not a fresh count of the shelf."
    "The plain slip belongs with the Pump Shelf count. Beth has not yet told you the number."))

(defn choice-state [w]
  (cond
    (in "seat-slip" w.story)
      "The piece is fitted to the clip, and Beth has set the slip in the clip."
    (in "fit-chip" w.story)
      "The piece is fitted to the clip; Beth has not yet moved the slip into it."
    (in "save-slip" w.story)
      "The piece is separate on the tray, and Beth holds the slip."
    (in "save-chip" w.story)
      "The piece is separate on the tray; the slip is still on the board."
    (in "choose-repair" w.story)
      "Sam chose to fit the piece. Nothing moved with that choice."
    (in "choose-evidence" w.story)
      "Beth chose to keep the pieces separate. Nothing moved with that choice."
    True
      "Neither way has been chosen."))

(defn press-state [w]
  (if (in "press-clip" w.story)
    "Sam pressed the cracked end, expecting it to settle. A piece came away instead."
    "Sam has not pressed the cracked end."))

(setv story-type
  (connected-story
    "Beth's Promise and the Spring Clip"
    road.id
    "A wooden clip gives a sharp clack outside the Bike Shed. Beth catches a plain brown slip before it can blow off a small board. Sam reaches for the clip, then stops. A crack runs along one end. The board is tipping toward the curb, and Beth has both hands full. 'Could you steady it?' she asks. 'There's something I promised Sam.'"
    "Help Beth and Sam deal with the cracked clip and the Pump Shelf slip."
    {"repair-end" #("clip-fitted" "The slip rests in the fitted clip on the board.")
     "evidence-end" #("break-kept" "The piece remains separate on the tray, and Beth holds the slip.")}
    #(
      (Beat "steady-board" "steady-board" beth.id
        "You steady the board while Beth lays the brown slip on it. She keeps a hand near the paper until it lies flat. The little wooden clip rests at the other end, its spring still holding the two sides together. Sam watches the crack rather than reaching for it. 'Thanks,' Beth says. 'Now I can tell you why I stopped them.'"
        "You steadied the board; Beth placed the slip on it."
        :reveal #(#(slip.id board))
        :pattern "steady the board with ?thing")

      (Beat "remember-promise" "remember-promise" beth.id
        "Beth points to the cracked end. 'Last time a clip broke, I pressed the pieces flat before Sam saw where they had parted. I promised I'd let them have a clear look first next time.' Sam nods. 'I can often tell more from the break than from a tidy repair.' Beth draws back her hand. The slip stays where she set it."
        "Beth remembered her promise to let Sam see a break before flattening it."
        :after #("steady-board")
        :pattern "hear the promise from ?thing")

      (Beat "press-clip" "press-clip" sam.id
        "Sam leans close. 'I think this end is only bent. One light press should show us.' They press the wood with a thumb. Snap. A small piece jumps onto the clear patch by the board. Sam pulls their hand away. 'Oh. I made the break bigger.' Beth catches her breath, but does not reach for either piece."
        "Sam pressed the cracked clip and a piece fell away."
        :after #("remember-promise")
        :reveal #(#(chip patch))
        :pattern "test the cracked end with ?thing")

      (Beat "point-break" "point-break" sam.id
        "You point to the pale edge on the piece, then to the matching edge on the clip. Sam crouches without moving either piece. 'There. The wood split along that line before I pressed it. My thumb finished the job.' Beth joins them and gives Sam time to see both edges. The piece stays on the patch, apart from the clip."
        "You showed Sam the two edges before either piece was flattened."
        :after #("press-clip")
        :pattern "show ?thing the break")

      (Beat "check-count" "check-count" beth.id
        "Beth looks at the slip without picking it up. 'It goes with the Pump Shelf. The count for it is nine items,' she says. The paper is plain and oval, with a soft brown surface and a gray edge. 'That number isn't a count we've just done. I brought the slip out while Sam and I worked with the clip.'"
        "Beth identified the slip and the count linked to it."
        :after #("point-break")
        :pattern "ask ?thing about the count")

      (Beat "weigh-ways" "weigh-ways" sam.id
        "Sam holds a finger near the piece, not on it. 'I could fit that end back into the clip. It might grip the slip again, though I can't promise the fit will last.' Beth points to the empty tray. 'Or we could keep the piece apart so you can study the split later. I'll hold the slip myself.' They ask you which is worth doing now."
        "Sam and Beth offered a temporary fit or separate pieces for later study."
        :after #("check-count")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-repair" "choose-repair" sam.id
        "You ask Sam to try the fit. They look once more at the two pale edges, then nod. 'I've seen what I needed to see. I'll put the piece back without pressing the whole end flat.' Beth keeps her hand clear of the board. The piece is still on the patch, and the slip has not moved."
        "Sam agreed to try fitting the piece; nothing moved yet."
        :after #("weigh-ways") :group "clip-choice"
        :pattern "choose repair with ?thing")

      (Beat "fit-chip" "fit-chip" sam.id
        "Sam picks the piece off the patch and eases its narrow end into the split. Their thumb and finger hold the sides just long enough for the piece to sit in place. They let go. It stays, though a fine line remains in the wood. 'A fit, not a new clip,' Sam says. Beth bends to see the line."
        "Sam fitted the actual piece back into the clip."
        :after #("choose-repair")
        :reveal #(#(chip clip))
        :pattern "fit the chip with ?thing")

      (Beat "seat-slip" "seat-slip" beth.id
        "Beth lifts the slip from the board and eases one edge into the clip. Sam holds the spring open for her, keeping clear of the fitted end. When they release it, the paper stays upright above the board. 'There,' Beth says, with a quick smile. 'I can see it without putting a finger over the count slip.'"
        "Beth placed the stock slip in the fitted clip."
        :after #("fit-chip")
        :reveal #(#(slip.id clip))
        :pattern "seat the slip with ?thing")

      (Beat "repair-end" "finish-repair" sam.id
        "Sam taps the board beside the clip. The slip shakes but stays in place. 'It will do while we are here,' they say. 'If that end shifts, I'll know this little fit has come loose.' Beth leaves the slip in the clip for now. The piece is no longer separate on the patch; its pale line can still be seen in the wood."
        "The fitted clip holds the slip on the board for now."
        :after #("seat-slip")
        :pattern "test the fitted clip with ?thing")

      (Beat "choose-evidence" "choose-evidence" beth.id
        "You ask Beth to keep the break for Sam to study. 'All right,' she says. 'The slip can stay with me instead of going back into the clip.' Sam nods toward the tray. 'The piece can lie there without being pressed back into the split.' Beth has not picked up the slip, and the piece is still on the patch."
        "Beth agreed to keep the pieces separate; nothing moved yet."
        :after #("weigh-ways") :group "clip-choice"
        :pattern "choose evidence with ?thing")

      (Beat "save-chip" "save-chip" sam.id
        "You pick up the piece by its broad sides and set it on the tray. Sam turns the tray a little so the pale edge catches the light. 'That's the line I want to see again,' they say. The clip remains on the board with its broken end open. Nothing has been fitted or pressed back together."
        "You moved the separate piece from the patch to the tray."
        :after #("choose-evidence")
        :reveal #(#(chip tray))
        :pattern "save the chip with ?thing")

      (Beat "save-slip" "save-slip" beth.id
        "Beth lifts the stock slip from the board and holds it by its gray edge. 'I'll keep this with me while Sam looks at the wood,' she says. The empty clip remains on the board, and the piece remains apart on the tray. Sam can bring the two edges near each other later without having to pull a repair apart."
        "Beth took the stock slip into her own hand."
        :after #("save-chip")
        :reveal #(#(slip.id beth.id))
        :pattern "return the slip to ?thing")

      (Beat "evidence-end" "finish-evidence" sam.id
        "Sam bends over the tray. 'I can see the long split and the fresh pale end separately now.' They point from the chip to the clip without joining them. Beth holds the slip close against the breeze. 'Take your time,' she says. Sam smiles. 'I will. I was rather too quick with my thumb the first time.'"
        "Sam can study the separate piece while Beth holds the slip."
        :after #("save-slip")
        :pattern "study the saved break with ?thing")

      (Beat "ask-nine" "ask-nine" beth.id
        "Beth rubs a thumb against her own finger as she thinks. 'The slip is for a count of nine items. It doesn't tell us that nine are on the shelf this minute. We'd have to count them to know that.' She glances toward the shed. 'A number can be useful without answering every question we might ask.'"
        "Beth distinguished the count linked to the slip from a fresh count."
        :after #("check-count")
        :pattern "ask ?thing what nine means")

      (Beat "ask-press" "ask-press" sam.id
        "Sam gives a short laugh. 'I thought the wood would settle if I pressed it. I was wrong. The piece showed me that the split went farther than I could see.' They hold up their thumb. 'This was my test tool. I might choose my eyes first next time.' Beth smiles at the thumb, then at Sam."
        "Sam explained the mistaken press."
        :after #("press-clip")
        :pattern "ask ?thing about the thumb")

      (Beat "ask-promise" "ask-promise" beth.id
        "Beth remembers the earlier clip. 'I wanted it neat, so I flattened the loose end at once. Sam was kind about it, but they couldn't see the shape of the break afterward.' She pauses. 'I promised to give them a look before doing that again. It was a small promise, but I meant it.'"
        "Beth explained why she made the promise."
        :after #("remember-promise")
        :pattern "ask ?thing why she promised")

      (Beat "ask-split" "ask-split" sam.id
        "Sam draws a short line in the air. 'The long pale edge is where the wood had already started to part. The fresh end showed where my press finished it. I saw both before anyone fitted the chip.' They lower their hand. 'Seeing them once helps, though having the pieces apart would let me look again.'"
        "Sam described what they saw at the break."
        :after #("point-break")
        :pattern "ask ?thing about the pale edge")

      (Beat "ask-shelf" "ask-shelf" beth.id
        "Beth points toward the Bike Shed. 'The Pump Shelf is inside. Its shelf is high, and that's where the slip is kept.' She looks back at you. 'I brought the slip out for this work. It's a small piece of paper, but I know where it belongs when we're finished with it.' A breeze lifts her sleeve."
        "Beth described where the slip is normally kept."
        :after #("steady-board")
        :pattern "ask ?thing where the slip belongs")

      (Beat "ask-clip" "ask-clip" sam.id
        "Sam touches the spring with one finger and then takes their hand away. 'The spring can still bring the sides together. The trouble is the wood at the end. A chip fitted into that split may stay for a while, or it may work loose.' They look at Beth. 'Either way, I know what I saw before we did anything with it.'"
        "Sam explained the difference between the spring and the split wood."
        :after #("point-break")
        :pattern "ask ?thing about the spring")
     )
    :rooms [road.id shed.id shelf.id]
    :closed [shed.id shelf.id]
    :cast {beth.id road.id sam.id road.id}
    :props {slip.id beth.id
            board road.id
            clip board
            chip None
            patch road.id
            tray road.id}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small board with room for the slip and the clip.")
            clip (Entity "feature" "the wooden spring clip" #("clip" "spring clip")
                   "A small wooden clip with a metal spring.")
            chip (Entity "feature" "the wood chip" #("chip")
                   "A small piece of wood with a pale edge.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the board.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a flat bottom.")}
    :fixtures [slip.id board clip chip patch tray]
    :open-holders {board "on" clip "in" patch "on" tray "on"}
    :aliases {beth.id #("beth")
              sam.id #("sam")
              slip.id #("stock slip" "slip")}
    :answers {"where is the stock slip" slip-place
              "where is the chip" chip-place
              "what happened to the clip" clip-state
              "what did beth promise" promise-state
              "what does the count mean" count-state
              "which way was chosen" choice-state
              "what did sam do" press-state}
    :village v))

(setv common
  #("steady the board with beth"
    "where is the stock slip"
    "where is the chip"
    "hear the promise from beth"
    "what did beth promise"
    "test the cracked end with sam"
    "where is the chip"
    "show sam the break"
    "what did beth promise"
    "ask beth about the count"
    "weigh the two ways with sam"))

(setv repair-route
  #("choose repair with sam"
    "which way was chosen"
    "where is the chip"
    "fit the chip with sam"
    "where is the chip"
    "where is the stock slip"
    "seat the slip with beth"
    "where is the stock slip"
    "test the fitted clip with sam"))

(setv evidence-route
  #("choose evidence with beth"
    "which way was chosen"
    "where is the chip"
    "save the chip with sam"
    "where is the chip"
    "where is the stock slip"
    "return the slip to beth"
    "where is the stock slip"
    "study the saved break with sam"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "evidence-end" (+ common evidence-route)})

(setv optional-walkthroughs
  {"evidence-end"
   (+ common
      #("ask beth what nine means"
        "ask sam about the thumb"
        "ask beth why she promised"
        "ask sam about the pale edge"
        "ask beth where the slip belongs"
        "ask sam about the spring"
        "what does the count mean")
      evidence-route)})
