"Two Uses for a Spring Clip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      clip (v.fact "pear-row-frame-shop-hanging-rail-spring-clip")
      shop (v.fact "pear-row-frame-shop")
      rail (v.fact "pear-row-frame-shop-hanging-rail")
      street (v.fact "dove-street")
      arch (v.fact "stone-arch")
      billy (v.fact "billy-dean")
      anna (v.fact "anna-yu")
      board "rail-turn-board"
      drawing "rail-turn-drawing"
      tray "rail-turn-tray"
      sample "rail-turn-sample"
      tab "rail-turn-tab")

(assert (and (= (clip.attribute "base") "steel")
             (= (clip.attribute "grip") "firm")))
(assert (and (= (clip.one "owner") shop.id)
             (= (clip.one "kept-at") rail.id)))
(assert (and (clip.allowed? "shift" billy.id)
             (clip.allowed? "lend" billy.id)))
(assert (and (= (street.attribute "access") "open")
             (in arch.id (street.targets "joins"))
             (= (get shop.fields "access") "staff")))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get anna.fields "pronouns") "she")
             (in billy.id (anna.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("pear-row-frame-shop-hanging-rail-spring-clip"
                     "pear-row-frame-shop" "pear-row-frame-shop-hanging-rail"
                     "dove-street" "stone-arch" "billy-dean" "anna-yu"))

(defn clip-place [w]
  (at-item w clip.id))

(defn sample-place [w]
  (at-item w sample))

(defn tab-place [w]
  (at-item w tab))

(defn billy-work [w]
  (cond
    (in "trace-drawing" w.story)
      "Billy finished tracing the drawing while the clip held it to his board."
    (in "bring-clip" w.story)
      "Billy's drawing is clipped to his board, but he hasn't finished tracing it."
    True
      "Billy hasn't yet clipped his drawing to the board."))

(defn anna-wish [w]
  (cond
    (in "notice-mark" w.story)
      "Anna wants a paper tab between the clip and her cloth. She changed her mind after seeing the line left by the test."
    (in "test-grip" w.story)
      "Anna has tried the clip directly on her cloth; she hasn't looked closely at the result yet."
    (in "hear-anna" w.story)
      "Anna wants to use the clip directly on her cloth after Billy has finished."
    True
      "Anna hasn't explained what she wants the clip for yet."))

(defn test-result [w]
  (cond
    (in "notice-mark" w.story)
      "The test left a shallow line on the cloth. Anna found it when she looked closely."
    (in "test-grip" w.story)
      "Anna pressed the clip onto the cloth, but she hasn't checked the edge closely."
    True
      "Anna hasn't tested the clip on her cloth."))

(setv story-type
 (connected-story
  "Two Uses for a Spring Clip" street.id
  "A pale square of cloth lifts from a tray and hits Anna's sleeve. She catches it before it reaches the curb. Beside her, Billy holds a drawing against a board, but the paper keeps lifting too. Both look toward the frame shop. ‘There's one clip I could ask for,’ Billy says."
  "Keep your promise to help Billy use the clip first, then help Anna use it for her cloth."
  {"board-end" #("sample-on-board"
                 "The cloth is held on the board, with paper under the clip.")
   "tray-end" #("sample-on-tray"
                "The cloth is held at the tray's edge, with paper under the clip.")}

  #((Beat "hear-billy" "hear-billy" billy.id
     "Billy presses a hand over the drawing as a breeze lifts one corner. ‘I need to trace this edge before I can show it,’ he says in a low voice. ‘The shop's spring clip would hold it still. I can fetch it from the Hanging Rail, if you'll help me keep the board steady out here.’"
     "Billy wants the clip for his drawing."
     :pattern "hear ?thing out")

    (Beat "hear-anna" "hear-anna" anna.id
     "Anna catches the cloth again and smooths it on her tray. ‘I want to show this bit of weaving without holding it in my hand,’ she says. ‘Could I use that same clip when you're done, Billy? I'll put it straight on the edge.’ Billy looks from her cloth to his lifting paper and waits for your answer."
     "Anna wants the clip after Billy."
     :after #("hear-billy") :pattern "ask ?thing about the cloth")

    (Beat "make-promise" "make-promise" billy.id
     "You promise Billy you'll help with his drawing first, then help Anna with her cloth. ‘That works for me,’ he says. He can shift and lend the shop's clip, and he agrees to bring it outside for these two uses. Anna nods. ‘I'll wait. I'd like it back at the shop when we're done too.’"
     "You promised to help Billy first and Anna afterward."
     :after #("hear-anna") :pattern "promise both turns to ?thing")

    (Beat "bring-clip" "bring-clip" billy.id
     "Billy goes inside and returns with the small cream clip. It has a firm steel grip and rounded edges. You steady his board while he presses the clip over the drawing and the board's edge. The paper stops lifting. ‘There,’ he says, letting go of the corner. The clip stays where he placed it."
     "Billy brought the clip out and secured his drawing."
     :after #("make-promise")
     :reveal #(#(clip.id board))
     :pattern "ask ?thing to bring the clip")

    (Beat "trace-drawing" "trace-drawing" billy.id
     "You hold the board level while Billy traces along the edge of the drawing. His pencil makes a soft scratch; the paper stays still under the clip. He lifts the pencil and checks the line from one end to the other. ‘That's the part I needed,’ he says. ‘Anna can have her turn now.’"
     "Billy finished tracing the edge."
     :after #("bring-clip") :pattern "steady the board for ?thing")

    (Beat "free-clip" "free-clip" billy.id
     "With Billy watching, you press the clip open and lift it from his drawing. You set it on Anna's tray. The drawing remains on the board, and Billy puts his hand on it before the breeze can lift it again. ‘Thanks,’ he says. Anna reaches toward the clip, then waits for you."
     "The clip moved from Billy's board to Anna's tray."
     :after #("trace-drawing")
     :reveal #(#(clip.id tray))
     :pattern "free the drawing with ?thing")

    (Beat "test-grip" "test-grip" anna.id
     "Anna folds one corner of her sample over the edge of the tray. You press the spring clip open, and she slips the cloth between its jaws. It holds when she lets go. ‘Good,’ she says, then pulls lightly at the free corner. The cloth stays, but she bends closer to the clipped edge."
     "The clip is holding Anna's cloth for a test."
     :after #("free-clip")
     :reveal #(#(clip.id sample))
     :pattern "test the grip with ?thing")

    (Beat "notice-mark" "notice-mark" anna.id
     "Anna turns the edge toward the light. A shallow line shows where the firm clip presses the weave. ‘Oh. I thought the fold would be enough,’ she says. She pulls a small piece from a blank corner of her paper and sets it on the tray. ‘I've changed my mind. Let's put paper between them.’"
     "Anna saw the line and made a paper tab."
     :after #("test-grip")
     :reveal #(#(tab tray))
     :pattern "inspect the test with ?thing")

    (Beat "release-test" "release-test" anna.id
     "You open the clip while Anna eases her cloth free. You put the clip beside the paper tab on the tray. The shallow line is still visible, but the edge is no longer held. Anna smooths the cloth with her left hand. ‘I'd rather see that line now than make a deeper one,’ she says."
     "The clip is free on the tray; the test line remains."
     :after #("notice-mark")
     :reveal #(#(clip.id tray))
     :pattern "release the test with ?thing")

    (Beat "choose-board" "choose-board" anna.id
     "Anna looks at Billy's board. ‘If he can spare one side, the cloth could stand next to his drawing,’ she says. Billy lifts his hand and points to a clear edge. You agree to use that edge. Nothing has moved yet; the clip, tab and cloth are still on the tray."
     "Anna chose the board for her sample."
     :after #("release-test") :group "display-choice"
     :pattern "choose the board with ?thing")

    (Beat "attach-board" "attach-board" anna.id
     "You carry the sample and its tab to the board. Anna lays the paper over the edge of the cloth, and you press the clip over the paper and the thin board. When you let go, the sample hangs beside Billy's drawing. Its lower edge moves in the breeze, but the clipped edge stays in place."
     "The sample and tab moved to the board, held by the clip."
     :after #("choose-board")
     :reveal #(#(sample board) #(tab board) #(clip.id tab))
     :pattern "fasten the sample to the board with ?thing")

    (Beat "check-board" "check-board" billy.id
     "Billy stands back and looks at both pieces. ‘My line is clear, and I can see Anna's weave without lifting it,’ he says. Anna checks the paper at the jaws of the clip. The tab is still between steel and cloth. You tilt the board a little for the light; the sample stays on its edge."
     "Billy and Anna checked the board display."
     :after #("attach-board") :pattern "view the board beside ?thing")

    (Beat "board-end" "board-end" anna.id
     "Anna smiles at the cloth beside the drawing. ‘That's the side I wanted people to see.’ Billy keeps a hand near the board while she points out the crossing threads. He says he'll return the clip to the Hanging Rail after they take the display apart. For now, the sample remains on the board."
     "The sample remains on the board for Anna to show."
     :after #("check-board") :pattern "finish the board display with ?thing")

    (Beat "choose-tray" "choose-tray" anna.id
     "Anna looks down at her tray. ‘I'd rather keep the sample here. I can turn the tray without asking Billy to move his drawing.’ Billy nods and keeps his board beside him. You agree to use the tray's low edge. The clip and paper tab remain loose beside the cloth for now."
     "Anna chose the tray for her sample."
     :after #("release-test") :group "display-choice"
     :pattern "choose the tray with ?thing")

    (Beat "attach-tray" "attach-tray" anna.id
     "Anna folds the sample over the tray's low edge again, this time laying the paper tab over the fold. You press the clip onto the tab and edge. The cloth hangs on the tray, with paper under the clip. Anna turns the tray a little, and the sample turns with it."
     "The clip now holds the tab and sample at the tray's edge."
     :after #("choose-tray")
     :reveal #(#(clip.id tab))
     :pattern "fasten the sample to the tray with ?thing")

    (Beat "check-tray" "check-tray" billy.id
     "Billy watches Anna turn the tray toward the light. ‘That lets you show the whole bit,’ he says. She checks that the paper is still under the clip, then points to the crossing threads. Billy can hold his drawing separately. The sample stays on the tray when Anna turns it back."
     "Billy and Anna checked the tray display."
     :after #("attach-tray") :pattern "view the tray beside ?thing")

    (Beat "tray-end" "tray-end" anna.id
     "Anna holds the tray where the light reaches the cloth. ‘I can show this without covering any of it with my hand,’ she says. Billy keeps his own board beside him and says he'll return the clip to the Hanging Rail after Anna takes down her sample. For now, the sample remains on the tray."
     "The sample remains on the tray for Anna to show."
     :after #("check-tray") :pattern "finish the tray display with ?thing")

    (Beat "weave-story" "weave-story" anna.id
     "Anna points to the little crossings in the cloth. ‘I like this side best. The threads make a different line when the light comes from here.’ Her voice is warm, but she gives the cloth a careful look. ‘A small sample can tell me plenty before I use the same weave for something bigger.’"
     "Anna described the weave in her sample."
     :after #("hear-anna") :pattern "ask ?thing about the weave"))

  :rooms [street.id arch.id shop.id rail.id]
  :closed [shop.id rail.id]
  :cast {billy.id street.id anna.id street.id}
  :props {clip.id rail.id board street.id drawing board
          tray street.id sample tray tab None}
  :local {board (Entity "feature" "the drawing board" #("board")
                       "A thin board with room for Billy's drawing.")
          drawing (Entity "feature" "Billy's drawing" #("drawing")
                         "A paper drawing with an edge Billy wants to trace.")
          tray (Entity "feature" "Anna's tray" #("tray")
                       "A shallow tray with a low edge.")
          sample (Entity "feature" "Anna's cloth sample" #("sample" "cloth")
                        "A small piece of woven cloth.")
          tab (Entity "feature" "the paper tab" #("tab")
                     "A small piece of paper for placing over an edge of cloth.")}
  :fixtures [clip.id board drawing tray sample tab]
  :open-holders {board "on" tray "on" sample "on" tab "on"}
  :aliases {billy.id #("billy") anna.id #("anna") clip.id #("spring clip" "clip")}
  :answers {"where is the clip" clip-place
            "where is the sample" sample-place
            "where is the tab" tab-place
            "what has billy finished" billy-work
            "what does anna want" anna-wish
            "what did the test show" test-result}
  :village v))

(setv common
  #("hear billy out"
    "ask anna about the cloth"
    "promise both turns to billy"
    "ask billy to bring the clip"
    "steady the board for billy"
    "free the drawing with billy"
    "test the grip with anna"
    "inspect the test with anna"
    "release the test with anna"))

(setv walkthroughs
  {"board-end"
   (+ common #("choose the board with anna"
               "fasten the sample to the board with anna"
               "view the board beside billy"
               "finish the board display with anna"))
   "tray-end"
   (+ common #("choose the tray with anna"
               "fasten the sample to the tray with anna"
               "view the tray beside billy"
               "finish the tray display with anna"))})

(setv optional-walkthroughs
  {"board-end"
   (+ common #("ask anna about the weave"
               "choose the board with anna"
               "fasten the sample to the board with anna"
               "view the board beside billy"
               "finish the board display with anna"))})
