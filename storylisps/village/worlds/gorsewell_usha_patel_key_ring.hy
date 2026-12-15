"Usha's ring and the flying lunch sign."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "usha-patel-key-ring")
      usha (v.fact "usha-patel")
      meera (v.fact "meera-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps"))

(assert (= (ring.one "owner") usha.id))
(assert (and (ring.allowed? "lend" usha.id)
             (ring.allowed? "shift" usha.id)
             (= (ring.attribute "base") "steel")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get meera.fields "pronouns") "she")
             (in usha.id (meera.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "haw-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("usha-patel-key-ring" "usha-patel" "meera-patel"
                     "gorsewell-23-well-steps" "well-steps")
      table "flying-sign-table"
      board "flying-sign-board"
      sheet "flying-sign-sheet"
      patch "flying-sign-patch"
      cup "flying-sign-cup"
      clip "flying-sign-clip")

(defn ring-place [w] (at-item w ring.id))
(defn sheet-place [w] (at-item w sheet))
(defn cup-place [w] (at-item w cup))
(defn clip-place [w] (at-item w clip))

(defn prediction-state [w]
  (cond
    (.get w.story "gust")
      "You predicted that the ring would hold the sheet. In the gust, the sheet slid off the board and the ring stayed behind."
    (.get w.story "predict")
      "You predicted that the ring would hold the sheet. The test has not happened yet."
    True
      "You have not made a prediction about the sheet yet."))

(defn loan-state [w]
  (cond
    (.get w.story "set-terms")
      "Usha agreed that Meera could use the ring until the sign is ready. Usha will take it home afterward."
    (.get w.story "receive-ring")
      "Usha has taken her ring back. Meera's sign still needs a way to stay on the board."
    (.get w.story "request-time")
      "You have asked Usha for more time, but she has not answered the request yet."
    (.get w.story "choose-return")
      "You have agreed to return the ring now; Usha has not picked it up yet."
    True
      "Usha lent Meera the ring for the sign, but asked for it back before she goes home."))

(defn sign-state [w]
  (cond
    (.get w.story "cup-test")
      "The folded sign stayed under the cup in the next breeze."
    (.get w.story "clip-test")
      "The sign stayed on the board with the clip and the ring in the next breeze."
    (.get w.story "set-cup")
      "The folded sign is under the cup; it has not had its next test."
    (.get w.story "fasten-clip")
      "The clip holds an edge of the sign, and the ring is on it; they have not had their next test."
    (.get w.story "replace-ring")
      "The ring is back on the sign, but the edge has not yet been clipped."
    (.get w.story "fold-sheet")
      "The sign is folded on the board, but the cup is not on it yet."
    (.get w.story "lift-sheet")
      "The damp sign is back on the board. Its loose edge still needs attention."
    (.get w.story "gust")
      "The gust carried the sign to the damp patch. It has not been lifted back onto the board."
    True
      "Meera's sign is on the board with the borrowed ring on top."))

(setv story-type
 (connected-story
  "Usha's Ring and the Flying Lunch Sign"
  street.id
  "A sheet of paper snaps up at one corner on Well Steps. Meera catches the board beneath it before it tips off the little table. Usha's gray key ring lies on the sheet: she lent it to Meera to hold the sign while the ink dried. Now Usha needs her ring back before she goes home. Meera still wants people to see her sign for the lunch room."
  "Find out whether the ring holds the sign, then return it or make a new agreement with Usha."
  {"cup-end" #("cup-on-sign" "The folded sign stays under the cup, and Usha has her ring.")
   "clip-end" #("ring-on-sign" "The clipped sign stays on the board with Usha's ring until it is ready.")}

  #(
    (Beat "predict" "predict-holding" meera.id
      "Meera presses the board down with one hand. ‘I thought the ring would be just heavy enough,’ she says. You predict that it will hold the whole sheet when the breeze comes again. She lifts her hand from the paper, but keeps hold of the board. Usha watches the loose corner and raises one eyebrow. The ring is still on the sheet."
      "You predicted that the ring would hold the sheet."
      :pattern "predict the ring will hold with ?thing")

    (Beat "gust" "test-breeze" meera.id
      "The next breeze catches the loose corner. The sheet slides out from under the ring and lands on a damp patch beside the table; the ring stays on the board. Meera makes a grab too late. ‘Oh. I thought the middle was enough.’ Usha steadies the board, and you can see a dark wet edge on the paper."
      "The sheet slid to the damp patch; the ring stayed on the board."
      :after #("predict")
      :reveal #(#(sheet patch) #(ring.id board))
      :pattern "test the breeze with ?thing")

    (Beat "due" "hear-deadline" usha.id
      "Usha turns the ring on the board with one finger, then leaves it there. ‘I do need it back before I go home,’ she says in her low voice. ‘I didn't say Meera could keep it all afternoon.’ Meera looks at her wet sign. ‘And I haven't even put it out for people to read.’ Usha gives her a quick smile, but doesn't pick up the ring."
      "Usha stated when she needs her ring."
      :after #("gust")
      :pattern "hear the time from ?thing")

    (Beat "lift-sheet" "lift-damp-sheet" sheet
      "You lift the sheet by its dry corners and lay it back on the board. Its wet edge curls upward; the words are still readable. Meera holds the board steady for you. ‘I can make another sign,’ she says, ‘but I don't want to start again if this one will do.’ The ring remains on the bare part of the board, not on the sheet."
      "You lifted the damp sign back onto the board."
      :after #("gust")
      :reveal #(#(sheet board))
      :pattern "lift the damp edge of ?thing")

    (Beat "options" "consider-options" meera.id
      "Meera points to the empty cup on the table. ‘I didn't use that because I thought its wet bottom might mark the paper. It's dry now.’ Usha points to the curling edge. ‘Or ask me for more time with the ring. We'd still need to hold that edge.’ Meera waits for you to decide which request to make; neither object moves."
      "Meera and Usha offered two ways to continue."
      :after #("due" "lift-sheet")
      :pattern "consider the sign with ?thing")

    (Beat "choose-return" "choose-return" usha.id
      "You tell Usha you would rather return the ring now and find another way to hold the sign. ‘All right,’ she says. Meera turns the cup over and checks its bottom without moving it from the table. ‘Dry,’ she says. Usha reaches toward the ring, then waits for you to finish looking at the sign. The ring is still on the board."
      "You chose to return the ring, but it is still on the board."
      :after #("options") :group "ring-decision"
      :pattern "choose to return the ring with ?thing")

    (Beat "receive-ring" "return-ring" usha.id
      "You ask Usha to take her ring back. She picks it up from the board and closes her hand around it. The little gray ring makes a soft sound against her other keys. ‘That's the one I need,’ she says. Meera watches the damp edge lift again, and puts one finger on the paper before it can slide."
      "Usha picked up her ring from the board."
      :after #("choose-return")
      :reveal #(#(ring.id usha.id))
      :pattern "return the ring with ?thing")

    (Beat "fold-sheet" "fold-sign-edge" sheet
      "You fold the damp edge under the sheet, making a narrow strip along the board. Meera smooths the fold with her palm. The writing now sits a little higher, but it can still be read from the street. ‘It looks less like a flag,’ she says. Usha holds her ring while the two of you let go of the paper."
      "You folded the damp edge under the sign."
      :after #("receive-ring")
      :pattern "fold the wet edge of ?thing")

    (Beat "set-cup" "weight-with-cup" cup
      "You turn the dry cup upside down and set it on the folded strip. Its broad rim covers more paper than the ring did. Meera leans close to see whether the writing is hidden. ‘Lunch is still there,’ she says, and taps the word with a finger. The cup stays on the sign when she takes her hand away."
      "You placed the cup on the folded sign."
      :after #("fold-sheet")
      :reveal #(#(cup sheet))
      :pattern "weight the folded sign with ?thing")

    (Beat "cup-test" "test-cup" meera.id
      "Meera lets go of the board for a moment while Usha keeps a hand near its edge. A breeze lifts the free corner, but the folded strip stays under the cup. Meera laughs. ‘I was saving the paper from a mark, and the whole thing nearly went down the street.’ She looks at the dry cup rim and leaves it where it is."
      "The folded sign stayed under the cup in the breeze."
      :after #("set-cup")
      :pattern "try the cup in the breeze with ?thing")

    (Beat "cup-end" "finish-cup-sign" usha.id
      "Usha turns the board so the words face along Well Steps, without moving the cup. ‘That should be easy to read from here,’ she says. Meera steps back, then moves a little to one side to check for herself. Usha keeps the ring in her hand, ready for her walk home. The cup holds the folded edge on the board."
      "The sign remains under the cup while Usha keeps her ring."
      :after #("cup-test")
      :pattern "finish the cup sign with ?thing")

    (Beat "request-time" "request-more-time" usha.id
      "You ask Usha whether Meera can use the ring a little longer instead. Usha looks toward home, then at the wet edge of the sign. ‘How long are you asking for?’ she says. Meera starts to answer, stops, and looks at you. The request is still only a request; the ring remains on the board beside the paper."
      "You asked Usha for more time with the ring."
      :after #("options") :group "ring-decision"
      :pattern "request more time from ?thing")

    (Beat "set-terms" "agree-loan-time" usha.id
      "You suggest keeping the ring until the sign is ready, then giving it straight back to Usha. She considers that. ‘Yes. I'll wait here while you finish it,’ she says. Meera grins. ‘I'll tell you as soon as it's ready.’ Usha points to the curled edge: ‘The ring on its own didn't hold that. What else have you got?’"
      "Usha agreed to wait until the sign is ready for her ring."
      :after #("request-time")
      :pattern "agree a new time with ?thing")

    (Beat "replace-ring" "replace-key-ring" usha.id
      "At your request, Usha lifts her ring and sets it on the middle of the sign again. ‘I'll leave it here until you've finished,’ she says. The edge still rises a little in the air. Meera keeps her hand near it and reaches toward her bag with the other. Nobody says the ring alone will hold the paper now."
      "Usha placed her ring back on the sign."
      :after #("set-terms")
      :reveal #(#(ring.id sheet))
      :pattern "set the ring back with ?thing")

    (Beat "fasten-clip" "clip-sign-edge" meera.id
      "Meera finds a clip in her bag and hands it to you. You clip the curled edge of the paper to the board, leaving the ring in the middle. ‘I forgot I had that,’ she says. Usha lets go of the board slowly. The clip grips the edge; the ring is still visible on the writing side of the sheet."
      "You clipped the sign's edge to the board."
      :after #("replace-ring")
      :reveal #(#(clip sheet))
      :pattern "clip the sign edge with ?thing")

    (Beat "clip-test" "test-clipped-sign" meera.id
      "A breeze lifts the free corner. The clipped edge stays against the board, and the ring stays on the sheet. Meera watches until the corner settles. ‘It moved, but it didn't go,’ she says. Usha nods toward the clip. ‘That edge needed something of its own.’ Meera takes a step back to see the words from the street."
      "The clipped sign and ring stayed on the board in the breeze."
      :after #("fasten-clip")
      :pattern "try the clipped sign with ?thing")

    (Beat "clip-end" "finish-clipped-sign" meera.id
      "Meera turns the board toward the street, with the clip and ring still in place. She reads the sign aloud from a few steps away, then comes back with a smile. ‘Ready. You can have your ring when I take the sign down,’ she tells Usha. Usha stays beside the table for now. The ring remains visible in the middle of the sign."
      "The clipped sign is ready, with the ring still on it."
      :after #("clip-test")
      :pattern "finish the clipped sign with ?thing")

    (Beat "ink-story" "hear-ink-story" meera.id
      "Meera shows you the thick blue letters. ‘I made them big because I want someone across the street to see lunch before they see my name.’ There is a small blue mark on her finger where she tested the ink. She laughs at it. ‘That part was dry. The other edge didn't get the same chance.’"
      "Meera explained why she made the letters large."
      :after #("gust")
      :pattern "hear about the letters from ?thing")

    (Beat "mistake-story" "hear-mistake" meera.id
      "‘I saw the ring in the middle and thought that was the same as holding all the edges,’ Meera says. She spreads her fingers to show the distance between the middle and a corner. ‘When the breeze came, the paper went one way and the ring went the other. I didn't expect that.’ She looks rather pleased to have seen exactly what happened."
      "Meera described what she learned from the first gust."
      :after #("gust")
      :pattern "hear what surprised ?thing")

    (Beat "baker-story" "hear-baker" usha.id
      "Usha rubs a little flour from her sleeve. ‘At the lunch room I want people to know what's ready before they come up to the door,’ she says. ‘Meera offered to make the sign big enough to see.’ She smiles at the blue letters. ‘I can make lunch. Her writing is much easier to read than mine.’"
      "Usha explained why she likes Meera's large letters."
      :after #("gust")
      :pattern "hear about lunch from ?thing")

    (Beat "paper-story" "study-paper" sheet
      "A dark line runs along one edge where the paper touched the damp patch. The blue letters remain clear. Meera points out a tiny crease near the line, made when the sheet landed. ‘That wasn't there when I wrote it,’ she says. The mark is small enough that the words can still be read without guessing."
      "You looked closely at the damp mark and the readable letters."
      :after #("gust")
      :pattern "study the wet mark on ?thing")
   )

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {usha.id street.id meera.id street.id}
  :props {ring.id sheet
          table street.id
          board table
          sheet board
          patch street.id
          cup table
          clip None}
  :local
  {table (Entity "feature" "the little table" #("table")
           "A little table on Well Steps, with room for a board and a cup.")
   board (Entity "feature" "the sign board" #("board")
           "A flat board for showing a paper sign.")
   sheet (Entity "feature" "the lunch sign" #("sign" "sheet" "paper")
           "A paper sign with large blue letters for the lunch room.")
   patch (Entity "feature" "the damp patch" #("patch")
           "A damp patch beside the table.")
   cup (Entity "feature" "the empty cup" #("cup")
         "A broad cup with a dry bottom.")
   clip (Entity "feature" "the sign clip" #("clip")
          "A small clip that can grip paper and board together.")}
  :fixtures [ring.id table board sheet patch cup clip]
  :open-holders {table "on" board "on" sheet "on" patch "on"}
  :aliases {usha.id #("usha") meera.id #("meera") ring.id #("ring" "key ring")}
  :answers {"where is the ring" ring-place
            "where is the sign" sheet-place
            "where is the cup" cup-place
            "where is the clip" clip-place
            "what happened to the prediction" prediction-state
            "what is the agreement" loan-state
            "what is holding the sign" sign-state}
  :village v))

(setv common
 #("predict the ring will hold with meera"
   "where is the ring"
   "where is the sign"
   "what happened to the prediction"
   "test the breeze with meera"
   "where is the ring"
   "where is the sign"
   "what happened to the prediction"
   "hear the time from usha"
   "what is the agreement"
   "lift the damp edge of sign"
   "where is the sign"
   "consider the sign with meera"))

(setv cup-route
 #("choose to return the ring with usha"
   "what is the agreement"
   "where is the ring"
   "return the ring with usha"
   "where is the ring"
   "what is the agreement"
   "fold the wet edge of sign"
   "where is the cup"
   "weight the folded sign with cup"
   "where is the cup"
   "what is holding the sign"
   "try the cup in the breeze with meera"
   "what is holding the sign"
   "finish the cup sign with usha"))

(setv clip-route
 #("request more time from usha"
   "what is the agreement"
   "agree a new time with usha"
   "what is the agreement"
   "where is the ring"
   "set the ring back with usha"
   "where is the ring"
   "where is the clip"
   "clip the sign edge with meera"
   "where is the clip"
   "what is holding the sign"
   "try the clipped sign with meera"
   "what is holding the sign"
   "finish the clipped sign with meera"))

(setv walkthroughs
 {"cup-end" (+ common cup-route)
  "clip-end" (+ common clip-route)})

(setv optional-walkthroughs
 {"cup-end"
  (+ common
     #("hear about the letters from meera"
       "hear what surprised meera"
       "hear about lunch from usha"
       "study the wet mark on sign")
     cup-route)
  "clip-end"
  (+ common
     #("hear about lunch from usha"
       "study the wet mark on sign"
       "hear what surprised meera"
       "hear about the letters from meera")
     clip-route)})
