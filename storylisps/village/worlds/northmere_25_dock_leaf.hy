"Two roads and a drawing on Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      turn (v.fact "mirror-turn")
      edge (v.fact "basin-edge")
      asha (v.fact "asha-finn")
      orla (v.fact "orla-finn")
      bryn (v.fact "bryn-lake")
      store (v.fact "dock-leaf-food-store")
      board "deadline-low-board"
      patch "deadline-dry-patch"
      drawing "deadline-drawing"
      packet "deadline-food-packet")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get asha.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")))
(assert (and (in turn.id (street.targets "joins"))
             (in edge.id (street.targets "joins"))
             (= (street.attribute "access") "open")))
(assert (and (= (get store.fields "access") "staff")
             (store.allowed? "manage" orla.id)))
(assert (and (= (asha.one "home") home.id)
             (= (orla.one "home") home.id)
             (in orla.id (bryn.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("northmere-25-dock-leaf" "dock-leaf" "mirror-turn"
                     "basin-edge" "asha-finn" "orla-finn" "bryn-lake"
                     "dock-leaf-food-store"))

(defn drawing-place [w] (at-item w drawing))
(defn packet-place [w] (at-item w packet))

(defn prediction [w]
  (cond
    (in "test-breeze" w.story)
      "You predicted that the drawing would stay on the board. In the test it slid onto the dry patch."
    (in "predict-still" w.story)
      "You predicted that the drawing would stay on the board. The test has not happened yet."
    True "You haven't made a prediction about the drawing yet."))

(defn waiting-errand [w]
  (cond
    (in "give-drawing" w.story)
      "Bryn received the drawing before the bell. Orla's food packet was not delivered before it."
    (in "give-packet" w.story)
      "Orla received the food packet before the bell. Bryn's drawing was not delivered before it."
    (in "choose-drawing" w.story)
      "You chose to bring Bryn the drawing first. The food errand must wait."
    (in "choose-packet" w.story)
      "You chose to bring Orla the food packet first. The drawing must wait."
    (in "weigh-errands" w.story)
      "Asha has explained the two roads. You haven't chosen which errand can wait."
    True "Asha hasn't yet asked you to choose which errand can wait."))

(defn bell-state [w]
  (cond
    (or (in "give-drawing" w.story) (in "give-packet" w.story))
      "The bell rang just after the first delivery. The other errand missed that bell."
    True "The bell hasn't rung yet."))

(defn board-story [w]
  (cond
    (in "test-breeze" w.story)
      "Asha set the drawing on the board for the test. It slid off; she set the food packet on the board afterward."
    True "Asha is holding both the drawing and the food packet. The board is empty."))

(setv story-type
 (connected-story
  "Asha's Drawing Takes the Other Road"
  street.id
  "A sheet of paper taps against Asha Finn's chin as she comes out from 25 Dock Leaf. In her other hand is a folded food packet. She stops beside a low board on the paving. ‘Bryn needs the drawing on Mirror Turn, and Mum needs the food on Basin Edge. Both before the bell. Oh.’ The two roads lead away from each other."
  "Help Asha test the drawing, then choose which of the two errands to deliver before the bell."
  {"drawing-end" #("drawing-before-bell" "Bryn has the drawing. The food errand must wait until after the bell.")
   "packet-end" #("food-before-bell" "Orla has the food packet. The drawing must wait until after the bell.")}
  #(
   (Beat "promise-both" "promise-both" asha.id
    "‘I'll get both there before the bell,’ you say. Asha starts to offer you the two things, then stops. ‘Not both. Bryn's at Mirror Turn and Mum's at Basin Edge. You'd have to come back past me between them, and the bell is too close.’ Your promise fails before either thing changes hands. Asha holds them a little more tightly. ‘One would still help.’"
    "Asha could not accept a promise to reach both roads in time."
    :pattern "promise both errands to ?thing")

   (Beat "predict-still" "predict-still" asha.id
    "Asha looks down at the low board. ‘I thought I could leave the drawing there while I sorted the food.’ The paper lifts against her thumb. You predict that it will stay on the board without a hand on it. ‘I think so too,’ she says, though she watches the corner. She offers to try it where the paving is dry."
    "You predicted that the drawing would stay on the board."
    :after #("promise-both") :pattern "predict a still drawing with ?thing")

   (Beat "test-breeze" "test-breeze" asha.id
    "Asha lays the drawing on the board and lifts her hand. For a breath it stays. Then the breeze catches one corner and the sheet slides onto the dry patch. ‘Oh! I was wrong,’ she says, and laughs once at her own surprise. She sets the food packet on the board, clear of the edge. The drawing is on the paving."
    "The drawing slid to the dry patch; Asha set the food packet on the board."
    :after #("predict-still")
    :reveal #(#(drawing patch) #(packet board))
    :pattern "test the breeze with ?thing")

   (Beat "read-drawing" "read-drawing" drawing
    "The drawing shows a row of houses and a very large moon. Asha has written Bryn's name at the bottom. ‘They asked for it for their display,’ she says. ‘I told them I'd bring it before the bell, when they have to leave the turn.’ The pencil moon is a little crooked. Asha says she likes it that way."
    "Bryn asked for Asha's drawing before leaving Mirror Turn."
    :after #("test-breeze") :pattern "read the name on ?thing")

   (Beat "read-packet" "read-packet" packet
    "The folded paper packet has FOOD written across it in Asha's large letters. Dry bean seeds shift inside with a small rattle. ‘Mum is collecting them outside the food store,’ Asha says. ‘She can add these if they reach her before the bell. After that she'll have closed the collection for now.’ She presses her lips together, thinking of the other road."
    "Orla is collecting food outside the store until the bell."
    :after #("test-breeze") :pattern "read the label on ?thing")

   (Beat "weigh-errands" "weigh-errands" asha.id
    "Asha points one way, then the other. ‘Bryn is on Mirror Turn. Mum is on Basin Edge, outside the food store. I can't be in both places, and there's only time for one trip before the bell.’ She looks at you. ‘Please choose. I can deal with the other errand afterward, but it won't get there in time.’"
    "Asha asked the visitor to choose one errand before the bell."
    :after #("read-drawing" "read-packet")
    :pattern "weigh the two roads with ?thing")

   (Beat "choose-drawing" "choose-drawing" asha.id
    "‘The drawing first,’ you say. Asha nods, though she glances toward Basin Edge. ‘Bryn will have the moon for the display. Mum's bean seeds will have to wait until after the collection.’ She does not pick up either thing for you. ‘Please bring the sheet to Bryn yourself. I'll think about how to get the food to Mum later.’"
    "You chose the drawing; neither object moved at the choice."
    :after #("weigh-errands") :group "first-errand"
    :pattern "choose the drawing with ?thing")

   (Beat "gather-drawing" "gather-drawing" drawing
    "You gather the drawing and hold it carefully against the breeze. The pencil moon faces in toward your coat, and the paper makes a soft sound as you flatten it with your hand. Asha gives you a quick smile. ‘Bryn likes to see what I've made, even when the moon isn't round. The turn is that way.’"
    "You gathered the drawing to carry to Bryn."
    :after #("choose-drawing") :reveal #(#(drawing "pack"))
    :pattern "gather ?thing for bryn")

   (Beat "give-drawing" "give-drawing" bryn.id
    "You hand the drawing to Bryn. They take the sheet by two corners and hold it up. ‘That's a fine moon,’ they say with warmth. From the direction of Dock Leaf comes the bell, just as they lower the paper. Bryn has the drawing in time for their display. Across the other road, Orla's collection has reached its bell without the packet."
    "Bryn received the drawing; the bell ended the food collection."
    :after #("gather-drawing") :carry #(drawing)
    :reveal #(#(drawing bryn.id))
    :pattern "deliver the drawing to ?thing")

   (Beat "drawing-end" "drawing-end" bryn.id
    "Bryn turns the drawing so the pencil moon catches the light. ‘I'll keep it with me,’ they say. ‘Tell Asha I saw the little windows as well.’ They point to a row of tiny squares you had missed. The paper bends between their fingers, but they steady it. There is no time left to reach Orla's collection before the bell."
    "Bryn kept Asha's drawing for the display."
    :after #("give-drawing") :pattern "finish the drawing errand with ?thing")

   (Beat "choose-packet" "choose-packet" asha.id
    "‘The food first,’ you say. Asha takes a breath and nods. ‘Mum can add it to the collection. Bryn won't get the drawing before they leave, but I can find them another time.’ She leaves both things where they are. ‘Please bring the packet to Mum. She's outside the store on Basin Edge, not inside it.’"
    "You chose the food packet; neither object moved at the choice."
    :after #("weigh-errands") :group "first-errand"
    :pattern "choose the food with ?thing")

   (Beat "gather-packet" "gather-packet" packet
    "You gather the food packet, keeping its folded top upright. The bean seeds knock together as you settle it in your hands. Asha listens and smiles. ‘It sounds like rain on a window. Mum will know what it is; I told her I was bringing bean seeds.’ She points you toward Basin Edge and steps back to give you room."
    "You gathered the food packet to carry to Orla."
    :after #("choose-packet") :reveal #(#(packet "pack"))
    :pattern "gather ?thing for orla")

   (Beat "give-packet" "give-packet" orla.id
    "You hand the food packet to Orla outside the store. She takes it with a firm grip, and the bean seeds give a last little rattle. ‘Asha found it, then,’ she says softly. The bell sounds before you can answer. Orla has the packet in time for the collection. On the other road, Bryn's time for receiving the drawing has run out."
    "Orla received the food packet; the bell ended Bryn's wait."
    :after #("gather-packet") :carry #(packet)
    :reveal #(#(packet orla.id))
    :pattern "deliver the food to ?thing")

   (Beat "packet-end" "packet-end" orla.id
    "Orla holds the packet against her coat and listens as you tell her about the drawing. ‘Bryn will understand that it needs another trip,’ she says. She tips the packet gently, hearing the bean seeds shift, then brings it upright again. ‘Please thank Asha. I can add these to what I've collected.’ The last sound of the bell grows faint along Basin Edge."
    "Orla kept the bean seeds for the food collection."
    :after #("give-packet") :pattern "finish the food errand with ?thing")

   (Beat "ask-home" "ask-home" asha.id
    "Asha looks back toward the white trim and the low front step of 25 Dock Leaf. ‘I came straight out when I found the bean seeds,’ she says. ‘Mum was already on her way to the store.’ The wide window shows a reflection of the pale sky. ‘I nearly left the drawing behind. Then I remembered Bryn was waiting for it too.’"
    "Asha described coming out from home with both errands."
    :after #("promise-both") :pattern "ask ?thing about coming out")

   (Beat "ask-wind" "ask-wind" asha.id
    "‘I saw the corner lift before the test,’ Asha says, ‘and I still thought the sheet would stay.’ She shows you the small space between her thumb and finger. ‘It only moved this much at first. Then it slid all the way off.’ She looks at the board rather than reaching for it. ‘A little breeze can have a big idea.’"
    "Asha described what she saw during the drawing test."
    :after #("test-breeze") :pattern "ask ?thing about the breeze")

   (Beat "ask-wait" "ask-wait" asha.id
    "‘Neither errand stops being important after the bell,’ Asha says. ‘The food can still go to Mum, but it won't be part of this collection. I can still show Bryn the drawing, but not before they leave the turn.’ She rubs a pencil mark on her finger. ‘I don't like making one wait. I like pretending we have time even less.’"
    "Asha explained what waiting means for each errand."
    :after #("weigh-errands") :pattern "ask ?thing what waiting means")

   (Beat "listen-street" "listen-street" street.id
    "You listen on Dock Leaf. Footsteps sound against the paving, and somewhere farther along a door closes. Asha listens too, her head on one side. There is no bell in what you hear at this moment. ‘That's the sound I'm waiting for,’ she says. She does not call the footsteps a bell just because she is in a hurry."
    "You and Asha listened for the bell before making the delivery."
    :after #("promise-both") :pattern "listen along ?thing")

   (Beat "ask-packet" "ask-packet" asha.id
    "Asha curls one hand as though holding a small packet. ‘I folded the top twice so the bean seeds wouldn't fall out. Mum said she could use dry food for the collection, so I found these at home.’ She grins. ‘I wrote FOOD very big because my first letters went uphill. The big ones nearly fit on the paper.’"
    "Asha explained the folded packet and its large label."
    :after #("read-packet") :pattern "ask ?thing about the beans")

   (Beat "bryn-detail" "bryn-detail" bryn.id
    "Bryn studies the little windows in the drawing. ‘Asha showed me the start of this another day,’ they say. ‘There was only a roof and half a moon then.’ They smile at the finished row. ‘She said the moon was too large. I said I wanted to see what she would do with the rest of the page.’"
    "Bryn remembered seeing an earlier start on the drawing."
    :after #("give-drawing") :pattern "ask ?thing about the moon")

   (Beat "orla-detail" "orla-detail" orla.id
    "Orla runs a thumb lightly over the folded top of the packet. ‘Asha likes to make a label that can be read from the other side of the street,’ she says, her voice soft. ‘I asked for dry food, not a particular sort. These bean seeds will do.’ She smiles at the large letters and keeps the packet upright."
    "Orla explained why the bean seeds suit the collection."
    :after #("give-packet") :pattern "ask ?thing about the collection")
  )
  :rooms [street.id turn.id edge.id home.id store.id]
  :closed [home.id store.id]
  :cast {asha.id street.id bryn.id turn.id orla.id edge.id}
  :props {board street.id patch street.id drawing asha.id packet asha.id}
  :local {board (Entity "feature" "the low board" #("board")
                        "A low board beside the paving, with room for a small packet.")
          patch (Entity "feature" "the dry patch" #("patch")
                        "A dry patch of paving beside the board.")
          drawing (Entity "item" "the drawing" #("drawing" "sheet")
                          "A sheet with pencil houses and a large moon.")
          packet (Entity "item" "the food packet" #("food packet" "packet")
                         "A folded paper packet with a large label.")}
  :fixtures [board patch]
  :open-holders {board "on" patch "on"}
  :aliases {asha.id #("asha") orla.id #("orla") bryn.id #("bryn")}
  :answers {"where is the drawing" drawing-place
            "where is the food packet" packet-place
            "what did you predict" prediction
            "which errand can wait" waiting-errand
            "has the bell rung" bell-state
            "what happened at the board" board-story}
  :village v))

(setv common
 #("promise both errands to asha"
   "predict a still drawing with asha"
   "what did you predict"
   "where is the drawing"
   "where is the food packet"
   "test the breeze with asha"
   "where is the drawing"
   "where is the food packet"
   "what did you predict"
   "read the name on drawing"
   "read the label on food packet"
   "weigh the two roads with asha"))

(setv drawing-route
 #("choose the drawing with asha"
   "which errand can wait"
   "where is the drawing"
   "gather drawing for bryn"
   "where is the drawing"
   "go to mirror turn"
   "where is the drawing"
   "deliver the drawing to bryn"
   "where is the drawing"
   "has the bell rung"
   "finish the drawing errand with bryn"))

(setv packet-route
 #("choose the food with asha"
   "which errand can wait"
   "where is the food packet"
   "gather food packet for orla"
   "where is the food packet"
   "go to basin edge"
   "where is the food packet"
   "deliver the food to orla"
   "where is the food packet"
   "has the bell rung"
   "finish the food errand with orla"))

(setv walkthroughs
 {"drawing-end" (+ common drawing-route)
  "packet-end" (+ common packet-route)})

(setv optional-common
 (+ common
    #("ask asha finn about coming out"
      "ask asha about the breeze"
      "ask asha what waiting means"
      "listen along dock leaf"
      "ask asha about the beans")))

(setv optional-walkthroughs
 {"drawing-end"
  (+ optional-common
     #("choose the drawing with asha"
       "where is the drawing"
       "gather drawing for bryn"
       "where is the drawing"
       "go to mirror turn"
       "where is the drawing"
       "deliver the drawing to bryn lake"
       "where is the drawing"
       "ask bryn about the moon"
       "finish the drawing errand with bryn"))
  "packet-end"
  (+ optional-common
     #("choose the food with asha"
       "where is the food packet"
       "gather food packet for orla"
       "where is the food packet"
       "go to basin edge"
       "where is the food packet"
       "deliver the food to orla finn"
       "where is the food packet"
       "ask orla about the collection"
       "finish the food errand with orla"))})
