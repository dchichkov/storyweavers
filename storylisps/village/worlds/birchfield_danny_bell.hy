"A folded drawing and a notice compete for the first visitors."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      iona (v.fact "iona-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      rise (v.fact "kite-rise")
      pavilion (v.fact "kite-field-pavilion")
      notice "bell-deadline-notice"
      bench "bell-deadline-bench"
      drawing "bell-deadline-drawing"
      table "bell-deadline-table"
      stone "bell-deadline-stone"
      corner "bell-deadline-corner"
      stand "bell-deadline-stand"
      visitors "bell-deadline-visitors")

(assert (and (= (get danny.fields "pronouns") "he")
             (= (get lee.fields "pronouns") "they")
             (= (get iona.fields "pronouns") "she")))
(assert (in lee.id (danny.targets "child")))
(assert (pavilion.allowed? "manage" danny.id))
(assert (and (= (street.attribute "access") "open")
             (in rise.id (street.targets "joins"))))
(assert (= (get home.fields "access") "family"))

(setv entry-room street.id
      anchor-facts #("danny-bell" "lee-bell" "iona-bell"
                     "birchfield-21-birch-walk" "birch-walk"
                     "kite-rise" "kite-field-pavilion"))

(defn notice-place [w] (at-item w notice))
(defn drawing-place [w] (at-item w drawing))
(defn stone-place [w] (at-item w stone))
(defn corner-place [w]
  (if (in "corner-torn" w.story)
    (at-item w corner)
    "No corner has come away from the drawing yet."))

(defn opening-promise [w]
  (cond
    (in "unfold-drawing" w.story)
      "Lee opened the drawing themselves. Danny kept his promise to let them be first."
    (in "hear-lee" w.story)
      "Danny promised Lee that they could open their drawing first. Lee is still holding it folded."
    True
      "You haven't heard Lee's promise with Danny yet."))

(defn visitor-time [w]
  (cond
    (in "notice-arrival" w.story)
      "The first visitors reached the stand on Kite Rise and saw the notice there."
    (in "drawing-arrival" w.story)
      "The first visitors reached the display on Birch Walk. The notice was still on the bench when they arrived."
    True
      "The first visitors haven't reached either display yet."))

(defn choice-state [w]
  (cond
    (in "choose-notice" w.story)
      "You chose to take the notice first. The choice itself didn't move it."
    (in "choose-drawing" w.story)
      "You chose to help Lee's display first. The choice itself didn't open or move the drawing."
    True
      "You haven't chosen which errand to do first."))

(setv story-type
 (connected-story
  "Danny Bell and the Corner in the Wind"
  street.id
  "A yellow notice slides across Birch Walk and catches against your boot. Danny Bell makes a quick grab and misses. Beside him, Lee holds a folded drawing tight; Iona is keeping a small table from rocking. The first visitors are almost here, and Danny wanted both the pavilion notice and Lee's drawing ready for them."
  "Help Danny and Lee decide which errand can be ready for the first visitors."
  {"notice-end" #("notice-first" "The notice stands on Kite Rise. Lee's drawing will have its turn later.")
   "drawing-end" #("drawing-first" "Lee's drawing is open on Birch Walk. The notice must make its journey later.")}
  #(
   (Beat "catch-notice" "catch-notice" notice
    "You catch the yellow notice before the breeze can turn it into the road. Danny brings over a small bench, and you lay the notice flat on it. He presses the edges with his palms until the breeze falls away. ‘That was meant for the stand on Kite Rise,’ he says quietly. ‘I thought I had a better grip than that.’"
    "The visitor caught the notice and laid it on the bench."
    :reveal #(#(notice bench))
    :pattern "catch ?thing from the breeze")

   (Beat "hear-danny" "hear-danny" danny.id
    "Danny points along Birch Walk toward the joining road. ‘The notice tells people where to find the pavilion. I look after things there, and I said I'd set it on the stand before the first visitors came.’ His quick smile disappears as he looks at Lee. ‘I said I'd help with the drawing too. I didn't mean to make you wait.’"
    "Danny explained why he brought the pavilion notice."
    :after #("catch-notice")
    :pattern "ask ?thing about the yellow notice")

   (Beat "hear-lee" "hear-lee" lee.id
    "Lee holds the folded drawing against their chest. ‘It's for the little display here. I want to show you the middle before anyone else sees it.’ Danny nods. He promised that Lee could open it first, even if he was in a hurry. ‘It's not a secret forever,’ Lee says. ‘Just let me choose when it stops being one.’"
    "Lee explained Danny's promise and their wish to open the drawing first."
    :after #("hear-danny")
    :pattern "ask ?thing about the folded drawing")

   (Beat "corner-torn" "corner-torn" iona.id
    "Iona sees the folded edge lifting and reaches to smooth it. ‘I'll just open this bit,’ she says. Lee pulls the drawing back; a small corner tears away and lands on the pavement. Iona stops at once. ‘Oh, Lee. I thought I was helping. I'm sorry.’ Lee checks the fold with a finger. The rest of the drawing is still in their hands."
    "Iona reached for the fold; a corner was torn away."
    :after #("hear-lee")
    :reveal #(#(corner street.id))
    :pattern "watch the fold with ?thing")

   (Beat "hear-time" "hear-time" iona.id
    "Iona steadies the table again. ‘The first visitors will reach the joining roads in a moment. Some are coming this way, and some will look for the pavilion.’ She glances at the torn corner. ‘I can keep this table still and welcome anyone who comes here. I can't also carry the notice to Kite Rise before they arrive.’ Lee gives her a small nod."
    "Iona explained the short time and offered to hold the table."
    :after #("corner-torn")
    :pattern "ask ?thing about the first visitors")

   (Beat "weigh-errands" "weigh-errands" danny.id
    "Danny looks from the bench to Lee. ‘I promised not to open Lee's drawing myself. Lee wants you here when they open it, and Iona needs a hand to hold it down. Or you can carry the notice to the stand for me.’ Lee says, ‘If you take the notice first, I'll keep my drawing folded until you come back.’ Neither object moves."
    "Danny and Lee offered two errands for the visitor."
    :after #("hear-time")
    :pattern "weigh the errands with ?thing")

   (Beat "save-corner" "save-corner" lee.id
    "You pick the torn corner off the pavement and offer it to Lee. They turn it over, finding a tiny blue mark on one side. ‘That's a bit of my sky,’ they say. ‘I'll keep it. Maybe I can join it on again later.’ They take the corner from you and slip it into a pocket, away from the breeze."
    "Lee kept the torn corner."
    :after #("corner-torn")
    :reveal #(#(corner lee.id))
    :pattern "save the corner with ?thing")

   (Beat "pavilion-memory" "pavilion-memory" danny.id
    "Danny points toward Kite Rise. ‘The pavilion is the brick building over there. I help look after it, but this notice is just for today's visitors.’ He traces an arrow in the air with one finger. ‘I wanted the words at the joining road, where someone looking for the place could see them before walking past.’ He lets his hand fall and waits for your answer."
    "Danny explained why he wanted the notice at the joining road."
    :after #("hear-danny")
    :pattern "ask ?thing about the pavilion")

   (Beat "lee-memory" "lee-memory" lee.id
    "‘I drew a boat,’ Lee says, then smiles. ‘That's all I'm telling you about the middle until you see it.’ They remember choosing blue for the water and changing their mind twice about the sky. ‘Danny said I could be the one to open it. He didn't say I had to show it to everybody at once.’ Their voice is bright again."
    "Lee described making the drawing without giving away its middle."
    :after #("hear-lee")
    :pattern "ask ?thing about making the picture")

   (Beat "choose-notice" "choose-notice" danny.id
    "‘The notice first,’ you say. Danny looks less worried, though Lee's smile becomes smaller. ‘I'll stay here with Lee,’ he says. Lee folds their arms around the drawing. ‘I can wait for you to come back before I open it. I wanted the first visitors here to see it, but I don't want it opened without me.’ The notice remains on the bench."
    "The visitor chose the notice first; neither object moved."
    :after #("weigh-errands")
    :group "first-errand"
    :pattern "choose the notice with ?thing")

   (Beat "lift-notice" "lift-notice" notice
    "You lift the yellow notice from the bench and carry it flat against your coat. Danny points out the stand at the joining road: its low edge will hold the bottom of the notice. ‘The arrow goes toward the pavilion,’ he says. Lee waves with one hand and keeps the drawing in the other. Iona has both hands on the table."
    "The visitor took the notice from the bench."
    :after #("choose-notice")
    :reveal #(#(notice "pack"))
    :pattern "carry ?thing toward the stand")

   (Beat "set-notice" "set-notice" notice
    "At the stand on Kite Rise, you slide the bottom of the notice behind the low edge and press its top into the clips. The yellow paper faces the road, with its arrow pointing toward the pavilion. You let go slowly. It stays there when the breeze comes back, and the bench on Birch Walk no longer has the notice on it."
    "The visitor fixed the notice to the stand."
    :after #("lift-notice")
    :reveal #(#(notice stand))
    :pattern "fix ?thing to the stand")

   (Beat "notice-arrival" "notice-arrival" stand
    "The first visitors come along Kite Rise as you step back from the stand. One follows the yellow arrow with a finger and points the others toward the pavilion. ‘Good, this way,’ she says. Their shoes sound on the pavement as they turn. You can't see Lee from here; when you left Birch Walk, they were holding the drawing folded."
    "The first visitors saw the notice on Kite Rise."
    :after #("set-notice")
    :reveal #(#(visitors rise.id))
    :pattern "watch the first visitors by ?thing")

   (Beat "notice-read" "notice-read" stand
    "You stand where the visitors stood and read the notice from the road. The arrow is clear above the low edge, and the clips aren't covering the words. A visitor calls back a quick ‘Thank you’ before following the others. The yellow paper gives one soft rattle against the stand, then settles. There is still time to return to Lee afterward."
    "The visitor checked the notice from the road."
    :after #("notice-arrival")
    :pattern "read the arrow from ?thing")

   (Beat "notice-end" "notice-end" stand
    "The last of the first visitors turns toward the pavilion. You leave Danny's notice in the clips, where the next people can read it too. Beyond the joining road is Birch Walk, where Lee chose to wait with the folded drawing. You can go back to see its middle; the first visitors have already gone by without seeing that display."
    "The notice stayed on the stand for the visitors."
    :after #("notice-read")
    :pattern "finish the notice errand at ?thing")

   (Beat "choose-drawing" "choose-drawing" lee.id
    "‘Let's make your display first,’ you say. Lee's face lights up. Danny looks toward the notice, then back at them. ‘The pavilion visitors may have to ask the way,’ he says. Lee touches the folded edge but doesn't open it yet. ‘You hold the stone ready, and I'll show you the middle. Iona can keep the table still for us.’"
    "The visitor chose Lee's display first; the drawing stayed folded."
    :after #("weigh-errands")
    :group "first-errand"
    :pattern "choose the drawing with ?thing")

   (Beat "unfold-drawing" "unfold-drawing" lee.id
    "Lee opens the drawing themselves and lays it on the small table. A blue boat sits on a bright green line of water; above it, a yellow sky fills almost the whole page. ‘The boat is small because the sky is so big,’ they say. Iona holds the table steady. The paper lifts at one edge, waiting for your hand and the stone."
    "Lee opened the drawing and laid it on the table."
    :after #("choose-drawing")
    :reveal #(#(drawing table))
    :pattern "help ?thing open the drawing")

   (Beat "weight-drawing" "weight-drawing" stone
    "You place the smooth stone on the lifted edge of the drawing. Lee shifts the paper a little so the stone covers a blank patch, not the boat. Iona eases one hand away from the table, then the other. The page stays flat. ‘There,’ Lee says. ‘Now they can see the whole sky, even if the wind comes back.’"
    "The visitor weighted the drawing with the stone."
    :after #("unfold-drawing")
    :reveal #(#(stone drawing))
    :pattern "set ?thing on the drawing")

   (Beat "drawing-arrival" "drawing-arrival" lee.id
    "The first visitors reach Birch Walk while Lee is beside the table. A child points at the blue boat and asks where it is going. ‘Anywhere it likes,’ Lee says. Danny laughs, quietly at first, then a little louder. The yellow notice is still on the bench; these visitors reached Lee's picture before it could be carried to the pavilion stand."
    "The first visitors saw Lee's drawing on Birch Walk."
    :after #("weight-drawing")
    :reveal #(#(visitors street.id))
    :pattern "welcome the first visitors with ?thing")

   (Beat "drawing-talk" "drawing-talk" iona.id
    "Iona leans down so Lee can hear her over the visitors. ‘I'm glad you opened it yourself. I was wrong to reach for the fold.’ Lee points to the blue water and tells her where the torn corner used to be. Danny watches a visitor study the picture. ‘I'll take the notice over after this first group,’ he says."
    "Iona said sorry again and Danny made a later plan for the notice."
    :after #("drawing-arrival")
    :pattern "share the picture with ?thing")

   (Beat "drawing-end" "drawing-end" lee.id
    "Lee stays beside the table while the visitors look. The stone rests on the blank edge, and the boat and its wide sky are visible. Danny leaves the notice on the bench for the moment and joins Lee at the display. ‘You kept your promise,’ Lee tells him. He smiles. ‘You kept hold of that picture better than I held the notice.’"
    "Lee's drawing remained open on the table for the visitors."
    :after #("drawing-talk")
    :pattern "finish the display with ?thing")
   )
  :rooms [street.id rise.id home.id]
  :closed [home.id]
  :cast {danny.id street.id lee.id street.id iona.id street.id}
  :props {notice street.id bench street.id drawing lee.id table street.id
          stone street.id corner None stand rise.id visitors None}
  :local
  {notice (Entity "feature" "the yellow notice" #("notice" "yellow notice")
                  "Yellow paper with words and an arrow for the pavilion.")
   bench (Entity "feature" "the small bench" #("bench" "small bench")
                 "A small bench beside the pavement.")
   drawing (Entity "feature" "Lee's drawing" #("drawing" "picture")
                   "A drawing Lee brought for the display.")
   table (Entity "feature" "the display table" #("table" "display table")
                 "A small table set beside the public path.")
   stone (Entity "feature" "the smooth stone" #("stone" "smooth stone")
                 "A smooth stone with a flat side.")
   corner (Entity "feature" "the torn corner" #("corner" "torn corner")
                  "A small corner of paper with a blue mark.")
   stand (Entity "feature" "the notice stand" #("stand" "notice stand")
                 "A low edge and clips hold a notice facing the road.")
   visitors (Entity "feature" "the first visitors" #("visitors" "first visitors")
                    "People who have come to see what is happening today.")}
  :fixtures [notice bench drawing table stone corner stand visitors]
  :open-holders {bench "on" table "on" drawing "on" stand "on"}
  :aliases {danny.id #("danny") lee.id #("lee") iona.id #("iona")}
  :answers {"where is the yellow notice" notice-place
            "where is the drawing" drawing-place
            "where is the stone" stone-place
            "where is the torn corner" corner-place
            "who can open the drawing" opening-promise
            "what happened to the first visitors" visitor-time
            "which errand comes first" choice-state}
  :village v))

(setv common
 #("catch notice from the breeze"
   "where is the yellow notice"
   "ask danny about the yellow notice"
   "ask lee about the folded drawing"
   "who can open the drawing"
   "where is the torn corner"
   "watch the fold with iona"
   "where is the torn corner"
   "ask iona about the first visitors"
   "weigh the errands with danny"
   "which errand comes first"))

(setv notice-route
 #("choose the notice with danny"
   "which errand comes first"
   "where is the yellow notice"
   "carry notice toward the stand"
   "where is the yellow notice"
   "go to kite rise"
   "where is the yellow notice"
   "fix notice to the stand"
   "where is the yellow notice"
   "what happened to the first visitors"
   "watch the first visitors by stand"
   "what happened to the first visitors"
   "read the arrow from stand"
   "finish the notice errand at stand"))

(setv drawing-route
 #("choose the drawing with lee"
   "which errand comes first"
   "where is the drawing"
   "who can open the drawing"
   "help lee open the drawing"
   "where is the drawing"
   "who can open the drawing"
   "where is the stone"
   "set stone on the drawing"
   "where is the stone"
   "what happened to the first visitors"
   "welcome the first visitors with lee"
   "what happened to the first visitors"
   "share the picture with iona"
   "finish the display with lee"))

(setv walkthroughs
 {"notice-end" (+ common notice-route)
  "drawing-end" (+ common drawing-route)})

(setv optional-prefix
 (+ common #("ask danny about the pavilion"
             "ask lee about making the picture"
             "where is the torn corner"
             "save the corner with lee"
             "where is the torn corner")))

(setv optional-walkthroughs
 {"notice-end" (+ optional-prefix notice-route)
  "drawing-end" (+ optional-prefix drawing-route)})
