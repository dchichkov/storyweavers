"Jem Nash and the Bun King."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "jem-nash-pocket-ruler")
      jem (v.fact "jem-nash")
      nia (v.fact "nia-gray")
      bina (v.fact "bina-gray")
      home (v.fact "eastgate-29-east-avenue")
      street (v.fact "east-avenue"))

(assert (and (= (ruler.one "owner") jem.id)
             (= (ruler.attribute "base") "wood")
             (ruler.allowed? "lend" jem.id)))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get nia.fields "pronouns") "she")
             (= (get bina.fields "pronouns") "she")))
(assert (in bina.id (nia.targets "parent")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("jem-nash-pocket-ruler" "jem-nash" "nia-gray"
                     "bina-gray" "eastgate-29-east-avenue" "east-avenue")
      board "bun-king-board"
      stripe "bun-king-stripe"
      bun "bun-king-paper-bun"
      bridge-rest "bun-king-bridge-rest"
      slope-rest "bun-king-slope-rest"
      far-pad "bun-king-far-pad"
      cup "bun-king-cup")

(defn ruler-place [w]
  (at-item w ruler.id))

(defn bun-place [w]
  (at-item w bun))

(defn jem-thought [w]
  (cond
    (in "lend-ruler" w.story)
      "Jem has lent the ruler for this play. They want it used on the dry street."
    (in "tell-jem" w.story)
      "Jem has changed their mind: the blue mark is dry, so their wooden ruler can be part of the play."
    (in "test-stripe" w.story)
      "You found the blue mark dry. Jem has not yet heard what your fingers found."
    (in "try-bridge" w.story)
      "Jem thinks the blue mark might be water and will not lend their wooden ruler across it yet."
    True
      "Jem has not yet been asked to lend the ruler for the story."))

(defn stripe-state [w]
  (if (in "test-stripe" w.story)
    "You felt the blue mark. It was dry; the blue came from Bina's crayon."
    "The blue mark looks like a little river, but you have not felt it yet."))

(defn story-state [w]
  (cond
    (in "cup-end" w.story)
      "The Bun King rolled into a cup and called it a very small palace."
    (in "bridge-end" w.story)
      "The Bun King crossed the bridge and gave his crown to a pea."
    (in "cup-bun" w.story)
      "The paper bun is in the cup; Nia has not yet given the story its last line."
    (in "bridge-bun" w.story)
      "The paper bun is across the river; Nia has not yet given the story its last line."
    (in "choose-ramp" w.story)
      "Nia chose a rolling ending. The play still needs the ruler and the bun moved."
    (in "choose-bridge" w.story)
      "Nia chose a bridge ending. The play still needs the ruler and the bun moved."
    (in "compare-endings" w.story)
      "The Bun King could cross a bridge or roll into a cup. Nia is waiting for your choice."
    (in "tell-story" w.story)
      "The Bun King has reached a blue river and has not crossed it."
    True
      "Nia has not yet told you the Bun King's story."))

(defn nia-wish [w]
  (cond
    (in "cup-end" w.story)
      "Nia wanted the Bun King to roll; she gave him a cup for a palace."
    (in "bridge-end" w.story)
      "Nia wanted the Bun King to cross; she gave his crown to a pea."
    (in "choose-ramp" w.story)
      "Nia wants the Bun King to have a rolling ending."
    (in "choose-bridge" w.story)
      "Nia wants the Bun King to have a bridge ending."
    (in "listen-nia" w.story)
      "Nia wants you to help the Bun King get past the blue river and choose what happens next."
    True
      "Nia is waiting to tell you why a paper bun needs help."))

(setv story-type
 (connected-story
  "Jem Nash and the Bun King"
  street.id
  "A paper bun darts out of Nia's hand and lands against Jem's boot. ‘Stop that king!’ she cries. Bina laughs so hard that she has to lean on a board at the edge of East Avenue. Across the board runs a bright blue mark. Jem has a pocket ruler, but they are looking at the mark rather carefully."
  "Help Nia tell the Bun King's story and give it an ending with Jem's ruler."
  {"bridge-end" #("bun-king-across" "The paper bun rests beyond the blue river, and Jem's ruler remains on the bridge rests.")
   "cup-end" #("bun-king-in-cup" "The paper bun rests in the cup, and Jem's ruler remains on the sloping rest.")}
  #(
    (Beat "listen-nia" "listen-bun-king" nia.id
     "Nia picks up the paper bun and holds it above her head. ‘He's the Bun King, and he can't swim. His crown is three peas, but they're away getting him a chair.’ Bina adds, very quietly, ‘A king with a chair is much harder to lose.’ Nia points at the blue mark. ‘He has to get across before his peas come back.’"
     "Nia told you about the Bun King and his problem."
     :pattern "listen for the trouble from ?thing")

    (Beat "try-bridge" "try-bun-bridge" jem.id
     "You ask Jem to try a bridge. They put a finger across the blue mark, but their finger is too short; the Bun King would have to jump. Jem draws their hand back. ‘My wooden ruler might reach, but is that water? I'd rather not put it down there until we know.’ Nia looks at the bright blue and says she thought it was a puddle too."
     "The first bridge attempt failed; Jem is unsure whether the blue mark is wet."
     :after #("listen-nia")
     :pattern "try the bridge with ?thing")

    (Beat "set-bun" "set-bun-board" nia.id
     "Nia sets the paper bun on the board beside the blue mark. It has a round top, a flat bottom and a face made with two dots. ‘He can wait here,’ she says. ‘He's very good at waiting. He's a bun.’ Bina gives the board a gentle tap; the bun stays upright, and Nia makes a small sound of approval."
     "Nia set the paper bun on the board."
     :after #("try-bridge")
     :reveal #(#(bun board))
     :pattern "set the bun on the board with ?thing")

    (Beat "test-stripe" "feel-blue-stripe" stripe
     "You touch the blue mark with a fingertip. It is dry and a little like wax, with no water on the board. Bina comes close enough to see. ‘Oh! That was my blue crayon. I drew a river for her, then the light caught it.’ Nia bends down. ‘I told the king it was real water. No wonder he wouldn't jump.’"
     "The blue mark proved dry; Bina said she drew it with crayon."
     :after #("set-bun")
     :pattern "feel ?thing for damp")

    (Beat "tell-jem" "report-dry-blue" jem.id
     "You tell Jem what your finger found. They touch the edge of the blue mark themselves and smile. ‘I thought it was a puddle. A dry river is another matter.’ Nia asks whether the king can have a bridge now. ‘Perhaps,’ Jem says. ‘Or perhaps your king has another idea. I don't mind the ruler joining a dry story.’"
     "Jem learned the mark was dry and changed their mind about the ruler."
     :after #("test-stripe")
     :pattern "tell ?thing the blue is dry")

    (Beat "lend-ruler" "lend-ruler-play" jem.id
     "Jem brings their pocket ruler out and lays it on the board. The green wood has a rounded edge and feels firm when they turn it in their hand. ‘I'll lend it for the play,’ they say. ‘You may move it on the board and the rests. I'd like it back when we're done.’ Nia gives the ruler a very deliberate bow."
     "Jem lent their ruler for the play and placed it on the board."
     :after #("tell-jem")
     :reveal #(#(ruler.id board))
     :pattern "ask ?thing to lend the ruler")

    (Beat "tell-story" "hear-bun-story" nia.id
     "Nia gives the Bun King a small voice. ‘I am late for my chair,’ he says. ‘Also, my peas have my crown, and I look like breakfast.’ He comes to the river and calls for a boat. A passing crumb offers him a spoon. ‘That is not a boat,’ says the king. ‘It is a very small boat,’ says the crumb."
     "Nia told the story up to the river."
     :after #("lend-ruler")
     :pattern "hear the bun story from ?thing")

    (Beat "bina-voice" "invite-crumb-voice" bina.id
     "Bina puts on a voice even smaller than Nia's. ‘The spoon has no room for your chair,’ says the crumb. Nia makes the king turn in a slow circle. ‘Then the chair must swim.’ Bina shakes her head. ‘The chair can swim better than the king, but it has gone with the peas.’ Jem laughs in their low voice."
     "Bina gave the crumb a voice and added a missing chair."
     :after #("tell-story")
     :pattern "invite a crumb voice from ?thing")

    (Beat "compare-endings" "compare-bun-endings" nia.id
     "Nia points first to the bridge rests and then to the sloping rest beside the cup. ‘We could make the ruler a bridge and let him cross. Or we could let him roll down into the cup.’ Bina asks what the cup would be. ‘Whatever the king says it is,’ Nia replies. She waits for you to choose; nothing has moved."
     "Nia offered a bridge ending and a rolling ending."
     :after #("bina-voice")
     :pattern "compare the endings with ?thing")

    (Beat "choose-bridge" "choose-bun-bridge" nia.id
     "You choose the bridge. Nia holds her hands on either side of her face. ‘The king is afraid of heights,’ she says, ‘but only when he remembers to look down.’ Jem points out the two little rests where their ruler can reach across the blue mark. The ruler is still on the board, and the paper bun is still waiting beside it."
     "The bridge ending was chosen; neither prop moved."
     :after #("compare-endings") :group "bun-ending"
     :pattern "choose the bridge ending with ?thing")

    (Beat "bridge-ruler" "span-blue-river" ruler.id
     "You lift Jem's ruler from the board and lay it across the two bridge rests, above the blue mark. Its rounded edge catches a little light. Nia crouches to see from the Bun King's side. ‘That is a very long way for a bun,’ she says. Jem puts one finger near a rest, without moving the ruler, and asks where the king wants to stand."
     "You placed Jem's ruler on the bridge rests."
     :after #("choose-bridge")
     :reveal #(#(ruler.id bridge-rest))
     :pattern "span the blue river with ?thing")

    (Beat "bridge-bun" "cross-bun-bridge" bun
     "You lift the paper bun, take it along the ruler and set it on the far pad. Nia watches its little face all the way. ‘Don't look down,’ she whispers. The Bun King looks down anyway, because his face is on that side of the paper. Bina takes a quick breath for the crumb, who is still waiting with the spoon."
     "You moved the paper bun across the ruler to the far pad."
     :after #("bridge-ruler")
     :reveal #(#(bun far-pad))
     :pattern "cross the bridge with ?thing")

    (Beat "bridge-line" "give-bridge-line" bina.id
     "Bina speaks for the crumb. ‘Your peas went that way, Your Bread.’ Nia laughs. ‘He isn't bread. He's a king.’ ‘A king of what?’ Bina asks. Nia looks at the bun on the far pad and considers. ‘Of the other side, now.’ Jem asks whether a king of the other side needs a crown, and Nia's eyes go wide."
     "Bina's crumb pointed the Bun King toward his peas."
     :after #("bridge-bun")
     :pattern "give the crumb a bridge line with ?thing")

    (Beat "bridge-end" "finish-bun-bridge" nia.id
     "Nia gives the king his last line. ‘Keep the crown,’ he tells the first pea he meets. ‘I have just been over a very high bridge, and I need both hands for my chair.’ Bina makes the pea say, ‘But you haven't got hands.’ Nia looks at the paper bun, then at you. ‘That's why he's so good at being king.’"
     "The Bun King crossed and gave his crown to a pea."
     :after #("bridge-line")
     :pattern "finish the bridge story with ?thing")

    (Beat "choose-ramp" "choose-bun-ramp" nia.id
     "You choose the rolling ending. Nia makes the Bun King give a short, worried speech. ‘I asked for a chair, not a hill.’ Jem points to the sloping rest and the cup at its foot. ‘A little hill,’ they say. The ruler is still on the board, and the paper bun is still beside the blue mark, waiting for you."
     "The rolling ending was chosen; neither prop moved."
     :after #("compare-endings") :group "bun-ending"
     :pattern "choose the rolling ending with ?thing")

    (Beat "ramp-ruler" "slope-bun-ruler" ruler.id
     "You lift Jem's ruler and settle it on the sloping rest, with its lower end pointing into the cup. Jem bends to see the angle. ‘That looks like a hill a bun could manage,’ they say. Nia puts on the king's voice: ‘Does the cup know I'm coming?’ Bina answers for the cup with a very deep, ‘No.’"
     "You placed Jem's ruler on the sloping rest."
     :after #("choose-ramp")
     :reveal #(#(ruler.id slope-rest))
     :pattern "slope the hill with ?thing")

    (Beat "cup-bun" "roll-paper-king" bun
     "You set the paper bun at the high end and give it a gentle push. It slides down the ruler, turns once at the lip and falls into the cup. There is a small papery sound. Nia peers over the rim. ‘Your Majesty,’ she says, ‘you've lost your river.’ Bina leans over too. ‘And found a rather round room.’"
     "You sent the paper bun down the ruler into the cup."
     :after #("ramp-ruler")
     :reveal #(#(bun cup))
     :pattern "roll the king with ?thing")

    (Beat "cup-line" "give-cup-line" bina.id
     "Bina speaks for the cup in her deep voice. ‘I had no idea a king was visiting. I haven't even got a chair.’ Nia speaks into the cup. ‘That makes two of us.’ Jem laughs and asks whether the peas can hear him from there. ‘Only if they're very quiet peas,’ Bina says, and all three of them listen for a moment."
     "Bina gave the cup a voice and asked about the missing chair."
     :after #("cup-bun")
     :pattern "give the cup a voice with ?thing")

    (Beat "cup-end" "finish-bun-cup" nia.id
     "Nia puts her mouth close to the cup. ‘I have decided this is my palace,’ says the Bun King. ‘Bring me my chair and my peas.’ Bina asks where the peas will sit. Nia thinks for a moment. ‘On the chair, of course. I'm a bun. I can sit on the floor.’ Jem gives the cup a little bow."
     "The Bun King called the cup his palace and left the chair to the peas."
     :after #("cup-line")
     :pattern "finish the cup story with ?thing")

    (Beat "bun-face" "ask-bun-face" nia.id
     "Nia shows you how she made the face: two dots with a little space between them. ‘I didn't give him a mouth,’ she says, ‘because then he can say anything.’ Bina asks how he eats his peas. Nia answers at once, ‘He doesn't. He cares about them.’ She lets Bina have a moment to think about that."
     "Nia explained the paper bun's face and the peas he cares about."
     :after #("set-bun")
     :pattern "ask ?thing about the bun face")

    (Beat "blue-crayon" "ask-blue-crayon" bina.id
     "Bina says she drew the river with the side of a blue crayon. ‘I wanted it wide enough for Nia to see, not wide enough to stop a king.’ She smiles at her earlier mistake. ‘I saw Jem looking at it and didn't understand why until you felt it.’ Nia says the river is allowed to look wet in the story."
     "Bina explained how she drew the blue river."
     :after #("test-stripe")
     :pattern "ask ?thing about the blue crayon")

    (Beat "ruler-use" "ask-ruler-use" jem.id
     "Jem says their pocket ruler is for measuring, although today it has another job as well. ‘It's plain wood under the green, and I can wipe it when the play is done.’ Nia asks whether a ruler can be a king. ‘Only if the bun agrees,’ Jem says. ‘And I think he has enough to do already.’"
     "Jem described their ruler and its usual use."
     :after #("lend-ruler")
     :pattern "ask ?thing about the ruler use")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {jem.id street.id nia.id street.id bina.id street.id}
  :props {ruler.id jem.id
          board street.id
          stripe board
          bun nia.id
          bridge-rest street.id
          slope-rest street.id
          far-pad street.id
          cup street.id}
  :local {board (Entity "feature" "the play board" #("board")
                        "A flat board with room for a little story.")
          stripe (Entity "feature" "the blue stripe" #("stripe" "blue mark")
                         "A bright blue stripe runs across the board.")
          bun (Entity "feature" "the paper bun" #("bun" "king")
                      "A round paper bun with two dots for a face.")
          bridge-rest (Entity "feature" "the bridge rests" #("bridge rests" "rests")
                              "Two little rests stand on either side of the blue stripe.")
          slope-rest (Entity "feature" "the sloping rest" #("sloping rest" "slope")
                             "A little rest can hold one end of a ruler above the other.")
          far-pad (Entity "feature" "the far pad" #("far pad" "pad")
                          "A small pad waits on the far side of the blue stripe.")
          cup (Entity "feature" "the cup" #("cup")
                      "A small open cup stands at the foot of the sloping rest.")}
  :fixtures [ruler.id board stripe bun bridge-rest slope-rest far-pad cup]
  :open-holders {board "on" bridge-rest "on" slope-rest "on" far-pad "on" cup "in"}
  :aliases {jem.id #("jem") nia.id #("nia") bina.id #("bina")
            ruler.id #("ruler" "pocket ruler")}
  :answers {"where is the ruler" ruler-place
            "where is the paper bun" bun-place
            "what does jem think" jem-thought
            "what happened to the blue mark" stripe-state
            "what is the bun story" story-state
            "what does nia want" nia-wish}
  :village v))

(setv common
 #("listen for the trouble from nia"
   "try the bridge with jem"
   "where is the paper bun"
   "set the bun on the board with nia"
   "where is the paper bun"
   "what does jem think"
   "feel blue stripe for damp"
   "what happened to the blue mark"
   "what does jem think"
   "tell jem the blue is dry"
   "what does jem think"
   "where is the ruler"
   "ask jem to lend the ruler"
   "where is the ruler"
   "hear the bun story from nia"
   "invite a crumb voice from bina"
   "compare the endings with nia"))

(setv bridge-route
 #("what is the bun story"
   "choose the bridge ending with nia"
   "what is the bun story"
   "where is the ruler"
   "span the blue river with ruler"
   "where is the ruler"
   "where is the paper bun"
   "cross the bridge with bun"
   "where is the paper bun"
   "give the crumb a bridge line with bina"
   "finish the bridge story with nia"))

(setv cup-route
 #("what is the bun story"
   "choose the rolling ending with nia"
   "what is the bun story"
   "where is the ruler"
   "slope the hill with ruler"
   "where is the ruler"
   "where is the paper bun"
   "roll the king with bun"
   "where is the paper bun"
   "give the cup a voice with bina"
   "finish the cup story with nia"))

(setv walkthroughs
 {"bridge-end" (+ common bridge-route)
  "cup-end" (+ common cup-route)})

(setv optional-common
 (+ common
    #("ask nia about the bun face"
      "ask bina about the blue crayon"
      "ask jem about the ruler use")))

(setv optional-walkthroughs
 {"bridge-end" (+ optional-common bridge-route)
  "cup-end" (+ optional-common cup-route)})
