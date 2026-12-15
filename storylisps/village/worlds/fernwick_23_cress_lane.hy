"Lake's welcome takes a turn on Cress Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      hal (v.fact "hal-amin")
      library (v.fact "cress-steps-library")
      sheet "welcome-sheet"
      patch "welcome-grass"
      board "welcome-board"
      tray "welcome-tray"
      strip "welcome-strip"
      scraps "welcome-scraps")

(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") lane.id)
             (= (lane.attribute "access") "open")))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (in sam.id (lake.targets "parent")))
(assert (library.allowed? "manage" sam.id))

(setv entry-room lane.id
      anchor-facts #("fernwick-23-cress-lane" "cress-lane" "sam-flint"
                     "lake-flint" "hal-amin" "cress-steps-library"))

(defn sheet-place [w]
  (at-item w sheet))

(defn strip-place [w]
  (at-item w strip))

(defn welcome-plan [w]
  (cond
    (in "board-end" w.story)
      "Lake turned the sheet over on the board for Sam. The welcome is open to view."
    (in "tray-end" w.story)
      "Lake turned the sheet over in the tray for Sam. The welcome is open to view."
    (in "choose-board" w.story)
      "Lake chose the board. The welcome is still face down until Lake shows Sam."
    (in "choose-tray" w.story)
      "Lake chose the tray. The welcome is still face down until Lake shows Sam."
    (in "hear-sam" w.story)
      "Sam has arrived, and Lake is deciding how to show them the welcome."
    (in "arrival" w.story)
      "Sam has come out sooner than Hal and Lake expected. Lake has not shown them the welcome."
    True
      "Lake wants to surprise Sam with a welcome. The writing is face down."))

(defn attempt-state [w]
  (if (in "try-span" w.story)
    "You and Lake tried the wide welcome, but a passing foot showed there wasn't room. You left the sheet where it was."
    "Lake has not tried stretching the sheet across the path."))

(defn arrival-state [w]
  (if (in "arrival" w.story)
    "Sam came out of the house before the welcome was ready. They saw the back of the sheet, not its writing."
    "Hal and Lake expect Sam, but Sam has not come out to them yet."))

(defn strip-state [w]
  (cond
    (in "trim-strip" w.story)
      (+ "The strip was torn shorter for the tray; the torn pieces are on the grass. "
         (strip-place w))
    (in "band-board" w.story)
      (+ "The strip was fitted around the board without tearing it. "
         (strip-place w))
    True
      (+ "The strip is still whole. " (strip-place w))))

(setv story-type
 (connected-story
  "Lake's Welcome in the Wind"
  lane.id
  "A sheet of paper hits the paved path outside 23 Cress Lane. Lake catches one corner with a boot, but a little wind keeps lifting the other. Hal stands by the grass with a board and a tray. ‘It's for Sam,’ Lake whispers. ‘They shouldn't see the writing yet!’ The sheet lies face down, and someone is coming along the path."
  "Help Lake make a surprise welcome for Sam without leaving it across the public path."
  {"board-end" #("welcome-on-board"
                  "The welcome stays on the board, with the strip still whole.")
   "tray-end" #("welcome-in-tray"
                 "The welcome stays in the tray, and the torn pieces remain on the grass.")}
  #(
    (Beat "call-hal" "call-hal" hal.id
      "You call Hal over before the loose corner can lift again. He catches it with a finger, then lets Lake keep their boot on the paper. ‘Sam's had a long day,’ he says softly. ‘Lake wanted to make the walk home a happy one.’ Lake grins. ‘A really big welcome. Big enough to see from the end of the lane.’"
      "Hal explains Lake's surprise welcome."
      :pattern "call ?thing to the sheet")

    (Beat "try-span" "try-span" lake.id
      "Lake points across the path. ‘Let's stretch it right out!’ You reach for the sheet with them, but a passerby steps around the raised corner. Lake pulls their hands back before either of you moves it. ‘Oh. We'd be in the way.’ The passerby continues, and the sheet is still face down where it fell."
      "The wide plan failed before the sheet was moved."
      :after #("call-hal") :pattern "try to span the path with ?thing")

    (Beat "study-grass" "study-grass" patch
      "You study the narrow grass edge. There is room for Hal's board and tray there, with the paved path beside them. Lake crouches next to you and holds both hands out to show the width of the paper. ‘Not across there, then. Here?’ Hal nods, though he says the sheet will still need something to keep it from lifting."
      "The grass edge offers space beside the path."
      :after #("try-span") :pattern "study the edge at ?thing")

    (Beat "clear-sheet" "clear-sheet" sheet
      "You lift the sheet by two corners and carry it the short distance onto the grass. Lake keeps the writing face down as you lower it. The paved path is clear again. A corner curls against your hand, and Lake presses it flat. ‘That was nearly a welcome for somebody's shoe,’ they say, making Hal laugh."
      "The visitor moved the sheet from the path to the grass."
      :after #("study-grass") :reveal #(#(sheet patch))
      :pattern "move the welcome onto the grass with ?thing")

    (Beat "hear-words" "hear-words" lake.id
      "Lake leans close so their voice won't carry to the house. ‘It says welcome back, Sam. And there's a wheel with a very big smile.’ They hold up a finger. ‘Don't turn it over yet. I want to see their face first.’ Hal looks toward the door and offers to watch for Sam while you and Lake decide where the paper can rest."
      "Lake described the hidden welcome."
      :after #("clear-sheet") :pattern "hear the secret from ?thing")

    (Beat "test-supports" "test-supports" hal.id
      "Hal taps the board and then the lip of the shallow tray. The board is broad enough to show the whole sheet; the tray would hold its edges closer together. A long paper strip lies beside them. ‘We could use that with either one,’ he says. Lake tries to look along the lane and keep a hand on the sheet at the same time."
      "Hal pointed out two supports and the paper strip."
      :after #("hear-words") :pattern "test the supports with ?thing")

    (Beat "arrival" "notice-arrival" hal.id
      "The wooden door opens behind Hal. Sam steps out and blinks in the light, and Lake takes a sharp breath. ‘I got home early,’ Sam says. ‘I came in before you were out here.’ They have only seen the blank back of the sheet. Hal turns his board sideways, too late to hide it, and Lake puts both hands over their own eyes."
      "Sam came outside before the welcome was ready."
      :after #("test-supports") :reveal #(#(sam.id lane.id))
      :pattern "notice the door with ?thing")

    (Beat "hear-sam" "hear-sam" sam.id
      "Sam looks from Lake's covered eyes to the blank paper. ‘Am I meant to shut mine?’ Lake peers between two fingers. ‘Yes, please. But don't go away!’ Sam smiles and closes their eyes. They would rather stand here with Lake than go back inside. Hal asks Lake to pick a support quickly, before the paper lifts again."
      "Sam agreed to wait with their eyes closed while Lake chooses."
      :after #("arrival") :pattern "hear the arrival from ?thing")

    (Beat "choose-board" "choose-board" lake.id
      "Lake points to the board. ‘That one. I want Sam to see all of it at once.’ Hal says the long strip can go around the board to hold the sheet. Lake nods and keeps one hand on the paper. Nothing has been lifted yet. Sam stands nearby with their eyes closed, trying not to smile at the sound of Lake's whisper."
      "Lake chose the board; the sheet remains on the grass."
      :after #("hear-sam") :group "welcome-choice"
      :pattern "choose the board with ?thing")

    (Beat "board-sheet" "board-sheet" sheet
      "You lift the sheet from the grass and settle it face down on the board. Lake guides a corner so it doesn't catch beneath the edge. The paper lies broad and flat, though one side still wants to curl. ‘It's nearly as wide as my arms,’ Lake says. Hal brings the strip close without putting it on yet."
      "The visitor moved the sheet onto the board."
      :after #("choose-board") :reveal #(#(sheet board))
      :pattern "settle the welcome on the board with ?thing")

    (Beat "band-board" "band-board" strip
      "You pass the long strip around the board and bring its ends together over the back of the sheet. Lake holds one end while you tuck the other beneath it. The strip stays whole, and the sheet stops curling. Hal lets go of the board. Sam hears the paper rustle and asks, ‘Is that a very small boat?’"
      "The whole strip now holds the sheet on the board."
      :after #("board-sheet") :reveal #(#(strip board))
      :pattern "fit the long band with ?thing")

    (Beat "board-ready" "board-ready" sam.id
      "‘Not a boat,’ Lake says and laughs. Sam keeps their eyes shut and holds out their hands, but Lake asks them to wait one more moment. You turn the board toward Sam without turning the sheet over. Hal makes room at the grass edge. Lake puts a hand on the paper, ready to show the writing themselves."
      "The board is ready for Lake to reveal the welcome."
      :after #("band-board") :pattern "ready the board for ?thing")

    (Beat "board-end" "show-board" lake.id
      "Lake turns the sheet over on the board. ‘Now!’ Sam opens their eyes and reads the big welcome. The wheel has three spokes and a very crooked smile. ‘That looks like a wheel I know,’ Sam says. Lake laughs and points out the tiny boots beneath it. The sheet rests on the board, held by the whole strip."
      "Lake showed Sam the welcome on the board."
      :after #("board-ready") :pattern "show the board with ?thing")

    (Beat "choose-tray" "choose-tray" lake.id
      "Lake points to the tray. ‘That one. The edges won't fly up.’ Hal agrees that its lip will help. The long strip could hold the paper too, though it looks much longer than the tray. Lake keeps their hand on the sheet; nobody has moved it yet. Sam waits with their eyes closed and asks whether they are allowed to guess."
      "Lake chose the tray; the sheet remains on the grass."
      :after #("hear-sam") :group "welcome-choice"
      :pattern "choose the tray with ?thing")

    (Beat "tray-sheet" "tray-sheet" sheet
      "You lift the sheet onto the tray, still face down. Lake helps tuck the edges inside its shallow lip. The paper bends a little at either end, but the middle lies flat. ‘It's like a bed with the blankets tucked in,’ Lake says. Hal holds the long strip over the tray and finds that its ends trail on the grass."
      "The visitor moved the sheet into the tray."
      :after #("choose-tray") :reveal #(#(sheet tray))
      :pattern "nest the welcome in the tray with ?thing")

    (Beat "trim-strip" "trim-strip" strip
      "You try folding the long strip around the tray. It comes loose and knocks the corner of the sheet up. Lake suggests tearing off the extra length; you do, and fit the shorter strip over the paper. Two torn pieces fall onto the grass. Lake had hoped to use the whole strip again for another welcome. They stare at the pieces, then pick one up to look at it."
      "The strip was shortened for the tray, leaving torn pieces on the grass."
      :after #("tray-sheet") :reveal #(#(strip tray) #(scraps patch))
      :pattern "shorten the band with ?thing")

    (Beat "tray-ready" "tray-ready" sam.id
      "Lake sets the little torn piece back beside the other. ‘We can still use the little bits for something,’ they say, though their voice is quieter. Sam hears them and asks if they need a hand. ‘Not yet. Just keep your eyes shut.’ You turn the tray toward Sam while Hal steadies its edge. The writing is still underneath."
      "The tray is ready, and Lake has noticed the cost of the torn strip."
      :after #("trim-strip") :pattern "ready the tray for ?thing")

    (Beat "tray-end" "show-tray" lake.id
      "Lake turns the sheet over in the tray. ‘You can look!’ Sam opens their eyes and reads the welcome, then bends close to the wheel with a smile. ‘Those boots look like mine,’ they say. Lake points to the three spokes and gives the wheel another name: ‘Sam's happy bike.’ The sheet stays in the tray, and the torn pieces remain on the grass."
      "Lake showed Sam the welcome in the tray."
      :after #("tray-ready") :pattern "show the tray with ?thing")

    (Beat "hal-library" "recall-library" hal.id
      "Hal remembers Sam stopping at the library after a day's work. ‘They help look after the place, too,’ he says. ‘Sometimes they come in with a question and leave with two more.’ He gives the board a light tap. ‘Lake made this welcome for Sam, though, not for a library shelf. Lake gets to decide when to show it.’"
      "Hal recalled Sam's care for the library."
      :after #("call-hal") :pattern "recall the library with ?thing")

    (Beat "lake-drawing" "recall-drawing" lake.id
      "Lake tells you about drawing the wheel. ‘I made the smile first. Then I had to fit the spokes around it.’ They spread three fingers and count them twice. ‘I know a wheel has more than that. This one needed room for its face.’ Hal says he particularly likes the boots, and Lake gives him a proud little bow."
      "Lake described making the wheel with a smile."
      :after #("hear-words") :pattern "recall the drawing with ?thing")

    (Beat "sam-early" "recall-early" sam.id
      "Sam explains why they came out sooner than expected. ‘I thought I heard Hal laugh. Then I heard Lake say something about a shoe, so I came to see.’ Their smile grows. ‘I didn't see the writing when I came out. I only saw the back of the paper and Lake looking very busy.’ Lake gives them a very important look."
      "Sam described what they saw on coming outside."
      :after #("hear-sam") :pattern "recall the early arrival with ?thing")
   )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {lake.id lane.id hal.id lane.id sam.id home.id}
  :props {sheet lane.id patch lane.id board patch tray patch strip patch scraps None}
  :local {sheet (Entity "feature" "the welcome sheet" #("sheet" "welcome")
                        "A broad sheet of paper with Lake's welcome on one side.")
          patch (Entity "feature" "the grass edge" #("grass" "edge")
                        "A narrow grass edge beside the paved path.")
          board (Entity "feature" "the welcome board" #("board")
                        "A broad board with room for the sheet.")
          tray (Entity "feature" "the welcome tray" #("tray")
                       "A shallow tray with a low lip.")
          strip (Entity "feature" "the paper strip" #("strip" "band")
                        "A strip of paper for holding the welcome.")
          scraps (Entity "feature" "the torn pieces" #("pieces" "scraps")
                         "Small pieces torn from the paper strip.")}
  :fixtures [sheet patch board tray strip scraps]
  :open-holders {patch "on" board "on" tray "in"}
  :aliases {sam.id #("sam") lake.id #("lake") hal.id #("hal")}
  :answers {"where is the welcome sheet" sheet-place
            "where is the paper strip" strip-place
            "what is the welcome plan" welcome-plan
            "what happened on the path" attempt-state
            "what did sam see" arrival-state
            "what happened to the strip" strip-state}
  :village v))

(setv common
  #("call hal to the sheet"
    "try to span the path with lake"
    "study the edge at grass"
    "move the welcome onto the grass with sheet"
    "hear the secret from lake"
    "test the supports with hal"
    "notice the door with hal"
    "hear the arrival from sam"))

(setv walkthroughs
  {"board-end"
   (+ common
      #("choose the board with lake"
        "settle the welcome on the board with sheet"
        "fit the long band with strip"
        "ready the board for sam"
        "show the board with lake"))
   "tray-end"
   (+ common
      #("choose the tray with lake"
        "nest the welcome in the tray with sheet"
        "shorten the band with strip"
        "ready the tray for sam"
        "show the tray with lake"))})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("recall the library with hal"
        "recall the drawing with lake"
        "recall the early arrival with sam"
        "what did sam see"
        "choose the board with lake"
        "what is the welcome plan"
        "settle the welcome on the board with sheet"
        "fit the long band with strip"
        "what happened to the strip"
        "ready the board for sam"
        "show the board with lake"))
   "tray-end"
   (+ common
      #("recall the drawing with lake"
        "recall the early arrival with sam"
        "choose the tray with lake"
        "nest the welcome in the tray with sheet"
        "shorten the band with strip"
        "where is the welcome sheet"
        "what happened to the strip"
        "recall the library with hal"
        "ready the tray for sam"
        "show the tray with lake"))})
