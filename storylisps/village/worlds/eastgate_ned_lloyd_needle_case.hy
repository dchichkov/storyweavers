"A paper hat changes the end of a story on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      case (v.fact "ned-lloyd-needle-case")
      ned (v.fact "ned-lloyd")
      jem (v.fact "jem-nash")
      home (v.fact "eastgate-31-market-walk")
      street (v.fact "market-walk")
      road (v.fact "east-avenue")
      board "ned-show-board"
      patch "ned-show-patch"
      hat "ned-show-hat"
      cup "ned-show-cup"
      ticket "ned-show-ticket")

(assert (and (= (case.one "owner") ned.id)
             (= (case.one "kept-at") home.id)))
(assert (and (= (case.attribute "base") "wood")
             (= (case.attribute "shape") "oval")))
(assert (and (case.allowed? "shift" ned.id)
             (case.allowed? "lend" ned.id)))
(assert (and (= (get ned.fields "pronouns") "he")
             (= (get jem.fields "pronouns") "they")
             (in ned.id (jem.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ned-lloyd-needle-case" "ned-lloyd" "jem-nash"
                     "eastgate-31-market-walk" "market-walk" "east-avenue"))

(defn hat-place [w]
  (at-item w hat))

(defn case-place [w]
  (at-item w case.id))

(defn ticket-place [w]
  (at-item w ticket))

(defn hat-history [w]
  (cond
    (in "set-sail" w.story)
    "The paper hat is standing in the cup as a sail."
    (in "set-hat" w.story)
    "The paper hat is on Ned's case, with its folded brim holding it in place."
    (in "restore-hat" w.story)
    "The paper hat fell to the patch, and you slid it back onto the board."
    (in "balance-hat" w.story)
    "The paper hat slipped off the case and fell onto the patch."
    True
    "The paper hat is on the board. Jem wants to try it on Ned's case."))

(defn story-ending [w]
  (cond
    (in "sail-tale" w.story)
    "The fish mayor sailed to the meeting and arrived without a hat."
    (in "hat-tale" w.story)
    "The fish mayor wore the hat to the meeting and arrived on foot."
    (in "choose-sail" w.story)
    "You chose a sail ending, but Ned hasn't told that ending yet."
    (in "choose-hat" w.story)
    "You chose a hat ending, but Ned hasn't told that ending yet."
    (in "offer" w.story)
    "The fish mayor is waiting for you to choose a hat or a sail."
    (in "story-first" w.story)
    "Jem has started the fish mayor's story, but its ending is still open."
    True
    "Jem hasn't started the fish mayor's story yet."))

(defn ticket-news [w]
  (if (in "wedge" w.story)
    "Jem made a tear in their blue bun ticket while using it to hold up the sail. They say they'll have to buy their bun."
    "Jem hasn't used the blue ticket to hold up the sail."))

(defn ned-notice [w]
  (if (in "notice-shape" w.story)
    "Ned noticed that the loose paper slipped from the rounded case. He suggested a fold."
    "Ned hasn't yet suggested a fold for the paper."))

(setv story-type
  (connected-story
    "Ned and the Fish Mayor's Hat"
    street.id
    "A paper hat slides across a small wooden case and stops at the edge of a board. ‘The mayor is losing his hat already,’ Jem says. Ned catches the board, not the hat, and gives a quick smile. He has brought his own needle case out from home. On the public walk, Jem wants to tell a story with it; Ned would like the case back afterward."
    "Help Jem and Ned tell the fish mayor's story, and make a different ending with the paper hat."
    {"hat-end" #("mayor-in-a-hat" "The paper hat stays on Ned's case for the fish mayor's meeting.")
     "sail-end" #("mayor-under-sail" "The paper sail stands in the cup, held by Jem's torn ticket.")}
    #(
      (Beat "start-show" "start-show" jem.id
        "Jem sets two fingers on the board and makes a fine speech to introduce the case. ‘The mayor of the river has come to Market Walk. He is a fish, but he is very polite.’ Ned's low laugh catches him by surprise. Jem points at the paper hat. ‘Will you try it on him? I think it'll sit right there.’"
        "Jem invited you to try the paper hat on the case."
        :pattern "listen to ?thing begin")

      (Beat "balance-hat" "balance-hat" jem.id
        "You lift the paper hat from the board and try to balance it on the case. For a moment it looks fine. Then the brim slides down the rounded side, and the hat flutters onto the clear patch by your feet. ‘A mayor who won't keep his hat on,’ Jem says. Ned bends to look, his smile getting wider."
        "The first attempt failed; the paper hat fell onto the patch."
        :after #("start-show")
        :reveal #(#(hat patch))
        :pattern "try balancing the hat with ?thing")

      (Beat "notice-shape" "notice-shape" ned.id
        "Ned looks along the small brown case. ‘I should have said: it's round at the edge. Jem, you thought the top was flat.’ Jem nods. ‘I did. The mayor's head is so smooth that the hat slips.’ Ned says a fold in the paper might hold against the case. He is happy for you to use the case in the story, without moving it."
        "Ned noticed the rounded case and suggested folding the paper."
        :after #("balance-hat")
        :pattern "ask ?thing what slipped")

      (Beat "restore-hat" "restore-hat" hat
        "You slide the paper hat from the patch back onto the board. A little grit stays on the paving, not inside the folded paper. Jem watches your hand. ‘The mayor has come up from the river,’ they say, in a voice much deeper than before. Ned answers, ‘He could dry his feet before the meeting, if nothing else.’"
        "You returned the paper hat to the board."
        :after #("notice-shape")
        :reveal #(#(hat board))
        :pattern "slide ?thing to the board")

      (Beat "story-first" "story-first" jem.id
        "Jem gives a small cough. ‘Once there was a fish who was mayor of a river. One morning he had to go to a meeting on land. He owned a fine hat, but no one had ever seen him wear it.’ Jem pauses. ‘Not even the hat had seen him wear it.’ Ned makes a small sound that may be a laugh."
        "Jem began the story of the fish mayor."
        :after #("restore-hat")
        :pattern "hear the first part from ?thing")

      (Beat "story-turn" "story-turn" ned.id
        "Ned takes up the story in his low voice. ‘The fish asked a loaf for a ride. The loaf said, “I'm bread, not a boat.” So the fish asked a boot. The boot said, “I'm going to the meeting too, but I'm already full.”’ Jem puts a hand over their mouth. Ned looks pleased and asks you what the mayor should do."
        "Ned gave the fish mayor a problem on the way to the meeting."
        :after #("story-first")
        :pattern "hear the next part from ?thing")

      (Beat "offer" "offer-endings" jem.id
        "Jem points first to the paper hat and then to the little cup on the board. ‘We could fold the brim and give him his hat. Or we could fold the same paper into a sail and stand it in the cup for his boat.’ Ned says he can tell either ending. Jem leaves the paper where it is and waits for your choice."
        "Jem offered a hat ending and a sail ending."
        :after #("story-turn")
        :pattern "weigh the endings with ?thing")

      (Beat "choose-hat" "choose-hat" jem.id
        "‘The hat,’ you tell Jem. They give a bow to the case. ‘A mayor must look like a mayor, even when he's a fish.’ Ned asks you to fold the brim before setting it on the rounded wood. The paper is still on the board. Jem watches with their hands at their sides, ready to give the fish a proper welcome."
        "You chose the hat ending; the paper has not moved."
        :after #("offer") :group "ending-choice"
        :pattern "choose the hat ending with ?thing")

      (Beat "crease-hat" "crease-hat" hat
        "You pinch a short fold along each side of the paper brim. The paper makes a crisp sound under your fingers. Ned leans near enough to see the folds. ‘That should give it something to hold by,’ he says. Jem tries to copy the sound with their mouth, then stops when Ned gives them a look. The hat remains on the board."
        "You folded the brim while the hat remained on the board."
        :after #("choose-hat")
        :pattern "fold the brim of ?thing")

      (Beat "set-hat" "set-hat" hat
        "You lift the paper hat and settle its folded brim over the case. This time it stays. The brown wood shows beneath the paper, and the gray trim peeps out at one end. Jem gives the board a very small tap; the hat does not slide. ‘His first meeting and he hasn't lost it yet,’ they say."
        "You set the folded hat on Ned's case."
        :after #("crease-hat")
        :reveal #(#(hat case.id))
        :pattern "set ?thing on the case")

      (Beat "hat-tale" "hat-tale" ned.id
        "Ned looks at the paper hat on his case. ‘So the mayor put on his best hat and walked to the meeting. The boot asked, “Where are your feet?” The mayor said, “I'm saving them for the walk home.”’ Jem bends over the board and laughs. Ned waits until they can hear him again. ‘The meeting was about wet floor surfaces.’"
        "Ned told the ending in which the fish mayor wore the hat."
        :after #("set-hat")
        :pattern "continue the hat story with ?thing")

      (Beat "hat-end" "finish-hat" jem.id
        "Jem gives the paper hat a careful bow. ‘I was wrong about the flat head. The mayor may put that in the notes.’ Ned says the mayor can keep the hat on for one more moment; then Ned will take his own case home. A breeze passes over the board, and the folded brim holds fast."
        "The fish mayor's paper hat remains on the case."
        :after #("hat-tale")
        :pattern "close the hat story with ?thing")

      (Beat "choose-sail" "choose-sail" jem.id
        "‘The sail,’ you tell Jem. They look into the empty cup. ‘A very small boat for a very important fish.’ Ned says he can tell the story that way, though the mayor will have to leave his hat behind. The paper is still on the board. Jem points to a corner you could fold without tearing it."
        "You chose the sail ending; the paper has not moved."
        :after #("offer") :group "ending-choice"
        :pattern "choose the sail ending with ?thing")

      (Beat "crease-sail" "crease-sail" hat
        "You open one side of the hat and fold the paper into a tall, narrow sail. It makes a soft crackle, and Jem holds the cup steady on the board. ‘There,’ they say, ‘a sail for the mayor's boat.’ Ned puts his head to one side. The fold looks good, but the paper is still lying on the board."
        "You folded the paper into a sail on the board."
        :after #("choose-sail")
        :pattern "fold the sail from ?thing")

      (Beat "set-sail" "set-sail" hat
        "You stand the folded paper in the cup. Its point rises above the rim, then tips to one side. It stays in the cup, but only just. ‘The mayor is going in a circle under sail,’ Jem says. Ned suggests a small piece of paper against the fold. Jem feels in a pocket while you keep a finger near the cup."
        "You stood the paper sail in the cup; it needs a wedge."
        :after #("crease-sail")
        :reveal #(#(hat cup))
        :pattern "stand ?thing in the cup")

      (Beat "wedge" "wedge-sail" jem.id
        "Jem pulls a blue-marked paper ticket from their pocket. ‘This bit will do.’ They tear off one end and press the ticket beside the sail in the cup. The sail stands straight. Then Jem turns the torn end over and goes quiet. ‘Oh. That was my bun ticket.’ They stare at the cup; Ned tries not to laugh."
        "Jem made a tear in their bun ticket and wedged it beside the sail."
        :after #("set-sail")
        :reveal #(#(ticket cup))
        :pattern "ask ?thing to wedge the sail")

      (Beat "ticket-cost" "count-cost" jem.id
        "Jem holds up the torn end of the ticket. ‘I was saving that for a bun. It had to be whole, so now I'll have to buy one.’ Ned offers to share his next biscuit, which makes Jem smile again. ‘Keep it for the mayor,’ they say. ‘He may get hungry on a trip this long.’ The sail stays upright."
        "Jem discovered the torn ticket will cost them their bun."
        :after #("wedge")
        :pattern "hear the cost from ?thing")

      (Beat "sail-tale" "sail-tale" ned.id
        "Ned looks into the cup and begins. ‘The mayor sailed to the meeting with no hat at all. The boot said, “You're late.” The mayor said, “I had to wait for a wind.” The loaf said, “There wasn't any wind.”’ Ned waits. ‘The mayor said, “Exactly.”’ Jem laughs so hard they have to hold the board steady."
        "Ned told the ending in which the fish mayor sailed to the meeting."
        :after #("ticket-cost")
        :pattern "continue the sail story with ?thing")

      (Beat "sail-end" "finish-sail" jem.id
        "Jem looks at the upright sail and raises a hand to their forehead to honor it. ‘The mayor made his meeting, and I lost my bun.’ Ned says the story was worth a biscuit, if nothing else. Jem asks him to remember that offer. The paper sail and the torn ticket remain together in the cup, while Ned's case rests on the board beside them."
        "The sail and torn ticket remain in the cup."
        :after #("sail-tale")
        :pattern "close the sail story with ?thing")

      (Beat "case-talk" "case-talk" ned.id
        "Ned touches the gray trim at the end of his case. ‘I keep it on my shelf at home. It's light, but the wood has a good feel in the hand.’ He brought it outside himself for Jem's story. ‘I didn't think I'd hear it called a fish today. I'm glad I did, though I may never look at it quite the same way.’"
        "Ned explained why his needle case is outside."
        :pattern "ask ?thing about his case")

      (Beat "mayor-talk" "mayor-talk" jem.id
        "‘Why a fish?’ Jem repeats. ‘I wanted a mayor who could be very fine without saying much. A fish seemed just right.’ They make a small opening and closing motion with their mouth. Ned looks at them over his glasses. ‘That mayor has said rather a lot for a fish,’ he says. Jem admits that this is true."
        "Jem explained why the mayor is a fish."
        :after #("story-first")
        :pattern "ask ?thing about the fish")

      (Beat "loaf-talk" "loaf-talk" ned.id
        "Ned says he thought of the loaf because he could almost smell bread when Jem began the story. ‘A loaf might make a good boat for a very short trip,’ he says. ‘But I don't think the loaf would like it.’ Jem asks whether the boot would like the water any better. Ned considers this and says, ‘Only one way to find out.’"
        "Ned explained where the loaf in the story came from."
        :after #("story-turn")
        :pattern "ask ?thing about the loaf")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ned.id street.id jem.id street.id}
    :props {case.id board board street.id patch street.id hat board cup board ticket jem.id}
    :local {board (Entity "feature" "story board" #("board")
                    "A small board for Jem and Ned's story.")
            patch (Entity "feature" "street patch" #("patch")
                    "A clear patch of paving beside the board.")
            hat (Entity "feature" "paper hat" #("hat" "sail" "paper sail")
                  "A piece of paper folded for the fish mayor's story.")
            cup (Entity "feature" "story cup" #("cup")
                  "A little cup on the board.")
            ticket (Entity "feature" "blue ticket" #("ticket" "bun ticket")
                     "A small paper ticket with a blue mark.")}
    :details {case.id "Ned's small brown wooden needle case has gray trim and rounded edges."}
    :aliases {ned.id #("ned") jem.id #("jem") case.id #("needle case" "case")}
    :fixtures [case.id board patch hat cup ticket]
    :open-holders {board "on" patch "on" case.id "on" cup "in"}
    :answers {"where is the paper hat" hat-place
              "where is neds needle case" case-place
              "where is jems ticket" ticket-place
              "what happened to the paper hat" hat-history
              "how does the story end" story-ending
              "what did jem lose" ticket-news
              "what did ned notice" ned-notice}
    :village v))

(setv common
  #("listen to jem begin"
    "where is the paper hat"
    "try balancing the hat with jem"
    "where is the paper hat"
    "ask ned what slipped"
    "where is the paper hat"
    "slide paper hat to the board"
    "where is the paper hat"
    "hear the first part from jem"
    "hear the next part from ned"
    "weigh the endings with jem"))

(setv walkthroughs
  {"hat-end"
   (+ common
      #("choose the hat ending with jem"
        "fold the brim of paper hat"
        "where is the paper hat"
        "set paper hat on the case"
        "where is the paper hat"
        "continue the hat story with ned"
        "close the hat story with jem"))
   "sail-end"
   (+ common
      #("choose the sail ending with jem"
        "fold the sail from paper hat"
        "where is the paper hat"
        "stand paper hat in the cup"
        "where is the paper hat"
        "where is jems ticket"
        "ask jem to wedge the sail"
        "where is jems ticket"
        "hear the cost from jem"
        "continue the sail story with ned"
        "close the sail story with jem"))})

(setv optional-walkthroughs
  {"hat-end"
   (+ common
      #("ask ned about his case"
        "ask jem about the fish"
        "ask ned about the loaf"
        "go to east avenue"
        "go to market walk"
        "choose the hat ending with jem"
        "fold the brim of paper hat"
        "where is the paper hat"
        "set paper hat on the case"
        "where is the paper hat"
        "continue the hat story with ned"
        "close the hat story with jem"))
   "sail-end"
   (+ common
      #("ask ned about his case"
        "ask jem about the fish"
        "ask ned about the loaf"
        "choose the sail ending with jem"
        "fold the sail from paper hat"
        "where is the paper hat"
        "stand paper hat in the cup"
        "where is the paper hat"
        "where is jems ticket"
        "ask jem to wedge the sail"
        "where is jems ticket"
        "hear the cost from jem"
        "continue the sail story with ned"
        "close the sail story with jem"))})
