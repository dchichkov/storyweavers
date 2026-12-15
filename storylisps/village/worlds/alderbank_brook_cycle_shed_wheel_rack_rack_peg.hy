"A rumor about a green shape reaches the cycle shed before its owner does."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "brook-cycle-shed-wheel-rack-rack-peg")
      shed (v.fact "brook-cycle-shed")
      rack (v.fact "brook-cycle-shed-wheel-rack")
      street (v.fact "brook-turn")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      mara (v.fact "mara-venn")
      shelf "brook-rumor-high-shelf"
      curb "brook-rumor-curb"
      tray "brook-rumor-tray"
      board "brook-rumor-board"
      ledge "brook-rumor-ledge"
      card "brook-rumor-green-card")

(assert (and (= (peg.one "owner") shed.id)
             (= (peg.one "kept-at") rack.id)))
(assert (peg.allowed? "shift" jules.id))
(assert (and (= (peg.attribute "base") "wood")
             (= (peg.attribute "mark") "none")
             (= (get peg.fields "slot") "shelf")))
(assert (and (= (get shed.fields "access") "staff")
             (= (get rack.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("brook-cycle-shed-wheel-rack-rack-peg"
                     "brook-cycle-shed" "brook-cycle-shed-wheel-rack"
                     "brook-turn" "jules-penn" "rafi-penn" "mara-venn"))

(defn peg-place [w] (at-item w peg.id))
(defn card-place [w] (at-item w card))

(defn rafi-sight [w]
  (cond
    (in "trace-shape" w.story)
    "Rafi saw a green shape near the curb earlier. He did not see anyone take or lend a peg. The card is a possible match, not proof that it was the shape he saw."
    (in "hear-rumor" w.story)
    "Rafi says he saw a green shape near the curb. He did not see anyone take or lend a peg."
    True
    "Rafi has not yet explained the green shape he saw near the curb."))

(defn mara-belief [w]
  (cond
    (in "change-mind" w.story)
    "Mara has taken back her claim that Jules lent the peg. Rafi saw a shape, not a handover, and Jules says he did not lend it."
    (in "compare-shapes" w.story)
    "Mara has compared the card and the peg. She is no longer sure the green shape was the peg, but has not yet corrected what she said."
    (in "hear-rumor" w.story)
    "Mara repeated that Jules had lent the peg. She heard about a green shape from Rafi, not about a handover."
    True
    "Mara has called out that Jules lent the peg, but has not yet explained why she thinks so."))

(defn window-result [w]
  (if (in "try-window" w.story)
    "From the public side of the window, Rafi and the visitor could not see the high shelf. That failed view says nothing about whether the peg was there."
    "No one has yet tried the view of the high shelf from the public side of the window."))

(defn jules-plan [w]
  (cond
    (in "shelf-end" w.story)
    "Jules has returned the peg to its shelf inside."
    (in "return-peg" w.story)
    "Jules returned the peg to its high shelf inside."
    (in "lift-peg" w.story)
    "Jules has lifted the peg from the tray and holds it."
    (in "board-end" w.story)
    "Jules has left the peg on the low board outside for a short while."
    (in "board-peg" w.story)
    "Jules placed the peg on the low board outside."
    (in "choose-shelf" w.story)
    "Jules has agreed to return the peg to its shelf, but has not lifted it yet."
    (in "choose-board" w.story)
    "Jules has agreed to use the low board for a short while, but the peg is still on the tray."
    (in "bring-peg" w.story)
    "Jules brought the peg outside and placed it on the tray."
    True
    "Jules has not brought the peg outside."))

(setv story-type
 (connected-story
  "The Green Shape at Brook Turn"
  street.id
  "A green shape catches the light by the curb. ‘Jules has lent the rack peg!’ Mara calls. Rafi's mouth falls open. ‘I only said I saw something green.’ Jules stops beside the shed door, his hand on the latch. He has not lent it, he says, but he wants to know where it is. A small tray and a low board stand outside the brick wall."
  "Find out what Rafi actually saw, then help Jules decide where to leave the peg."
  {"shelf-end" #("peg-on-shelf" "The green card stays outside; the peg is back on its high shelf.")
   "board-end" #("peg-on-board" "The peg rests on the low board outside for a short while; the card is on the ledge.")}
  #(
   (Beat "hear-rumor" "hear-rumor" mara.id
    "Mara presses her lips together. ‘Rafi said the green peg was out here. I thought Jules must have lent it, so I told him to ask for it back.’ Rafi shakes his head so hard that his glasses slide down. ‘I said green. I didn't see a peg go anywhere.’ Jules turns from the door. ‘I'd like to know before I start looking in the wrong place.’"
    "Mara repeated a loan that Rafi had not seen."
    :pattern "ask ?thing what she heard")

   (Beat "try-window" "try-window" rafi.id
    "You and Rafi stand by the wide window and try to see the high shelf. The glass shows a bright patch of street, but the shelf is hidden from this angle. Rafi rises on his toes, then drops back onto his heels. ‘I can't see it,’ he says. Mara leans closer and has no better view. An empty view is not an empty shelf."
    "The attempt to see the shelf through the window failed."
    :after #("hear-rumor") :pattern "try the window view with ?thing")

   (Beat "trace-shape" "trace-shape" rafi.id
    "Rafi takes you back to the curb and points. ‘There. I saw a green bit here when I came round the bend.’ A green card lies near the spot, its edge lifting in the breeze. He cannot say for certain that it is the same thing. ‘I thought peg because Dad's peg is green,’ he admits. He never saw a hand on it."
    "Rafi placed his earlier sighting without claiming a handover."
    :after #("try-window") :pattern "trace the green shape with ?thing")

   (Beat "turn-card" "turn-card" card
    "You lift the green card by one corner, turn it over and set it on the tray. Its other face is plain paper, pale and soft at the edge. Mara touches the tray beside it. ‘From the bend I might have called that a bit of wood too.’ Rafi grins, then grows quiet. ‘But I can't tell you it was this card.’"
    "The visitor turned the card and moved it to the tray."
    :after #("trace-shape") :reveal #(#(card tray))
    :pattern "turn ?thing onto the tray")

   (Beat "bring-peg" "bring-peg" jules.id
    "Jules slips inside, then returns with the rack peg in his hand. He sets it beside the card on the tray. The peg is green wood, rounded and plain, with a firm feel. ‘There it was on the high shelf,’ he says. ‘I haven't lent it.’ Rafi bends close without touching. Mara lets out a breath she has been holding."
    "Jules brought the actual peg from the shelf to the tray."
    :after #("turn-card") :reveal #(#(peg.id tray))
    :pattern "ask ?thing to bring out the peg")

   (Beat "compare-shapes" "compare-shapes" mara.id
    "You ask Mara to compare the two shapes. She turns her head toward the bend, then back to the tray. The card is thin; the peg has a rounded wooden edge. At a distance the green could catch an eye in much the same way. ‘I can't tell which Rafi saw,’ she says. ‘And finding the peg now doesn't show where it was all morning.’"
    "Mara compared the card and peg without claiming to identify the earlier shape."
    :after #("bring-peg") :pattern "compare the shapes with ?thing")

   (Beat "change-mind" "change-mind" mara.id
    "‘I said you'd lent it,’ Mara tells Jules. ‘I'm sorry. Rafi saw a shape, not a loan, and you say you didn't lend it. I added the rest.’ Jules nods, looking more at ease than pleased. Rafi pushes his glasses up. ‘I can say what I saw next time,’ he says. ‘You can tell me this time too,’ Mara answers."
    "Mara took back the loan claim after hearing its source and Jules's account."
    :after #("compare-shapes") :pattern "ask ?thing what she now thinks")

   (Beat "weigh-places" "weigh-places" jules.id
    "Jules studies the peg on the tray. ‘I can put it back on its shelf now. Or I can leave it on that low board for a short while, so Rafi can see the shape properly before I take it in.’ Rafi likes the board. Jules likes knowing where the peg will be. He asks you to help choose; he has not moved it yet."
    "Jules offered a return to the shelf or a short display on the board."
    :after #("change-mind") :pattern "weigh the places with ?thing")

   (Beat "choose-shelf" "choose-shelf" jules.id
    "‘The shelf, then,’ Jules says. He glances at Rafi, who makes a small face but nods. ‘You can still tell me about the round edge,’ Rafi says. Jules agrees to show him with his hands once the peg is away. The peg remains on the tray while Jules clears a space for his fingers; choosing has not moved it."
    "Jules chose the shelf; the peg remains on the tray."
    :after #("weigh-places") :group "peg-place-choice"
    :pattern "choose the shelf with ?thing")

   (Beat "lift-peg" "lift-peg" jules.id
    "Jules lifts the peg from the tray and holds it in his right hand. Its green end disappears inside his fingers, leaving the card by itself on the tray. Rafi follows the movement with his eyes. ‘It looks smaller when you hold it,’ he says. Jules opens his hand just long enough to show the rounded edge, then closes his fingers again."
    "Jules lifted and holds the peg."
    :after #("choose-shelf") :reveal #(#(peg.id jules.id))
    :pattern "lift the peg with ?thing")

   (Beat "return-peg" "return-peg" jules.id
    "Jules carries the peg through the shed door and returns after a moment. ‘Back on the high shelf,’ he says, and shuts the door behind him. The tray outside holds the card, not the peg. Rafi traces a small oval in the air. Jules makes his own oval a little wider, and Rafi changes his to match the shape he remembers seeing."
    "Jules returned the peg to its high shelf."
    :after #("lift-peg") :reveal #(#(peg.id shelf))
    :pattern "return the peg with ?thing")

   (Beat "shelf-end" "shelf-end" rafi.id
    "Rafi looks at the card on the tray, then at his oval in the air. ‘The paper bends,’ he says. ‘The peg didn't.’ Jules smiles. Mara asks Rafi to show her the place where he first saw green, and he leads her a few steps toward the curb. The peg is inside; nobody needs to guess its place from the card."
    "Rafi compared what he had seen while the peg stayed on its shelf."
    :after #("return-peg") :pattern "finish the shelf visit with ?thing")

   (Beat "choose-board" "choose-board" jules.id
    "‘The board for a little while,’ Jules says. Rafi smiles and points to its wide, flat top. Jules asks him to leave room for the card as well, so they can compare the edges without holding either up against the other. The peg is still on the tray. Jules has agreed to move it, but he has not done so yet."
    "Jules chose a short display; the peg remains on the tray."
    :after #("weigh-places") :group "peg-place-choice"
    :pattern "choose the board with ?thing")

   (Beat "board-peg" "board-peg" jules.id
    "Jules lifts the peg from the tray and sets it on the low board. The green wood lies still against the pale surface. Rafi crouches to see its rounded end. ‘That's much thicker than the card,’ he says. Jules keeps a hand near the board while Rafi looks, then steps back. The card remains on the tray beside them."
    "Jules moved the peg from the tray to the low board."
    :after #("choose-board") :reveal #(#(peg.id board))
    :pattern "set the peg out with ?thing")

   (Beat "ledge-card" "ledge-card" card
    "You lift the card from the tray and set it on the low ledge beside the board. Now Rafi can see the thin paper edge and the round wooden edge at once. He moves his head from side to side. ‘From here they're easy,’ he says. ‘From the bend I only saw green.’ Jules keeps the peg where he placed it."
    "The visitor moved the card from the tray to the ledge."
    :after #("board-peg") :reveal #(#(card ledge))
    :pattern "set ?thing on the ledge")

   (Beat "board-end" "board-end" jules.id
    "Jules lets Rafi take one more close look at the peg on the board. ‘I'll take it in after a little while,’ he says. Mara points at the card on the ledge, and Rafi points at the peg. ‘Paper. Wood. And I didn't see a loan.’ Jules laughs softly. The peg stays on the board, with its plain green face in view."
    "Jules left the peg on the board for a short while."
    :after #("ledge-card") :pattern "finish the board visit with ?thing")

   (Beat "rafi-words" "rafi-words" rafi.id
    "‘I said I saw something green,’ Rafi tells you. ‘Then I said it might be Dad's peg. I didn't see it close up.’ He makes a little space between his hands. ‘I didn't see a person carrying it either.’ He sounds cross for a moment, then asks whether the card could have been there when he walked past. You cannot tell him for certain."
    "Rafi separated his sighting from his guess."
    :after #("hear-rumor") :pattern "ask ?thing for his own words")

   (Beat "mara-step" "mara-step" mara.id
    "Mara rubs a trace of flour from her sleeve. ‘I wanted Jules to know if something from his shed was outside. Rafi said green and peg, and I made a whole story from those two words.’ She gives Rafi a glance of apology. ‘I didn't see a handover. I didn't ask Jules before I said he'd lent it.’ The breeze lifts her hair."
    "Mara described how she added a loan to Rafi's guess."
    :after #("hear-rumor") :pattern "ask ?thing how the story grew")

   (Beat "jules-work" "jules-work" jules.id
    "Jules points toward the shed. ‘The peg belongs to the shed. I use it at the wheel rack, and I can shift it when there's a reason.’ He speaks softly, but waits until everyone is listening. ‘If someone wants to borrow it, they can ask me. A green thing in the street isn't the same as me saying yes to a loan.’"
    "Jules explained his work with the shed's peg."
    :after #("hear-rumor") :pattern "ask ?thing about the peg and his work")

   (Beat "rafi-window" "rafi-window" rafi.id
    "Rafi puts a hand up beside his glasses to shade the glass. ‘It looked as if I could see right in,’ he says, remembering their try at the window. ‘But the bright bit was the street behind me.’ He turns to show you how he stood. He does not claim to know what was on the high shelf at that earlier moment."
    "Rafi explained the misleading reflection at the window."
    :after #("try-window") :pattern "ask ?thing about the bright window")

   (Beat "mara-paper" "mara-paper" mara.id
    "Mara holds two fingers close together. ‘The card's edge was thin enough to bend when you turned it. I hadn't noticed that from the curb.’ She opens the gap between her fingers. ‘A green edge alone didn't tell me what it was.’ She looks toward Rafi. ‘And even if he'd seen the peg, that wouldn't tell me who moved it.’"
    "Mara remembered the thin card without claiming who moved any peg."
    :after #("turn-card") :pattern "ask ?thing about the paper edge")

   (Beat "jules-shape" "jules-shape" jules.id
    "Jules rounds his hand to show the peg's shape. ‘Wood, green, plain, with a round edge. The card has green on it too, but it bends like paper.’ He pauses. ‘The peg I brought out was on the shelf when I went in. I can tell you that. I can't tell you what Rafi saw from the bend earlier.’ Rafi nods at him."
    "Jules distinguished his shelf visit from Rafi's earlier sighting."
    :after #("bring-peg") :pattern "ask ?thing about the two shapes")
   )
  :rooms [street.id shed.id rack.id]
  :closed [shed.id rack.id]
  :cast {jules.id street.id rafi.id street.id mara.id street.id}
  :props {peg.id shelf shelf rack.id curb street.id tray street.id
          board street.id ledge street.id card curb}
  :local {shelf (Entity "feature" "the high shelf" #("high shelf")
                       "A high shelf at the wheel rack inside the shed.")
          curb (Entity "feature" "the curb" #("curb")
                      "The low curb at the bend in Brook Turn.")
          tray (Entity "feature" "the small tray" #("tray")
                      "A small tray outside the shed, with room for two small things.")
          board (Entity "feature" "the low board" #("board")
                       "A low, flat board outside the shed.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                       "A low ledge beside the board.")
          card (Entity "feature" "the green card" #("green card" "card")
                      "A small piece of card with a green face and a thin edge.")}
  :fixtures [peg.id shelf curb tray board ledge card]
  :open-holders {shelf "on" curb "on" tray "on" board "on" ledge "on"}
  :aliases {jules.id #("jules") rafi.id #("rafi") mara.id #("mara")
            peg.id #("peg" "rack peg")}
  :details {street.id "Brook Turn bends past the brick cycle shed. The paved street is open, and the wide window catches the light."
            shed.id "The brick cycle shed has a wide window and a wooden door."
            rack.id "The wheel rack is inside the cycle shed."
            peg.id "The rack peg is green, plain, rounded wood."
            jules.id "Jules speaks softly and watches the small things in his hands."
            rafi.id "Rafi wears wire glasses and looks carefully at the curb."
            mara.id "Mara has a little flour on her sleeve and a quick, steady voice."}
  :answers {"where is the peg" peg-place
            "where is the green card" card-place
            "what did rafi see" rafi-sight
            "what does mara believe" mara-belief
            "what happened at the window" window-result
            "what is jules doing with the peg" jules-plan}
  :village v))

(setv common
 #("ask mara what she heard"
   "try the window view with rafi"
   "trace the green shape with rafi"
   "where is the green card"
   "where is the peg"
   "turn green card onto the tray"
   "where is the green card"
   "where is the peg"
   "ask jules to bring out the peg"
   "where is the green card"
   "where is the peg"
   "compare the shapes with mara"
   "ask mara what she now thinks"
   "weigh the places with jules"))

(setv walkthroughs
 {"shelf-end"
  (+ common
     #("choose the shelf with jules"
       "where is the peg"
       "lift the peg with jules"
       "where is the peg"
       "return the peg with jules"
       "where is the peg"
       "finish the shelf visit with rafi"))
  "board-end"
  (+ common
     #("choose the board with jules"
       "where is the peg"
       "set the peg out with jules"
       "where is the peg"
       "where is the green card"
       "set green card on the ledge"
       "where is the green card"
       "finish the board visit with jules"))})

(setv optional-walkthroughs
 {"shelf-end"
  (+ common
     #("ask rafi for his own words"
       "ask mara how the story grew"
       "ask jules about the peg and his work"
       "ask rafi about the bright window"
       "ask mara about the paper edge"
       "ask jules about the two shapes"
       "what did rafi see"
       "what does mara believe"
       "choose the shelf with jules"
       "where is the peg"
       "lift the peg with jules"
       "where is the peg"
       "return the peg with jules"
       "where is the peg"
       "finish the shelf visit with rafi"))
  "board-end"
  (+ common
     #("ask rafi for his own words"
       "ask mara how the story grew"
       "ask jules about the peg and his work"
       "ask rafi about the bright window"
       "ask mara about the paper edge"
       "ask jules about the two shapes"
       "what happened at the window"
       "what does mara believe"
       "choose the board with jules"
       "where is the peg"
       "set the peg out with jules"
       "where is the peg"
       "where is the green card"
       "set green card on the ledge"
       "where is the green card"
       "finish the board visit with jules"))})
