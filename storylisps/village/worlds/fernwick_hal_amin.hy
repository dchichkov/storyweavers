"Hal, Sam, and the folded notice."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hal (v.fact "hal-amin")
      mara (v.fact "mara-gill")
      sam (v.fact "sam-flint")
      annex (v.fact "fernwick-school-annex")
      library (v.fact "cress-steps-library")
      road (v.fact "fern-road")
      lane (v.fact "cress-lane")
      patch "hal-paper-patch"
      notice "hal-paper-notice"
      tray "hal-paper-tray"
      board "hal-paper-board"
      cover "hal-paper-cover"
      streak "hal-paper-streak"
      card "hal-paper-card")

(assert (= #((get hal.fields "pronouns") (get mara.fields "pronouns")
             (get sam.fields "pronouns"))
           #("he" "she" "they")))
(assert (= (get hal.fields "role") "librarian"))
(assert (in library.id (hal.targets "works-at")))
(assert (annex.allowed? "manage" hal.id))
(assert (in lane.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("hal-amin" "mara-gill" "sam-flint"
                     "fernwick-school-annex" "cress-steps-library"
                     "fern-road" "cress-lane"))

(defn notice-place [w]
  (at-item w notice))

(defn rumor-state [w]
  (cond
    (in "sam-words" w.story)
      "Sam said Hal must have put the notice in the bin. They saw a scrap go into a bin, but couldn't read it. Mara had told them the board was empty."
    (in "mara-view" w.story)
      "Mara saw an empty board and told Sam the notice was gone. She didn't see anything go into the bin."
    (in "hear-rumor" w.story)
      "Mara says Sam told her Hal had put the notice in the bin. You haven't yet heard Sam's own words."
    True
      "Mara has just repeated a story that Hal put the notice in the bin. You haven't asked her where it came from."))

(defn scrap-state [w]
  (cond
    (in "name-scrap" w.story)
      "Hal says the piece he put in the bin was the old backing from the board. Sam saw a piece go in, but couldn't see its writing."
    (in "sam-words" w.story)
      "Sam saw Hal put a piece of paper in the bin. They couldn't tell what was on it."
    True
      "You don't yet know what Sam saw go into the bin."))

(defn reading-state [w]
  (cond
    (in "cover-notice" w.story)
      (if (in "make-card" w.story)
        "The folded notice is under the cover. The card on the cover says the reading is at three."
        "The folded notice is under the cover. Its writing isn't visible from outside.")
    (in "mount-notice" w.story)
      "The notice is open on the board. The wet edge has a streak, but the line saying three can still be read."
    (in "wet-test" w.story)
      "The notice is open in the tray. The wet edge has a streak; the line saying three is still clear."
    (in "read-fold" w.story)
      "The notice is open in the tray. The line inside the fold says the reading is at three."
    (in "lift-paper" w.story)
      "Hal has opened the paper in the tray. The wet edge is hard to read; the line inside the fold is still clear."
    True
      "The paper on the paving is folded with its blank back facing up. Its writing isn't visible."))

(defn plan-state [w]
  (cond
    (in "cover-end" w.story)
      "The notice is sheltered in the tray, with a card on the cover giving the time."
    (in "board-end" w.story)
      "The notice is open on the board, including the streak made by the wet test."
    (in "make-card" w.story)
      "The notice is under the cover and the time is on a card outside."
    (in "cover-notice" w.story)
      "The notice is under the cover. Mara hasn't made the outside card yet."
    (in "mount-notice" w.story)
      "The notice is open on the board. Its wet streak is visible."
    (in "choose-cover" w.story)
      "You chose to shelter the notice. It is still open in the tray."
    (in "choose-board" w.story)
      "You chose to show the notice on the board. It is still open in the tray."
    (in "weigh-plans" w.story)
      "The choice is between showing the marked original and protecting it under a cover."
    True
      "No plan for the notice has been chosen."))

(defn witness-state [w]
  (cond
    (in "sam-words" w.story)
      "Mara saw the empty board. Sam saw Hal put a scrap in a bin. Neither saw the writing on that scrap."
    (in "mara-view" w.story)
      "Mara saw the empty board, not the paper in the bin. You haven't heard what Sam saw."
    True
      "You haven't yet asked Mara what she saw herself."))

(setv story-type
  (connected-story
    "Hal and the Paper in the Bin"
    road.id
    "‘Sam says you put it in the bin!’ Mara calls. Hal stops beside an empty board on Fern Road. A folded sheet lies on the paving, blank side up, and a damp breeze lifts one corner. Hal's reading notice should be on the board. Mara wants people to know when to come; Hal wants to know what Sam actually saw."
    "Find out what happened to Hal's notice, then decide how to leave it for the reading."
    {"board-end" #("notice-on-board" "The marked notice stays open on the board.")
     "cover-end" #("notice-under-cover" "The notice stays under cover, with its time on the outside card.")}
    #(
      (Beat "hear-rumor" "hear-rumor" mara.id
        "Mara points at the bare board. ‘Sam said Hal must have put the notice in the bin. I thought that meant the reading was off.’ Hal speaks softly. ‘I haven't called it off.’ He looks at the folded paper on the paving but doesn't touch it yet. Mara wants to put people right before they miss the reading."
        "Mara repeated what Sam said about the notice."
        :pattern "hear the story from ?thing")

      (Beat "lift-paper" "lift-paper" hal.id
        "You point to the folded sheet. Hal lifts it from the paving and opens it in the shallow tray. The paper is damp along one edge, and the writing there has begun to run. Inside the fold is another line, still clear. ‘That's my notice,’ he says. Mara leans close, keeping her sleeve away from the wet paper."
        "Hal moved the notice from the paving into the tray."
        :after #("hear-rumor")
        :reveal #(#(notice tray))
        :pattern "open the paper with ?thing")

      (Beat "read-fold" "read-fold" hal.id
        "Hal follows the clear line with a finger held just above the paper. ‘Reading at three. I wrote the time twice, in case the fold hid one line.’ The wet edge has part of the other time, but Mara can't make out all of it. She smiles. ‘We know when to come, anyway. Now, how did it get here?’"
        "The clear line inside the fold gives the reading time."
        :after #("lift-paper")
        :pattern "read inside the fold with ?thing")

      (Beat "mara-view" "mara-view" mara.id
        "Mara looks from the board to the tray. ‘I saw the board empty and told Sam the notice was gone. I didn't see Hal put anything in a bin.’ She pauses. ‘Sam came back and said he must have put it in the bin. I made that sound certain when I told you. I shouldn't have.’"
        "Mara saw the empty board but not the paper in the bin."
        :after #("hear-rumor")
        :pattern "separate the seeing with ?thing")

      (Beat "sam-words" "sam-words" sam.id
        "Sam is on Cress Lane, near the library. ‘I said he must have put it in the bin,’ they admit. ‘Mara told me the board was empty, and I saw Hal put a piece of paper in the bin. I put those two things together.’ Their warm voice drops. ‘I couldn't see what was written on the paper.’"
        "Sam explained the guess they made from two separate things."
        :after #("mara-view")
        :pattern "follow the story to ?thing")

      (Beat "scrap-view" "scrap-view" sam.id
        "Sam holds a hand out flat. ‘About that big. Folded once, I think. I was across the street, and I saw the white back as it went in. I didn't follow it into the bin.’ They shake their head. ‘I wanted to save Mara a walk for a reading that wasn't happening. Instead I sent her the wrong story.’"
        "Sam described the scrap without claiming to have read it."
        :after #("sam-words")
        :pattern "measure the memory with ?thing")

      (Beat "name-scrap" "name-scrap" hal.id
        "Back on Fern Road, Hal listens to Sam's account. ‘That was the old paper backing from the board. I took it off and put it in the bin myself.’ He touches the board's bare edge. ‘The notice was still here when I did that. I didn't see it fall, but the sheet in the tray is the one I wrote.’"
        "Hal identified the paper he put in the bin as old backing."
        :after #("read-fold" "scrap-view")
        :pattern "name the scrap with ?thing")

      (Beat "wet-test" "wet-test" hal.id
        "You ask whether the wet edge can be smoothed. Hal agrees to a small test. Your fingertip brushes the edge and the ink spreads into a dark streak. ‘Oh,’ you say. Hal looks closely. ‘The line inside the fold is still clear.’ Mara wants to get the paper up quickly; Hal wants to keep the rest of the ink from running."
        "The wet test made a visible streak on the notice."
        :after #("name-scrap")
        :reveal #(#(streak notice))
        :pattern "test the wet edge with ?thing")

      (Beat "weigh-plans" "weigh-plans" hal.id
        "Hal holds the cover above the tray without putting it down. ‘We can leave the notice open on the board. People can see my writing, streak and all, but the damp air can reach it.’ Mara taps the cover. ‘Or shelter it here and write the time outside. They won't see the original.’ Hal leaves the choice to you."
        "Hal and Mara described two ways to leave the notice."
        :after #("wet-test")
        :pattern "weigh the paper plans with ?thing")

      (Beat "choose-board" "choose-board" hal.id
        "You choose the board. ‘The streak looks worse,’ Mara says, ‘but people can read Hal's own line and see what happened to the edge.’ Hal nods. He hasn't moved the notice yet. He puts the cover back beside the tray and asks you to show him which part of the board can hold the paper open."
        "The board was chosen; the notice is still in the tray."
        :after #("weigh-plans")
        :group "paper-choice"
        :pattern "choose the open board with ?thing")

      (Beat "mount-notice" "mount-notice" hal.id
        "You point to the clear part of the board. Hal lifts the notice from the tray and places it there, open, with the clear line facing the street. The dark streak remains at the edge. He presses the dry corners against the board's clips. ‘Not much to look at,’ he says, ‘but that's the line I wrote, and anyone can see it.’"
        "Hal moved the notice onto the board."
        :after #("choose-board")
        :reveal #(#(notice board))
        :pattern "mount the notice with ?thing")

      (Beat "board-read" "board-read" mara.id
        "Mara steps back to the path and reads aloud. ‘Reading at three.’ She can make out the clear line without touching the paper. The streak shows beside it. ‘I thought the mark would make the whole thing useless,’ she says. ‘From here I can see both the mark and the time.’ Hal leaves the notice open."
        "Mara read the clear time on the marked notice."
        :after #("mount-notice")
        :pattern "read from the path with ?thing")

      (Beat "board-end" "board-end" hal.id
        "Hal stands beside the board for a moment, watching the corners hold. ‘I'll keep an eye on the damp,’ he says. Mara is already ready to tell the next person the reading is at three, not that it has been called off. The streak has not been hidden; the original line remains in view."
        "The open notice remains on the board."
        :after #("board-read")
        :pattern "leave the open notice with ?thing")

      (Beat "choose-cover" "choose-cover" hal.id
        "You choose to shelter the notice. Hal looks at the damp edge. ‘That will keep more air off it, but nobody will be able to read the line under the cover.’ Mara has an idea for the outside. For now the cover is still beside the tray, and the open notice is still where Hal placed it."
        "The cover was chosen; the notice remains open in the tray."
        :after #("weigh-plans")
        :group "paper-choice"
        :pattern "choose the sheltered tray with ?thing")

      (Beat "cover-notice" "cover-notice" hal.id
        "Hal folds the dry part of the notice inward, leaving the wet edge loose, and lowers the cover over the tray. The paper is now hidden from the path. Mara tries to read through the cover and laughs at herself. ‘No use. I can see the cover, not the time.’ Hal holds out a blank card for her."
        "Hal covered the notice in the tray."
        :after #("choose-cover")
        :reveal #(#(cover tray))
        :pattern "cover the notice with ?thing")

      (Beat "make-card" "make-card" mara.id
        "Mara writes ‘Reading at three’ on the card and places it on top of the cover. Her letters are large and dark. ‘This is my writing, not Hal's,’ she says. ‘People can see the time, but they'll have to wait to see his notice.’ Hal checks the time against what he read before the cover went on."
        "Mara placed a time card on the cover."
        :after #("cover-notice")
        :reveal #(#(card cover))
        :pattern "write the outside card with ?thing")

      (Beat "cover-end" "cover-end" hal.id
        "Hal leaves the notice under the cover. The card on top gives the time, while the original paper stays out of the moving air. Mara reads her own letters from the path and gives Hal a quick smile. ‘Three. I can tell people that without telling them you put anything in the bin.’"
        "The covered notice stays in the tray with the time outside."
        :after #("make-card")
        :pattern "leave the sheltered notice with ?thing")

      (Beat "mara-words" "mara-words" mara.id
        "‘I said the notice was gone because the board was empty,’ Mara says. ‘I didn't say I'd seen where it went. But when Sam came back with a guess, I passed it on as if Sam knew.’ She rubs her hands together. ‘Next time I can say what I saw first, and what I only heard after.’"
        "Mara recalled the words she passed to Sam."
        :after #("mara-view")
        :pattern "hear the first words from ?thing")

      (Beat "sam-distance" "sam-distance" sam.id
        "Sam points across Cress Lane. ‘I was about that far away when I saw Hal and the bin. The back of the paper was white. I couldn't see the other side, and I didn't ask him what it was.’ They give a short sigh. ‘I was sure for about a minute. That was long enough to tell Mara.’"
        "Sam recalled the distance and the blank side they saw."
        :after #("sam-words")
        :pattern "mark the distance with ?thing")

      (Beat "hal-work" "hal-work" hal.id
        "Hal smiles at the question. ‘I work at Cress Steps Library. Today I wanted the reading time where people on Fern Road could see it.’ He also helps manage the school annex, but this notice is his own plan for the reading. ‘A board outside can reach someone who isn't on the way into either building.’"
        "Hal explained why he wanted a notice on the road."
        :after #("hear-rumor")
        :pattern "ask ?thing about the reading")

      (Beat "mara-damp" "mara-damp" mara.id
        "Mara holds out her hand to the air. ‘It feels damp, even when there aren't drops falling. I thought a wet mark meant nobody could read the paper at all.’ She glances at Hal. ‘That clear line changed my mind. Still, I can see why he'd want to keep the rest of the ink out of the air.’"
        "Mara explained why the damp mark worried her."
        :after #("wet-test")
        :pattern "talk about damp air with ?thing")
    )
    :rooms [road.id lane.id]
    :cast {hal.id road.id mara.id road.id sam.id lane.id}
    :props {patch road.id notice patch tray road.id board road.id
            cover road.id streak None card None}
    :local {
      patch (Entity "feature" "the paving patch" #("patch")
              "A patch of paving beside the path.")
      notice (Entity "feature" "Hal's notice" #("notice" "paper" "sheet")
               "Hal's folded paper notice for the reading.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray beside the board.")
      board (Entity "feature" "the notice board" #("board")
              "A board with clips for a sheet of paper.")
      cover (Entity "feature" "the tray cover" #("cover")
              "A solid cover sized for the shallow tray.")
      streak (Entity "feature" "the ink streak" #("streak")
               "A dark streak where wet ink spread.")
      card (Entity "feature" "the time card" #("card")
             "Mara's card says reading at three.")}
    :fixtures [patch notice tray board cover streak card]
    :open-holders {patch "on" tray "in" board "on" cover "on" notice "on"}
    :holder-covers {tray cover}
    :aliases {hal.id #("hal") mara.id #("mara") sam.id #("sam")}
    :answers {"where is the notice" notice-place
              "what is the story" rumor-state
              "what went in the bin" scrap-state
              "what can be read" reading-state
              "what is the plan" plan-state
              "what did the witnesses see" witness-state}
    :village v))

(setv common
  #("hear the story from mara"
    "where is the notice"
    "open the paper with hal"
    "where is the notice"
    "read inside the fold with hal"
    "separate the seeing with mara"
    "go to cress lane"
    "follow the story to sam"
    "measure the memory with sam"
    "go to fern road"
    "name the scrap with hal"
    "test the wet edge with hal"
    "weigh the paper plans with hal"))

(setv walkthroughs
  {"board-end"
    (+ common
      #("choose the open board with hal"
        "what is the plan"
        "mount the notice with hal"
        "where is the notice"
        "read from the path with mara"
        "leave the open notice with hal"))
   "cover-end"
    (+ common
      #("choose the sheltered tray with hal"
        "what is the plan"
        "cover the notice with hal"
        "where is the notice"
        "write the outside card with mara"
        "leave the sheltered notice with hal"))})

(setv optional-common
  #("hear the story from mara"
    "ask hal about the reading"
    "where is the notice"
    "open the paper with hal"
    "what can be read"
    "read inside the fold with hal"
    "separate the seeing with mara"
    "hear the first words from mara"
    "go to cress lane"
    "follow the story to sam"
    "mark the distance with sam"
    "measure the memory with sam"
    "what did the witnesses see"
    "go to fern road"
    "name the scrap with hal"
    "what went in the bin"
    "test the wet edge with hal"
    "talk about damp air with mara"
    "weigh the paper plans with hal"))

(setv optional-walkthroughs
  {"board-end"
    (+ optional-common
      #("choose the open board with hal"
        "mount the notice with hal"
        "what can be read"
        "read from the path with mara"
        "leave the open notice with hal"))
   "cover-end"
    (+ optional-common
      #("choose the sheltered tray with hal"
        "cover the notice with hal"
        "what can be read"
        "write the outside card with mara"
        "what can be read"
        "leave the sheltered notice with hal"))})
