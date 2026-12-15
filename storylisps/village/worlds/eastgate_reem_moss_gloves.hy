"Reem and Faris find a line that will not stay still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "reem-moss-gloves")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      board "moss-line-board"
      card "moss-line-card"
      stand "moss-line-stand"
      mat "moss-line-mat")

(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (gloves.one "owner") reem.id)
             (gloves.allowed? "shift" reem.id)))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (in reem.id (faris.targets "parent"))))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("reem-moss-gloves" "reem-moss" "faris-moss"
                     "eastgate-21-east-avenue" "east-avenue"))

(defn glove-place [w]
  (at-item w gloves.id True))

(defn card-place [w]
  (at-item w card))

(defn line-state [w]
  (cond
    (in "check-card-move" w.story)
      "The stripe left the wool when the card moved. Faris saw it on the board instead."
    (in "check-glove-move" w.story)
      "The stripe stayed on the board when the gloves moved. Faris saw plain wool on the mat."
    (in "move-card" w.story)
      "The dark stripe has left the wool. Faris has not checked the board since the card moved."
    (in "move-gloves" w.story)
      "The gloves are clear of the dark stripe. Faris has not checked the board since they moved."
    (in "side-view" w.story)
      "From the side, you saw the card standing in the light. The stripe might be its shadow."
    (in "brush-line" w.story)
      "Faris brushed at the dark line, but could not brush it away. His hand changed its shape."
    (in "trace-line" w.story)
      "From the front, the dark line looks like a split, but you have not checked its cause."
    True "A dark line crosses the gray wool. Its cause is not clear yet."))

(defn plan-state [w]
  (cond
    (in "choose-card" w.story)
      "Faris chose to move the card. The gloves can stay on the board."
    (in "choose-gloves" w.story)
      "Reem agreed that you could move her gloves to the mat; the card can stay on the board."
    (in "compare-ways" w.story)
      "You can move the card away from the light or shift the gloves onto the mat."
    True "No way to test the line has been chosen."))

(defn mistake-state [w]
  (cond
    (in "check-card-move" w.story)
      "Faris first thought the line was a split. Moving the card showed him its shadow."
    (in "check-glove-move" w.story)
      "Faris first thought the line was a split. Moving the gloves showed him the line on the board."
    (in "brush-line" w.story)
      "Faris thought the line was a split and tried brushing it. His hand changed what he could see."
    (in "notice-line" w.story)
      "Faris thinks the line may be a split; he has not checked it yet."
    True "Faris is trying to show Reem a dark line. He has not explained what he thinks it is yet."))

(defn side-state [w]
  (if (in "side-view" w.story)
    "At the side, you saw a gap between the card and the gloves. The card stood between the light and the wool."
    "You have not yet checked the line from the side of the board."))

(setv story-type
 (connected-story
  "Faris and the Line on Reem's Gloves"
  street.id
  "‘There! It moved!’ Faris has one finger above a dark line on Reem's gray gloves. The pair lies on a small board on East Avenue; a narrow card stands at one edge. Reem bends beside him, her hand still reaching toward the wool. ‘I was going to put them on,’ she says. ‘What are you trying to show me?’"
  "Help Reem and Faris find out what makes the line, and leave the gloves where Reem can use them."
  {"card-end" #("card-away" "The card stands at the side, and the gloves remain on the board.")
   "glove-end" #("gloves-on-mat" "The card remains on the board, and the gloves rest on the mat.")}
  #(
   (Beat "notice-line" "hear-line" faris.id
    "Faris keeps his finger in the air. ‘I thought it was a split,’ he says softly. ‘Then it went thin when I leaned over it.’ He wants Reem to see it before she puts the gloves on. Reem looks from his finger to the wool. ‘All right. Show me what you saw, not what you think I should see.’"
    "Faris thinks the line may be a split."
    :pattern "ask ?thing about the line")

   (Beat "glove-story" "hear-gloves" reem.id
    "Reem lifts her hand away from the board. ‘They're mine. I brought them out from the hook at home because my hands were cold.’ She smiles at Faris. ‘You can tell me if something looks wrong. Let's have a proper look before either of us pulls at it.’ The gray wool is plain, and the pair is together."
    "Reem brought her gloves out to wear."
    :after #("notice-line")
    :pattern "hear ?thing on the gloves")

   (Beat "trace-line" "trace-line" board
    "You bend over the board and follow the dark stripe with your eyes. It crosses the wool in a very straight line, with no loose thread visible from here. Faris puts his head beside yours. ‘See? A cut.’ Reem does not reach for the gloves. The card stands up at the edge of the board, just beyond the pair."
    "The front view shows a straight dark line."
    :after #("glove-story")
    :pattern "trace the line on ?thing")

   (Beat "brush-line" "watch-brush" faris.id
    "Faris brushes the wool with one fingertip. The stripe seems to grow wider under his hand, then grows narrow again as he lifts it. ‘Oh. I made it worse!’ he says. Reem shakes her head. ‘Your hand changed the light. That doesn't tell us yet what the first line was.’ Faris pulls back, leaving the gloves where they are."
    "Faris brushed the wool and saw the light change."
    :after #("trace-line")
    :pattern "watch ?thing brush the wool")

   (Beat "side-view" "view-side" board
    "You move to the side of the board and bend until you can see between the card and the gloves. There is a gap: the card does not touch the wool. Light comes past its edge toward the line. ‘A shadow?’ Faris asks. Reem tips her head too. ‘Perhaps. Can we change one thing and see what follows it?’"
    "The side view suggests the card may cast the line."
    :after #("brush-line")
    :pattern "view the side of ?thing")

   (Beat "compare-ways" "compare-ways" reem.id
    "Reem points first to the card, then to the small mat on the stand. ‘We could move his card out of the light and leave my gloves here. Or we could shift the gloves onto the mat and leave the card alone.’ Faris likes the first idea; he wants to see where the stripe goes. Reem also wants a clear place for her gloves."
    "Reem offered two ways to change the sightline."
    :after #("side-view")
    :pattern "compare the two ways with ?thing")

   (Beat "choose-card" "choose-card" faris.id
    "‘The card, please,’ Faris says. ‘I want to see if the line goes with it.’ He points to an empty bit of the stand beside the mat. Reem agrees to leave the gloves on the board while you try. Nobody moves the card yet. Faris steps back so his own hand will not cross the light this time."
    "Faris chose to move the card; nothing has moved yet."
    :after #("compare-ways")
    :group "sightline-choice"
    :pattern "choose the card with ?thing")

   (Beat "move-card" "shift-card" card
    "You lift the narrow card from the edge of the board and stand it at the side, on the empty part of the low stand. The dark stripe slides off the gloves as the card moves. Reem leans in without touching the wool. Faris watches the board rather than your hands. ‘It went somewhere,’ he says. ‘Wait. Let me find it.’"
    "The card moved to the stand and the stripe left the gloves."
    :after #("choose-card")
    :reveal #(#(card stand))
    :pattern "shift the light with ?thing")

   (Beat "check-card-move" "check-card-move" faris.id
    "Faris crouches by the stand. A narrow shadow now falls beside the card rather than across the wool. He looks back at the gloves on the board, then at the straight edge of the card. ‘I thought I'd found a split,’ he says. ‘I found its shadow instead.’ Reem turns one glove slightly with her eyes, not her hands, and laughs."
    "Faris found the card's shadow beside the stand."
    :after #("move-card")
    :pattern "check the moved card with ?thing")

   (Beat "card-end" "finish-card" reem.id
    "Reem holds out her hands over the board, then waits for Faris to have one last look. The pair is still there, clear of the stripe. ‘I'll put them on in a moment,’ she says. Faris leaves his card on the stand and holds his finger beside its shadow, keeping it out of the light. ‘This line follows the edge,’ he says."
    "The gloves remain on the board and the card is on the stand."
    :after #("check-card-move")
    :pattern "finish beside the board with ?thing")

   (Beat "choose-gloves" "choose-gloves" reem.id
    "‘Let's try the mat,’ Reem says. She gives you a quick smile. ‘They're my gloves, and you may shift the pair for this test. Please leave the card standing so we can see what happens to its line.’ Faris points to the clear mat. The gloves are still on the board; agreeing on the place has not moved them."
    "Reem agreed to the visitor shifting her gloves."
    :after #("compare-ways")
    :group "sightline-choice"
    :pattern "choose the mat with ?thing")

   (Beat "move-gloves" "shift-gloves" gloves.id
    "You lift Reem's pair together and lay them on the small mat. The wool is soft in your hands. On the board, the dark stripe stays where the gloves had been, while the gray pair is clear of it. Reem watches your hands and Faris watches the board. ‘It's still there!’ he says, before bending closer to the empty place."
    "The gloves moved to the mat and the stripe stayed on the board."
    :after #("choose-gloves")
    :reveal #(#(gloves.id mat))
    :pattern "shift the pair with ?thing")

   (Beat "check-glove-move" "check-glove-move" faris.id
    "Faris puts his finger beside the dark stripe on the empty board. He looks along it to the card and then across to the gloves on the mat. ‘Not a split,’ he says. ‘The line stayed here.’ Reem looks at the plain gray wool in its new place. ‘And the card stayed too,’ she says. Faris gives its edge a long, careful look."
    "Faris saw the stripe on the board and clear wool on the mat."
    :after #("move-gloves")
    :pattern "check the empty board with ?thing")

   (Beat "glove-end" "finish-mat" reem.id
    "Reem stands beside the mat, ready to put her gloves on. She leaves them there long enough for Faris to compare the plain wool with the stripe on the board. ‘I like that place,’ she says. ‘I can reach them without hiding your line.’ Faris sets his finger beside the card, not across its light, and smiles at the shadow."
    "The gloves remain on the mat and the card stays on the board."
    :after #("check-glove-move")
    :pattern "finish beside the mat with ?thing")

   (Beat "faris-wish" "hear-faris-wish" faris.id
    "‘I didn't want Mum to put on a broken glove,’ Faris says. ‘But I didn't want to be wrong, either.’ He presses his lips together, then admits he had been about to call the line a hole. Reem says, ‘You called me over instead. I could see what you meant as soon as you showed me where to look.’"
    "Faris explains why he called Reem over."
    :after #("notice-line")
    :pattern "hear ?thing on being wrong")

   (Beat "reem-warmth" "hear-warmth" reem.id
    "Reem curls her bare fingers into her palms. ‘They're wool, and they make a difference when my hands are cold,’ she says. ‘I brought both out together. I like a pair that doesn't ask me to search for its other half.’ Faris holds up two fingers. ‘One for each hand.’ Reem taps his raised fingertips with hers."
    "Reem explains why she brought the pair."
    :after #("glove-story")
    :pattern "hear ?thing on warm hands")

   (Beat "feel-wool" "feel-wool" gloves.id
    "You touch the edge of the gray wool lightly. It feels soft and dry; the pair has a rounded shape and a firm seam. Reem watches your hand. ‘That seam is meant to be there,’ she says. Faris traces a short line in the air, away from the gloves. ‘The dark one was longer and much more straight,’ he says."
    "The wool has a seam distinct from the long dark line."
    :after #("glove-story")
    :pattern "feel the wool of ?thing")

   (Beat "card-edge" "study-card-edge" card
    "The card has one long, straight edge. Faris sets his own hand beside it to show you how narrow it is. ‘I stood it up so I could see it,’ he says. ‘I didn't think about where the light went.’ Reem asks him to hold his hand still for a breath; its shadow has an edge too, although a less straight one."
    "Faris describes standing the card up."
    :after #("brush-line")
    :pattern "study the edge of ?thing")

   (Beat "earlier-view" "hear-earlier-view" reem.id
    "‘At first I saw Faris's finger, not the line,’ Reem says. ‘When he lifted it, I saw the stripe across the wool. I couldn't tell from that place whether it was on the surface or in it.’ She holds two fingers a little apart. ‘The side view gave us something else to try. It didn't change what I saw earlier.’"
    "Reem distinguishes her first view from the side view."
    :after #("side-view")
    :pattern "hear ?thing on her first view")

   (Beat "faris-hand" "hear-hand" faris.id
    "Faris holds his hand above the board and watches its shadow, keeping his fingers well away from the objects. ‘When I brushed, I thought the line got bigger,’ he says. ‘It was my hand making another dark shape.’ He opens his fingers, then closes them again. Reem watches the spaces between their shadows open and shut."
    "Faris recalls how his hand changed the light."
    :after #("brush-line")
    :pattern "hear ?thing on his hand")

   (Beat "mat-detail" "study-mat" mat
    "The small mat is plain and light, with room for the pair. It lies on the low stand a short reach from the board. Reem presses one corner flat, without disturbing anything that may be resting there. ‘I put that out for my hands,’ she says. Faris runs a finger along the edge of the stand and leaves the mat clear."
    "Reem explains the mat on the stand."
    :after #("compare-ways")
    :pattern "study the surface of ?thing")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {reem.id street.id faris.id street.id}
  :props {gloves.id board board street.id card board stand street.id mat stand}
  :local {
   board (Entity "feature" "small board" #("board")
          "A small board with room for a pair of gloves.")
   card (Entity "feature" "narrow card" #("card")
          "A narrow card with a long, straight edge.")
   stand (Entity "feature" "low stand" #("stand")
          "A low stand beside the board.")
   mat (Entity "feature" "small mat" #("mat")
         "A light mat with room for the pair.")}
  :fixtures [gloves.id board card stand mat]
  :open-holders {board "on" stand "on" mat "on"}
  :aliases {reem.id #("reem") faris.id #("faris") gloves.id #("gloves")}
  :answers {
   "where are reems gloves" glove-place
   "where is the card" card-place
   "what is the dark line" line-state
   "what is the plan" plan-state
   "what did faris think" mistake-state
   "what did the side view show" side-state}
  :village v))

(setv common
 #("ask faris about the line"
   "hear reem on the gloves"
   "trace the line on board"
   "watch faris brush the wool"
   "view the side of board"
   "compare the two ways with reem"
   "what is the dark line"
   "where are reems gloves"
   "where is the card"))

(setv before-move
 #("what is the plan"
   "what is the dark line"
   "where are reems gloves"
   "where is the card"))

(setv after-move
 #("what is the dark line"
   "where are reems gloves"
   "where is the card"))

(setv walkthroughs
 {"card-end"
  (+ common #("choose the card with faris") before-move
     #("shift the light with card") after-move
     #("check the moved card with faris"
       "what is the dark line"
       "finish beside the board with reem"))
  "glove-end"
  (+ common #("choose the mat with reem") before-move
     #("shift the pair with gloves") after-move
     #("check the empty board with faris"
       "what is the dark line"
       "finish beside the mat with reem"))})

(setv optional-walkthroughs
 {"card-end"
  (+ common
     #("hear faris on being wrong"
       "hear reem on warm hands"
       "feel the wool of gloves"
       "study the edge of card"
       "hear reem on her first view"
       "hear faris on his hand"
       "study the surface of mat"
       "what did faris think"
       "what did the side view show"
       "choose the card with faris")
     before-move
     #("shift the light with card")
     after-move
     #("check the moved card with faris"
       "what did faris think"
       "finish beside the board with reem"))
  "glove-end"
  (+ common
     #("choose the mat with reem")
     before-move
     #("shift the pair with gloves")
     after-move
     #("check the empty board with faris"
       "hear faris on being wrong"
       "hear reem on warm hands"
       "feel the wool of gloves"
       "study the edge of card"
       "hear reem on her first view"
       "hear faris on his hand"
       "study the surface of mat"
       "what did faris think"
       "finish beside the mat with reem"))})
