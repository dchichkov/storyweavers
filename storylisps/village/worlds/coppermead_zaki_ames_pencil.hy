"An Outside Line for Safa"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "zaki-ames-pencil")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      june (v.fact "june-cope")
      home (v.fact "coppermead-25-pond-walk")
      road (v.fact "pond-walk")
      green (v.fact "bell-green")
      tray "safa-line-tray"
      sheet "safa-line-sheet"
      patch "safa-line-patch"
      chalk "safa-line-chalk")

(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.one "owner") zaki.id)
             (pencil.allowed? "shift" zaki.id)
             (pencil.allowed? "lend" zaki.id)))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (in safa.id (zaki.targets "child"))))
(assert (and (= (get june.fields "pronouns") "she")
             (in june.id (zaki.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (in green.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("zaki-ames-pencil" "zaki-ames" "safa-ames"
                     "june-cope" "coppermead-25-pond-walk"
                     "pond-walk" "bell-green"))

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn chalk-place [w]
  (at-item w chalk))

(defn drawing-state [w]
  (cond
    (in "pencil-draw" w.story)
      "Safa drew a long pencil line with a small loop at its end."
    (in "chalk-draw" w.story)
      "Safa drew a broad chalk line with a small loop at its end."
    (in "finger-try" w.story)
      "Safa's finger left no line on the sheet."
    True
      "The sheet has no line yet."))

(defn promise-state [w]
  (cond
    (in "pencil-return" w.story)
      "Zaki lent Safa the pencil and she gave it back. He put it on the tray."
    (in "pencil-lend" w.story)
      "Zaki lent Safa the pencil. She has it now, and the drawing is hers to make."
    (in "promise" w.story)
      "Safa promised to ask before using Zaki's pencil. Zaki promised not to draw her line for her."
    True
      "Zaki and Safa haven't yet told you what they promised each other."))

(defn choice-state [w]
  (cond
    (in "choose-pencil" w.story)
      "Safa chose to ask for Zaki's pencil."
    (in "choose-chalk" w.story)
      "Safa chose to ask June for chalk."
    (in "weigh" w.story)
      "Safa has heard both ideas but hasn't chosen one."
    True
      "Safa hasn't chosen a way to make her line."))

(setv story-type
  (connected-story
    "Safa's Line in the Wind"
    road.id
    "Safa's sheet lifts at one corner on Pond Walk. She catches it with her left hand and laughs, but the tray beneath it rattles against the paving. ‘I want to make a road that goes all the way round,’ she says. Zaki is beside her, and their neighbor June has stopped to watch. The sheet is still on the tray, with no line on it."
    "Help Safa find a way to make her own line."
    {"pencil-end" #("pencil-line" "The pencil and Safa's drawing remain on the tray, with Zaki beside them.")
     "chalk-end" #("chalk-line" "Safa holds her chalk drawing; June has her chalk back.")}

    #((Beat "hear-game" "hear-game" safa.id
       "Safa draws a long road in the air with her finger. ‘It goes this way, then it comes home,’ she says, making a loop. She wants a line she can follow after her hand has moved away. Zaki starts to speak, but she lifts a finger. ‘Let me try first.’ June smiles and turns the tray so its broad side faces Safa."
       "Safa explained the game she wants to make."
       :pattern "hear the game from ?thing")

      (Beat "finger-try" "finger-try" safa.id
       "Safa presses one finger to the paper and makes a careful turn. No line appears. She presses harder; the tray tips, and a breeze carries the sheet onto a clear patch beside the path. ‘I thought it would stay,’ she says, looking at her clean finger. June catches the tray before it follows the sheet. Safa looks from the paper to you."
       "Safa's finger left no line, and the sheet fell onto the patch."
       :after #("hear-game")
       :reveal #(#(sheet patch))
       :pattern "watch the finger road with ?thing")

      (Beat "promise" "promise" zaki.id
       "Zaki bends to see the sheet. ‘My pencil would make a line,’ he says. Safa's hand starts toward the house, then stops. ‘I promised to ask first.’ Zaki nods. ‘And I promised not to take your drawing and finish it for you.’ He says the pencil is still at home. Safa asks whether a different way might make a wider road."
       "Safa must ask for the pencil; Zaki promised not to draw her line."
       :after #("finger-try")
       :pattern "remember the pencil with ?thing")

      (Beat "rescue-sheet" "rescue-sheet" safa.id
       "You lift the sheet from the patch by two corners. Safa holds the tray steady while you lay the paper back on it, and June keeps a hand near the edge until it lies flat. There is no mark where Safa pressed. ‘I can hold the tray,’ Safa says. She spreads her left hand beside the paper, leaving room for a road."
       "You returned the sheet from the patch to the tray."
       :after #("promise")
       :reveal #(#(sheet tray))
       :pattern "rescue the sheet with ?thing")

      (Beat "road-wish" "road-wish" safa.id
       "Safa points across the empty paper. ‘A long road, and a little round bit for home. I want to do the turning.’ She tries the motion in the air again, this time slowly. Zaki holds his hands behind his back. ‘I can fetch my pencil if you ask,’ he says. Safa looks at June's pocket, where something pale is showing."
       "Safa described the road she wants to draw herself."
       :after #("rescue-sheet")
       :pattern "hear the road from ?thing")

      (Beat "chalk-offer" "chalk-offer" june.id
       "June takes a short piece of chalk from her pocket and shows it without letting go. ‘This makes a broad line,’ she says quietly. ‘You can ask to use it.’ She puts it back in her pocket for now. Safa holds the tray still and asks whether the line can turn. June moves her empty finger in a circle. ‘You can try.’"
       "June offered to lend Safa a piece of chalk."
       :after #("road-wish")
       :pattern "ask about chalk from ?thing")

      (Beat "weigh" "weigh" safa.id
       "Safa holds a finger and thumb close together. ‘Pencil makes a little road. Chalk makes a big one.’ Zaki says he can bring his pencil out if she wants to ask for it; June says her chalk is ready to lend. Safa looks at the space on the sheet. Neither tool has moved, and she hasn't chosen which line she wants to try."
       "Safa compared a pencil line with a chalk line."
       :after #("chalk-offer")
       :pattern "weigh the two roads with ?thing")

      (Beat "choose-pencil" "choose-pencil" safa.id
       "‘The little road,’ Safa says. She wants room for the loop at the end. She turns to Zaki. ‘May I use your pencil?’ He says yes, and tells her he'll fetch it from his desk. Safa keeps holding the tray; the pencil is still inside. June puts her hand over her pocket and waits to see what Safa will make."
       "Safa chose to ask for the pencil; it is still at home."
       :after #("weigh") :group "road-tool"
       :pattern "choose the little road with ?thing")

      (Beat "fetch-pencil" "fetch-pencil" zaki.id
       "Zaki goes in through the front door and comes back with his cream pencil. He holds it out where Safa can see the round wood and the gray trim. ‘I nearly brought a spoon instead,’ he says, and Safa laughs. He keeps the pencil in his hand while she steadies the tray. He hasn't passed it to her yet."
       "Zaki brought his pencil from home and holds it."
       :after #("choose-pencil")
       :reveal #(#(pencil.id zaki.id))
       :pattern "fetch the pencil with ?thing")

      (Beat "pencil-lend" "pencil-lend" zaki.id
       "Zaki places the pencil in Safa's left hand. ‘It's yours to use for this road,’ he says. She closes her fingers around it and tests the feel without touching the paper. June watches the tray instead of reaching for the pencil. Zaki lets go completely, then moves his hand back to his side. Safa has the pencil; the sheet is still unmarked."
       "Zaki lent his pencil to Safa."
       :after #("fetch-pencil")
       :reveal #(#(pencil.id safa.id))
       :pattern "lend the pencil through ?thing")

      (Beat "pencil-draw" "pencil-draw" safa.id
       "Safa holds the paper with one hand and draws with the other. The pencil makes a thin line that bends, wobbles, and ends in a little loop. She stops before it reaches the first end. ‘There's a gap for the gate,’ she says. Zaki leans closer, then stops himself from touching the sheet. Safa keeps the pencil while she follows the line with her eyes."
       "Safa drew a thin road and a loop in pencil."
       :after #("pencil-lend")
       :pattern "follow the pencil road with ?thing")

      (Beat "pencil-return" "pencil-return" safa.id
       "Safa gives the pencil back to Zaki. He lays it along the edge of the tray, clear of her drawing, and keeps one hand near the tray when the breeze returns. ‘You left the gate open,’ he says. ‘Yes,’ Safa answers. ‘That's where we come in.’ The sheet and pencil can both be seen on the tray; neither is in her hand now."
       "Safa returned the pencil; Zaki placed it on the tray."
       :after #("pencil-draw")
       :reveal #(#(pencil.id tray))
       :pattern "return the pencil with ?thing")

      (Beat "pencil-end" "pencil-end" zaki.id
       "Zaki traces the air above the thin road, leaving the paper alone. Safa follows his finger to the gap and makes a small sound like a bell. June looks from the pencil to the loop. ‘I can see where it comes home,’ she says. Safa turns the tray toward you, taking care not to slide the pencil off its edge."
       "Safa shows her pencil road while Zaki stays beside the tray."
       :after #("pencil-return")
       :pattern "show the little road to ?thing")

      (Beat "choose-chalk" "choose-chalk" safa.id
       "‘The big road,’ Safa says. She makes a wide space between her hands and asks June for the chalk. June agrees, but keeps it in her pocket while Safa gets her hand ready. Zaki says his pencil can stay at home. Safa presses one corner of the sheet against the tray and looks up at June, ready to take the chalk."
       "Safa chose to ask June for chalk."
       :after #("weigh") :group "road-tool"
       :pattern "choose the big road with ?thing")

      (Beat "chalk-lend" "chalk-lend" june.id
       "June takes the chalk out again and gives it to Safa, who curls her left hand around it. A little white dust comes off on her thumb. ‘It may make a thicker turn than you think,’ June says. Safa holds the chalk above the paper and makes a slow circle in the air. The sheet is still on the tray and has no line."
       "June lent her chalk to Safa."
       :after #("choose-chalk")
       :reveal #(#(chalk safa.id))
       :pattern "lend the chalk through ?thing")

      (Beat "chalk-draw" "chalk-draw" safa.id
       "Safa draws a broad white road across the sheet. At the end she turns her wrist, and the loop grows bigger than she meant it to. ‘Oh! That's a whole round home,’ she says. She studies it, then grins. June brushes chalk dust from her own fingers against her coat. Zaki keeps his hands away from the paper. Safa still holds the chalk."
       "Safa drew a broad road and a large loop in chalk."
       :after #("chalk-lend")
       :pattern "follow the chalk road with ?thing")

      (Beat "chalk-lift" "chalk-lift" safa.id
       "Safa gives the chalk back to June and asks you to lift the sheet. You take it by two clear corners and give it to Safa, who holds it up without touching the chalk road. The tray is empty now. A little dust shines on her thumb. ‘My home got bigger,’ she tells Zaki. ‘I like it that way.’ June closes her fingers around the chalk."
       "You gave the drawing to Safa; she returned the chalk to June."
       :after #("chalk-draw")
       :reveal #(#(sheet safa.id) #(chalk june.id))
       :pattern "lift the big road with ?thing")

      (Beat "chalk-end" "chalk-end" june.id
       "June bends to see Safa's paper, keeping her chalk in her own hand. The broad loop is nearly as wide as the sheet. Safa points at the open end of the road. ‘That's the way in. There's room for you too.’ June gives a small bow before stepping through the air over the line. Safa laughs and holds the paper higher."
       "Safa holds her chalk road and invites June into the game."
       :after #("chalk-lift")
       :pattern "visit the big road with ?thing")

      (Beat "june-witness" "june-witness" june.id
       "‘I saw the paper go,’ June says. She moves her hand sideways to show the way the breeze caught it earlier. ‘I caught the tray, but I didn't catch the sheet.’ She smiles at Safa. ‘You were still trying to make the turn when it slipped.’ June doesn't say the finger made a line; she remembers Safa's surprise when it didn't."
       "June described seeing the sheet fall earlier."
       :after #("finger-try")
       :pattern "hear the falling sheet from ?thing")

      (Beat "zaki-memory" "zaki-memory" zaki.id
       "Zaki remembers another drawing. ‘Safa asked me to show her a turn, and I kept going until I'd made the whole road. She was cross with me.’ Safa nods. ‘It was your road then.’ He gives a short laugh. ‘That's when I promised to let you finish your own.’ He folds his arms, leaving the space in front of Safa clear."
       "Zaki remembered why he promised not to finish Safa's drawing."
       :after #("promise")
       :pattern "hear the old drawing from ?thing")

      (Beat "safa-gate" "safa-gate" safa.id
       "Safa puts her hands together, then leaves a little gap between her fingers. ‘That's the gate,’ she says. ‘You have to come in slowly, because there's a turn just here.’ She makes a bend with one finger and watches you try it in the air. ‘Not that way! Now you've gone round the home twice.’ She laughs and lets you try again."
       "Safa explained the gate in her game."
       :after #("road-wish")
       :pattern "learn the gate from ?thing")

      (Beat "june-line" "june-line" june.id
       "June holds her thumb and finger apart. ‘Chalk can make a broad line, even when you mean to make a small one. You can turn it, but the turn takes space.’ She draws a circle in the air, then a smaller one. Safa tries the same movement with her left hand. ‘The big one has room for a whole house,’ she says."
       "June described how a chalk line can take up space."
       :after #("chalk-offer")
       :pattern "hear the chalk turn from ?thing"))

    :rooms [road.id green.id home.id]
    :closed [home.id]
    :cast {zaki.id road.id safa.id road.id june.id road.id}
    :props {pencil.id home.id tray road.id sheet tray patch road.id chalk june.id}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for a sheet of paper.")
            sheet (Entity "feature" "the road sheet" #("sheet" "paper")
                    "A sheet of paper for Safa's road game.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the public path.")
            chalk (Entity "feature" "the chalk" #("chalk")
                    "A short piece of white chalk belonging to June.")}
    :fixtures [pencil.id tray sheet patch chalk]
    :open-holders {tray "on" patch "on"}
    :aliases {zaki.id #("zaki") safa.id #("safa") june.id #("june")
              pencil.id #("pencil")}
    :answers {"where is the sheet" sheet-place
              "where is zakis pencil" pencil-place
              "where is the chalk" chalk-place
              "what is on the sheet" drawing-state
              "what did zaki and safa promise" promise-state
              "which road did safa choose" choice-state}
    :village v))

(setv common
  #("hear the game from safa"
    "where is the sheet"
    "what is on the sheet"
    "watch the finger road with safa"
    "where is the sheet"
    "what is on the sheet"
    "remember the pencil with zaki"
    "what did zaki and safa promise"
    "rescue the sheet with safa"
    "where is the sheet"
    "hear the road from safa"
    "ask about chalk from june"
    "weigh the two roads with safa"
    "which road did safa choose"))

(setv pencil-steps
  #("choose the little road with safa"
    "which road did safa choose"
    "where is zakis pencil"
    "fetch the pencil with zaki"
    "where is zakis pencil"
    "lend the pencil through zaki"
    "where is zakis pencil"
    "what is on the sheet"
    "follow the pencil road with safa"
    "what is on the sheet"
    "where is zakis pencil"
    "return the pencil with safa"
    "where is zakis pencil"
    "what did zaki and safa promise"
    "show the little road to zaki"))

(setv chalk-steps
  #("choose the big road with safa"
    "which road did safa choose"
    "where is the chalk"
    "lend the chalk through june"
    "where is the chalk"
    "what is on the sheet"
    "follow the chalk road with safa"
    "what is on the sheet"
    "where is the sheet"
    "where is the chalk"
    "lift the big road with safa"
    "where is the sheet"
    "where is the chalk"
    "visit the big road with june"))

(setv walkthroughs
  {"pencil-end" (+ common pencil-steps)
   "chalk-end" (+ common chalk-steps)})

(setv longer
  (+ common #("hear the falling sheet from june"
              "hear the old drawing from zaki"
              "learn the gate from safa"
              "hear the chalk turn from june")))

(setv optional-walkthroughs
  {"pencil-end" (+ longer pencil-steps)
   "chalk-end" (+ longer chalk-steps)})
