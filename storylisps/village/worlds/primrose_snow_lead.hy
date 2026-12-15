"A paper king takes a turn on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "primrose-snow-lead")
      sacha (v.fact "sacha-noel")
      snow (v.fact "primrose-snow")
      arno (v.fact "arno-noel")
      suri (v.fact "suri-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      hat "snow-tale-paper-hat"
      board "snow-tale-board"
      patch "snow-tale-patch"
      tin "snow-tale-tin"
      boat "snow-tale-boat")

(assert (and (= (lead.one "owner") sacha.id)
             (= (lead.one "used-with") snow.id)
             (lead.allowed? "shift" sacha.id)))
(assert (= (lead.attribute "base") "nylon"))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get suri.fields "pronouns") "she")
             (= (get snow.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("primrose-snow-lead" "sacha-noel" "primrose-snow"
                     "arno-noel" "suri-noel" "primrose-21-primrose-road"
                     "primrose-road"))

(defn hat-place [w]
  (at-item w hat))

(defn lead-place [w]
  (at-item w lead.id))

(defn hat-history [w]
  (cond
    (in "rig-sail" w.story)
      "Arno's puff sent the hat to the patch. You folded it on the board and fitted it to the story boat."
    (in "fold-sail" w.story)
      "Arno's puff sent the hat to the patch. You folded it on the board; it is not on the boat yet."
    (in "test-tower" w.story)
      "Arno's puff sent the hat to the patch. You balanced it on the tin and tested the tower."
    (in "balance-hat" w.story)
      "Arno's puff sent the hat to the patch. You balanced it on the tin; the tower has not been tested yet."
    (in "puff-hat" w.story)
      "Arno blew at a crumb and sent the hat onto the patch."
    True
      "The paper hat is on the board. Arno has not blown at the crumb."))

(defn ending-state [w]
  (cond
    (in "sail-end" w.story)
      "Suri's king has crossed the jam river in a boat with a paper sail."
    (in "tower-end" w.story)
      "Suri's king has made his way up a tin tower and called the jam his moat."
    (in "tell-sail" w.story)
      "Arno has told the boat ending. Suri has not given it her last word yet."
    (in "tell-tower" w.story)
      "Arno has told the tower ending. Suri has not given it her last word yet."
    (in "choose-sail" w.story)
      "Suri chose a boat ending. The telling is still to come."
    (in "choose-tower" w.story)
      "Suri chose a tower ending. The telling is still to come."
    (in "open-ending" w.story)
      "The king is beside the jam river, and Suri has not chosen his ending."
    True
      "Arno has not yet reached the place where Suri can choose the ending."))

(defn story-state [w]
  (cond
    (in "tell-sail" w.story)
      "Arno told how the king sailed over the jam and found a spoon waiting on the other side."
    (in "tell-tower" w.story)
      "Arno told how the king made his way up above the jam and made it the moat around his tower."
    (in "tell-river" w.story)
      "The king has reached a river of jam. His paper hat is his only way to change the story."
    (in "listen-suri" w.story)
      "Suri wants the king to have another chance after his hat fell."
    (in "puff-hat" w.story)
      "The king's hat fell when Arno tried to blow away a crumb."
    (in "listen-arno" w.story)
      "Arno has begun the story of King Bun, who asked his breakfast to bow."
    True
      "Arno has a paper king ready, but has not started his story."))

(defn suri-wish [w]
  (cond
    (in "sail-end" w.story) "Suri wanted a boat ending and gave the king a spoon."
    (in "tower-end" w.story) "Suri wanted a tower ending and gave the king a biscuit."
    (in "choose-sail" w.story) "Suri wants the king to cross the jam in a boat."
    (in "choose-tower" w.story) "Suri wants the king to stand above the jam on a tower."
    (in "listen-suri" w.story) "Suri wants the king to have his hat and another chance."
    True "Suri is waiting to hear what happens in Arno's story."))

(setv story-type
  (connected-story
    "Suri and the King in the Jam"
    road.id
    "A paper hat begins to slide across a board on Primrose Road. ‘The king is running away!’ Suri cries. Arno catches the board before the hat falls, but a crumb still sits beside it. Sacha stands with Snow and holds its cream lead. Arno wants to tell Suri a story; Suri wants to see what the king does next."
    "Help Suri give the paper king an ending, using his hat."
    {"sail-end" #("king-crosses" "The paper sail stays on the story boat as Suri gives the king his spoon.")
     "tower-end" #("king-climbs" "The paper hat stays on the tin as Suri gives the king his biscuit.")}
    #(
      (Beat "listen-arno" "hear-king" arno.id
        "Arno holds the board level and gives the paper hat a little bow. ‘Once there was a king called Bun. He was so important that he asked his breakfast to bow back.’ Suri bends at the waist. Arno makes a deep voice: ‘Good morning, toast.’ Then he spots the crumb beside the hat. ‘That wasn't meant to be there,’ he says."
        "Arno began the story of King Bun."
        :pattern "hear the king from ?thing")

      (Beat "puff-hat" "puff-crumb" arno.id
        "Arno tries to blow the crumb off the board without touching the hat. The crumb stays. The hat lifts, turns over and lands on a clear patch of paving. ‘Oh,’ he says. ‘I thought the crumb was lighter.’ Suri laughs so hard that she has to put a hand on Sacha's coat. Arno looks at the fallen hat, then laughs too."
        "Arno's puff sent the paper hat onto the patch."
        :after #("listen-arno")
        :reveal #(#(hat patch))
        :pattern "watch the puff with ?thing")

      (Beat "listen-suri" "hear-suri" suri.id
        "‘Bun fell!’ Suri says. Arno explains that only the hat fell, but Suri points at it and says, ‘Hat is Bun.’ She wants it back in the story, not hidden away. Arno nods. ‘All right. The king can be a hat. He doesn't even need legs.’ Suri tries walking her fingers across the board and gives the king a very long stride."
        "Suri made the hat itself into King Bun."
        :after #("puff-hat")
        :pattern "hear the small king from ?thing")

      (Beat "tell-river" "tell-river" arno.id
        "Arno points to the space between the tin and the little wooden boat. ‘King Bun came to a river of jam. He put one foot in and couldn't get it out. He put in the other foot to help the first, and then he had two jam feet.’ Suri squeals with excitement. ‘But he's a hat,’ Arno adds. ‘Perhaps those were his corners.’"
        "King Bun reached an imaginary river of jam."
        :after #("listen-suri")
        :pattern "hear the jam river from ?thing")

      (Beat "open-ending" "offer-ending" sacha.id
        "Sacha looks at the hat on the paving and then at Suri. ‘Could our visitor help Bun?’ they ask. Arno offers two ideas: fold the hat into a sail for the boat, or balance it on the tin as a tall tower. Suri looks from one to the other. ‘Me choose,’ she says. Neither idea has moved the hat yet."
        "Sacha invited Suri to choose an ending with the visitor."
        :after #("tell-river")
        :pattern "offer an ending with ?thing")

      (Beat "choose-sail" "choose-sail" suri.id
        "You point to the little boat and ask Suri if Bun should sail. ‘Boat!’ she says, and makes a low sound like a horn. Arno grins. He wants the king to cross, though he admits the hat will need a fold before it can stand as a sail. The paper remains on the patch; Suri's choice has not lifted it."
        "Suri chose the boat ending."
        :after #("open-ending")
        :group "king-ending"
        :pattern "choose the boat with ?thing")

      (Beat "fold-sail" "fold-sail" hat
        "You lift the paper hat from the patch and set it on the board. With Suri watching, you open one side and fold a firm edge along the paper. The hat is flatter now, with a small flap that can fit against the boat. ‘King's got a wing,’ Suri says. Arno tries the horn sound again, much more quietly this time."
        "The visitor folded the hat into a sail on the board."
        :after #("choose-sail")
        :reveal #(#(hat board))
        :pattern "fold ?thing into a sail")

      (Beat "rig-sail" "rig-sail" hat
        "You fit the folded paper against the little boat's upright piece. The flap holds, and the sail stands above the boat without a hand on it. Suri leans close enough to see the crease. ‘Bun boat,’ she says. Arno watches the paper for a moment, then moves his hand away from the board. The folded hat remains on the boat."
        "The folded hat stands on the story boat."
        :after #("fold-sail")
        :reveal #(#(hat boat))
        :pattern "fit ?thing on the boat")

      (Beat "tell-sail" "sail-story" arno.id
        "Arno gives the king his deep voice again. ‘I shall sail across at once,’ says Bun. ‘But first, will someone please remove my jam feet?’ Arno makes a little scraping sound and moves one finger beside the boat. ‘On the other side he found a spoon, which bowed in a very polite way.’ Suri gives the spoon a bow in return and asks if it can eat."
        "Arno told the crossing with the paper sail."
        :after #("rig-sail")
        :pattern "hear the sailing from ?thing")

      (Beat "sail-end" "finish-sail" suri.id
        "‘Spoon eat jam!’ Suri says. She gives an enormous pretend helping of jam to the air beside the boat. Arno makes the king say, ‘Not all of it, please. I might want to sail home.’ Sacha laughs, their hand still around Snow's lead. The paper sail stays on the boat, and Suri gives the empty air one last careful helping of jam."
        "Suri finished the boat story with a spoon."
        :after #("tell-sail")
        :pattern "finish the sailing with ?thing")

      (Beat "choose-tower" "choose-tower" suri.id
        "You point to the tin and ask Suri if Bun should have a tower. ‘High!’ she says, reaching up. Arno holds his hand above his head to show a very tall king. He suggests balancing the hat on the tin, then seeing whether it stays when the board is tapped. The paper remains on the patch while Suri makes her choice."
        "Suri chose the tower ending."
        :after #("open-ending")
        :group "king-ending"
        :pattern "choose the tower with ?thing")

      (Beat "balance-hat" "balance-hat" hat
        "You lift the paper hat from the patch and set it on top of the tin. It leans to one side. You turn it a little, and its paper edge rests across the tin instead of hanging over it. Suri crouches until her eyes are level with the new tower. ‘Bun high,’ she says. Arno keeps his hands away from the board."
        "The visitor balanced the hat on the tin."
        :after #("choose-tower")
        :reveal #(#(hat tin))
        :pattern "balance ?thing on the tin")

      (Beat "test-tower" "test-tower" hat
        "You tap the board lightly beside the tin. The hat tilts, but stays on top. Suri holds her breath; Arno makes a tiny drumbeat with one finger in the air. You straighten the hat with a fingertip, leaving it balanced on the tin. ‘The king is not at all afraid,’ Arno says. ‘Or perhaps he doesn't know how high he is.’"
        "The visitor tested the hat on the tin and made it straight."
        :after #("balance-hat")
        :pattern "test the tower under ?thing")

      (Beat "tell-tower" "tower-story" arno.id
        "Arno gives the king his deep voice again. ‘I shall live above the jam,’ says Bun. ‘It can be my moat. Nobody may cross it without a biscuit.’ Arno puts a finger beside the tin and makes a very small voice ask for the way in. ‘Have you a biscuit?’ asks the king. Suri holds out an empty hand as if she has one."
        "Arno told the tower ending above the jam."
        :after #("test-tower")
        :pattern "hear the tower from ?thing")

      (Beat "tower-end" "finish-tower" suri.id
        "‘Big biscuit,’ Suri says, stretching both arms wide. She offers the pretend biscuit to the king on his tin. Arno makes a loud crack, then another. ‘That was the gate eating it,’ he explains. Sacha laughs, their hand still around Snow's lead. The paper hat stays on the tin, and Suri offers the gate another enormous biscuit."
        "Suri finished the tower story with a biscuit."
        :after #("tell-tower")
        :pattern "finish the tower with ?thing")

      (Beat "lead-talk" "hear-lead" sacha.id
        "Sacha lifts their hand a little to show where the lead runs, keeping hold of it themselves. ‘It's Snow's walking lead,’ they say. ‘The strap is light, but I like to know where my hand is.’ Snow stands near them, its short black coat bright in the daylight. Sacha lets their hand settle again and turns back to the story."
        "Sacha described the lead they hold."
        :after #("listen-arno")
        :pattern "hear about the lead from ?thing")

      (Beat "puff-talk" "hear-puff" arno.id
        "Arno holds up his finger and thumb with a very small gap between them. ‘The crumb was about that big. I thought one puff would send it away, and I didn't think the hat would go too.’ He blows at his own finger; nothing happens. ‘That one worked,’ he says. Suri gives him a look that makes him laugh."
        "Arno explained why he tried the puff."
        :after #("puff-hat")
        :pattern "hear about the puff from ?thing")

      (Beat "king-talk" "hear-name" suri.id
        "‘Bun,’ Suri says when you ask the king's name. She says it again in a low voice, then in a high one. Arno tries the high voice and makes her laugh. ‘Not like that,’ she tells him. She gives the name one more time, very carefully, and Arno repeats it just as carefully. This time she nods."
        "Suri gave the king his name in two voices."
        :after #("listen-suri")
        :pattern "hear the name from ?thing")

      (Beat "snow-talk" "hear-snow" sacha.id
        "Sacha says Snow knows the word ‘wait’, though they haven't asked it to do anything for the story. ‘It likes to be near us,’ they say softly. ‘Arno's king is rather louder than the rest of us today.’ Arno puts a hand to his mouth and makes a very deep, very quiet bow. Suri answers with a bow of her own."
        "Sacha spoke about Snow and the noisy king."
        :after #("listen-arno")
        :pattern "hear about snow from ?thing")

      (Beat "jam-talk" "hear-jam" arno.id
        "‘It's strawberry jam,’ Arno says, after a moment of thought. ‘The kind with bits in. Bun thinks the bits are boats until he tries to get into one.’ He makes a sticky sound with his tongue. Suri asks for some. ‘Only pretend jam,’ he says, and offers her a pretend spoon. She takes it and makes the same sticky sound."
        "Arno described the imaginary jam."
        :after #("tell-river")
        :pattern "hear about jam from ?thing")

      (Beat "crumb-talk" "hear-crumb" suri.id
        "You ask Suri about the crumb. She holds out one finger and says, ‘Small.’ Arno holds his fingers wide apart and says, ‘This big?’ She shakes her head at once. He brings them closer, then closer again, until she nods. ‘A very small thing can make a very large story,’ he says. Suri asks him to make the tiny gap again."
        "Suri showed Arno how small the crumb was."
        :after #("listen-suri")
        :pattern "hear about the crumb from ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sacha.id road.id snow.id road.id arno.id road.id suri.id road.id}
    :props {lead.id sacha.id
            board road.id patch road.id tin board boat board hat board}
    :local {hat (Entity "feature" "the paper hat" #("paper hat" "hat")
                  "A small piece of folded paper, made into a king's hat.")
            board (Entity "feature" "the story board" #("board")
                    "A small board with room for the story things.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the board.")
            tin (Entity "feature" "the little tin" #("tin")
                  "A little tin with a flat top.")
            boat (Entity "feature" "the story boat" #("boat")
                   "A little wooden boat with an upright piece for a sail.")}
    :details {lead.id "Snow's small cream lead is a light nylon strap."
              sacha.id "Sacha has a soft voice and a quick smile."
              arno.id "Arno has brown curls and a quick smile."
              suri.id "Suri has gray curls and a bright voice."
              snow.id "Snow is a small black dog with tan feet and a blue collar."
              road.id "The paved public road bends past the houses. There is room beside the path for the little story board."}
    :aliases {sacha.id #("sacha")
              arno.id #("arno")
              suri.id #("suri")
              snow.id #("snow")
              lead.id #("lead")}
    :fixtures [lead.id hat board patch tin boat]
    :open-holders {board "on" patch "on" tin "on" boat "on"}
    :answers {"where is the paper hat" hat-place
              "where is snows lead" lead-place
              "what happened to the hat" hat-history
              "what ending has suri chosen" ending-state
              "what is happening in the story" story-state
              "what does suri want" suri-wish}
    :village v))

(setv common
  #("hear the king from arno"
    "where is the paper hat"
    "watch the puff with arno"
    "where is the paper hat"
    "hear the small king from suri"
    "hear the jam river from arno"
    "offer an ending with sacha"
    "where is the paper hat"))

(setv sail-route
  #("choose the boat with suri"
    "where is the paper hat"
    "fold paper hat into a sail"
    "where is the paper hat"
    "fit paper hat on the boat"
    "where is the paper hat"
    "hear the sailing from arno"
    "finish the sailing with suri"))

(setv tower-route
  #("choose the tower with suri"
    "where is the paper hat"
    "balance paper hat on the tin"
    "where is the paper hat"
    "test the tower under paper hat"
    "where is the paper hat"
    "hear the tower from arno"
    "finish the tower with suri"))

(setv walkthroughs
  {"sail-end" (+ common sail-route)
   "tower-end" (+ common tower-route)})

(setv optional-walkthroughs
  {"sail-end"
   (+ common
      #("hear about the lead from sacha"
        "hear about the puff from arno"
        "hear the name from suri"
        "hear about snow from sacha"
        "hear about jam from arno"
        "hear about the crumb from suri"
        "what happened to the hat"
        "what ending has suri chosen")
      sail-route)
   "tower-end"
   (+ common
      #("hear about the lead from sacha"
        "hear about the puff from arno"
        "hear the name from suri"
        "hear about snow from sacha"
        "hear about jam from arno"
        "hear about the crumb from suri"
        "what does suri want"
        "what is happening in the story")
      tower-route)})
