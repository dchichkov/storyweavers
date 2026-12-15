"Playable routes that carry a story item into another story."

(import collections [namedtuple])

(setv PortableRoute (namedtuple "PortableRoute"
        ["source" "source_goal" "item" "target" "moves" "effects" "ending" "question" "answer" "positions" "alternatives"]
        :defaults #(None #()))
      Arrival (namedtuple "Arrival" ["moves" "effects" "ending" "positions"])
      paper-wing-setup
        #("greet noel about the surprise" "ask anwar about the paper" "watch anwar clear the tray"
          "tell anwar about the wing" "play stones with ari" "discuss the hiding place with noel"
          "offer the torn sleeve to noel" "slide the parcel inside with anwar")
      dry-rack-setup
        #("ask jules about the rack" "go to alder boat store" "go to dry rack"
          "ask kit about the cloth" "test the fold with jules" "check both sides with kit"
          "show the borrowed box to jules" "test the bar on the box with jules")
      wood-comparison-setup
        #("ask erin about the comparison" "go to little acorn gallery" "ask erin about the examples"
          "lend the wood sample to erin" "write the comparison card with erin"
          "test the card height with sami" "ask tao about the card places")
      gauge-display-setup
        #("ask ula about the water notice" "go to copper notice room" "ask ula about the report"
          "show the reading copy to ula" "write the dated report with ula" "write the later question with selma"
          "compare the two cards with june")
      porch-drawing-setup
        #("ask kit about the drawing" "ask nora about holding the drawing" "visit the porch with nora"
          "go to alder boat store" "go to boat porch" "check the drawing with kit" "check the folder with nora"
          "fit the drawing with kit" "return the drawing to kit with nora" "read the porch offer with kit"
          "compare the drawing plans with kit")
      leat-board-setup
        #("ask niall about the board" "ask liv about the picture" "ask mo about the bird"
          "prepare the two places with niall" "check the picture marks with mo" "check the open question with liv"
          "check the board places with niall" "compare the two cards with mo" "read the sighting copy with mo")
      birchfield-return-setup
        #("ask iona about the map return" "go to birchfield reading room" "ask iona about the map to return"
          "return the borrowed map to iona" "check the loose page with edna"
          "write the return card with oona" "ask edna about the return plans")
      tray-note-setup
        #("ask ravi about the tray door" "ask zaki about the trays" "ask mika about the note"
          "visit the tray door with ravi" "go to bell green cafe" "go to tray door"
          "check the actual trays with zaki" "fan the loose note with mika"
          "return the note to the reader place with mika" "place the local weight with ravi"
          "fan the weighted note with mika" "compare the tray plans with zaki"
          "place jays bag on the note with mika" "fan the note under jays bag with mika")
      hatch-pointer-setup
        #("ask ada about the hatch" "ask jules about the left side" "ask mei about the right side"
          "ask nora about reading the sign" "ask ada to invite us to the hatch" "go to wren weigh house"
          "go to grain hatch" "prepare the two speaking sides with ada" "hear the left request with jules"
          "hear the right request with mei" "ask for the right request again with mei"
          "compare the two heard requests with ada" "ask jules about jules waiting plans"
          "ask mei about meis waiting plans" "discuss the waiting side with ada"
          "place jules pointer on the pad with ada" "check the pointer left from the reader place with nora"
          "turn the pointer right with ada" "check the pointer right from the reader place with nora")
      hatch-pointer-effects #("place-pointer" "test-pointer-left" "turn-pointer-right" "test-pointer-right")
      bird-rehearsal-setup
        #("ask femi about the rehearsal" "ask oded about the cue" "visit the step with femi" "go to loading step"
          "check the rehearsal path with femi" "agree the word with deniz" "test the spoken cue with deniz"
          "make the cue card with femi" "test the held card with deniz" "discuss the cues with oded"
          "choose the bird rehearsal with oded" "say the opening bird line with oded" "say the second bird line with deniz")
      stage-loop-setup
        #("ask fia about the stage" "ask rami about the slot" "ask salma about the inside" "set the paper stage with fia"
          "check the card sizes with salma" "try the upright blank with rami" "turn the blank sideways with rami"
          "pass the sideways blank with rami" "check the inside turn with salma" "clear the inside blank with salma"
          "check the top opening with rami" "close the tested top with rami" "discuss the picture entry with fia"
          "choose the stage loop with fia" "lift the blank with the loop with rami" "show the star with the loop with fia")
      asking-card-setup
        #("ask ray about the path picture" "ask mina about the picture" "ask tom about holding the picture"
          "visit the picture rail with tom" "go to maplefold menswear" "go to measure rail"
          "show the path picture with ray" "try the loose picture with ray" "ask tom to hold the picture"
          "clip the original picture with tom" "draw the first turn with ray" "draw the second turn with ray"
          "compare both picture turns with mina" "discuss which picture to give with ray"
          "agree what to show with ray" "give both sheets to their readers with tom")
      towel-guide-setup
        #("ask sami about the towel peg" "ask erin about her towel" "ask ron about his towel"
          "visit the towel peg with sami" "go to maple first aid room" "go to towel peg" "set out the towel places with sami"
          "check the towel peg with sami" "check the clean tray with erin" "check the towel bag with ron"
          "discuss the two towel plans with sami" "ask erin about her folded name" "ask ron about choosing a place"
          "check the borrowed guide with sami" "each keep a towel with erin" "walk to the room door with sami" "go to maple first aid room")
      two-ends-setup
        #("ask beni about the ruler" "ask fia about the panel" "measure the length with fia" "measure the width with fia"
          "ask rami about the other choices" "test the wider box with fia" "lift the panel with fia"
          "read the two ends strip with fia" "check both panel edges with fia" "check both inside edges with fia")
      booklet-setup
        #("ask pio about the way" "ask oded about the turns" "check long paddock with hana"
          "check kingfisher way with pio" "ask oded about the two plans" "give the wrapped booklet to pio"
          "ask pio for the booklet reply")
      four-appointment-setup
        #("ask ula about the room time" "ask selma what she heard" "ask ren what he heard"
          "compare the two accounts with ula" "visit the notice room with ula" "go to copper notice room"
          "ask nila about the two activities" "set the trial places with ula"
          "try the speaking overlap with nila" "try quiet writing with ren" "ask ula about the two plans"
          "show the appointment note to ula")
      writing-card-setup
        #("ask iona about the paper" "accept the invitation from iona" "go to birchfield reading room" "go to map drawer"
          "count sheets" "ask edna about copying the map" "ask oona about her picture" "ask iona how to share the sheets"
          "show the writing card to iona")
      jay-question-setup
        #("ask bea about the labels" "ask pavel about the plants" "ask celia about the note" "bring the plants out with pavel"
          "check the stems first with bea" "read after the stems with bea" "compare the stems and note with bea"
          "inspect beas labels with bea" "ask pavel about the plant stand" "practice following the plants with bea"
          "ask pavel about the potting scoop" "ask pavel about the seed brush" "ask pavel about the bench key"
          "discuss the label choice with bea" "show the plant question to bea")
      strip-grip-setup
        #("ask inez about the bag" "accept the invitation from rosa" "go to clock lane fitting shop" "go to grip stand"
          "try the old pull with inez" "ask inez about the two pulls" "show the repaired strip to inez"
          "clip the fold to the tab with rosa" "open the bag by the fold with inez")
      coin-pointer-setup
        #("ask reem about the pointer" "ask faris about the empty view" "ask enzo about checking"
          "ask reem about the check weight" "visit the street scale with reem" "go to eastgate parcel room"
          "go to street scale" "check the empty pointer with faris" "put the check weight on the pan with reem"
          "compare the weight reading with enzo" "rest the check weight with reem" "raise the empty pan with reem"
          "inspect the paper under the pan with enzo" "remove the caught paper with reem" "lower the clear pan with reem"
          "compare the pointer checks with enzo" "discuss the scale follow up with reem" "show the borrowed coin to reem"
          "set the borrowed coin on the pan with reem" "watch the empty return after the coin with faris")
      piece-turn-setup
        #("ask farah about the counter turn" "go to meadow board room" "read the first rule with zo"
          "play the one move with zo" "ask zo about another turn" "ask blythe about sharing moves"
          "reset the game turn with zo" "ask farah about the revised rules" "choose one move each with blythe"
          "make the first shared move with zo" "make the second shared move with blythe" "show the piece correction to blythe")
      bend-clue-setup
        #("ask blythe about her game" "ask sacha about guessing" "ask abel about the game place"
          "show the shape drawing to blythe" "try the bend clue with sacha")
      routes {
        "pump-sketch-to-rail" (PortableRoute
          "gorsewell-turn-card" "finish-card" "pump-turn-sketch" "gorsewell-rail-turn"
          #("ask eva about the rail" "ask ott about practicing" "ask enid about waiting"
            "go to drying rail" "test the space at drying rail" "go to gorsewell laundry"
            "show the turn sketch to ott" "choose practice first with eva"
            "use the sketch handoff with ott" "begin the towels after practice with eva")
          #("used-pump-sketch" "sketch-handoff") "finish-practice" "How did the pump sketch help?"
          "asking and answering before the rail changes hands")
        "fia-guide-to-niall" (PortableRoute
          "kingfisher-fia-fold-guide" "keep-notes" "fia-fold-guide" "kingfisher-niall-two-dates"
          #("Ask Niall Price about the dates." "Ask Niall Price about the store."
            "Read the drawing date copy." "Inspect the record date copy." "Compare the dates with Niall Price."
            "Test Niall's date stamp." "Write the event labels with Niall Price." "Check the path with Niall Price."
            "Show the fold guide to Niall Price." "Discuss the display with Niall Price."
            "Lay the copies together with Niall Price.")
          #("standing-guide") "two-dates-together" "How are the copies shown?"
          "card stands on a folded foot" {"niall-date-stand" "leat-road"})
        "ray-guide-to-rin" (PortableRoute
          "maplefold-ray" "fold-finished" "ray-fold-guide" "maplefold-bag-foot"
          #("ask moss about the bag" "accept the invitation from moss" "go to red sill grocer"
            "go to paper bag hook" "test the flat bag" "compare the supports with tom"
            "show the fold guide to rin" "ask rin about filling the bag" "ask moss about the two supports"
            "choose the tray with tom" "fill the bag in the tray with bag" "finish the tray plan with moss")
          #("used-ray-guide") "tray-support" "How did Ray's guide help?"
          "made a paper foot for the customer" {"grocer-paper-foot" "grocer-bag-table"})
        "mei-guide-to-mina" (PortableRoute
          "alderbank-mei" "plan-finished" "mei-row-guide" "alderbank-dibber"
          #("ask ada about the dibber" "walk to the bed with ada" "go to garden bed three"
            "count the places on paper" "show the row guide to mina" "ask mina which practice to use"
            "choose paper with mina" "mark six places on paper" "check the paper with salim" "save the paper with mina")
          #("used-mei-guide") "paper-practice" "How did Mei's row guide help?"
          "counted six circles and marked a gap" {"dibber-count-card" "mina-dari"})
        "tim-width-sketch-to-cora" (PortableRoute
          "dovecote-billy-frame" "finish-width" "frame-width-sketch" "dovecote-pantry-boxes"
          #("ask anna about the boxes" "ask cora about the two arrangements" "ask em about the task"
            "show the width sketch to cora" "choose the visible row with anna"
            "try the row with cora" "finish the row lesson with anna")
          #("used-width-sketch") "finish-row" "How did the width sketch help?"
          "without using its number for the pantry"
          {"four-practice-boxes" "wide-practice-row" "pantry-lesson-note" "stone-arch"
           "anna-yu" "dovecote-pantry-checking-table"})
        "jemal-corner-guide-to-inez" (PortableRoute
          "gorsewell-jemal-corner" "finish-turn" "jemal-corner-guide" "hazelcross-cover"
          #("ask inez about the cover" "test the cover on book" "show the corner guide to inez"
            "ask inez about the two fits" "choose the cut with inez" "check the cut with lena" "cut the cover with lena")
          #("used-jemal-guide") "cut-edge" "How did Jemal's corner guide help?" "Lena marked the card"
          {"cover-paper-strip" "cover-work-table" "cover-test-card" "inez-vega" "borrowed-jemal-corner" "pack"})
        "liv-cloth-to-sue" (PortableRoute
          "kingfisher-step-turn-cloth" "rest-and-watch" "liv-practice-cloth" "kingfisher-sue-handle-loop"
          #("Ask Sue Hale about the handle." "Ask Sue Hale about the needle case." "Check the home mat by 31 Leat Road doormat."
            "Choose to feel with Sue Hale." "Feel the empty handle with Sue Hale." "Compare the grip with Sue Hale."
            "Ask Salma Saab about the hide." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card."
            "Go to Spare Stool." "Check the stool by Spare Stool location marker." "Offer livs cloth to Sue Hale."
            "Discuss the carry with Sue Hale." "Finish the loop with Sue Hale.")
          #("use-liv-cloth") "a-loop-sue-can-hold" "What material is on the handle?" "Sue used Liv's wide practice cloth"
          {"liv-cloth-here" "sue-handle-bag" "sue-handle-loop" "sue-handle-bag" "sue-handle-bag" "sue-hale"})
        "mina-spacer-to-aled" (PortableRoute
          "maplefold-mina-spacer" "finish-pieces" "mina-small-spacer" "northmere-kim-gap"
          #("ask kim about the holder" "show the spacer to aled" "try the two cards with gita"
            "ask kim which gap to set" "choose the close gap with aled" "test the close gap with aled"
            "finish the close gap with kim")
          #("used-mina-spacer") "close-gap" "How did Mina's spacer help?" "used Mina's spacer at the gap and marked its edge"
          {"kim-spacer-mark" "kim-gap-card" "kim-gap-mark" None "borrowed-mina-spacer" "pack"})
        "jules-card-to-danny" (PortableRoute
          "alderbank-turn-route" "stop-end" "brook-birch-route-card" "birchfield-birch-walk-message"
          #("ask iona about the message" "ask danny about the friend" "show the route card to danny" "check the road names with danny"
            "ask iona who should receive it" "compare the two plans with danny" "agree a return place with iona"
            "choose the carry with danny" "finish the carry with danny")
          #("used-route-card") "finish-carry" "How did Jules's card help?" "identify the Birch Walk to Brook Turn connection"
          {"birch-walk-route-mark" "iona-bell" "birch-walk-message" "danny-bell" "borrowed-brook-birch-card" "pack"})
        "nell-note-to-faris" (PortableRoute
          "dovecote-hall-booking" "swap-end" "hall-exchange-slip" "eastgate-parcel-reading"
          #("ask reem about the parcel" "ask faris about the trip" "check the address with reem"
            "check the dispatch shelf with reem" "ask faris about the reading time" "show the reading time note to faris"
            "compare the two plans with reem" "check the wrapping with faris" "agree the return with reem"
            "choose the carry with faris" "finish the carry with faris")
          #("used-exchange-slip") "finish-carry" "How did Nell's note help?" "It confirmed Em's reading at Dove Parish Hall at three"
          {"reading-time-check" "faris-moss" "reading-page-parcel" "faris-moss"
           "borrowed-hall-exchange-slip" "pack" "faris-moss" "east-avenue"})
        "hal-frame-to-kiran" (PortableRoute
          "fernwick-picture-alcove-frame" "quiet-look" "alcove-spare-view-frame" "gorsewell-tray-patch"
          #("ask jemal about the tray" "go to haw garden hut" "go to drip tray" "ask kiran about the first drops"
            "show the viewing frame to kiran" "repeat the frame view with kiran" "compare the later patch with meera"
            "ask jemal about the pot plan" "choose the spare tray with kiran" "check the moved pot with meera"
            "finish the moved pot plan with jemal")
          #("used-view-frame" "repeat-view-frame") "pot-on-spare" "How did Hal's frame help?"
          "the two looks used the same patch"
          {"tray-frame-check" "tray-patch-note" "tray-corner-check" None "borrowed-view-frame" "pack"
           "tray-plant-pot" "tray-spare-tray"})
        "rosa-joint-to-fia" (PortableRoute
          "hazelcross-fitting-sample" "finish-display" "rosa-practice-joint" "kingfisher-workshop-dry-join"
          #("Ask Beni Saab about the workshop." "Ask Fia Saab about leading." "Ask Rami Saab about the view."
            "Bring the model out with Beni Saab." "Inspect the pieces first with Fia Saab." "Ask after looking with Fia Saab."
            "Compare the two orders with Fia Saab." "Ask Beni Saab about the jetty." "Separate the practice pieces with Beni Saab."
            "Show rosas practice joint to Beni Saab." "Ask Beni Saab about the keel bay." "Ask Beni Saab about the rope shelf."
            "Ask Beni Saab about the oar stand." "Ask Beni Saab about the bench key." "Discuss the next practice with Fia Saab."
            "Let fia lead the practice with Fia Saab.")
          #("show-rosa-joint") "fia-leads-the-practice" "How did Fia prepare to lead?"
          "checked Rosa's carried practice joint with Beni"
          {"rosa-practice-joint-here" "pack" "beni-join-tongue" "beni-join-base" "beni-join-pin" "beni-join-base"
           "beni-join-base" "beni-join-tray"})
        "ron-thread-to-gita" (PortableRoute
          "maplefold-ron-thread" "pale-end" "ron-dark-thread-spool" "northmere-gita-glove-choice"
          #("Ask Gita Sen about the glove." "Ask Kim Ross about the offer." "Ask Celia Cruz about a work place."
            "Bring the glove and tools with Gita Sen." "Go to Basin Sports Hut." "Inspect the opening first with Gita Sen."
            "Talk after looking with Kim Ross." "Compare the glove options with Gita Sen." "Inspect the pale thread with Gita Sen."
            "Ask Gita Sen about the needle case." "Ask Celia Cruz about the gate." "Practice the edge with Gita Sen."
            "Offer rons dark thread to Gita Sen." "Ask Celia Cruz about the score board."
            "Ask Celia Cruz about the short mat." "Discuss the glove choice with Gita Sen." "Finish gitas repair with Gita Sen.")
          #("dark-stitch") "gitas-mended-glove" "What thread did Gita use?" "used a short length from Ron's dark thread"
          {"gita-dark-stitch" "gita-sen-gloves" "gita-pale-stitch" None "gita-sen-gloves" "gita-sen"
           "ron-dark-thread-here" "pack"})
        "ida-offer-to-sacha" (PortableRoute
          "alderbank-hall-gathering" "quiet-end" "ida-drawing-offer" "primrose-rose-drawing"
          #("ask sacha about the drawing" "ask suri about ida" "show the drawing offer to sacha"
            "share the offer with sacha" "check the board route with sacha" "check the flat cover with suri"
            "agree what to do if ida is away with sacha" "choose the walk with sacha" "go to wren lane"
            "go to alderbank notice board" "ask ida if she is ready" "give the drawing with suri")
          #("used-offer" "check-present") "finish-carry" "How did Ida's offer help?"
          "planned the trip without a separate first visit"
          {"suri-drawing-for-ida" "ida-vale" "suri-drawing-cover" "sacha-noel" "borrowed-ida-drawing-offer" "pack"
           "ida-vale" "alderbank-notice-board" "suri-noel" "alderbank-notice-board"})
        "anwar-cue-to-mira" (PortableRoute
          "birchfield-anwar-cue" "use-cue" "anwar-ready-wait-cue" "coppermead-lew-pace"
          #("ask lew about the reading" "ask mira about the pace" "show the ready wait cue to mira"
            "rehearse the cue line with lew" "ask mira who should read" "choose lew to read with mira" "finish lew reading with lew")
          #("used-anwar-cue" "cue-rehearsal") "lew-reads" "How did Anwar's cue help?"
          "Mira turned the cue to WAIT and READY herself"
          {"pace-cue-mark" "pace-round-record" "pace-spoken-mark" None "borrowed-ready-cue" "pack"
           "pace-round-record" "june-cope"})
        "zaki-sieve-to-ivo" (PortableRoute
          "coppermead-number-sieve" "sieve-end" "zaki-sieve-practice-set" "dovecote-sorting-tray"
          #("ask tari about the practice pieces" "ask ivo about the sizes" "check the practice space with tari"
            "check the practice sizes with ivo" "match the sieve references with ivo" "sort with the practice sieve with ivo"
            "check both groups with tari" "choose the size groups with tari" "finish the sorted lesson with ivo")
          #("match-reference" "used-sieve" "check-groups") "finish-sorted" "How did Zaki's set help?"
          "Ivo used the sieve to separate these four round wooden practice balls"
          {"spinney-small-a" "spinney-small-place" "spinney-small-b" "spinney-small-place"
           "spinney-large-a" "spinney-large-place" "spinney-large-b" "spinney-large-place"
           "spinney-small-place" "spinney-seed-house-sorting-tray" "spinney-large-place" "spinney-seed-house-sorting-tray"
           "spinney-sort-note" "ivo-daw" "borrowed-practice-set" "pack"})
        "jo-copy-to-nila" (PortableRoute
          "dovecote-hamid-impressions" "finish-paper" "jo-pattern-copy" "coppermead-nila-picture"
          #("ask nila about the picture" "go to copper notice room" "ask mira what she wants"
            "ask ula about the two choices" "show jo pattern copy to nila" "choose to show this drawing with mira"
            "label the drawing with nila" "finish the chosen display with mira")
          #("used-jo-copy") "drawing-shown" "What did Jo allow?"
          "Jo allowed the separate pattern copy to be shown to Nila and Mira. Mira still decides about her own drawing."
          {"borrowed-jo-copy" "pack" "nila-jo-table" "copper-notice-room" "nila-jo-copy-record" "nila-jo-table"
           "nila-mira-drawing" "nila-picture-display" "nila-drawing-label" "nila-picture-display"})
        "lise-sleeve-to-bea" (PortableRoute
          "maplefold-shelter-rain" "seat-end" "lise-rain-sleeve" "northmere-greenhouse-paper-air"
          #("ask pavel about the vent" "ask bea about the drawing" "ask celia about the test" "prepare the air test with pavel"
            "guess before the test with bea" "observe after the guess with bea" "compare the air test with bea"
            "ask pavel about the vent marker" "ask pavel about the plant stand" "ask pavel about the seed brush"
            "ask pavel about the bench key" "discuss the vent plan with pavel" "ask pavel about the potting scoop"
            "test the separate folder with bea" "try the rain sleeve with bea" "give the tested sleeve to bea"
            "open the vent after folder with pavel")
          #("test-rain-sleeve" "give-rain-sleeve") "air-with-the-drawing-in-a-folder" "How did Lise's sleeve help?"
          "Bea kept her drawing flat in the folder inside Lise's rain sleeve"
          {"greenhouse-bea-drawing" "greenhouse-drawing-folder" "greenhouse-drawing-folder" "borrowed-rain-sleeve"
           "borrowed-rain-sleeve" "bea-cruz" "pavel-cruz" "northmere-greenhouse"})
        "billy-stop-to-abel" (PortableRoute
          "dovecote-frame-orientation" "finish-stand" "billy-corner-stop" "primrose-glass-mark"
          #("ask blythe about the line" "ask dian about the cover" "ask abel about the test" "bring the demonstration out with dian"
            "check the still sample with abel" "set the corner stop with abel" "predict the line with blythe"
            "turn the cover with dian" "check both fixed edges with abel" "compare the turn result with blythe"
            "compare the two plans with dian" "choose to keep the line with blythe" "write the turn note with abel"
            "return the marked cover with dian" "finish the turn note with blythe")
          #("seat-corner-stop" "check-fixed-corner") "finish-note" "What held the sample still?"
          "Billy's corner stop held both edges of the sample"
          {"borrowed-billy-corner-stop" "violet-watchmaker-glass-bell"
           "bell-study-sample" "borrowed-billy-corner-stop" "bell-corner-check-slip" "bell-outside-board"
           "bell-study-line" "bell-side-view" "bell-study-cover" "violet-watchmaker-glass-bell"
           "bell-study-note" "bell-study-cover" "violet-watchmaker-glass-bell-wipe" "violet-watchmaker-glass-bell"})
        "reem-sleeve-to-milk-board" (PortableRoute
          "eastgate-label-box" "finish-band" "reem-spare-clear-sleeve" "primrose-milk-board-change"
          #("ask tari about the delivery note" "ask farah about the delivery" "ask zo about reading the board"
            "visit the milk board with tari" "go to milk board" "read the earlier note with zo"
            "check the current delivery with farah" "write the current note with tari" "test the sleeve with zo"
            "compare the two notice plans with farah" "test the clear sleeve with zo" "post both notes with tari"
            "check the covered notice with zo" "finish the covered notice with tari")
          #("test-import" "choose-import") "finish-cover" "How did Reem's sleeve help?"
          "Tari used Reem's sleeve to show the earlier and current notes side by side"
          {"milk-old-delivery-note" "borrowed-clear-sleeve" "milk-current-delivery-note" "borrowed-clear-sleeve"
           "borrowed-clear-sleeve" "rose-bend-milk-kiosk-milk-board" "milk-note-sleeve" "rose-bend-milk-kiosk-milk-board"
           "milk-board-plan" "farah-bakr" "rose-bend-milk-kiosk-milk-board-notice-card" "rose-bend-milk-kiosk-milk-board"})
        "ciro-stop-to-suri" (PortableRoute
          "eastgate-avenue-rise" "finish-bottom" "ciro-lift-up-stop" "primrose-arno-rolling"
          #("ask arno about the ball" "ask suri about the paths" "ask sacha about the test" "check the play space with sacha"
            "check the ramp start with arno" "test the lift up stop with sacha" "set the smooth path with arno"
            "roll on the smooth path with arno" "set the cloth path with arno" "roll on the cloth path with arno"
            "check both starts with suri" "compare the two rolls with sacha" "choose the cloth game with suri"
            "prepare the cloth game with arno" "play the cloth game with arno" "finish the cloth game with suri")
          #("fit-ciro-stop" "check-ciro-both") "finish-cloth" "How did Ciro's stop help?"
          "Suri lifted Ciro's stop to release Arno's ball on both paths"
          {"borrowed-lift-stop" "arno-roll-start" "arno-roll-ball" "arno-roll-short" "arno-roll-cloth" "arno-roll-ramp"
           "arno-roll-short" "arno-roll-cloth" "arno-roll-stop" "arno-roll-cloth" "arno-roll-record" "arno-noel"})
        "sam-pocket-to-santi" (PortableRoute
          "fernwick-return-drawing" "finish-slot" "sam-spare-flat-pocket" "hazelcross-pages"
          #("ask ruth about the story" "ask santi about the fox" "go to hazel crescent" "ask huw about joining pages"
            "ask lena about the spare cloth" "try the page order with huw" "go to clock lane" "discuss the choices with santi"
            "go to hazel crescent" "fit the spare pocket with huw" "go to clock lane" "offer the spare pocket to santi"
            "go to hazel crescent" "make the four page book with huw")
          #("fit-return-pocket" "offer-fox-pocket") "four-pages" "Where are Santi's endings?"
          "Both of Santi's ending squares are flat in Sam's pocket"
          {"borrowed-sam-pocket" "hazel-crescent" "fox-two-squares" "borrowed-sam-pocket"
           "fox-four-squares" "fox-story-book" "fox-cloth-offcut" "fox-story-book"
           "fox-story-book" "hazel-crescent" "santi-vega" "hazel-crescent"})
        "hana-join-to-kingfisher" (PortableRoute
          "hazelcross-cross-piece" "arrow-end" "hana-kingfisher-join-note" "kingfisher-way-arrow"
          #("ask fia about the board" "ask niall about the join" "show the join note to niall"
            "set the arrow with fia" "try the reverse with sue" "ask fia about the two places"
            "choose the way end with fia" "walk to cross piece with sue" "go to cross piece"
            "return to the way with sue" "go to kingfisher way" "finish the way guide with sue")
          #("used-hana-note") "finish-cross" "Join?" "Hana's note confirmed the Cross Piece and Kingfisher Way join"
          {"hana-join-note-here" "pack" "way-arrow-board" "kingfisher-way" "way-arrow-piece" "way-arrow-board"
           "way-cross-join-mark" "way-arrow-board" "way-cross-card" "way-arrow-board"
           "way-arrow-to-cross" "way-arrow-piece" "sue-hale" "kingfisher-way"})
        "bina-receipt-to-reem" (PortableRoute
          "eastgate-shelter-reunion" "finish-held" "bina-shelter-receipt-offer" "eastgate-hatch-two-dispatch"
          #("ask reem about the parcels" "visit the hatch with reem" "go to eastgate parcel room" "go to hatch queue"
            "ask lia about her parcel" "ask faris about the trip" "check the parcels with reem" "compare the trips with reem"
            "show the receipt offer to reem" "use the later meeting with reem" "finish the later meeting plan with faris")
          #("use-shelter-offer" "choose-offer") "finish-offer" "Plan?" "Bina has not received it yet."
          {"bina-offer-here" "pack" "hatch-dispatch-board" "eastgate-parcel-room-hatch-queue" "faris-moss" "east-avenue"
           "hatch-lia-parcel" "faris-moss" "hatch-reem-parcel" "reem-moss" "hatch-shelter-offer-note" "hatch-dispatch-board"
           "eastgate-parcel-room-hatch-queue-location-marker" "eastgate-parcel-room-hatch-queue"})
        "sam-cone-to-tom" (PortableRoute
          "fernwick-ramp-cone" "finish-near" "sam-spare-speaking-cone" "fernwick-yard-start"
          #("ask tom about the game" "ask ivy about her place" "ask lena about starting" "ask hal about the yard"
            "visit the stone yard with hal" "go to stone yard" "test the far card with tom" "agree the ready rule with ivy"
            "test the shared view with tom" "test the near call with tom" "compare the start plans with mara"
            "test the speaking cone with tom" "choose the cone start with ivy" "check ready for the call with lena"
            "play the called round with tom" "finish the called game with ivy")
          #("test-import" "choose-cone") "finish-audible" "How did the game round finish?" "Tom stayed at the far place"
          {"borrowed-speaking-cone" "pack" "tom-gill" "yard-start-far" "yard-start-card" "tom-gill"
           "yard-start-ivy-piece" "yard-start-ivy-end" "yard-start-lena-piece" "yard-start-lena-end"
           "yard-start-note" "fernwick-school-annex-stone-yard"
           "fernwick-school-annex-stone-yard-location-marker" "fernwick-school-annex-stone-yard"})
        "lou-marker-to-usha" (PortableRoute
          "gorsewell-water-board-update" "move-end" "lou-red-place-card" "gorsewell-back-step-choice"
          #("ask usha about the back step" "check this step with usha" "show the red place card to usha"
            "ask kiran about the two entrances" "place the grip mat with usha" "check the placed mat with usha"
            "finish the back step plan with meera")
          #("used-lou-card") "back-step-checked" "How did Lou's card help?" "after checking"
          {"borrowed-lou-card" "step-marker-edge" "step-local-place-card" None
           "haw-lane-lunch-room-back-step-grip-mat" "step-wet-patch" "step-mat-check" "haw-lane-lunch-room-back-step"
           "step-plan-note" "haw-lane-lunch-room"})
        "irma-loop-to-medal-hook" (PortableRoute
          "northmere-irma-loop" "finish-pocket" "irma-spare-cloth-loop" "northmere-medal-team"
          #("ask celia about the challenge" "visit the hook with celia" "go to basin sports hut" "go to medal hook"
            "ask bea about the calls" "practice the call with luka" "reach the bend with luka" "play the shared path with luka"
            "ask bea about the card" "test the hut loop with celia" "test the spare loop with celia"
            "return the tested loop with celia" "choose the spare loop with luka" "finish the spare display with celia")
          #("try-irma-loop" "return-irma-loop" "choose-borrowed") "finish-borrowed" "Display?" "on Irma's tested spare loop"
          {"irma-spare-loop-here" "medal-team-card" "medal-team-card" "basin-sports-hut-medal-hook"
           "basin-sports-hut-medal-hook-loop" "basin-sports-hut-medal-hook" "medal-team-token" "medal-team-end"
           "medal-borrowed-loop-note" "medal-team-board"})
        "danny-keeper-to-lee" (PortableRoute
          "birchfield-string-keeper" "finish-keeper" "danny-spare-string-keeper" "birchfield-gate-crossing"
          #("ask danny about the gate" "ask oona about the kite" "ask lee about the coil"
            "go to kite field pavilion" "go to pitch gate" "check the gate with danny" "check the kite with oona"
            "check the coil with lee" "agree the wait with oona" "compare the crossings with danny"
            "test the spare keeper with lee" "choose the keeper crossing with oona" "choose the shared coil with oona"
            "carry the coil together with lee" "finish the shared crossing with oona")
          #("test-import" "choose-keeper") "finish-together" "How did the spare keeper help?" "while Oona carried her kite"
          {"borrowed-keeper" "pack" "gate-carry-coil" "gate-pitch-place" "gate-practice-kite" "gate-pitch-place"
           "lee-bell" "gate-pitch-place" "oona-bell" "gate-pitch-place"
           "kite-field-pavilion-pitch-gate-gate-pin" "kite-field-pavilion-pitch-gate"})
        "hamid-rest-to-billy" (PortableRoute
          "dovecote-cooling-rest" "stand-end" "hamid-spare-clay-rest" "dovecote-rail-label"
          #("ask tari about the picture" "ask billy for the rail clip" "check the picture label with tari"
            "show the clay rest to billy" "ask ivo about the two displays" "choose the post display with tari"
            "clip the picture outside with billy" "finish the post display with tari")
          #("used-clay-rest") "picture-on-post" "How did Hamid's rest help?" "Billy tested Tari's actual label"
          {"borrowed-hamid-rest" "rail-display-table" "rail-picture-label" "borrowed-hamid-rest"
           "rail-tari-picture" "pear-row-frame-shop-hanging-rail-spring-clip"
           "pear-row-frame-shop-hanging-rail-spring-clip" "rail-public-post"})
        "will-holder-to-cake-shop" (PortableRoute
          "primrose-dial-turns" "finish-range" "will-spare-paper-holder" "primrose-order-change"
          #("ask sacha about the orders" "visit the order spike with sacha" "go to primrose cake shop" "go to order spike"
            "read the first order on first slip" "read the second order on second slip" "ask blythe about pickup"
            "check the holding place with sacha" "check the later time with tari" "discuss the pickup with blythe"
            "test the spare holder with sacha" "choose the borrowed holder with blythe" "finish the borrowed holder plan with tari")
          #("test-spare" "choose-holder") "finish-holder" "Orders?" "Blythe's agreed later pickup stays visible"
          {"will-paper-holder-here" "order-change-counter" "order-change-first-slip" "will-paper-holder-here"
           "order-change-first-box" "order-change-counter" "order-change-second-slip" "primrose-cake-shop-order-spike"
           "order-change-second-box" "tari-day"
           "order-change-holder-note" "order-change-counter"
           "primrose-cake-shop-order-spike-location-marker" "primrose-cake-shop-order-spike"})
        "jules-offer-to-boat-porch" (PortableRoute
          "alderbank-board-two-notices" "finish-jules" "jules-porch-holding-offer" "alderbank-porch-drawing-care"
          (+ porch-drawing-setup #("choose nora to hold it with kit" "give the drawing to nora with kit"
                                   "finish noras hold with nora"))
          #("read-offer" "hand-nora") "finish-nora" "What did Kit decide?" "Jules has not received"
          {"jules-offer" "pack" "porch-kit-practice-drawing" "porch-nora-flat-folder"
           "porch-nora-flat-folder" "nora-vale" "porch-drawing-note" "porch-drawing-table"
           "alder-boat-store-boat-porch-location-marker" "alder-boat-store-boat-porch"}
          #((Arrival
              (+ porch-drawing-setup #("choose to keep the drawing with kit" "record kits choice with nora"
                                       "finish kits choice with kit"))
              #("read-offer" "choose-kit") "finish-kit"
              {"porch-kit-practice-drawing" "kit-vale" "porch-nora-flat-folder" "porch-drawing-table"})))
        "june-reading-to-pinboard" (PortableRoute
          "coppermead-gauge-reading" "holder-end" "june-water-reading-copy" "coppermead-pinboard-reading"
          (+ gauge-display-setup #("put the report on the board with ula" "finish the report display with selma"))
          #("used-copy" "post-choice") "dated-report-posted" "How was the reading checked?" "Ula read June's carried copy"
          {"june-reading-copy-here" "pack" "pinboard-reading-report" "copper-notice-room-pinboard"
           "pinboard-later-question" "pinboard-reading-table" "pinboard-copy-check" "pinboard-reading-table"
           "pinboard-local-check" None "copper-notice-room-pinboard-location-marker" "copper-notice-room-pinboard"}
          #((Arrival
              (+ gauge-display-setup #("put the question on the board with ula" "finish the question display with selma"))
              #("used-copy" "question-choice") "later-question-posted"
              {"pinboard-reading-report" "pinboard-reading-table"
               "pinboard-later-question" "copper-notice-room-pinboard"})))
        "lena-stand-to-loading-step" (PortableRoute
          "hazelcross-delivery-wrap" "finish-paper" "lena-spare-card-stand" "hazelcross-step-cue"
          #("ask femi about the rehearsal" "ask oded about the cue" "visit the step with femi" "go to loading step"
            "check the rehearsal path with femi" "agree the word with deniz" "test the spoken cue with deniz"
            "make the cue card with femi" "test the held card with deniz" "discuss the cues with oded"
            "test the spare stand with femi" "choose the spare stand with oded" "finish the stand cue with deniz")
          #("test-spare" "choose-stand") "finish-stand" "Cue?" "while Deniz kept both hands free."
          {"lena-card-stand-here" "step-cue-board" "step-cue-card" "lena-card-stand-here"
           "step-cue-stand-note" "step-cue-board"
           "hazel-stage-store-loading-step-grip-mat" "hazel-stage-store-loading-step"})
        "mina-wood-to-height-rail" (PortableRoute
          "maplefold-sanding-faces" "show-end" "mina-two-face-sample" "maplefold-height-comparison"
          (+ wood-comparison-setup #("place the card low with erin" "read the low card with tao"
                                    "finish the low display with sami"))
          #("used-wood" "low-choice") "low-card-read" "Which comparison did they check?" "Tao compared its worked face"
          {"mina-two-face-sample-here" "height-comparison-table" "height-wood-strip" "height-comparison-table"
           "height-local-strip" None "height-display-card" "little-acorn-gallery-height-rail-spring-clip"
           "little-acorn-gallery-height-rail-spring-clip" "height-rail-low-place"
           "height-reading-stool" "height-comparison-table" "height-display-note" "height-comparison-table"}
          #((Arrival
              (+ wood-comparison-setup #("place the card high with erin" "read the high card with tao"
                                        "finish the high display with sami"))
              #("used-wood" "high-choice") "high-card-read"
              {"little-acorn-gallery-height-rail-spring-clip" "height-rail-high-place"
               "height-reading-stool" "little-acorn-gallery-height-rail"})))
        "orla-divider-to-color-tray" (PortableRoute
          "northmere-scale-separate" "finish-shared" "orla-spare-tray-divider" "northmere-color-pairs"
          #("ask bryn about the colors" "ask gita about the pairs" "ask kim about the move" "bring the color tray with bryn"
            "check the light with gita" "check the pale pair with gita" "check the dark pair with gita"
            "test the loose pairs with kim" "test the separate tins with bryn" "test the card ties with gita"
            "test the spare divider with gita" "discuss the pair plan with gita"
            "lend the spare divider to gita" "finish the divider plan with bryn")
          #("test-spare" "choose-divider") "finish-divider" "Plan?" "opposite sides of Orla's tested divider"
          {"orla-divider-here" "color-pairs-tray" "color-pairs-tray" "color-pairs-wait-place"
           "color-pairs-pale" "color-pairs-left" "color-pairs-pale-card" "color-pairs-left"
           "color-pairs-dark" "color-pairs-right" "color-pairs-dark-card" "color-pairs-right"
           "color-pairs-left" "color-pairs-tray" "color-pairs-right" "color-pairs-tray"
           "color-pairs-divider-note" "color-pairs-tray"
           "mirror-embroidery-shop-color-tray-sorting-scoop" "mirror-embroidery-shop-color-tray"})
        "salma-copy-to-leat-board" (PortableRoute
          "kingfisher-desk-two-sightings" "finish-two" "salma-two-bars-record" "kingfisher-leat-seen-and-asked"
          (+ leat-board-setup #("choose the seen card with mo" "place the seen card with niall"
                               "finish the seen display with liv"))
          #("read-copy" "place-seen") "finish-seen" "What did Salmas copy add?"
          "leaving species and individual count unknown"
          {"salma-sighting-copy" "pack" "leat-seen-card" "leat-seen-place" "leat-question-card" "leat-question-tray"
           "leat-liv-imagined-bird" "liv-aster" "leat-question-note" "leat-road"}
          #((Arrival
              (+ leat-board-setup #("choose the question card with mo" "place the question card with niall"
                                   "finish the question display with liv"))
              #("read-copy" "place-question") "finish-question"
              {"leat-seen-card" "leat-question-tray" "leat-question-card" "leat-asked-place"})))
        "iona-map-to-returns-desk" (PortableRoute
          "birchfield-map-drawer" "return-end" "iona-birch-map-loan" "birchfield-return-map"
          (+ birchfield-return-setup #("return the checked map with iona" "check the returned tray with oona"
                                      "finish the map return with edna"))
          #("used-loan" "return-choice") "map-returned-page-held" "Which map did Iona check?"
          "original bird-marked loan map"
          {"iona-bird-map-here" "return-map-tray" "return-map-tray" "birchfield-reading-room-map-drawer"
           "return-loose-page" "return-page-holder" "return-page-holder" "birchfield-reading-room-returns-desk"
           "return-loan-source" "birchfield-reading-room-returns-desk" "return-local-bird-map" None
           "return-local-source" None}
          #((Arrival
              (+ birchfield-return-setup #("hold the checked map with iona" "check the held map with oona"
                                          "finish the desk hold with edna"))
              #("used-loan" "hold-choice") "map-and-page-held"
              {"return-map-tray" "return-check-holder" "return-check-holder" "birchfield-reading-room-returns-desk"})))
        "will-mat-to-sowing-note" (PortableRoute
          "primrose-rain-difference" "finish-report" "will-spare-dry-mat" "primrose-sowing-note"
          #("ask abel about the bench" "ask blythe about the seeds" "ask tari about the note"
            "check the sowing bench with abel" "prepare the sowing place with abel"
            "check the two pots with blythe" "check the seed note with tari" "test the spare mat with abel"
            "compare the sowing plans with blythe" "discuss the sowing with blythe"
            "lend the spare mat to blythe" "finish the borrowed mat sowing with tari")
          #("test-spare" "choose-mat") "finish-mat" "Plan?" "the mat was returned to the visitor"
          {"will-mat-sowing" "pack" "sowing-note-card" "sowing-note-raised"
           "sowing-note-seed-one" "sowing-note-pot-one" "sowing-note-seed-two" "sowing-note-pot-two"
           "sowing-note-pot-one" "sowing-note-work" "sowing-note-pot-two" "sowing-note-work"
           "sowing-note-mat-note" "sowing-note-work"})
        "will-mat-to-crate-return" (PortableRoute
          "primrose-rain-difference" "finish-report" "will-spare-dry-mat" "primrose-crate-return"
          #("ask tari about the return" "ask zo about the bottles" "ask farah about the work surface"
            "visit the return crate with tari" "go to rose bend milk kiosk" "go to doorstep crate"
            "check the first two bottles with zo" "check the third bottle with tari" "prepare the return card with zo"
            "test the spare mat with farah" "compare the return records with zo" "discuss the return plan with tari"
            "lend the spare mat to zo" "count the first on the mat with zo" "count the second on the mat with zo"
            "count the third on the mat with zo" "finish the borrowed mat return with tari")
          #("test-spare" "choose-mat" "mat-first" "mat-second" "mat-third") "finish-mat" "Plan?"
          "then Farah returned the mat to the visitor"
          {"will-mat-crate" "pack" "crate-return-first" "crate-return-tray"
           "crate-return-second" "crate-return-tray" "crate-return-third" "crate-return-tray"
           "crate-return-card" "crate-return-raised" "crate-return-mat-note" "crate-return-surface"})
        "jay-bag-to-tray-door" (PortableRoute
          "coppermead-corner-call-or-describe" "finish-call" "jay-spare-weight-bag" "coppermead-tray-door-sort-note"
          (+ tray-note-setup #("choose to sort the trays with ravi" "sort the two trays with zaki"
                               "return jays bag after the task with ravi" "finish the tray sort with mika"))
          #("place-import" "test-import" "sort-now" "return-import") "finish-sort"
          "How did Jays bag help?" "Mika returned it to the visitor and restored the cafe weight."
          {"jay-weight-bag" "pack" "tray-door-sorting-note" "tray-door-reader-place"
           "tray-door-local-weight" "tray-door-sorting-note" "tray-door-clean-tray" "tray-door-ready"
           "tray-door-used-tray" "tray-door-returns"
           "bell-green-cafe-tray-door-sorting-scoop" "bell-green-cafe-tray-door"}
          #((Arrival
              (+ tray-note-setup #("choose to stage the trays with ravi" "stage the two trays with zaki"
                                   "return jays bag after the task with ravi" "finish the waiting trays with mika"))
              #("place-import" "test-import" "stage-later" "return-import") "finish-stage"
              {"tray-door-clean-tray" "tray-door-clean-wait" "tray-door-used-tray" "tray-door-used-wait"})))
        "enzo-pocket-to-bench-game" (PortableRoute
          "eastgate-dispatch-count" "five-end" "enzo-folded-pocket" "eastgate-bench-game"
          #("ask bina about the bench game" "go to gravel bus shelter" "ask nia about the game rule"
            "play the first turn with nia" "ask ned about sitting" "try the side tray with nia"
            "check the two game plans with bina" "test the pocket with nia" "put the counter back with nia"
            "leave the pocket with nia" "finish the pocket pause with bina")
          #("test-pocket" "restore-counter" "choose-pocket") "game-paused-with-pocket"
          "What did the pocket test show?" "the pocket beside the game card"
          {"bench-enzo-pocket" "bench-game-box" "bench-game-counter" "bench-enzo-pocket"
           "bench-game-card" "bench-game-box" "bench-game-note" "bench-game-box"
           "ned-lloyd" "bench-game-seat-place" "gravel-bus-shelter-bench-end-bench-brush" "gravel-bus-shelter-bench-end"})
        "lena-strip-to-costume-rail" (PortableRoute
          "hazelcross-cloth-choices" "finish-blue" "lena-spare-card-strip" "hazelcross-costume-pause"
          #("ask femi about the costume" "ask deniz about the label" "ask femi about the rail"
            "bring the costume with femi" "inspect the garment edge with deniz" "test the spring clip with femi"
            "test the soft tie with deniz" "test the clean tray with femi" "compare the two places with deniz"
            "discuss the label check with femi" "test the spare strip with femi" "clear the strip test with femi"
            "lend the spare strip to femi" "finish the card check with deniz")
          #("test-guard" "clear-guard-test" "guard-lend") "finish-guard" "Guard?"
          "returned to the visitor"
          {"lena-strip-stage" "pack" "hazel-stage-store-costume-rail-spring-clip" "hazel-stage-store-costume-rail"
           "costume-pause-garment" "costume-pause-hanger" "costume-pause-tie" "costume-pause-hanger"
           "costume-pause-guard-note" "costume-pause-table"})
        "tao-join-to-maple-notice" (PortableRoute
          "maplefold-elm-two-walks" "finish-maple" "taos-maple-join-copy" "maplefold-drive-sign"
          #("ask erin about the meeting board" "ask ron about the board sides" "walk to the red check place with ron"
            "check the red sill side with ron" "walk to the dock check place with ron" "check the dock end side with ron"
            "ask sami about the sign plans" "add the second face with erin" "check both faces with ron"
            "follow the join copy with ron" "go to elm turn" "check the board from elm with ron"
            "ask ron for the elm notice" "read the elm notice with ron")
          #("walk-elm" "check-elm-edge" "place-elm-notice") "three-checked-places"
          "What could Ron read from Elm Turn?" "read the separate notice from Elm Turn"
          {"taos-join-copy-here" "pack" "ron-ford" "drive-elm-view" "drive-elm-view" "elm-turn"
           "drive-elm-notice" "drive-elm-stand" "drive-elm-stand" "elm-turn"
           "drive-meeting-board" "drive-board-place" "drive-red-card" "drive-red-face"
           "drive-dock-card" "drive-dock-face" "drive-sign-note" "drive-sign-table"})
        "rosa-strip-to-thread-drawers" (PortableRoute
          "hazelcross-counter-gap" "finish-washer" "rosa-spare-smooth-strip" "eastgate-thread-turns"
          #("ask meg about the threads" "ask nia about the ends" "ask meg about the drawers"
            "bring the two threads with meg" "check the blue end with nia" "check the gold end with bina"
            "test the spare strip with meg" "clear the strip test with meg" "try the blue peg with meg"
            "try the paper fold with nia" "compare the thread methods with bina" "discuss the two methods with nia"
            "lend the spare strip to nia" "wind the blue loop with nia" "slide the blue loop with nia"
            "wind the gold loop with nia" "slide the gold loop with nia" "finish the loop checks with meg")
          #("test-strip" "clear-strip-test" "lend-strip" "wind-blue" "slide-blue" "wind-gold" "slide-gold")
          "finish-loop" "Plan?" "Meg returned the strip"
          {"rosa-strip-thread" "pack" "thread-turns-blue" "thread-turns-blue-peg"
           "thread-turns-gold" "thread-turns-gold-peg" "thread-turns-blue-loop" "thread-turns-blue-peg"
           "thread-turns-gold-loop" "thread-turns-gold-peg" "thread-turns-loop-note" "thread-turns-table"
           "eastgate-needle-room-thread-drawers-location-marker" "eastgate-needle-room-thread-drawers"})
        "aki-copy-to-paint-table" (PortableRoute
          "hazelcross-gate-seat" "copy-gift-end" "gate-seat-small-copy" "hazelcross-paint-line"
          #("ask femi about the paint" "ask deniz about the board" "ask oded about the line"
            "ask femi about the paint shelf" "bring the practice board with femi" "check the starting line with oded"
            "paint the first coat with deniz" "wait for the first coat with femi" "check the dry first coat with oded"
            "compare the line plans with oded" "check the tree space with deniz" "discuss the paint choice with femi"
            "compare the small copy with oded" "paint the branches on the left with oded"
            "paint the path on the right with oded" "finish the tree and path with femi")
          #("compare-aki-copy" "paint-guide-branches" "paint-guide-path")
          "finish-path" "Plan?" "keep the branches left of the path"
          {"paint-line-aki-copy" "pack" "paint-line-branches" "paint-line-left-space"
           "paint-line-path" "paint-line-right-space" "paint-line-dark-line" "paint-line-board"
           "paint-line-first-coat" "paint-line-board" "paint-line-second-coat" None
           "hazel-stage-store-paint-shelf-stock-slip" "hazel-stage-store-paint-shelf"})
        "jules-pointer-to-grain-hatch" (PortableRoute
          "alderbank-wheel-rack-two-supports" "finish-peg" "jules-spare-arrow-pointer" "alderbank-hatch-two-voices"
          (+ hatch-pointer-setup #("choose the left waiting side with mei" "point jules arrow left with ada"
             "place the message on the left with ada" "carry the reply slip left with jules"
             "return jules pointer after the message with ada" "finish the left waiting place with nora"))
          (+ hatch-pointer-effects #("point-left" "place-left" "add-left-slip" "return-pointer"))
          "finish-left" "How did Jules pointer help?" "let Jules place a blank reply slip beside the message"
          {"jules-arrow" "pack" "hatch-voice-pointer-head" "jules-arrow"
           "hatch-voice-message" "hatch-voice-left" "hatch-voice-reply-slip" "hatch-voice-left"
           "jules-penn" "hatch-voice-reader" "nora-vale" "hatch-voice-reader"
           "hatch-voice-local-sign" "hatch-voice-jules-hand"
           "wren-weigh-house-grain-hatch-location-marker" "wren-weigh-house-grain-hatch"}
          #((Arrival
              (+ hatch-pointer-setup #("choose the right waiting side with jules" "point jules arrow right with ada"
                 "place the message on the right with ada" "carry the reply slip right with jules"
                 "return jules pointer after the message with ada" "finish the right waiting place with nora"))
              (+ hatch-pointer-effects #("point-right" "place-right" "add-right-slip" "return-pointer"))
              "finish-right"
              {"hatch-voice-message" "hatch-voice-right" "hatch-voice-reply-slip" "hatch-voice-right"})))
        "miles-card-to-miter-bench" (PortableRoute
          "fernwick-type-reverse" "finish-proof" "miles-spare-two-sided-card" "dovecote-miter-compare"
          #("ask billy about the corners" "ask billy about the bench" "bring the two corners with billy"
            "check the first seam with tari" "check the second seam with tari" "compare the corner checks with edna"
            "discuss the corner plans with billy" "test the card under the second corner with billy"
            "test the card under the first corner with billy" "return the card after the test with billy"
            "lend the spare card to edna" "read the second corner with edna"
            "move the card to the first corner with billy" "read the first corner with edna"
            "finish the visual corner check with billy")
          #("test-card-gap" "test-card-tight" "return-card-test" "card-choice" "read-card-gap" "switch-card" "read-card-tight")
          "finish-card" "Contrast?" "white through the second gap and none at the first seam"
          {"miles-card-miter" "pack" "miter-compare-tight" "miter-compare-table"
           "miter-compare-loose" "miter-compare-table" "miter-compare-feeler" "miter-compare-loose-edge"
           "miter-compare-card-note" "miter-compare-table"
           "pear-row-frame-shop-miter-bench-bench-brush" "pear-row-frame-shop-miter-bench"})
        "reem-copy-to-wait-step" (PortableRoute
          "eastgate-wolf-care-time" "finish-later" "reem-signed-meeting-copy" "eastgate-step"
          #("ask ciro about the talk" "ask ned about the rest" "ask enzo about the step"
            "try the first part with ciro" "discuss the time with ned" "read reems meeting copy with enzo"
            "agree to the short reading with ned" "read to the fold with ciro" "meet reem at three with enzo"
            "open the model quietly with reem" "finish the quiet showing with enzo")
          #("read-meeting-copy" "agree-before-three" "read-before-three" "meet-at-three" "open-later-model")
          "quiet-model-after-reading" "What happened at three?" "showed her model quietly at three while Ned rested"
          {"step-reem-meeting-copy" "pack" "ned-lloyd" "step-quiet-seat" "ciro-lane" "market-walk"
           "reem-moss" "market-repair-shed-wait-step" "step-reem-model" "step-model-stand"
           "step-model-face" "step-reem-model" "market-repair-shed-wait-step-grip-mat" "market-repair-shed-wait-step"})
        "ida-guide-to-suri" (PortableRoute
          "alderbank-ida-example" "sample-end" "ida-outside-line-guide" "primrose-suri-picture-choice"
          #("ask suri about the folded picture" "ask arno about the question" "ask sacha about the picture place"
            "set out the picture board with suri" "ask suri about the fold" "ask arno about the reply card"
            "check the picture board with sacha" "ask suri what she wants to say" "ask arno about seeing or waiting"
            "discuss suris picture choice with sacha" "ask what goes on the line with suri"
            "write the outside line with sacha" "draw from suris word with arno" "give the word reply to suri with arno")
          #("choose-word" "write-word-line" "draw-from-word")
          "finish-word" "What is on Arnos reply?" "his own bird from Suri's word and gave her the reply"
          {"suri-ida-guide" "pack" "suri-choice-picture" "suri-noel-cloth-bag"
           "suri-noel-cloth-bag" "suri-noel" "suri-choice-reply" "suri-noel"
           "suri-word-bird-mark" "suri-choice-reply" "suri-allowed-word-note" "suri-choice-board"})
        "tao-reading-copy-to-alcove" (PortableRoute
          "maplefold-crate-contributions" "caption-end" "tao-crate-reading-copy" "fernwick-picture-alcove-frame"
          #("ask ivy about the picture" "ask hal about the frame" "ask sam about the alcove"
            "visit the picture alcove with ivy" "go to cress steps library" "go to picture alcove"
            "frame the bird first with ivy" "frame the house after the bird with ivy"
            "compare the picture views with ivy" "check the alcove path with sam"
            "compare the same patch with ivy" "ask hal for the spare frame"
            "ask sam about the alcove marker" "discuss the picture game with ivy"
            "read taos words with ivy" "write what they see with hal" "tell the path story with ivy"
            "leave the two cards with sam")
          #("read-tao-words" "record-seen" "tell-path-story")
          "two-cards-for-the-next-reader" "How did Ivy finish the game?" "with Tao named for his words"
          {"alcove-tao-reading-copy" "pack" "alcove-spare-view-frame" "pack"
           "alcove-two-card-place" "cress-steps-library-picture-alcove"
           "alcove-seen-card" "alcove-two-card-place" "alcove-ivy-path-story" "alcove-two-card-place"})
        "kim-shade-to-front-lamp" (PortableRoute
          "northmere-aled-shadow-check" "finish-small" "aled-spare-shade-shape" "primrose-lamp-reading"
          #("ask farah about the reading" "visit the front lamp with farah" "go to meadow board room"
            "go to front lamp" "ask tariq about the card" "check the route with farah"
            "test the front place with tariq" "test the side place with blythe"
            "test the other hand place with tariq" "discuss the reading with blythe"
            "test the borrowed shade with farah" "move the test shade to the edge with tariq"
            "set the board at the front with farah" "finish both reading turns with blythe")
          #("test-line-shade" "test-edge-shade" "place-front-board")
          "two-readers-at-the-front-board" "Reading?" "read the front card in turn"
          {"lamp-borrowed-shade-shape" "pack" "lamp-reading-board" "lamp-reading-near"
           "lamp-reading-card" "lamp-reading-board" "lamp-reading-chair" "lamp-reading-side"
           "meadow-board-room-front-lamp-shade-ring" "meadow-board-room-front-lamp"
           "lamp-shade-last-line" None "lamp-shade-blank-edge" None})
        "inez-cue-to-dove-hall" (PortableRoute
          "hazelcross-inez-echo" "solo-end" "inez-two-sided-turn-cue" "dovecote-game"
          #("ask nell where to play" "accept the invitation from nell" "go to dove parish hall"
            "go to tea nook" "ask ivo about the game" "try a turn on mat" "ask jo what went wrong"
            "ask ivo what he likes" "try a pause with ivo" "ask em about another way to play"
            "check the path on mat" "ask nell how a game ends" "write the rules with jo"
            "try the two sided cue with jo" "move the first counter to the middle with jo"
            "leave the sun side up with ivo" "read the saved turn with em"
            "move the second counter to the middle with ivo" "bring the first counter home with jo"
            "bring the second counter home with ivo")
          #("cue-game" "cue-jo-first" "cue-pause" "cue-resume" "cue-ivo-first" "cue-jo-home")
          "the-round-picks-up-again" "How did the game end?" "picked up the round at Ivo's turn"
          {"hall-loaned-turn-cue" "pack" "hall-cue-jo-counter" "hall-cue-home"
           "hall-cue-ivo-counter" "hall-cue-home" "hall-cue-spares" "hall-cue-cup"
           "hall-game-score" "hall-game-mat" "hall-cue-rain-side" None "hall-cue-sun-side" None})
        "huw-flag-to-outside-log" (PortableRoute
          "hazelcross-pendulum-same-place" "finish-follow" "pendulum-spare-paper-flag" "gorsewell-log-steady-block"
          #("ask jemal about the log" "ask kiran about the sheet" "ask meera about the push"
            "visit the log with jemal" "go to haw garden hut" "go to outside log"
            "inspect the practice block with kiran" "set the round block with jemal"
            "push the unbraced block with meera" "return the block to the start with jemal"
            "fit the hut wedge with jemal" "push the wedged block with meera" "return the hut wedge with jemal"
            "set the block on its flat face with jemal" "push the flat block with meera"
            "compare the steady setups with kiran" "set the paper flag with jemal"
            "roll the block past the flag with meera" "return the block and leave the flag with jemal"
            "brace the block for the flag check with jemal" "test the braced flag with meera"
            "finish the two flag checks with kiran")
          #("set-flag" "push-past-flag" "return-after-flag" "set-wedged-flag" "test-wedged-flag")
          "the-flag-keeps-a-sign" "What does the flag show?" "The fallen flag kept that sign."
          {"log-borrowed-paper-flag" "pack" "log-steady-block" "log-steady-start" "log-steady-flat-face" None
           "log-steady-sheet" "log-steady-block" "haw-garden-hut-outside-log-log-wedge" "log-steady-brace"
           "log-flag-check-note" "log-steady-board"})
        "ren-cloth-to-low-meadow" (PortableRoute
          "coppermead-slate-two-hearings" "share-end" "ren-writing-cloth" "primrose-tariq-rhythm"
          #("ask tariq about the sound" "ask zo what they heard" "check the practice space with farah"
            "mark what was heard with zo" "try a quiet middle with tariq" "try a middle tap with tariq"
            "compare the examples with zo" "agree the record labels with farah" "set the writing cloth with farah"
            "play the cloth middle with tariq" "lift the cloth from the middle with farah"
            "play the bare board with tariq" "finish the cloth test record with zo")
          #("choose-cloth" "test-cloth-middle" "lift-middle-cloth" "test-bare-board")
          "three-moves-two-clear-taps" "What happened in the cloth test?" "two clear taps with the cloth and three"
          {"tariq-borrowed-writing-cloth" "pack" "tariq-cloth-test-note" "tariq-hearing-board"
           "tariq-farah-move-note" "tariq-hearing-board" "tariq-zo-heard-note" "tariq-hearing-board"
           "tariq-hearing-stick" "tariq-hearing-board" "tariq-heard-score" "tariq-bakr"
           "tariq-middle-unknown" "tariq-heard-score" "tariq-hearing-note" "farah-bakr"})
        "zora-cord-to-mo" (PortableRoute
          "kingfisher-practice-box" "finish-tie" "zora-spare-practice-cord" "kingfisher-mo-boundary-game"
          #("ask mo about the little house" "ask liv about the game" "ask vik about the board"
            "set out the house game with liv" "ask mo about the two places" "draw the chalk house with vik"
            "try the red visitor with mo" "clear the chalk trial with mo" "compare the chalk places with liv"
            "discuss the house game with mo" "ask vik about the game card" "ask mo about the two visitors"
            "test the spare cord boundary with liv" "clear the spare cord test with liv"
            "choose the spare cord house with mo" "place red inside the cord with mo"
            "place blue inside the cord with mo" "record the cord game with vik"
            "return the spare cord with liv" "finish the cord house game with mo")
          #("test-cord" "clear-cord" "choose-cord" "place-red-cord" "place-blue-cord" "record-cord" "return-cord" "finish-cord")
          "finish-cord" "What game was played?" "both counters inside the fitted cord boundary at once"
          {"zora-cord-here" "pack" "mo-house-red" "mo-house-first-place"
           "mo-house-blue" "mo-house-second-place" "mo-house-first-place" "mo-house-chalk-boundary"
           "mo-house-second-place" "mo-house-board"})
        "emmett-script-to-loading-step" (PortableRoute
          "dovecote-emmett-story-end" "nell-end" "emmett-two-line-rehearsal-card" "hazelcross-step-cue"
          (+ bird-rehearsal-setup #("leave the paper bird waiting with oded"))
          #("choose-bird" "read-opening" "read-permission")
          "the-bird-waits-at-the-gate" "What did the paper bird do?" "Oded heard both lines and chose"
          {"step-borrowed-bird-lines" "pack" "step-cue-card" "step-cue-board"
           "step-paper-bird" "step-paper-gate" "step-bird-ready-note" None
           "step-bird-wait-note" "step-cue-board" "step-bird-cross-note" None
           "hazel-stage-store-loading-step-grip-mat" "hazel-stage-store-loading-step"}
          #((Arrival
              (+ bird-rehearsal-setup #("choose to move the paper bird with oded" "move the paper bird across with oded"))
              #("choose-bird" "read-opening" "read-permission" "choose-bird-cross")
              "the-bird-crosses-when-ready"
              {"step-paper-bird" "step-bird-far-rest" "step-bird-ready-note" "step-cue-board"
               "step-bird-wait-note" None "step-bird-cross-note" "step-cue-board"})))
        "fia-loop-to-paper-stage" (PortableRoute
          "kingfisher-rail-clip-middle" "finish-loop" "fia-spare-stage-loop" "kingfisher-fia-stage-entry"
          (+ stage-loop-setup #("leave the star in view with fia"))
          #("choose-loop" "lift-blank" "show-star" "leave-star") "star-stays-on-stage" "What did the stage loop do?"
          "The spare loop helped Rami lift the blank."
          {"fia-stage-borrowed-loop" "pack" "fia-stage-blank" "fia-stage-table"
           "fia-stage-top-open" "fia-stage-top" "fia-stage-card" "fia-stage-back"}
          #((Arrival
              (+ stage-loop-setup #("lift the star at fias word with rami"))
              #("choose-loop" "lift-blank" "show-star" "lift-star") "star-lifted-at-the-word"
              {"fia-stage-card" "fia-stage-upright"})))
        "nell-card-to-measure-rail" (PortableRoute
          "dovecote-em-tin-agreement" "finish-keep" "nell-owner-asking-card" "maplefold-measure-clip-picture"
          (+ asking-card-setup #("make a plain turn strip with ray" "leave the turn strip with tom"))
          #("ask-with-card" "private-handoff" "mark-strip" "finish-strip") "turn-strip-on-the-rail"
          "What did the asking card change?" "Ray and Mina agreed what to show."
          {"measure-picture-borrowed-asking-card" "pack" "measure-picture-original" "ray-soto"
           "measure-picture-copy" "mina-soto" "maplefold-menswear-measure-rail-spring-clip" "maplefold-menswear-measure-rail"
           "measure-picture-public-turn-strip" "maplefold-menswear-measure-rail"
           "measure-picture-public-first" "measure-picture-public-turn-strip"
           "measure-picture-public-second" "measure-picture-public-turn-strip"}
          #((Arrival
              (+ asking-card-setup #("say the two turns with ray"))
              #("ask-with-card" "private-handoff" "finish-spoken") "two-turns-said-aloud"
              {"measure-picture-public-turn-strip" None "measure-picture-public-first" None
               "measure-picture-public-second" None})))
        "lise-guide-to-towel-wait" (PortableRoute
          "maplefold-towel-marker-guide" "finish-carry" "towel-guide-sheet" "maplefold-towel-peg-two-waits"
          (+ towel-guide-setup #("set a card for the way with sami" "follow the way card with ron" "go to towel peg" "finish the card check with ron"))
          #("try-guide" "hold-towels" "walk-to-door" "leave-way-card" "follow-way-card" "finish-way-card")
          "back-to-the-peg-by-card" "How did Ron find the peg?" "Ron found the peg"
          {"towel-wait-borrowed-guide" "pack" "towel-wait-way-card" "towel-wait-door-rest"
           "sami-park" "maple-first-aid-room" "erin-muir" "maple-first-aid-room-towel-peg" "ron-ford" "maple-first-aid-room-towel-peg"
           "maple-first-aid-room-towel-peg-location-marker" "maple-first-aid-room-towel-peg"
           "towel-wait-erin" "erin-muir" "towel-wait-ron" "ron-ford"}
          #((Arrival
              (+ towel-guide-setup #("show the way back with sami" "go to towel peg" "finish the walk back with ron"))
              #("try-guide" "hold-towels" "walk-to-door" "walk-way" "finish-walk-way") "back-to-the-peg-with-sami"
              {"towel-wait-way-card" None "sami-park" "maple-first-aid-room-towel-peg"})))
        "noel-strip-to-panel" (PortableRoute
          "birchfield-anwar-ruler-start" "finish-card" "anwar-reading-strip" "kingfisher-ruler-fit"
          (+ two-ends-setup #("leave the panel for another reader with fia"))
          #("use-reading-strip" "measure-offset-panel" "measure-offset-box" "finish-offset-board")
          "panel-ready-for-a-second-reader" "What did the two ends show?" "Rami checked both ends."
          {"beni-fit-noel-strip" "rami-saab" "beni-saab-pocket-ruler" "beni-saab"
           "beni-fit-panel" "beni-fit-board" "beni-fit-first-tab" "beni-fit-panel"
           "beni-fit-last-tab" "beni-fit-panel" "beni-fit-two-end-note" "beni-fit-board"}
          #((Arrival
              (+ two-ends-setup #("wrap the panel with the width note with fia"))
              #("use-reading-strip" "measure-offset-panel" "measure-offset-box" "finish-offset-wrap")
              "width-note-with-the-wrap"
              {"beni-fit-panel" "beni-fit-wrap" "beni-fit-first-tab" "beni-fit-board"
               "beni-fit-last-tab" "beni-fit-board" "beni-fit-two-end-note" "beni-fit-wrap"})))
        "aki-booklet-to-cross-piece" (PortableRoute
          "hazelcross-lodge-loop-receiver" "finish-aki" "lodge-receiver-booklet" "hazelcross-cross-piece"
          (+ booklet-setup #("walk on with the booklet with pio" "go to kingfisher way" "finish carrying both with pio"))
          #("receive-booklet" "reply-to-aki" "walk-with-booklet" "finish-with-booklet")
          "booklet-travels-with-pio" "Who holds the wrapped booklet?" "Pio received the booklet on Cross Piece."
          {"cross-aki-booklet" "pio-kish" "cross-pio-booklet-reply" "pack" "cross-pio-message" "pio-kish" "pio-kish" "kingfisher-way"
           "hana-kish" "cross-piece" "cross-green-arrow" "cross-route-box" "cross-blue-arrow" "cross-route-box"}
          #((Arrival
              (+ booklet-setup #("ask hana to hold the booklet" "leave the booklet with hana with pio"
                                 "go to kingfisher way" "finish with hana holding the booklet with pio"))
              #("receive-booklet" "reply-to-aki" "ask-hana-to-hold" "leave-booklet-with-hana" "finish-with-hana")
              "hana-keeps-booklet" {"cross-aki-booklet" "hana-kish"})))
        "selma-four-to-booking-slate" (PortableRoute
          "coppermead-blank-peg-time" "finish-four" "blank-time-selma-note" "coppermead-slate-two-hearings"
          (+ four-appointment-setup #("ask nila to lead at three" "record nilas reading with ula"))
          #("read-appointment" "nila-ready" "record-nila") "nila-leads-at-three"
          "What did the four o'clock note change?" "Selma can go to her four o'clock appointment."
          {"slate-borrowed-four-note" "pack" "selma-kaur" "bell-green"
           "slate-nila-leads-card" "slate-hear-three" "slate-hear-talk" "slate-hear-four"
           "slate-ren-three-card" None "slate-reading-waits-card" None
           "slate-hear-sheet" "slate-hear-writing" "nila-kaur" "slate-hear-reading"}
          #((Arrival
             (+ four-appointment-setup #("ask selma about waiting for a whole reading" "record rens earlier time with ula"))
             #("read-appointment" "ren-ready" "record-ren") "reading-waits-for-another-time"
             {"slate-nila-leads-card" None "slate-hear-talk" None
              "slate-ren-three-card" "slate-hear-three" "slate-reading-waits-card" "slate-hear-table"
              "slate-hear-sheet" "slate-hear-table" "nila-kaur" "copper-notice-room"})))
        "writing-card-to-map-drawer" (PortableRoute
          "birchfield-edna-tin-story" "private-end" "edna-tin-blank-card" "birchfield-iona"
          (+ writing-card-setup #("plan a small tree with oona" "draw the little tree with oona"))
          #("show-writing-card" "accept-card-tree" "finish-card-tree") "tree-on-the-writing-card"
          "What did the writing card change?" "The writing card is separate from the four sheets."
          {"iona-borrowed-writing-card" "iona-writing-card-rest" "iona-writing-card-tree" "iona-borrowed-writing-card"
           "iona-blank-sheets" "edna-marsh" "iona-map-sheets" None "iona-paper-card" "iona-bell"
           "iona-writing-card-copied-turn" "iona-blank-sheets" "iona-map-copy" "birchfield-reading-room-map-drawer"}
          #((Arrival
             (+ writing-card-setup #("save the blank card with edna" "share the four sheets with iona"))
             #("show-writing-card" "reserve-writing-card" "finish-card-wait") "writing-card-kept-blank"
             {"iona-borrowed-writing-card" "iona-bell" "iona-writing-card-tree" None
              "iona-blank-sheets" "oona-bell" "iona-map-sheets" "edna-marsh"
              "iona-writing-card-copied-turn" "iona-map-sheets"})))
        "jay-question-to-bea" (PortableRoute
          "coppermead-jay-labels-unknown" "card-end" "jay-label-ask-card" "northmere-bea-two-labels"
          (+ jay-question-setup #("plan a drawing of both stems with bea" "draw both stems and send the reply with bea"))
          #("read-jay-question" "choose-stem-drawing" "finish-stem-drawing") "bea-draws-two-stems"
          "What can Bea tell Jay?" "Jay's plant still has no name."
          {"bea-label-jay-question" "bea-label-stem-drawing" "bea-label-stem-drawing" "bea-label-question-rest"
           "bea-label-drawn-bend" "bea-label-stem-drawing" "bea-label-drawn-straight" "bea-label-stem-drawing"
           "bea-label-first-tag" "bea-label-plant-one" "bea-label-second-tag" "bea-label-plant-two"
           "bea-label-outside-tray" "northmere-lane" "bea-label-stem-reply" "pack"}
          #((Arrival
             (+ jay-question-setup #("save jays question for another look with bea" "put the plants away and send the reply with bea"))
             #("read-jay-question" "choose-stem-wait" "finish-stem-wait") "bea-keeps-jays-question"
             {"bea-label-jay-question" "bea-label-question-rest" "bea-label-stem-drawing" None
              "bea-label-drawn-bend" None "bea-label-drawn-straight" None
              "bea-label-first-tag" "bea-label-wait-box" "bea-label-second-tag" "bea-label-wait-box"
              "bea-label-outside-tray" "northmere-greenhouse" "bea-label-wait-box" "bea-cruz"})))
        "repaired-strip-to-grip-stand" (PortableRoute
          "hazelcross-price-holder-scope" "finish-base" "price-scope-strip" "hazelcross-grip"
          (+ strip-grip-setup #("keep the clipped fold with inez"))
          #("show-repaired-strip" "clip-strip-fold" "try-strip-fold" "keep-strip-fold") "fold-stays-with-bag"
          "What did Inez try with the repaired strip?" "Inez opened the test bag with her repaired strip."
          {"grip-repaired-strip" "grip-wide-tab" "grip-fold-clip" "grip-repaired-strip"
           "grip-wide-tab" "grip-test-bag" "grip-cloth-loop" "huw-lang" "grip-test-bag" "inez-vega"
           "grip-test-bag-flap" "grip-open-flap-place"
           "clock-lane-fitting-shop-grip-stand-location-marker" "clock-lane-fitting-shop-grip-stand"}
          #((Arrival
             (+ strip-grip-setup #("choose the loop after the fold with inez" "fit the loop and return the strip with rosa"))
             #("show-repaired-strip" "clip-strip-fold" "try-strip-fold" "queue-test-loop" "return-strip-fold")
             "strip-back-for-inez"
             {"grip-repaired-strip" "pack" "grip-fold-clip" "grip-strip-rest"
              "grip-wide-tab" "huw-lang" "grip-cloth-loop" "grip-test-bag"})))
        "salmas-coin-to-the-scale" (PortableRoute
          "kingfisher-stall-change-four" "split-end" "stall-four-coin-four" "eastgate-check-weight-return"
          (+ coin-pointer-setup #("choose the known weight after the coin with reem"
                                  "check the known weight after the coin with faris"
                                  "finish the weight and return the coin with reem"))
          #("see-loan-coin" "coin-on" "coin-off" "choose-coin-repeat" "repeat-with-known" "finish-coin-repeat")
          "coin-and-reference-checked" "What did Faris see with the coin?"
          "With the coin off, the pointer returned to zero."
          {"weight-return-salma-coin" "pack" "weight-return-needle" "weight-return-zero"
           "weight-return-pan" "weight-return-pan-flat" "weight-return-coin-note" "weight-return-table"
           "eastgate-parcel-room-street-scale-check-weight" "eastgate-parcel-room-street-scale"
           "weight-return-ready-note" "eastgate-parcel-room-street-scale" "weight-return-paper" "weight-return-tray"
           "weight-return-pass-note" "weight-return-table" "weight-return-repeat-later" None}
          #((Arrival
             (+ coin-pointer-setup #("choose to wait after the coin with reem" "leave the wait note and return the coin with reem"))
             #("see-loan-coin" "coin-on" "coin-off" "choose-coin-wait" "finish-coin-wait")
             "coin-observed-reference-waits"
             {"weight-return-ready-note" None "weight-return-pass-note" None
              "weight-return-paper" "weight-return-envelope" "weight-return-repeat-later" "eastgate-parcel-room-street-scale"})))
        "zos-correction-to-the-board-room" (PortableRoute
          "primrose-dian-pencil-correction" "finish-addendum" "dian-correction-addendum" "primrose-queue-rule-turn"
          (+ piece-turn-setup #("choose to show the finished turn with blythe" "set out the finished turn with farah"))
          #("show-piece-correction" "choose-counter-display" "finish-counter-display")
          "played-turn-stays-out" "What did Zo's correction change?"
          "Farah wrote a separate record of the finished turn."
          {"queue-rule-zo-correction" "pack" "queue-rule-red-counter" "queue-rule-red-middle"
           "queue-rule-blue-counter" "queue-rule-blue-middle" "queue-rule-share-card" "meadow-board-room-queue-rail-spring-clip"
           "queue-rule-turn-note" "queue-rule-table" "queue-rule-check-card" "queue-rule-table" "queue-rule-red-move-waits" None}
          #((Arrival
             (+ piece-turn-setup #("choose to try blue first with blythe" "set the counters back with farah"
                                   "play blue first with blythe" "leave the red move for later with farah"))
             #("show-piece-correction" "choose-blue-first" "reset-after-correction" "move-blue-first" "finish-blue-first")
             "blue-first-red-waits"
             {"queue-rule-red-counter" "queue-rule-red-start" "queue-rule-turn-note" "queue-rule-last-turn-rest"
              "queue-rule-check-card" None "queue-rule-red-move-waits" "queue-rule-red-start"})))
        "a-sleeve-for-a-smaller-bird" (PortableRoute
          "primrose-arno-noel-notebook" "visit-end" "wide-gift-sleeve" "birchfield-noel-kim-cloth-bag"
          (+ paper-wing-setup #("play the blue game with ari"))
          #("spread-sleeve" "try-window" "keep-window")
          "wing-in-the-window" "What did the tear show?" "The sleeve fits the parcel."
          {"wing-round-stone" "wing-tray" "wing-parcel" "wing-arno-sleeve" "wing-arno-sleeve" "wing-tray"}
          #((Arrival
             (+ paper-wing-setup #("hide the tear with noel" "borrow a stone from ari"))
             #("spread-sleeve" "try-window" "turn-window" "close-window")
             "wing-under-cover"
             {"wing-round-stone" "wing-plain-side" "wing-plain-side" "wing-tray"})))
        "adas-box-to-the-dry-rack" (PortableRoute
          "alderbank-scales-room-two-places" "end-stack" "scales-places-upper-box" "alderbank-dry-rack"
          (+ dry-rack-setup #("hang the second cloth on the bar with ida" "leave both cloths open with jules"))
          #("show-rack-box" "test-loan-bar" "hang-second-with-box" "leave-the-box-support")
          "both-cloths-open" "What did Ada's box change?" "Kit's cloth is open on the rack."
          {"rack-second-cloth" "rack-loan-bar" "rack-loan-bar" "rack-ada-box"
           "rack-ada-box" "rack-ada-box-rest" "rack-ada-box-rest" "alder-boat-store-dry-rack"}
          #((Arrival
             (+ dry-rack-setup #("keep the second cloth and return the box with ida"))
             #("show-rack-box" "test-loan-bar" "return-unused-box")
             "one-open-with-box-returned"
             {"rack-second-cloth" "ida-vale" "rack-loan-bar" "alder-boat-store-dry-rack" "rack-ada-box" "pack"})))
        "minas-drawing-to-blythe" (PortableRoute
          "alderbank-mina-rope-shape" "end-open" "mina-rope-paper" "primrose-blythe-hidden-marks"
          (+ bend-clue-setup #("ask blythe where the ends lie" "place the ends apart guess with sacha"
                              "reveal the new picture with blythe" "keep the checked shape with abel"))
          #("show-shape-sheet" "try-bend-clue" "ask-shape-ends" "place-shape-guess" "reveal-shape" "finish-shape-match")
          "the-ends-apart-match" "What did the shape drawing show?" "Both lines bend."
          {"blythe-guess-borrowed-shapes" "pack" "blythe-guess-apart" "blythe-guess-choice-rest"
           "blythe-guess-meet" "blythe-guess-choice-tray" "blythe-guess-shape-target" "blythe-guess-reveal-rest"
           "blythe-guess-first-end" "blythe-guess-shape-target" "blythe-guess-last-end" "blythe-guess-shape-target"}
          #((Arrival
             (+ bend-clue-setup #("save both shape choices with sacha"))
             #("show-shape-sheet" "try-bend-clue" "finish-shape-wait")
             "two-shape-choices-wait"
             {"blythe-guess-apart" "blythe-guess-choice-tray" "blythe-guess-shape-target" "blythe-guess-closed-cover"})))})

(setv item-destinations
  (+ [#(#("puddles" "boat") "alderbank-boat")
      #(#("alderbank-boat" "boat-bow-sketch") "alderbank-turns")
      #(#("hazelcross-cross-piece" "cross-pio-booklet-reply") "hazelcross-lodge-loop-receiver")
      #(#("northmere-bea-two-labels" "bea-label-stem-reply") "coppermead-jay-labels-unknown")]
    (lfor route (.values routes) #(#(route.source route.item) route.target))))

(defn arrival-routes [route]
  "Return the planned arrival and any other declared arrival using the same item."
  (+ #(route) (tuple (gfor arrival route.alternatives
    (route._replace :moves arrival.moves :effects arrival.effects :ending arrival.ending
                    :positions (| (or route.positions {}) arrival.positions) :alternatives #())))))
