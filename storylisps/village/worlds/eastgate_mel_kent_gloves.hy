"Mel's Red Gloves and the Fold"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mel-kent-gloves")
      mel (v.fact "mel-kent")
      lia (v.fact "lia-kent")
      enzo (v.fact "enzo-lane")
      bina (v.fact "bina-gray")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row")
      paving "glove-fold-paving"
      tray "glove-fold-tray"
      sketch "glove-fold-sketch"
      stone "glove-fold-stone")

(assert (and (= (gloves.one "owner") mel.id)
             (gloves.allowed? "shift" mel.id)
             (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "red")))
(assert (and (= (get mel.fields "pronouns") "they")
             (= (get mel.fields "age") 13)
             (= (get lia.fields "pronouns") "she")))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get bina.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (mel.one "home") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in enzo.id (lia.targets "neighbor"))
             (in bina.id (lia.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("mel-kent-gloves" "mel-kent" "lia-kent"
                     "enzo-lane" "bina-gray" "eastgate-25-milk-row"
                     "milk-row"))

(defn gloves-place [w] (at-item w gloves.id))
(defn sketch-place [w] (at-item w sketch))
(defn stone-place [w] (at-item w stone))

(defn sketch-side [w]
  (cond
    (in "turn-sketch" w.story)
      "The drawing is face up. Its folded corner and the red shape on the page can be seen."
    (in "steady-sketch" w.story)
      "The sketch is on the tray, but its drawing is still face down."
    True "The sketch has fallen face down on the paving."))

(defn afternoon [w]
  (cond
    (in "mel-remembers" w.story)
      "Mel says their gloves held the paper first, then slipped. The stone caught the folded corner afterward."
    (and (in "enzo-remembers" w.story) (in "lia-remembers" w.story))
      "Enzo remembers the stone holding the paper. Lia remembers the gloves holding it. Mel has not yet told them what they saw."
    (in "enzo-remembers" w.story)
      "Enzo remembers the stone holding the paper. Lia and Mel have not yet given their accounts."
    (in "lia-remembers" w.story)
      "Lia remembers the gloves holding the paper. Enzo and Mel have not yet given their accounts."
    True "The afternoon has not yet been discussed."))

(defn evidence [w]
  (cond
    (in "find-stone" w.story)
      "Mel's sketch has a red glove shape and a rubbed fold. Mel brought out the stone they kept from the afternoon."
    (in "trace-crease" w.story)
      "The red glove shape and the rubbed fold are visible. They support parts of Mel's account, but the page alone cannot show their order."
    (in "turn-sketch" w.story)
      "The drawing shows a red shape and a folded corner. The crease has not yet been drawn over."
    True "The drawing is face down; its details cannot yet be seen."))

(defn bina-heard [w]
  (cond
    (in "tell-gloves" w.story)
      "You told Bina about the gloves holding the paper before they slipped. She has not been told that they held it throughout."
    (in "tell-stone" w.story)
      "You told Bina about the stone catching the folded corner after the gloves slipped."
    (in "choose-gloves" w.story)
      "You chose to tell Bina about the gloves first, but have not told that part yet."
    (in "choose-stone" w.story)
      "You chose to tell Bina about the stone, but have not told that part yet."
    True "You have not yet chosen which part to tell Bina."))

(setv story-type
  (connected-story
    "Mel's Red Gloves and the Fold"
    street.id
    "A sheet slides across Milk Row and flips face down at Mel's boots. Bina catches her breath; she was waiting to see the drawing on it. Lia and Enzo both reach toward the paper, then stop. ‘That was the afternoon with the stone,’ Enzo says. ‘The gloves,’ says Lia. Mel has their red gloves in one hand and a rather different look on their face."
    "Save the drawing, hear what happened, and choose which part of the afternoon to show Bina."
    {"gloves-end" #("gloves-on-tray" "Bina can see Mel's red gloves beside the drawing.")
     "stone-end" #("stone-on-sketch" "Bina can see the stone holding the folded corner of the sketch.")}
    #(
      (Beat "bina-wishes" "hear-bina" bina.id
        "Bina holds a pencil behind one ear. ‘I wanted a small picture for my window,’ she says. ‘Mel offered me this drawing, and Lia and Enzo started telling me about the afternoon it was made.’ She smiles at the fallen sheet. ‘I don't need every minute. Give me one part I can see, and tell me what makes it worth keeping.’"
        "Bina wants one visible part of the afternoon for her window."
        :pattern "hear what ?thing wants")

      (Beat "steady-sketch" "steady-sketch" mel.id
        "You catch the edge of the sheet before the breeze can send it into the road. Mel holds out a shallow tray they brought with the drawing. Together you lay the sheet face down on it. The tray rests on the paving, away from the curb. ‘Thanks,’ Mel says quietly. Their gloves stay in their hand; they haven't used them on the paper now."
        "You and Mel moved the sketch from the paving to the tray."
        :reveal #(#(sketch tray))
        :pattern "steady the sketch with ?thing")

      (Beat "turn-sketch" "turn-sketch" sketch
        "You turn the sheet over on the tray. A small red glove shape sits at one edge of Mel's drawing; a corner has a hard little fold. There are dark rubbed lines near it and a pale place where the paper has been covered. Enzo leans forward. Lia stands back to let Mel see. The breeze lifts the edge, then lets it fall."
        "You turned the drawing face up."
        :after #("steady-sketch")
        :pattern "turn over ?thing")

      (Beat "enzo-remembers" "hear-enzo" enzo.id
        "‘There!’ Enzo says, bright and quick. ‘I remember that corner. A stone held it down while Mel drew. I thought of it as soon as Bina asked.’ He puts a finger beside the fold without touching the paper. ‘I even told her the stone was there all afternoon.’ Mel opens their mouth, but Enzo is still looking at the corner."
        "Enzo said he thought the stone held the paper all afternoon."
        :after #("turn-sketch")
        :pattern "hear the stone story from ?thing")

      (Beat "lia-remembers" "hear-lia" lia.id
        "Lia shakes her head. ‘I remember a red glove holding it. The wind was sharp, and I was glad we had it.’ She speaks softly, but she is sure enough to point at the red shape. ‘It was my glove, wasn't it? I told Bina it kept the page in place the whole time.’ Mel looks down at the pair in their hand."
        "Lia said she thought her glove held the paper throughout."
        :after #("turn-sketch")
        :pattern "hear the glove story from ?thing")

      (Beat "mel-remembers" "hear-mel" mel.id
        "‘They were mine,’ Mel says. ‘Your hands were in your pockets, Lia.’ Lia blinks, then looks at Mel's gloves. Mel goes on: ‘I used them first. One slipped when the wind came. Enzo found the stone, and I folded the corner around it.’ Enzo's smile disappears. ‘So I was late with my stone.’ Mel nods. ‘Just a little late.’"
        "Mel corrected Lia about the gloves and placed the stone after the slip."
        :after #("enzo-remembers" "lia-remembers")
        :pattern "hear what ?thing remembers")

      (Beat "trace-crease" "trace-crease" sketch
        "You follow the fold with a finger, stopping at the dark rub on its edge. Mel shows you the little red shape they drew before the paper slipped. ‘I rubbed the fold when the stone was in it,’ they say. The marks fit their account, though the page can't tell you which came first. Mel can tell you; they watched both."
        "You found a red shape and a rubbed fold in Mel's sketch."
        :after #("mel-remembers")
        :pattern "trace the crease on ?thing")

      (Beat "find-stone" "find-stone" mel.id
        "Mel reaches into a deep pocket and brings out a small, flat stone. ‘I kept it because it made that good dark rub,’ they say. They set it on the tray beside the sketch, not on the folded corner. Enzo looks from the stone to the red drawing. ‘I remembered finding it,’ he says. ‘I missed what happened before.’"
        "Mel placed the stone beside the sketch on the tray."
        :after #("trace-crease")
        :reveal #(#(stone tray))
        :pattern "ask ?thing for the stone")

      (Beat "offer-parts" "offer-parts" bina.id
        "Bina bends close, pencil now in her hand. ‘The red shape would be good in my window,’ she says. ‘So would that little fold with the stone in it.’ She wants to hear one part clearly, rather than guess at the whole afternoon from the marks. You can choose the gloves before they slipped, or the stone that caught the corner afterward."
        "Bina offered two parts of the afternoon to show."
        :after #("find-stone")
        :pattern "consider the picture with ?thing")

      (Beat "choose-gloves" "choose-gloves" bina.id
        "You choose to tell Bina about the gloves holding the page before the wind took them. ‘The red will be easy to see,’ she says. Mel opens their hand to show the pair, but keeps hold of them for now. The stone is still beside the drawing. Bina waits for you to show her the part you have chosen, not just name it."
        "You chose the first part, while the gloves still held the paper."
        :after #("offer-parts")
        :group "picture-choice"
        :pattern "choose the red part with ?thing")

      (Beat "show-gloves" "show-gloves" mel.id
        "You ask Mel to show Bina the gloves beside the drawing. Mel lays their own pair on the tray, clear of the red shape on the page. The wool is soft and plain, with gray trim; in the light it is close to the color Mel used. Bina brings her pencil down to the edge of her own paper and makes a short red mark."
        "Mel placed their gloves on the tray beside the sketch."
        :after #("choose-gloves")
        :reveal #(#(gloves.id tray))
        :pattern "invite ?thing to show the gloves")

      (Beat "tell-gloves" "tell-gloves" bina.id
        "‘They held the paper first,’ you tell Bina, pointing to Mel's drawing. ‘Then the wind made one slip.’ Bina draws a red shape at the edge of her page, with a line for the paper beneath it. Lia watches. ‘I made that part last too long when I told it,’ she says. Bina leaves a little space beside the glove in her picture."
        "You told Bina that the gloves held the paper before the slip."
        :after #("show-gloves")
        :pattern "tell the red part to ?thing")

      (Beat "red-shape" "red-shape" sketch
        "You point out the red shape on Mel's page and the real pair beside it. Bina compares them without touching either. ‘I don't have to draw every stitch,’ she says. She gives her shape a rounded end and a gray edge, then lets Mel see. Mel smiles. ‘That's enough to make me think of them, even without my hands in them.’"
        "Bina used Mel's drawing and gloves for her red shape."
        :after #("tell-gloves")
        :pattern "show the red shape on ?thing")

      (Beat "gloves-end" "finish-gloves" bina.id
        "Bina lifts her drawing toward the light. The red shape stands at the edge of the page, with room for the paper beneath it. ‘I'll put this in the window,’ she says. Mel's gloves remain on the tray beside the sketch; Mel stands close to them. Enzo grins at the small red shape. ‘Now I can see the bit I missed.’"
        "Bina chose a red shape; Mel's gloves remain on the tray."
        :after #("red-shape")
        :pattern "finish the red picture with ?thing")

      (Beat "choose-stone" "choose-stone" bina.id
        "You choose to tell Bina about the stone catching the folded corner after the gloves slipped. ‘A small stone can do a big job,’ she says, and holds her pencil ready. Mel still has their gloves. The stone lies beside the drawing, not on it. Enzo watches the corner with a finger in the air, waiting for Mel to decide how to show it."
        "You chose the later part, when the stone caught the corner."
        :after #("offer-parts")
        :group "picture-choice"
        :pattern "choose the folded part with ?thing")

      (Beat "set-stone" "set-stone" mel.id
        "You ask Mel to show Bina how the stone held the corner. Mel keeps their gloves in one hand and places the stone on the folded part of the sketch with the other. The paper settles against the tray. Bina crouches to see the low edge. ‘I would have drawn the stone round,’ she says. ‘It's much flatter than I thought.’"
        "Mel placed the stone on the folded corner of the sketch."
        :after #("choose-stone")
        :reveal #(#(stone sketch))
        :pattern "invite ?thing to set the stone")

      (Beat "tell-stone" "tell-stone" bina.id
        "‘The gloves slipped first,’ you tell Bina. ‘Then Enzo found the stone, and Mel folded the paper around it.’ Enzo nods. ‘I did find it, but I didn't start the afternoon with it in my hand.’ Bina makes a low, flat shape at the corner of her page. She leaves a red line near it, where the gloves had been."
        "You told Bina how the stone caught the corner after the slip."
        :after #("set-stone")
        :pattern "tell the folded part to ?thing")

      (Beat "fold-shape" "fold-shape" sketch
        "You point to the dark rub beside the stone and the pale place inside the fold. Bina tips her head to see both. ‘The pale bit makes the edge show,’ she says, and leaves that place white in her drawing. Mel watches without moving the stone. Lia offers Bina a closer view; Bina steps nearer and adds one short dark line."
        "Bina used the rubbed fold and stone for her picture."
        :after #("tell-stone")
        :pattern "show the folded corner of ?thing")

      (Beat "stone-end" "finish-stone" bina.id
        "Bina lifts her drawing toward the light. The low stone and the white edge of the fold are easy to pick out. ‘I'll put this in the window,’ she says. The real stone stays on Mel's sketch, and Mel still holds their gloves. Enzo looks at Bina's corner. ‘I like that you left the red line in,’ he says."
        "Bina chose the folded corner; the stone remains on the sketch."
        :after #("fold-shape")
        :pattern "finish the folded picture with ?thing")

      (Beat "enzo-error" "discuss-error" enzo.id
        "Enzo rubs his chin. ‘I was so pleased to find that stone that I made it the start of the story. I can still see myself picking it up.’ He smiles at Mel. ‘You saw the glove slip while I was looking for something heavy.’ He doesn't ask anyone to forget his mistake. ‘Next time, I'll ask what happened before I arrived.’"
        "Enzo explained how his memory left out the earlier slip."
        :after #("mel-remembers")
        :pattern "discuss the missed moment with ?thing")

      (Beat "mel-gloves" "hear-gloves" mel.id
        "Mel says they brought their gloves out because the morning air felt cold. ‘I know they're mine even when I'm not wearing them,’ they say, with a quick smile at Lia. The pair is red wool with gray trim. Mel says they can show the gloves if they wish, and they would rather decide for themselves where the pair goes."
        "Mel described their gloves and kept the decision about moving them."
        :after #("mel-remembers")
        :pattern "hear about the pair from ?thing")

      (Beat "lia-memory" "discuss-memory" lia.id
        "Lia looks at the red shape and laughs softly. ‘My hands were cold too, so I remember I wanted gloves. I seem to have given myself Mel's pair in my head.’ She turns to Mel. ‘You were right to stop me.’ Mel says the afternoon was windy enough for everyone to be busy. Lia still wants Bina to enjoy the drawing."
        "Lia accepted Mel's correction about whose gloves they were."
        :after #("mel-remembers")
        :pattern "discuss the red memory with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mel.id street.id lia.id street.id enzo.id street.id bina.id street.id}
    :props {gloves.id mel.id
            paving street.id tray street.id sketch paving stone None}
    :local {
      paving (Entity "feature" "the paving" #("paving")
               "A clear piece of paving beside the public path.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray with room for a sheet of paper.")
      sketch (Entity "feature" "the sketch" #("sketch" "drawing" "paper")
               "Mel's sheet of drawing paper has a small folded corner.")
      stone (Entity "feature" "the flat stone" #("stone")
              "A small, flat stone with a dark edge.")
    }
    :fixtures [gloves.id paving tray sketch stone]
    :open-holders {paving "on" tray "on" sketch "on"}
    :aliases {mel.id #("mel") lia.id #("lia") enzo.id #("enzo")
              bina.id #("bina") gloves.id #("gloves")}
    :answers {
      "where are mels gloves" gloves-place
      "where is the sketch" sketch-place
      "where is the stone" stone-place
      "which side of the sketch is up" sketch-side
      "what happened that afternoon" afternoon
      "what does the sketch show" evidence
      "what did bina hear" bina-heard
    }
    :village v))

(setv common
  #("hear what bina wants"
    "where is the sketch"
    "which side of the sketch is up"
    "where are mels gloves"
    "where is the stone"
    "what happened that afternoon"
    "what does the sketch show"
    "what did bina hear"
    "steady the sketch with mel"
    "where is the sketch"
    "which side of the sketch is up"
    "turn over sketch"
    "which side of the sketch is up"
    "what does the sketch show"
    "hear the stone story from enzo"
    "hear the glove story from lia"
    "what happened that afternoon"
    "hear what mel remembers"
    "what happened that afternoon"
    "trace the crease on sketch"
    "what does the sketch show"
    "where is the stone"
    "ask mel for the stone"
    "where is the stone"
    "what does the sketch show"
    "consider the picture with bina"))

(setv red-route
  #("what did bina hear"
    "where are mels gloves"
    "choose the red part with bina"
    "what did bina hear"
    "where are mels gloves"
    "invite mel to show the gloves"
    "where are mels gloves"
    "what did bina hear"
    "tell the red part to bina"
    "what did bina hear"
    "show the red shape on sketch"
    "finish the red picture with bina"))

(setv fold-route
  #("what did bina hear"
    "where is the stone"
    "choose the folded part with bina"
    "what did bina hear"
    "where is the stone"
    "invite mel to set the stone"
    "where is the stone"
    "where are mels gloves"
    "what did bina hear"
    "tell the folded part to bina"
    "what did bina hear"
    "show the folded corner of sketch"
    "finish the folded picture with bina"))

(setv walkthroughs
  {"gloves-end" (+ common red-route)
   "stone-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"gloves-end"
   (+ common
      #("discuss the missed moment with enzo"
        "hear about the pair from mel"
        "discuss the red memory with lia")
      red-route)
   "stone-end"
   (+ common
      #("discuss the red memory with lia"
        "hear about the pair from mel"
        "discuss the missed moment with enzo")
      fold-route)})
