"An unopened surprise takes a turn on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "eastgate-31-market-walk")
      road (v.fact "market-walk")
      avenue (v.fact "east-avenue")
      ned (v.fact "ned-lloyd")
      jem (v.fact "jem-nash")
      reem (v.fact "reem-moss"))

(assert (= (get home.fields "access") "family"))
(assert (in ned.id (home.targets "residents")))
(assert (= (road.attribute "access") "open"))
(assert (in avenue.id (road.targets "joins")))
(assert (and (= (get ned.fields "pronouns") "he")
             (= (get jem.fields "pronouns") "they")
             (= (get reem.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("eastgate-31-market-walk" "market-walk" "east-avenue"
                     "ned-lloyd" "jem-nash" "reem-moss")
      parcel "ned-surprise-parcel"
      paving "ned-surprise-paving"
      edge "ned-surprise-edge"
      board "ned-surprise-board"
      bag "ned-surprise-bag"
      scrap "ned-surprise-scrap"
      stone "ned-surprise-stone")

(defn parcel-place [w]
  (at-item w parcel))

(defn fold-story [w]
  (if (in "press-fold" w.story)
    "You pressed the fold. The parcel slipped to the edge; Ned stopped you before you tried again."
    "The folded parcel has landed on the paving. Nobody has pressed the fold."))

(defn promise-state [w]
  (cond
    (in "choose-bag" w.story)
      "Ned has asked Reem to hold the parcel in her bag. She still won't open it or give it to Jem before he asks."
    (in "recall-promise" w.story)
      "Reem promised Ned she wouldn't lift or open the parcel, or give it to Jem, until he asked her to."
    True
      "Reem hasn't yet told you what she promised Ned."))

(defn jem-knowledge [w]
  (cond
    (in "make-room" w.story)
      "Jem knows Ned has a surprise in the folded parcel. They don't know what's inside."
    True
      "Jem has seen a folded parcel fall, but hasn't asked what's inside."))

(defn plan-state [w]
  (cond
    (in "choose-board" w.story)
      "Ned chose the board. The choice itself didn't move the parcel."
    (in "choose-bag" w.story)
      "Ned chose Reem's bag. The choice itself didn't move the parcel."
    (in "compare-places" w.story)
      "Ned has heard about the board and Reem's bag, but hasn't chosen."
    True
      "Ned hasn't yet compared places for the parcel."))

(defn scrap-place [w] (at-item w scrap))
(defn stone-place [w] (at-item w stone))

(setv story-type
 (connected-story
  "Ned's Fold in the Breeze" road.id
  "A folded parcel slips from Ned Lloyd's satchel and lands on the paving. A corner lifts in the breeze. Ned makes a small sound and reaches out, but Jem Nash is already beside him. ‘Don't look inside,’ Ned says, much too quickly. Reem Moss stops with a cloth bag in her hand. Jem looks from the parcel to Ned and then up at the wide sky."
  "Help Ned keep his surprise folded while finding a place for the parcel."
  {"board-end" #("surprise-on-board"
                  "The parcel rests in sight on Jem's board, with a stone on its fold.")
   "bag-end" #("surprise-in-bag"
                "Reem holds her closed bag with Ned's parcel inside.")}
  #(
   (Beat "notice-parcel" "notice-parcel" ned.id
    "Ned watches the corner lift and puts both hands behind his back. ‘I was going to give that to Jem later,’ he says in a low voice. ‘I didn't mean to give it to the whole street.’ Jem turns their face away with a quick smile. Reem stands ready, but she doesn't reach for the paper. Ned looks at you as another little breath of air passes."
    "Ned wants the parcel to remain a surprise."
    :pattern "notice the parcel with ?thing")

   (Beat "press-fold" "press-fold" ned.id
    "You try to press the corner flat. The smooth paper slips under your fingers, and the parcel slides across the paving to the edge by the curb. The fold stays shut, but your attempt has brought it nearer the road. ‘Oh,’ says Ned. ‘Please wait a moment.’ You take your hand away. Jem stops smiling and watches the edge rather than the parcel's folded end."
    "An attempt to flatten the fold sent the parcel to the edge."
    :after #("notice-parcel")
    :reveal #(#(parcel edge))
    :pattern "press the fold with ?thing")

   (Beat "recall-promise" "recall-promise" reem.id
    "Reem puts a hand on her cloth bag. ‘Ned, I remember. You asked me not to lift or open it, or give it to Jem, until you asked me to. I promised.’ She looks at the parcel, then at him. ‘I can help, but I need to know what you want me to do.’ Ned gives a short nod. The promise has stopped her reaching for it."
    "Reem remembered her promise and asked Ned what help he wants."
    :after #("press-fold")
    :pattern "recall the promise with ?thing")

   (Beat "make-room" "make-room" jem.id
    "Jem steps back from the edge and holds their hands up. ‘I'd rather have a surprise than a good look now,’ they say. ‘But I can still help find a place for it.’ They turn the flat board they brought so its clean side faces up. Ned's shoulders drop a little. ‘You can know it's for you,’ he says. ‘Just not what it is.’"
    "Jem offered to help without seeing inside."
    :after #("recall-promise")
    :pattern "make room for ?thing")

   (Beat "agree-limits" "agree-limits" ned.id
    "Ned crouches near the parcel without touching it. ‘It's light, and the fold comes open if the wrong end goes up. You don't need to know any more to help.’ He asks you not to open it or pass it to Jem. If he chooses the board, he says, you may slide the parcel there. Reem listens closely. ‘That much I can work with,’ she says."
    "Ned gave enough information for help and set a limit."
    :after #("make-room")
    :pattern "agree the limits with ?thing")

   (Beat "test-breeze" "test-breeze" reem.id
    "Reem points to a loose scrap of paper on the paving. ‘Try that, not Ned's fold.’ You touch the scrap with one finger, then let it go. A breath of air carries it to the edge beside the parcel. Jem bends to see where it stopped. ‘The air isn't doing much,’ they say, ‘but it only has to do a little.’ Ned studies the scrap."
    "A scrap carried to the edge showed the little breeze."
    :after #("agree-limits")
    :reveal #(#(scrap edge))
    :pattern "test the breeze with ?thing")

   (Beat "compare-places" "compare-places" jem.id
    "Jem lays a palm on the board. ‘It can rest here, flat, with this small stone on the fold. You'll be able to see it.’ Reem lifts her cloth bag. ‘Or Ned can pass it into my bag. I can hold the bag closed, and Jem won't see the paper at all.’ Ned considers both. ‘I like seeing it,’ he says, ‘but I like a closed bag too.’"
    "Jem and Reem offered different places for the parcel."
    :after #("test-breeze")
    :pattern "compare the places with ?thing")

   (Beat "choose-board" "choose-board" ned.id
    "Ned looks at the board and makes up his mind. ‘The board, please. I want to see where it is until I'm ready.’ Jem holds the board still with one boot, well away from the paper. Reem keeps her bag at her side. The parcel remains at the edge; nobody has touched it since you pressed its fold. Ned points to the middle of the board."
    "Ned chose the board without moving the parcel."
    :after #("compare-places") :group "resting-place"
    :pattern "choose the board with ?thing")

   (Beat "slide-to-board" "slide-to-board" ned.id
    "You put two fingers against the low end and slide the parcel away from the curb. It travels onto the middle of Jem's board without turning over. Ned watches the fold instead of your hands. ‘That's it,’ he says, so softly that Jem asks him to say it again. He does, and this time he smiles. The parcel is visible on the board, still folded."
    "The visitor slid the parcel from the edge onto the board."
    :after #("choose-board")
    :reveal #(#(parcel board))
    :pattern "slide the parcel with ?thing")

   (Beat "weight-fold" "weight-fold" jem.id
    "Jem points to the small smooth stone on the paving. You lift it and set it gently on the fold. The paper dips beneath its weight; no corner opens. Jem moves their boot away from the board, and the board stays flat. ‘There,’ they say. ‘I can look at the outside all day and still not know.’ Ned gives them a doubtful look, then laughs."
    "The visitor set the stone over the fold."
    :after #("slide-to-board")
    :reveal #(#(stone board))
    :pattern "weight the fold with ?thing")

   (Beat "board-wait" "board-wait" reem.id
    "Reem watches a little air pass across the board. The stone doesn't roll and the corner stays down. ‘I thought I'd need to carry it away,’ she says. ‘This works while we're here.’ Ned crouches beside the board, close enough to see the fold without lifting the stone. Jem studies the sky again. ‘I'm being very good,’ they say, and Ned tells them they are."
    "Reem watched the weighted fold stay down."
    :after #("weight-fold")
    :pattern "watch the weighted fold with ?thing")

   (Beat "board-end" "board-end" ned.id
    "Ned sits back on his heels and tells Jem he isn't ready yet. ‘You'll have to wait a little longer.’ Jem offers him an arm as he stands, then keeps their eyes on his face. Reem stays beside the board with her bag closed in her hand. The parcel remains on the board under the stone, in plain sight and still unopened."
    "Ned kept the folded surprise on the board."
    :after #("board-wait")
    :pattern "leave the surprise on the board with ?thing")

   (Beat "choose-bag" "choose-bag" ned.id
    "Ned looks at Reem's bag and makes up his mind. ‘The bag, please. Reem, will you hold the parcel for me now? Don't open it or give it to Jem until I ask.’ Reem agrees. Jem draws the board back a little with their boot. The parcel is still at the edge. Ned bends his knees, ready to pick it up himself."
    "Ned chose the bag and asked Reem to hold the parcel."
    :after #("compare-places") :group "resting-place"
    :pattern "choose the bag with ?thing")

   (Beat "lift-for-bag" "lift-for-bag" ned.id
    "You crouch beside Ned and point out the low end. He slips his fingers underneath and lifts the parcel from the edge, keeping its fold level. For a moment he holds it close to his coat, hidden from your view. ‘I'd forgotten how light it is,’ he says. Reem moves nearer with the bag, but waits for him to pass the parcel across."
    "Ned lifted and held the parcel himself."
    :after #("choose-bag")
    :reveal #(#(parcel ned.id))
    :pattern "guide the lift with ?thing")

   (Beat "bag-parcel" "bag-parcel" reem.id
    "You hold the mouth of Reem's bag wide while Ned lowers the parcel inside, flat end first. The cloth gives a soft rustle. Reem takes the handles together as you let go; Ned withdraws his hands. ‘I can feel the board through the cloth,’ she says, then pauses. ‘No, that's the fold of my bag. I haven't touched the parcel.’ Jem watches her face, not the opening."
    "Ned put the parcel into Reem's bag with the visitor's help."
    :after #("lift-for-bag")
    :reveal #(#(parcel bag))
    :pattern "hold the bag open with ?thing")

   (Beat "close-bag" "close-bag" reem.id
    "Reem folds the top of her bag over and holds it against her side. ‘I can carry this until you want it, Ned. I won't open the parcel.’ She lets you see the closed top, not the contents. Jem lifts both hands. ‘I won't ask for a look.’ Ned tests the words in his head and gives Reem a small, pleased nod."
    "Reem folded the bag shut and holds it."
    :after #("bag-parcel")
    :pattern "fold the bag with ?thing")

   (Beat "bag-end" "bag-end" jem.id
    "Jem reaches for the board instead of the bag and lifts it from the paving. ‘I can wait,’ they tell Ned. ‘Though I may ask how long.’ Ned won't say. Reem holds the closed bag against her side, with his parcel inside. A little air moves the scrap at the curb, but the folded surprise is out of its reach."
    "Reem holds the closed bag while Jem waits."
    :after #("close-bag")
    :pattern "leave the surprise in the bag with ?thing")

   (Beat "ask-step" "ask-step" ned.id
    "Ned glances toward his home at 31 Market Walk. ‘There's a high step and no ramp there. I don't feel like taking the parcel in and coming straight out again.’ He taps one boot on the paving. ‘I brought it outside because I wanted to give it to Jem out here.’ He smiles at his own hurry. ‘I didn't plan on the air doing the giving.’"
    "Ned explained why he wants to stay outside."
    :after #("notice-parcel")
    :pattern "ask ?thing about the step")

   (Beat "ask-promise" "ask-promise" reem.id
    "Reem rubs a crease in her bag between her fingers. ‘Ned asked me before we came along the walk. I said I'd leave his parcel alone until he asked for help with it.’ She smiles at him. ‘I nearly forgot when it fell. I had my hand out before I remembered.’ Ned says he saw her stop, and thanks her for asking him instead."
    "Reem described remembering her promise as the parcel fell."
    :after #("recall-promise")
    :pattern "ask ?thing about remembering")

   (Beat "ask-witness" "ask-witness" jem.id
    "‘I saw the paper slip from Ned's satchel,’ Jem says. ‘I thought it was an empty wrapper until he made that noise.’ They press their lips together, then laugh. ‘I didn't see inside. I didn't even see which end he meant to open.’ Ned says that is just as well. Jem answers, ‘I can be curious without making you tell me.’"
    "Jem described what they saw when the parcel fell."
    :after #("make-room")
    :pattern "ask ?thing what they saw")

   (Beat "ask-fold" "ask-fold" ned.id
    "Ned draws a fold in the air with one finger. ‘I made the end overlap, like this. I thought that would hold it shut without anything tied around it.’ He looks at his finger and shakes his head. ‘The paper is smooth, more so than I thought.’ Jem asks if there is a ribbon inside. Ned only gives Jem a questioning look, and Jem laughs at their own question."
    "Ned explained how he folded the paper."
    :after #("agree-limits")
    :pattern "ask ?thing about the fold")
   )
  :rooms [road.id avenue.id home.id]
  :closed [home.id]
  :cast {ned.id road.id jem.id road.id reem.id road.id}
  :props {parcel paving paving road.id edge road.id board road.id
          bag reem.id scrap paving stone paving}
  :local {
    parcel (Entity "feature" "the folded parcel" #("parcel")
             "Smooth paper is folded around something light.")
    paving (Entity "feature" "the paving" #("paving")
             "A clear patch of paving on Market Walk.")
    edge (Entity "feature" "the curb edge" #("edge")
           "The edge of the paving beside the curb.")
    board (Entity "feature" "Jem's board" #("board")
            "A flat board with a clean side.")
    bag (Entity "feature" "Reem's cloth bag" #("bag" "cloth bag")
          "A cloth bag with two handles.")
    scrap (Entity "feature" "the paper scrap" #("scrap")
            "A small loose scrap of paper.")
    stone (Entity "feature" "the smooth stone" #("stone")
            "A small smooth stone, heavy enough to hold down paper.")}
  :fixtures [parcel paving edge board bag scrap stone]
  :open-holders {paving "on" edge "on" board "on"}
  :aliases {ned.id #("ned") jem.id #("jem") reem.id #("reem")}
  :answers {
    "where is the parcel" parcel-place
    "what happened to the fold" fold-story
    "what did reem promise" promise-state
    "what does jem know" jem-knowledge
    "what place did ned choose" plan-state
    "where is the scrap" scrap-place
    "where is the stone" stone-place}
  :village v))

(setv common
 #("notice the parcel with ned"
   "where is the parcel?"
   "press the fold with ned"
   "where is the parcel?"
   "recall the promise with reem"
   "make room for jem"
   "agree the limits with ned"
   "where is the scrap?"
   "test the breeze with reem"
   "where is the scrap?"
   "compare the places with jem"))

(setv board-route
 #("choose the board with ned"
   "where is the parcel?"
   "slide the parcel with ned"
   "where is the parcel?"
   "where is the stone?"
   "weight the fold with jem"
   "where is the stone?"
   "watch the weighted fold with reem"
   "leave the surprise on the board with ned"))

(setv bag-route
 #("choose the bag with ned"
   "where is the parcel?"
   "guide the lift with ned"
   "where is the parcel?"
   "hold the bag open with reem"
   "where is the parcel?"
   "fold the bag with reem"
   "leave the surprise in the bag with jem"))

(setv walkthroughs
 {"board-end" (+ common board-route)
  "bag-end" (+ common bag-route)})

(setv longer
 (+ common
    #("ask ned about the step"
      "ask reem about remembering"
      "ask jem what they saw"
      "ask ned about the fold"
      "go to east avenue"
      "go to market walk")))

(setv optional-walkthroughs
 {"board-end" (+ longer board-route)
  "bag-end" (+ longer bag-route)})
