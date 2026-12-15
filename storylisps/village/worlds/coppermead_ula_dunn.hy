"Ula's sign falls at the edge of Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      selma (v.fact "selma-kaur")
      hall (v.fact "copper-notice-room")
      home (v.fact "coppermead-31-bell-green")
      street (v.fact "bell-green"))

(assert (= (get ula.fields "pronouns") "she"))
(assert (= (get ren.fields "pronouns") "he"))
(assert (= (get selma.fields "pronouns") "she"))
(assert (and (= (street.attribute "access") "open")
             (= (get hall.fields "access") "public")
             (= (get home.fields "access") "family")))
(assert (and (in ren.id (ula.targets "neighbor"))
             (in selma.id (ula.targets "neighbor"))
             (in ula.id (hall.targets "stewards"))
             (= (hall.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("ula-dunn" "ren-tan" "selma-kaur"
                     "copper-notice-room" "coppermead-31-bell-green"
                     "bell-green")
      sign "ula-sign-notice"
      board "ula-sign-board"
      patch "ula-sign-patch"
      fleck "ula-sign-fleck"
      tray "ula-sign-tray"
      rail "ula-sign-rail"
      sleeve "ula-sign-sleeve"
      tape "ula-sign-tape"
      tag "ula-sign-tag")

(defn sign-place [w]
  (at-item w sign))

(defn fleck-place [w]
  (cond
    (or (in "repair-lift" w.story) (in "keep-lift" w.story))
      "The little white fleck blew under the curb when the sign was lifted. You can't inspect it now."
    (in "fall" w.story)
      (at-item w fleck)
    True
      "You haven't seen a white fleck."))

(defn break-story [w]
  (cond
    (in "fleck-look" w.story)
      "Ren tipped the board and the sign fell. You saw white on the loose fleck and green along one edge; that alone doesn't show exactly where the break began."
    (in "fall" w.story)
      "Ren tipped the board and the sign fell. A white fleck landed beside it, but you haven't looked closely at the fleck."
    (in "catch" w.story)
      "You and Ula caught the sign's edge. It hasn't fallen yet."
    True
      "The sign hasn't fallen."))

(defn choice-state [w]
  (cond
    (in "repair-choice" w.story)
      "Ula chose to mend the corner now. The choice itself didn't move the sign."
    (in "keep-choice" w.story)
      "Ula chose to keep the broken edge for a later look. The choice itself didn't move the sign."
    (in "plans" w.story)
      "Ula has heard both plans, but hasn't chosen."
    True
      "The two plans haven't been compared yet."))

(defn corner-state [w]
  (cond
    (in "repair-tape" w.story)
      "The corner is held in line by a strip of tape. The tape covers part of the broken edge."
    (in "repair-align" w.story)
      "You and Ula have lined up the corner on the tray, but haven't taped it."
    (in "keep-sleeve" w.story)
      "The broken corner is inside the clear sleeve. Its edge is still visible."
    (in "corner" w.story)
      "The corner is split. A pale line crosses the green edge, but you can't tell from the line alone what started it."
    (in "fall" w.story)
      "The sign fell and its corner split. You haven't tested the corner."
    True
      "The sign's corner hasn't split."))

(setv story-type
 (connected-story
  "Ula and the White Fleck"
  street.id
  "A small wooden sign gives a sharp clack outside the Copper Notice Room. Its green edge is lifting in the breeze. Ula has set it on a low board while she gets a notice ready; Ren reaches toward the board, and Selma calls, ‘Wait, that end is moving!’ You are on Bell Green, close enough to catch the sign before it slides."
  "Help Ula deal with her broken sign, either mending the corner now or keeping the edge visible for another look."
  {"repair-end" #("corner-mended" "The sign stands on the rail with its corner taped.")
   "keep-end" #("edge-kept" "The sign rests in a clear sleeve on the rail, with its broken edge visible.")}
  #(
    (Beat "catch" "catch-edge" ula.id
     "You catch the lifting edge with Ula before it can slide. Her hand is warm against the wood; the low board rocks once and settles. ‘That's my notice sign,’ she says in a low voice. ‘I'd like it standing where people can read it.’ Ren crouches at the other end. Selma watches the board rather than the sign."
     "You and Ula caught the sign before it slid."
     :pattern "catch the edge with ?thing")

    (Beat "fall" "balance-board" ren.id
     "Ren presses the low end of the board, thinking it will level. Instead, the other end tips up. The sign slides past your hand, hits the paving and breaks at one corner. A tiny white fleck lands beside it. Ren pulls back. ‘I thought that end was firm,’ he says. The board rocks again, then goes still."
     "Ren's attempt tipped the board; the sign fell and split."
     :after #("catch")
     :reveal #(#(sign patch) #(fleck patch))
     :pattern "balance the board with ?thing")

    (Beat "fleck-look" "study-fleck" fleck
     "You bend close before touching anything. The fleck is white on its broad face, with a thin green edge. It is light enough to move when you breathe, so you draw back. Selma bends beside you. ‘That tells us it came from something with those colours,’ she says. ‘It doesn't tell us which bit gave way first.’"
     "You saw the white face and green edge of the fleck."
     :after #("fall")
     :pattern "study ?thing under the light")

    (Beat "corner" "test-corner" ula.id
     "Ula asks you to hold the sign still on the paving while she touches the split corner. It opens a little, then settles back. A pale line crosses the green edge, but neither of you pulls the pieces apart. ‘I could tape it,’ she says. Selma points at the line. ‘Then part of that edge will be covered.’"
     "Ula tested the split without pulling it apart."
     :after #("fall")
     :pattern "test the corner with ?thing")

    (Beat "plans" "compare-plans" selma.id
     "Selma holds up a clear sleeve. ‘We could keep the edge as it is and look again later,’ she says. Ren points to the tape on the tray. ‘Or mend it now, so the sign can stand.’ Ula studies both. She wants her notice read, but she also wants to know why the corner gave way. She asks what you think."
     "Selma and Ren offered different plans for the corner."
     :after #("corner")
     :pattern "compare the plans with ?thing")

    (Beat "repair-choice" "choose-repair" ula.id
     "You suggest mending the corner now. Ula looks from the split to the rail and nods. ‘I want the sign standing today,’ she says. ‘Let's put the corner in line before we tape it.’ Selma accepts the choice, although she would have liked another look. The sign stays on the paving; nobody has lifted it yet."
     "Ula chose to mend the corner now."
     :after #("plans") :group "corner-choice"
     :pattern "choose a mend with ?thing")

    (Beat "repair-lift" "lift-for-mending" ula.id
     "You lift the sign with Ula, keeping a hand beneath its split corner, and lay it on the work tray. The movement sends a little puff across the paving. The white fleck darts under the curb and is gone from sight. ‘Oh,’ says Ren. ‘I should have watched that too.’ The sign lies flat beside the tape."
     "You and Ula moved the sign to the tray; the fleck blew away."
     :after #("repair-choice")
     :reveal #(#(sign tray) #(fleck None))
     :pattern "lift the sign for mending with ?thing")

    (Beat "repair-align" "align-corner" ula.id
     "You hold the sign against the tray while Ula eases the corner into line. The pale split is still visible. She lets go for a moment, and it opens a little again. ‘It won't stay like that by itself,’ she says. You keep the edge level with your fingertips while she draws the strip of tape closer."
     "You and Ula aligned the corner on the tray."
     :after #("repair-lift")
     :pattern "align the corner with ?thing")

    (Beat "repair-tape" "tape-corner" ula.id
     "You hold the corner in line as Ula lays the tape across the split. She presses it from the middle outward with her thumb. The corner stays level when you both let go. Some of the pale edge is now under the tape. ‘That will hold it for this notice,’ she says, without claiming to know why it broke."
     "Ula taped the aligned corner; part of the edge is covered."
     :after #("repair-align")
     :reveal #(#(tape sign))
     :pattern "tape the corner with ?thing")

    (Beat "repair-end" "stand-mended" ula.id
     "You carry one end of the sign while Ula carries the other. Together you set it on the rail, with the notice facing the street. She gives the taped corner a gentle touch; it stays in line. Ren steps back to read from the paving. ‘There,’ he says. Ula smiles. ‘Now I can finish writing the notice.’"
     "The mended sign stands on the rail."
     :after #("repair-tape")
     :reveal #(#(sign rail))
     :pattern "stand the mended sign with ?thing")

    (Beat "keep-choice" "choose-evidence" ula.id
     "You suggest keeping the split edge for another look. Ula considers the notice, then nods at Selma. ‘All right. I'd rather see that line again before I cover it.’ Ren offers the tray for moving the sign. No one lifts it yet. The sign remains on the paving, with the small fleck beside it if the breeze has not taken it."
     "Ula chose to keep the broken edge visible."
     :after #("plans") :group "corner-choice"
     :pattern "choose to keep the edge with ?thing")

    (Beat "keep-lift" "lift-for-looking" selma.id
     "You slide your hands under the sign with Selma and lift it onto the work tray. The movement sends a little puff across the paving. The white fleck darts under the curb and is gone from sight. Selma watches it disappear. ‘We had that one look,’ she says. The split corner is still uncovered on the tray."
     "You and Selma moved the sign to the tray; the fleck blew away."
     :after #("keep-choice")
     :reveal #(#(sign tray) #(fleck None))
     :pattern "lift the sign for looking with ?thing")

    (Beat "keep-sleeve" "sleeve-sign" selma.id
     "Selma holds the clear sleeve open while you ease the sign inside. The split corner goes in last, without being pressed flat. Through the sleeve you can still see the pale line across the green edge. ‘It won't mend itself in there,’ Ula says. ‘I know,’ Selma replies. ‘But we can look before we decide how to mend it.’"
     "The sign is in the clear sleeve with its split edge visible."
     :after #("keep-lift")
     :reveal #(#(sign sleeve))
     :pattern "slide the sign into the sleeve with ?thing")

    (Beat "keep-tag" "mark-sleeve" ren.id
     "Ren offers a small tag, and you help him set it on the sleeve beside the sign. He writes that the corner split when the sign fell, then stops. ‘I nearly wrote that the board broke it,’ he says. ‘I don't know that.’ Selma reads the words and nods. The tag leaves the broken edge clear to see."
     "Ren marked the sleeve without claiming a cause for the split."
     :after #("keep-sleeve")
     :reveal #(#(tag sleeve))
     :pattern "mark the sleeve with ?thing")

    (Beat "keep-end" "rest-sleeve" ula.id
     "You and Ula lift the sleeve by its ends and rest it on the rail. The sign and tag stay inside, and the broken corner can still be seen through the clear side. ‘My notice will have to wait,’ Ula says. She looks at the pale line once more. ‘Still, we haven't covered the part I wanted to see.’"
     "The sign in the sleeve rests on the rail with its edge visible."
     :after #("keep-tag")
     :reveal #(#(sleeve rail))
     :pattern "rest the sleeve with ?thing")

    (Beat "baking-talk" "ask-baking" ula.id
     "Ula smiles when you ask about her work. ‘I'm a baker. I like a job where my hands can tell me something as well as my eyes.’ She rubs a little flour from a cuff. ‘That doesn't mean I can tell everything by touch, though. Some things need a good look, and some need a bit more time.’"
     "Ula spoke about using her hands and eyes."
     :after #("catch")
     :pattern "ask ?thing about baking")

    (Beat "delivery-talk" "ask-delivery" ren.id
     "Ren says he is a courier and was passing when he saw Ula at the board. ‘I thought I had time to help before I went on,’ he says softly. ‘I still do.’ He glances toward the street, then gives Ula his attention again. He would like to be useful without taking the whole job out of her hands."
     "Ren explained why he stopped to help."
     :after #("catch")
     :pattern "ask ?thing about his delivery")

    (Beat "fall-memory" "ask-fall-memory" selma.id
     "Selma describes what she saw earlier. ‘The low end went down under Ren's hand. The other end rose, and the sign slid off.’ She pauses. ‘I heard the crack when it hit, but I didn't see inside the corner before that.’ Her voice is warm, not sharp. Ren thanks her for saying what she actually saw."
     "Selma described the fall without claiming to have seen inside the corner."
     :after #("fall")
     :pattern "ask ?thing what she saw")

    (Beat "room-talk" "ask-room" ula.id
     "Ula points toward the Copper Notice Room. ‘I help look after it,’ she says. ‘People come here to see what's going on, and I want this notice easy to read from the street.’ She looks at you over her wire glasses. ‘A sign isn't much good if the words are facing the wall, is it?’"
     "Ula explained why she wants the notice easy to read."
     :after #("catch")
     :pattern "ask ?thing about the room")

    (Beat "hand-talk" "ask-hand" ren.id
     "Ren holds out his left hand and shows you how he pressed the board. ‘I pushed here, not on the sign,’ he says. ‘I expected the far end to stay down.’ He gives a small, worried laugh. ‘That was a guess. Next time I'll watch both ends before I put my weight on one.’"
     "Ren explained the mistake he made with the board."
     :after #("fall")
     :pattern "ask ?thing about his hand")

    (Beat "later-talk" "ask-later" selma.id
     "‘A later look might help, or it might not,’ Selma says. ‘I wanted the chance to see the edge without tape over it. Ula also has a good reason to want the sign standing.’ She folds her hands. ‘If we can't tell what started the split, we can say that. We don't have to make an answer fit.’"
     "Selma explained why she wanted another look."
     :after #("plans")
     :pattern "ask ?thing about a later look")
   )
  :rooms [street.id]
  :cast {ula.id street.id ren.id street.id selma.id street.id}
  :props {sign board board street.id patch street.id fleck None
          tray street.id rail street.id sleeve street.id tape tray tag street.id}
  :local
  {sign (Entity "feature" "notice sign" #("sign")
          "A small wooden notice sign with a green edge. Ula brought it for her notice.")
   board (Entity "feature" "low board" #("board")
           "A low board outside the notice room.")
   patch (Entity "feature" "paving patch" #("patch" "paving")
           "A patch of paving beside the board.")
   fleck (Entity "feature" "white fleck" #("fleck")
           "A tiny white fleck with a thin green edge.")
   tray (Entity "feature" "work tray" #("tray")
          "A flat tray with room for the sign.")
   rail (Entity "feature" "sign rail" #("rail")
          "A low rail outside the notice room.")
   sleeve (Entity "feature" "clear sleeve" #("sleeve")
            "A clear sleeve large enough for the sign.")
   tape (Entity "feature" "tape strip" #("tape" "strip")
          "A strip of tape for holding the corner in line.")
   tag (Entity "feature" "small tag" #("tag")
         "A small tag with room for a few words.")}
  :fixtures [sign board patch fleck tray rail sleeve tape tag]
  :open-holders {board "on" patch "on" tray "on" rail "on"
                 sleeve "in" sign "on"}
  :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma")}
  :details {ula.id "Ula Dunn is a tall baker with a low voice and wire glasses."
            ren.id "Ren Tan is a tall courier with a soft voice."
            selma.id "Selma Kaur has a warm voice and a careful way of standing."}
  :answers {"where is the sign" sign-place
            "where is the fleck" fleck-place
            "how did the sign break" break-story
            "what was chosen" choice-state
            "what happened to the corner" corner-state}
  :village v))

(setv common
 #("catch the edge with ula"
   "where is the sign?"
   "where is the fleck?"
   "how did the sign break?"
   "what was chosen?"
   "what happened to the corner?"
   "balance the board with ren"
   "where is the sign?"
   "where is the fleck?"
   "study fleck under the light"
   "how did the sign break?"
   "test the corner with ula"
   "what happened to the corner?"
   "compare the plans with selma"))

(setv walkthroughs
 {"repair-end"
  (+ common
     #("choose a mend with ula"
       "what was chosen?"
       "where is the sign?"
       "lift the sign for mending with ula"
       "where is the fleck?"
       "align the corner with ula"
       "tape the corner with ula"
       "what happened to the corner?"
       "stand the mended sign with ula"))
  "keep-end"
  (+ common
     #("choose to keep the edge with ula"
       "what was chosen?"
       "where is the sign?"
       "lift the sign for looking with selma"
       "where is the fleck?"
       "slide the sign into the sleeve with selma"
       "what happened to the corner?"
       "mark the sleeve with ren"
       "rest the sleeve with ula"))})

(setv optional-walkthroughs
 {"repair-end"
  (+ common
     #("choose a mend with ula"
       "lift the sign for mending with ula"
       "align the corner with ula"
       "tape the corner with ula"
       "ask ula about baking"
       "ask ren about his delivery"
       "ask selma what she saw"
       "ask ula about the room"
       "ask ren about his hand"
       "ask selma about a later look"
       "stand the mended sign with ula"))
  "keep-end"
  (+ common
     #("choose to keep the edge with ula"
       "lift the sign for looking with selma"
       "slide the sign into the sleeve with selma"
       "mark the sleeve with ren"
       "ask ula about baking"
       "ask ren about his delivery"
       "ask selma what she saw"
       "ask ula about the room"
       "ask ren about his hand"
       "ask selma about a later look"
       "rest the sleeve with ula"))})
