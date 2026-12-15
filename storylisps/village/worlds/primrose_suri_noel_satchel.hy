"An interrupted turn on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "suri-noel-satchel")
      suri (v.fact "suri-noel")
      arno (v.fact "arno-noel")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road"))

(assert (and (= (satchel.one "owner") suri.id)
             (satchel.allowed? "shift" suri.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= (get suri.fields "pronouns") "she")
             (= (get arno.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))))

(setv entry-room road.id
      anchor-facts #("suri-noel-satchel" "suri-noel" "arno-noel"
                     "sacha-noel" "primrose-21-primrose-road" "primrose-road")
      start-patch "satchel-turn-start-patch"
      lane "satchel-turn-lane"
      side "satchel-turn-side"
      near-patch "satchel-turn-near-patch"
      far-patch "satchel-turn-far-patch"
      short-patch "satchel-turn-short-patch"
      strip "satchel-turn-strip"
      circle "satchel-turn-circle"
      pebble "satchel-turn-pebble"
      line "satchel-turn-line")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn strip-place [w]
  (if (in "lift-satchel" w.story)
    (at-item w strip)
    "The turn strip is under Suri's satchel; you can't read it yet."))

(defn circle-place [w]
  (at-item w circle))

(defn pebble-place [w]
  (at-item w pebble))

(defn line-place [w]
  (if (in "mark-short" w.story)
    (at-item w line)
    "There is no new distance line yet."))

(defn turn-state [w]
  (cond
    (in "roll-near" w.story) "Arno has taken his interrupted turn toward the close circle."
    (in "roll-far" w.story) "Arno has taken his interrupted turn toward the far circle."
    (in "settle-turn" w.story) "The interrupted turn is Arno's. He hasn't rolled yet."
    (in "hear-sacha" w.story) "Sacha saw Arno start to roll, but not let the pebble go."
    (in "read-strip" w.story) "The strip shows an A. You haven't yet settled what the letter means."
    True "The players haven't settled whose turn was interrupted."))

(defn plan-state [w]
  (cond
    (in "choose-near" w.story)
      (if (in "move-circle" w.story)
        "Suri chose a close circle, and you moved it. Arno may roll from the same start."
        "Suri chose a close circle. It is still at the far patch.")
    (in "choose-far" w.story)
      (if (in "move-strip" w.story)
        "Suri chose to leave the circle far away. The strip is beside the lane."
        "Suri chose to leave the circle far away. The strip is still across the lane.")
    True "Suri hasn't chosen how Arno will resume."))

(setv story-type
 (connected-story
  "Suri's Covered Turn"
  road.id
  "A blue satchel lands on a strip of paper, and a small pebble stops against Arno's boot. ‘My turn!’ says Suri. ‘I think I had it,’ says Arno. A paper circle waits farther along the pavement. Sacha stands with them outside 21 Primrose Road. The children want to play on, but the strip that may tell them whose turn it is has disappeared under Suri's bag."
  "Find out whose turn was interrupted, then let Suri choose how Arno continues."
  {"near-end" #("circle-close" "The pebble rests on the close circle. Suri holds her satchel.")
   "far-end" #("circle-far" "The pebble rests short of the far circle, beside a new chalk line. Suri holds her satchel.")}
  #(
    (Beat "signal" "signal-cover" suri.id
     "You point to the blue satchel. Suri gives it a surprised look, then presses her lips together. ‘I put it there so the paper wouldn't fly away,’ she says. Arno points at the pebble by his boot. ‘I was doing something when you did that.’ Sacha waits while both children look at the bag. A breeze lifts one gray edge of its strap."
     "Suri remembers why she set her satchel on the paper."
     :pattern "signal the covered paper to ?thing")

    (Beat "trace-start" "trace-start" arno.id
     "Arno crouches beside the pebble without touching it. ‘I had my hand back here,’ he says, drawing it toward his knee. ‘Then Suri called and I looked round. I thought I'd already rolled.’ He looks down at the pebble against his boot. ‘Maybe that was the practice roll. It came back to the start before we wrote anything.’"
     "Arno describes the interruption and a possible mistake."
     :after #("signal")
     :pattern "trace the interrupted roll with ?thing")

    (Beat "lift-satchel" "lift-satchel" suri.id
     "You ask Suri to lift her satchel. She takes the firm strap herself and pulls the small cloth bag up against her side. A strip of paper slips out and flutters across the playing lane. Arno catches one end with a fingertip, then lets it lie. There is a dark letter on it. ‘I didn't know it was there,’ Suri says."
     "Suri lifted her satchel; the covered strip fell across the lane."
     :after #("trace-start")
     :reveal #(#(satchel.id suri.id) #(strip lane))
     :pattern "invite ?thing to lift the satchel")

    (Beat "read-strip" "read-strip" strip
     "You crouch to read the strip. Arno has written a large A at one end; a crease runs through the other end, where there is no letter. The paper is light enough to lift in the breeze, but it has settled for now. ‘A for Arno,’ he says. Suri nods at the letter, then looks from him to the pebble."
     "The uncovered strip has an A on it."
     :after #("lift-satchel")
     :pattern "read the letter on ?thing")

    (Beat "hear-letter" "hear-letter" suri.id
     "‘We write the next one,’ Suri says. She taps the air above the A without disturbing the strip. ‘Not the one who just went.’ Arno remembers writing it after Suri's roll, though he isn't sure whether he rolled after writing it. Suri wants her own next turn too, but she waits for someone to remember what happened at the start."
     "Suri explains that the letter names the next player."
     :after #("read-strip")
     :pattern "ask ?thing what the letter means")

    (Beat "hear-sacha" "hear-sacha" sacha.id
     "Sacha bends to the children's height. ‘I saw your arm go back, Arno. Then Suri called about the paper, and you looked at her. I didn't see you let go.’ Arno opens his hand and looks at his palm. ‘I remember the practice one going,’ he says. ‘That isn't the same roll.’ Sacha smiles but leaves the answer to them."
     "Sacha saw Arno prepare, not release the pebble."
     :after #("hear-letter")
     :pattern "ask ?thing what they saw")

    (Beat "settle-turn" "settle-turn" arno.id
     "You ask Arno to set the two memories together. He points first to the A, then to his boot. ‘I wrote my letter after Suri went. The roll I remember was before that.’ He gives Suri a little nod. ‘It's still mine, I think.’ She nods back. ‘Then I get to choose how you do it,’ she says, bright again."
     "Arno recognizes that his turn is still waiting."
     :after #("hear-sacha")
     :pattern "piece the turn together with ?thing")

    (Beat "measure-distance" "measure-distance" arno.id
     "Arno counts the steps from the start to the paper circle. ‘That's a long way for this little pebble,’ he says. The strip lies across the lane between them; a roll along that side would catch its raised crease. Suri looks at a clear patch near the start. ‘We could bring the circle here. Or leave it far and see how far you get.’"
     "Arno and Suri compare the distance and the strip in the lane."
     :after #("settle-turn")
     :pattern "measure the playing distance with ?thing")

    (Beat "choose-near" "choose-near" suri.id
     "Suri points to the clear patch close to Arno. ‘Bring the circle here, please. I want to see if he can land on it.’ She keeps her satchel tucked against her side while Arno holds his hands behind his back. The circle remains where it was, far down the pavement. Suri has chosen a place for it, not moved it herself."
     "Suri chose a close circle; it has not moved yet."
     :after #("measure-distance")
     :group "resume-choice"
     :pattern "offer the close circle to ?thing")

    (Beat "move-circle" "move-circle" circle
     "You lift the paper circle from the far patch and lay it on the clear patch near Arno. Its edge curls a little, then rests against the paving. The short path from his pebble to the circle goes around the strip rather than across it. Suri bends to see the gap. ‘There! Don't move the pebble for him,’ she says."
     "You moved the circle to the close patch."
     :after #("choose-near")
     :reveal #(#(circle near-patch))
     :pattern "bring ?thing to the close patch")

    (Beat "roll-near" "roll-near" arno.id
     "Arno sets a finger behind the pebble and gives it a careful push. It rolls over a line in the paving, wobbles, and comes to rest on the paper circle. Suri lets out a quick ‘Oh!’ and crouches to see its edge. Arno keeps his hand away while she looks. The strip still lies across the longer lane."
     "Arno rolled the pebble onto the close circle."
     :after #("move-circle")
     :reveal #(#(pebble circle))
     :pattern "roll to the close circle with ?thing")

    (Beat "near-end" "finish-near" suri.id
     "Suri puts a finger beside the circle, not on it. ‘It stayed!’ she says. Arno grins and offers her the next turn, but she wants one more look at his pebble first. Sacha watches the two bent heads from the edge of the pavement. Suri's blue satchel stays against her side, and the paper circle stays where you placed it."
     "Suri watches Arno's pebble on the close circle."
     :after #("roll-near")
     :pattern "admire the close landing with ?thing")

    (Beat "choose-far" "choose-far" suri.id
     "Suri looks from the pebble to the far circle and shakes her head. ‘Leave it there. I want to see how far he can make it go.’ Arno looks pleased, then notices the strip in the lane. Suri does too. ‘Could you move the paper beside us first?’ she asks you. Neither the circle nor the strip has moved yet."
     "Suri chose the far circle and asked for the lane to be cleared."
     :after #("measure-distance")
     :group "resume-choice"
     :pattern "offer the far circle to ?thing")

    (Beat "move-strip" "move-strip" strip
     "You lift the strip by its uncreased end and lay it beside the lane. The A is still easy to read. Arno runs a finger along the clear paving without moving his pebble. ‘Now it won't hit the paper,’ he says. Suri keeps hold of her satchel and takes a step back to give him a view of the far circle."
     "You moved the turn strip beside the lane."
     :after #("choose-far")
     :reveal #(#(strip side))
     :pattern "clear ?thing from the lane")

    (Beat "roll-far" "roll-far" arno.id
     "Arno gives the pebble a harder push than he used in practice. It rattles over the paving and slows at a narrow seam. Then it stops, well short of the paper circle. ‘I thought it would go farther,’ he says, and laughs at himself. Suri follows its path with her eyes. ‘It went past that bit of chalk,’ she says."
     "Arno rolled the pebble along the clear lane, short of the circle."
     :after #("move-strip")
     :reveal #(#(pebble short-patch))
     :pattern "roll toward the far circle with ?thing")

    (Beat "mark-short" "mark-short" short-patch
     "You make a short chalk line beside the stopped pebble, where Suri points. The white mark shows against the gray paving without touching the stone. Arno crouches next to it. ‘We can see where it got to even after the next roll,’ he says. The circle is still farther away, and the turn strip remains beside the lane."
     "You marked where the pebble stopped."
     :after #("roll-far")
     :reveal #(#(line short-patch))
     :pattern "mark the landing at ?thing")

    (Beat "far-end" "finish-far" suri.id
     "Suri puts her boot beside the new line, then pulls it back so the mark stays clear. ‘Next time I'll try to pass it,’ she says. Arno looks from the line to the far circle and gives an eager nod. Sacha offers Suri a hand up. She takes it with her free hand, keeping her blue satchel against her side."
     "Suri has a visible line to aim past on her next turn."
     :after #("mark-short")
     :pattern "admire the distance mark with ?thing")

    (Beat "practice-memory" "practice-memory" arno.id
     "‘The practice roll went to that seam and came back when I picked it up,’ Arno says. He makes a little path in the air with one finger. ‘I was thinking about that roll when I said I'd already gone.’ He lifts his shoulders a little. ‘I can remember a thing that happened and still have it in the wrong place.’"
     "Arno describes confusing the practice roll with his turn."
     :after #("trace-start")
     :pattern "ask ?thing about the practice roll")

    (Beat "witness-memory" "witness-memory" sacha.id
     "Sacha holds one hand near their knee, then turns their head. ‘That's what I saw: his hand back and his face toward Suri. I was watching the children, not the letter on the paper.’ They smile at Arno. ‘You had a very stern face for a practice game.’ Arno tries to make the face again and makes Suri laugh."
     "Sacha describes the movement they saw earlier."
     :after #("hear-sacha")
     :pattern "ask ?thing about the backward hand")

    (Beat "bag-memory" "bag-memory" suri.id
     "Suri runs her thumb along the gray trim of her satchel. ‘It was stopping the paper,’ she says. ‘I didn't mean to hide the letter.’ She likes the blue side best, she adds, turning it a little for you to see. Arno says the paper stayed in place under it. ‘Yes,’ Suri says. ‘Too much in place.’"
     "Suri explains why she used her satchel as a weight."
     :after #("lift-satchel")
     :pattern "ask ?thing about the blue bag")

    (Beat "game-memory" "game-memory" arno.id
     "Arno explains their game with his hands. One person rolls; the other watches where the pebble stops. Then they change places. ‘The letter is for the person who's going to roll, because we often forgot,’ he says. Suri holds up one finger. ‘And I get to choose something for your roll.’ Arno says that was her idea."
     "Arno explains the game and Suri's part in the roll."
     :after #("settle-turn")
     :pattern "ask ?thing how the game works")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {suri.id road.id arno.id road.id sacha.id road.id}
  :props {satchel.id start-patch
          start-patch road.id lane road.id side road.id
          near-patch road.id far-patch road.id short-patch road.id
          strip None circle far-patch pebble start-patch line None}
  :local {
    start-patch (Entity "feature" "the start patch" #("start patch")
      "A patch of paving at the start of the children's game.")
    lane (Entity "feature" "the playing lane" #("lane")
      "A stretch of pavement between the start and the far patch.")
    side (Entity "feature" "the side patch" #("side patch")
      "A patch of paving beside the playing lane.")
    near-patch (Entity "feature" "the close patch" #("close patch")
      "A clear patch of paving near the start.")
    far-patch (Entity "feature" "the far patch" #("far patch")
      "A patch of paving several steps from the start.")
    short-patch (Entity "feature" "the landing patch" #("landing patch")
      "A patch of paving short of the far circle.")
    strip (Entity "feature" "the turn strip" #("turn strip" "strip")
      "A light strip of paper with a large A at one end.")
    circle (Entity "feature" "the paper circle" #("paper circle" "circle")
      "A small circle cut from paper, with an edge that curls a little.")
    pebble (Entity "feature" "the game pebble" #("game pebble" "pebble")
      "A small pebble for rolling along the pavement.")
    line (Entity "feature" "the distance line" #("distance line")
      "A short white chalk line on the paving.")}
  :fixtures [satchel.id start-patch lane side near-patch far-patch short-patch
             strip circle pebble line]
  :open-holders {start-patch "on" lane "on" side "on" near-patch "on"
                 far-patch "on" short-patch "on" circle "on"}
  :aliases {suri.id #("suri") arno.id #("arno") sacha.id #("sacha")
            satchel.id #("satchel" "blue satchel")}
  :answers {"where is the satchel" satchel-place
            "where is the turn strip" strip-place
            "where is the paper circle" circle-place
            "where is the pebble" pebble-place
            "where is the distance line" line-place
            "whose turn was interrupted" turn-state
            "what did suri choose" plan-state}
  :village v))

(setv common
 #("signal the covered paper to suri"
   "trace the interrupted roll with arno"
   "where is the satchel"
   "where is the turn strip"
   "invite suri to lift the satchel"
   "where is the satchel"
   "where is the turn strip"
   "read the letter on turn strip"
   "ask suri what the letter means"
   "ask sacha what they saw"
   "piece the turn together with arno"
   "measure the playing distance with arno"))

(setv near-route
 #("offer the close circle to suri"
   "where is the paper circle"
   "bring paper circle to the close patch"
   "where is the paper circle"
   "where is the pebble"
   "roll to the close circle with arno"
   "where is the pebble"
   "admire the close landing with suri"))

(setv far-route
 #("offer the far circle to suri"
   "where is the turn strip"
   "clear turn strip from the lane"
   "where is the turn strip"
   "where is the pebble"
   "roll toward the far circle with arno"
   "where is the pebble"
   "where is the distance line"
   "mark the landing at landing patch"
   "where is the distance line"
   "admire the distance mark with suri"))

(setv walkthroughs
 {"near-end" (+ common near-route)
  "far-end" (+ common far-route)})

(setv optional-common
 #("signal the covered paper to suri"
   "trace the interrupted roll with arno"
   "ask arno about the practice roll"
   "where is the satchel"
   "invite suri to lift the satchel"
   "where is the satchel"
   "ask suri about the blue bag"
   "read the letter on turn strip"
   "ask suri what the letter means"
   "ask sacha what they saw"
   "ask sacha about the backward hand"
   "piece the turn together with arno"
   "ask arno how the game works"
   "whose turn was interrupted"
   "measure the playing distance with arno"))

(setv optional-walkthroughs
 {"near-end" (+ optional-common near-route)
  "far-end" (+ optional-common far-route)})
