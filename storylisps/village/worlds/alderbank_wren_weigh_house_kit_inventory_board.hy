"An inventory sheet and a small board need more hands than Ada expected."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "wren-weigh-house-kit-inventory-board")
      house (v.fact "wren-weigh-house")
      street (v.fact "alder-close")
      lane (v.fact "wren-lane")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill")
      sheet "wren-sheet-list"
      patch "wren-sheet-patch"
      crate "wren-sheet-crate"
      slat "wren-sheet-slat"
      wedge "wren-sheet-wedge"
      card "wren-sheet-card")

(assert (and (= (board.attribute "base") "wood")
             (= (board.one "owner") house.id)
             (= (get board.fields "use") "list")))
(assert (and (board.allowed? "shift" ada.id)
             (board.allowed? "take" ada.id)
             (= (board.one "kept-at") house.id)))
(assert (and (= (get house.fields "access") "staff")
             (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")))
(assert (and (in morgan.id (ada.targets "neighbor"))
             (= (house.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("wren-weigh-house-kit-inventory-board"
                     "wren-weigh-house" "alder-close" "wren-lane"
                     "ada-firth" "morgan-dill"))

(defn places [w]
  (+ (at-item w board.id) " " (at-item w sheet) " "
     (at-item w slat) " " (at-item w wedge) " " (at-item w card)))

(defn reach-story [w]
  (cond
    (in "try-reach" w.story)
    "Ada tried to hold the sheet and write at once. Her reach pulled the sheet away from the crate; she saw the end slip."
    (in "catch-sheet" w.story)
    "The sheet is farther from the crate than Ada can reach while she writes."
    True
    "Ada has not yet tried to write from the sheet."))

(defn plan-story [w]
  (cond
    (in "support-end" w.story)
    "Ada has written with the board on the supported strip."
    (in "turns-end" w.story)
    "Ada has written with the board on the crate, taking turns with you."
    (in "choose-support" w.story)
    "Morgan's support is the plan. Ada will still need to move the board onto it."
    (in "choose-turns" w.story)
    "Taking turns is the plan. Ada will still need to set the board down."
    True
    "Ada and Morgan have not chosen between taking turns and making a support."))

(defn list-story [w]
  (cond
    (or (in "write-turns" w.story) (in "write-support" w.story))
    "Ada has copied the two names from the sheet onto the board. She has not counted the things."
    (in "read-sheet" w.story)
    "You read the two names on the sheet: mat and marker. Ada has not copied them yet."
    True
    "The sheet has two names for Ada to copy. The names are not a count."))

(defn card-story [w]
  (if (in "weight-sheet" w.story)
    "The card is on the sheet, holding one corner flat."
    "The card is on the crate; it is not holding the sheet."))

(defn board-story [w]
  (+ "The board belongs to Wren Weigh House. Ada can shift it and brought it outside for this list. "
     (at-item w board.id)))

(setv story-type
  (connected-story
    "Ada and the Sheet That Slipped"
    street.id
    "A sheet lifts at the corner of a crate on Alder Close. Ada has a small wooden board in one hand and a piece of chalk in the other; she makes a grab for the sheet and misses. Morgan, her neighbor, looks up from a wooden strip and a wedge on the paving. The sheet is about to slide away."
    "Help Ada copy the two names onto the inventory board, either by taking turns or by making a support."
    {"turns-end" #("turns-at-the-crate" "The board rests on the crate. The sheet lies on the patch, where you can still read it.")
     "support-end" #("board-on-the-slat" "The board rests on the supported strip. The sheet lies on the patch, where you can still read it.")}
    #((Beat "warn-sheet" "warn-sheet" ada.id
       "‘The corner!’ you call. Ada stops reaching across the crate. ‘Oh, I nearly caught that with the chalk,’ she says. Morgan puts a hand out, but the sheet has already begun to slide beyond their fingers. Ada keeps the board against her side. There is just time for you to catch the sheet before it reaches the curb."
       "Ada noticed the slipping sheet." :pattern "warn ?thing about the sheet")
      (Beat "catch-sheet" "catch-sheet" ada.id
       "You catch the sheet by its near edge and guide it onto a clear patch of paving. It lands with a dry rustle, well short of the curb. Ada lets out a breath. ‘Thank you. That's the list I wanted to copy.’ The crate is beside her; the sheet is on the patch, a little way from it."
       "You moved the sheet from the crate to the patch."
       :after #("warn-sheet") :reveal #(#(sheet patch))
       :pattern "catch the sheet for ?thing")
      (Beat "try-reach" "try-reach" ada.id
       "Ada bends toward the patch, holding the board ready for her chalk. Her fingertips catch the sheet, but when she reaches back toward the board, the sheet slides and its far edge folds over. ‘I thought I could do both,’ she says. ‘I can't even see the second name like that.’ She lets the sheet lie where it is."
       "Ada tried to reach both things; the sheet folded over."
       :after #("catch-sheet") :pattern "watch ?thing try the reach")
      (Beat "gauge-reach" "gauge-reach" morgan.id
       "Morgan crouches beside the patch and stretches an arm toward the crate. Their fingers stop short. ‘It's not the weight,’ they say softly. ‘The board is light. It's the distance between the writing and the reading.’ Ada tries the same reach from where she stands, then gives a quick, rather cross laugh. ‘I see it now.’"
       "Morgan showed why one reach is not enough."
       :after #("try-reach") :pattern "measure the reach with ?thing")
      (Beat "flatten-sheet" "flatten-sheet" ada.id
       "You open the folded edge and smooth the sheet against the paving. The two names show again. Ada watches without trying to reach them. ‘That's better. I only need the names on this board; I'm not counting anything today.’ A corner lifts once in the air and settles. Morgan keeps an eye on it."
       "You flattened the sheet so both names can be read."
       :after #("gauge-reach") :pattern "smooth the sheet for ?thing")
      (Beat "compare-plans" "compare-plans" morgan.id
       "Morgan points first to the crate, then to the strip and wedge. ‘You could read a name, Ada could write it, and then you could read the next. Or we could make a rest that brings her board nearer the sheet.’ Ada smiles. ‘I'd like both names clear, whichever way we do it.’ Neither has moved the board yet."
       "Ada and Morgan compared taking turns with making a support."
       :after #("flatten-sheet") :pattern "compare the plans with ?thing")
      (Beat "weight-sheet" "weight-sheet" morgan.id
       "You take the small card from the crate and set it on the corner of the sheet. It holds that corner flat without covering either name. Morgan brushes a finger over the edge. ‘That should do for this little bit of air,’ they say. Ada can still see that the sheet is a little way from the crate."
       "You moved the card onto the sheet."
       :after #("flatten-sheet") :reveal #(#(card sheet))
       :pattern "weight the sheet with ?thing")
      (Beat "ask-board" "ask-board" ada.id
       "‘Wren Weigh House has the board,’ Ada says. ‘I can take it and shift it, so I brought it out to work on the list in the light.’ She taps the round edge with her chalk. ‘It's a nice size for one hand. That doesn't mean I can hold a sheet at the other end of the paving too.’"
       "Ada explained why she brought the board outside."
       :after #("catch-sheet") :pattern "ask ?thing about the board")
      (Beat "recall-reach" "recall-reach" morgan.id
       "‘I saw the far edge fold when Ada reached back,’ Morgan says. They hold their hands apart to show the distance they noticed. ‘For a moment the second name was under the fold. I thought she had it, and then I saw her fingers pull the sheet instead.’ Morgan gives Ada a little smile of apology."
       "Morgan described the earlier failed reach."
       :after #("try-reach") :pattern "ask ?thing what folded")
      (Beat "read-sheet" "read-sheet" ada.id
       "You read the two names aloud: ‘Mat. Marker.’ Ada repeats them, then points with her chalk toward the sheet. ‘Two names, not two of each,’ she says. ‘I want them on the board so I can use the list. I haven't checked a count here.’ The letters on the sheet are large enough to read from beside the patch."
       "You read the two names without claiming a count."
       :after #("flatten-sheet") :pattern "read the names to ?thing")
      (Beat "choose-turns" "choose-turns" ada.id
       "‘Let's take turns,’ you say. ‘I can read one name while you write, then read the other.’ Ada nods. ‘I like that. I won't have to stretch or try to remember both at once.’ She looks at the crate as a place for the board, but keeps the board in her hand until there is room to set it down."
       "You chose to take turns; the board has not moved."
       :after #("compare-plans") :group "work-choice"
       :pattern "choose the turns with ?thing")
      (Beat "rest-board" "rest-board" ada.id
       "Ada sets the board flat on the crate, with its round edge well back from the side. The chalk makes a small tick as she lays it alongside. ‘Now I have a hand for the board and a hand for writing,’ she says. The sheet remains on the patch, beyond her reach from the crate."
       "Ada moved the board from her hand to the crate."
       :after #("choose-turns") :reveal #(#(board.id crate))
       :pattern "settle the board with ?thing")
      (Beat "call-turns" "call-turns" morgan.id
       "You crouch by the sheet. ‘Mat,’ you call, and wait while Ada writes. Morgan watches from between you and the crate. ‘Ready for the next?’ they ask her. Ada lifts the chalk. You call ‘Marker,’ slowly enough for her to hear each part. Morgan nods at the sheet rather than trying to speak over you."
       "You called the names one at a time."
       :after #("rest-board") :pattern "call the names with ?thing")
      (Beat "write-turns" "write-turns" ada.id
       "Ada finishes the second name and blows a little chalk dust from the board. ‘There. You gave me time to write each one.’ She keeps a finger on the edge while you read both names back from the sheet. They match. The board stays on the crate; the sheet stays on the patch."
       "Ada copied both names while you took turns."
       :after #("call-turns") :pattern "check the turns with ?thing")
      (Beat "turns-end" "turns-end" ada.id
       "Ada steps back from the crate and reads the board once more. ‘I was in a great hurry to reach that I made the sheet fold,’ she says. ‘Your voice reached much farther than my arm.’ Morgan laughs quietly. Ada leaves the board on the crate for the moment, with the two names visible."
       "Ada left the written board on the crate."
       :after #("write-turns") :pattern "finish the turns with ?thing")
      (Beat "choose-support" "choose-support" morgan.id
       "‘Let's make the support,’ you say. Morgan turns the strip over with a boot and considers its flat side. ‘Crate first, then this strip. The wedge can stop the low end rocking.’ Ada likes the idea of bringing her writing nearer the sheet. She still holds the board; the strip and wedge have not moved."
       "You chose a support; the board, strip and wedge have not moved."
       :after #("compare-plans") :group "work-choice"
       :pattern "choose the support with ?thing")
      (Beat "lay-slat" "lay-slat" morgan.id
       "You lift the strip from the patch and lay one end across the crate, with the other end reaching toward the sheet. Morgan holds it while you let go. The end over the crate tilts a little. ‘Not ready for the board yet,’ they say. Ada waits, chalk in hand, and watches the rocking end."
       "You moved the strip from the patch onto the crate."
       :after #("choose-support") :reveal #(#(slat crate))
       :pattern "lay the slat with ?thing")
      (Beat "wedge-slat" "wedge-slat" morgan.id
       "You bring the wedge from the patch and slide it under the low end of the strip on the crate. Morgan presses gently at each end. The strip stays level this time. ‘There,’ they say. ‘It's a rest, not a long table. Ada can keep a hand near the board while she writes.’"
       "You moved the wedge onto the crate beneath the strip."
       :after #("lay-slat") :reveal #(#(wedge crate))
       :pattern "brace the slat with ?thing")
      (Beat "set-supported" "set-supported" ada.id
       "Ada places the board on the strip, nearer the sheet than the crate was. She tests it with a light touch. The strip stays level, and she can see the sheet from beside the board. ‘I can read and write from here,’ she says. Morgan keeps a hand near the end until Ada is ready."
       "Ada moved the board from her hand onto the supported strip."
       :after #("wedge-slat") :reveal #(#(board.id slat))
       :pattern "place the board with ?thing")
      (Beat "write-support" "write-support" ada.id
       "Ada reads ‘Mat’ from the sheet and writes it on the board. Then she reads and writes ‘Marker.’ The chalk gives a little rasp on the wood. You check the sheet while Morgan watches the strip. ‘Both names,’ you say. Ada grins. The board remains on the strip, and the sheet remains on the patch."
       "Ada copied both names with the board on the support."
       :after #("set-supported") :pattern "check the supported list with ?thing")
      (Beat "support-end" "support-end" morgan.id
       "Morgan lets go of the end of the strip. It stays where it is. Ada reads the two names on the board, then glances at the sheet. ‘I wouldn't have thought of bringing the board closer,’ she says. Morgan smiles. ‘I nearly tried to catch the sheet instead.’ The board stays on the strip for now."
       "The written board remains on the supported strip."
       :after #("write-support") :pattern "finish the support with ?thing"))
    :rooms [street.id lane.id house.id]
    :closed [house.id]
    :cast {ada.id street.id morgan.id street.id}
    :props {board.id ada.id
            sheet crate
            patch street.id
            crate street.id
            slat patch
            wedge patch
            card crate}
    :local {sheet (Entity "feature" "the list sheet" #("sheet")
                          "A sheet with two large names to copy.")
            patch (Entity "feature" "the clear patch" #("patch")
                          "A clear patch of paving a little way from the crate.")
            crate (Entity "feature" "the low crate" #("crate")
                          "A low crate beside Ada.")
            slat (Entity "feature" "the wooden slat" #("slat")
                         "A flat wooden strip long enough to extend from the crate.")
            wedge (Entity "feature" "the small wedge" #("wedge")
                          "A small wooden wedge.")
            card (Entity "feature" "the small card" #("card")
                         "A small card with enough weight to hold a sheet corner.")}
    :fixtures [board.id sheet patch crate slat wedge card]
    :open-holders {patch "on" crate "on" slat "on" sheet "on"}
    :aliases {ada.id #("ada") morgan.id #("morgan") board.id #("board")}
    :answers {"where are the board and sheet" places
              "what happened when ada reached" reach-story
              "which plan did they choose" plan-story
              "what is on the list" list-story
              "what holds the sheet" card-story
              "who has the board" board-story}
    :village v))

(setv where "where are the board and sheet"
      common #("warn ada about the sheet"
               "where are the board and sheet"
               "catch the sheet for ada"
               "where are the board and sheet"
               "watch ada try the reach"
               "measure the reach with morgan"
               "smooth the sheet for ada"
               "compare the plans with morgan")
      turns #("choose the turns with ada"
              "where are the board and sheet"
              "settle the board with ada"
              "where are the board and sheet"
              "call the names with morgan"
              "check the turns with ada"
              "finish the turns with ada")
      support #("choose the support with morgan"
                "where are the board and sheet"
                "lay the slat with morgan"
                "where are the board and sheet"
                "brace the slat with morgan"
                "where are the board and sheet"
                "place the board with ada"
                "where are the board and sheet"
                "check the supported list with ada"
                "finish the support with morgan")
      extras #("ask ada about the board"
               "ask morgan what folded"
               "read the names to ada"
               "where are the board and sheet"
               "weight the sheet with morgan"
               "where are the board and sheet"
               "what holds the sheet"))

(setv walkthroughs
  {"turns-end" (+ common turns)
   "support-end" (+ common support)}
  optional-walkthroughs
  {"turns-end" (+ common extras turns)
   "support-end" (+ common extras support)})
