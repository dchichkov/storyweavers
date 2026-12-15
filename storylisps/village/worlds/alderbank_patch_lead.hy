"One board, two errands, and a bell on Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "alderbank-patch-lead")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      patch (v.fact "alderbank-patch")
      mara (v.fact "mara-venn")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      crate "patch-bell-crate"
      board "patch-bell-board"
      drawing "patch-bell-drawing"
      wet "patch-bell-wet-patch"
      ledge "patch-bell-ledge"
      puddle "patch-bell-puddle"
      far-side "patch-bell-far-side")

(assert (and (= (lead.one "owner") salim.id)
             (= (lead.one "used-with") patch.id)))
(assert (and (= (lead.attribute "base") "nylon")
             (lead.allowed? "shift" salim.id)))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")
             (= (get patch.fields "pronouns") "it")))

(setv entry-room street.id
      anchor-facts #("alderbank-patch-lead" "salim-dari" "mina-dari"
                     "alderbank-patch" "mara-venn" "six-alder-close"
                     "alder-close"))

(defn board-place [w]
  (at-item w board))

(defn drawing-place [w]
  (at-item w drawing))

(defn lead-place [w]
  (at-item w lead.id))

(defn chosen-errand [w]
  (cond
    (in "choose-drawing" w.story)
      "You chose to use the board for Mina's drawing before the bell."
    (in "choose-walk" w.story)
      "You chose to use the board for Patch's walk before the bell."
    True
      "You haven't chosen an errand for the board yet."))

(defn patch-progress [w]
  (cond
    (in "cross-puddle" w.story)
      "Patch crossed the puddle with Salim and took a few paces along the street."
    (in "span-puddle" w.story)
      "The board is across the puddle. Patch hasn't crossed it yet."
    (in "notice-puddle" w.story)
      "Patch stopped at the puddle. Salim hasn't taken it across."
    True
      "Salim and Patch haven't tried the puddle yet."))

(defn bell-progress [w]
  (cond
    (in "drawing-end" w.story)
      "The bell rang after Mara received the drawing. Patch's walk must wait."
    (in "walk-end" w.story)
      "The bell rang after Patch's short walk. Mara left without the drawing."
    True
      "The bell hasn't rung yet."))

(defn drawing-trouble [w]
  (cond
    (in "rescue-drawing" w.story)
      "The rain washed part of the drawing before Mina lifted it. She wants to draw it again."
    (in "lift-drawing" w.story)
      "Mina's drawing fell onto a wet patch, but you lifted it onto the board."
    (in "try-wall" w.story)
      "Mina tried the crate instead of the wall. The wind blew her drawing onto a wet patch."
    True
      "Mina is holding her drawing, and the wind is catching its edge."))

(setv story-type
  (connected-story
    "Patch and the Board Before the Bell"
    street.id
    "A gust snaps Mina's drawing against her coat. At her feet, Patch stops with one paw in the air: a puddle has spread across the path. Salim has brought Patch outside on its green lead, and Mara is waiting for Mina's drawing for the bakehouse window. A narrow board rests on a crate. The bell will soon call Salim and Mara to work."
    "Help them decide which errand can use the board before the bell."

    {"drawing-end" #("drawing-before-bell"
                     "Mara goes toward the bakehouse with the drawing on the board. Patch's walk will have to wait.")
     "walk-end" #("walk-before-bell"
                  "Mara goes toward the bakehouse without the drawing. Patch has had its short walk.")}

    #((Beat "try-wall" "try-wall" mina.id
       "You suggest pressing the drawing against the wall. Mina shakes her head. ‘The wind comes along there. The crate will be better.’ She lays the paper on the crate, sure its sides will shelter it. A gust lifts one corner and sends the drawing onto a wet patch. Mina looks at the dark edge. ‘Oh. I was wrong about the crate.’"
       "Mina's test sent the drawing onto the wet patch."
       :reveal #(#(drawing wet))
       :pattern "try the wall with ?thing")

      (Beat "notice-puddle" "notice-puddle" salim.id
       "Salim starts to lead Patch along the street, but the small dog stops at the puddle. It sniffs the water and backs a step. Salim stops too, keeping the lead in his own hand. ‘There was a dry way through earlier,’ he says. He studies the board on the crate. It might make a narrow crossing, if someone lays it down."
       "Patch stopped at the puddle."
       :after #("try-wall")
       :pattern "watch the puddle with ?thing")

      (Beat "hear-bell-plan" "hear-bell-plan" mara.id
       "Mara holds out her hands for a moment, then lets them fall. ‘I want Mina's picture in the bakehouse window. I can't carry wet paper flat in my hands all the way there.’ She can take it on the board, but she must leave when the bell rings. Salim has work then too; if Patch's walk waits, it waits until later."
       "Mara and Salim explained what must wait after the bell."
       :after #("notice-puddle")
       :pattern "ask ?thing about the bell")

      (Beat "test-board" "test-board" salim.id
       "You press the board with Salim while it rests on the crate. It is light enough for you to lift, and wide enough for Patch's small feet. Mina holds her hands apart to show how she could spread the drawing on it. Salim looks from the puddle to the paper. ‘One board,’ he says. ‘We haven't time to use it both ways before the bell.’"
       "The board could serve either errand."
       :after #("hear-bell-plan")
       :pattern "test the board with ?thing")

      (Beat "choose-drawing" "choose-drawing" mina.id
       "You choose to use the board for the drawing. Mina lets out a breath. ‘I thought Mara would have to go without it.’ Salim nods, although Patch is still looking at the puddle. He can take the dog out later. Nothing has been lifted yet: the board remains on the crate, and the wet drawing remains where it fell."
       "The drawing was chosen; the board has not moved."
       :after #("test-board")
       :group "board-choice"
       :pattern "choose the drawing with ?thing")

      (Beat "set-drawing-board" "set-drawing-board" mina.id
       "You lift the board from the crate and set it on a dry ledge beside Mina. She steadies one end while you lower the other. The ledge keeps the board above the wet paving, and there is room to spread the paper without folding it. The drawing is still on the wet patch; Mina points to the corner you can lift first."
       "You moved the board from the crate to the dry ledge."
       :after #("choose-drawing")
       :reveal #(#(board ledge))
       :pattern "set the board on the ledge with ?thing")

      (Beat "lift-drawing" "lift-drawing" mina.id
       "You lift the drawing by the corner Mina points out. She guides the other edge, and together you spread it on the board. A dark wet line runs along one side, but her picture of Patch is still there: a black back, white front, and a very long tail. Mina smiles. ‘That tail was the part I wanted Mara to see.’"
       "You and Mina moved the drawing onto the board."
       :after #("set-drawing-board")
       :reveal #(#(drawing board))
       :pattern "lift the drawing with ?thing")

      (Beat "hand-drawing" "hand-drawing" mara.id
       "You lift the board by its ends and offer it to Mara. She takes it level, with the drawing still spread on top. ‘I can carry it like this,’ she says. Mina points out the long tail once more, and Mara bends to see it. The board is in Mara's hands now; it is no longer available for the crossing."
       "Mara took the board with the drawing on it."
       :after #("lift-drawing")
       :reveal #(#(board mara.id))
       :pattern "hand the board to ?thing")

      (Beat "drawing-end" "drawing-end" salim.id
       "The bell rings as Mara turns toward the bakehouse. Salim watches Patch sniff the near edge of the puddle. ‘Later, then,’ he says, and gives the dog room to turn back beside him. Mina waves to Mara, who carries the board level. Salim keeps hold of the green lead; the puddle is still between Patch and the rest of its walk."
       "Mara left with the drawing; Patch's walk waits."
       :after #("hand-drawing")
       :reveal #(#(mara.id None))
       :pattern "hear the bell with ?thing")

      (Beat "choose-walk" "choose-walk" salim.id
       "You choose to use the board for Patch's walk. Salim smiles at the dog. ‘Let's see if it wants to cross.’ Mina looks at her wet drawing and presses her lips together. Mara says she can wait until the bell, though she cannot promise the paper will stay dry. The board remains on the crate; choosing has not moved it."
       "The walk was chosen; the board has not moved."
       :after #("test-board")
       :group "board-choice"
       :pattern "choose the walk with ?thing")

      (Beat "span-puddle" "span-puddle" salim.id
       "You lift the board from the crate and lay it across the narrow part of the puddle. Salim presses an end with his boot; the board stays level. Patch comes close enough to sniff the wood, then stands back. ‘No hurry,’ Salim says. The wet drawing is still on the paving, and the first fine drops of rain touch it."
       "You moved the board across the puddle."
       :after #("choose-walk")
       :reveal #(#(board puddle))
       :pattern "span the puddle with ?thing")

      (Beat "cross-puddle" "cross-puddle" salim.id
       "Salim walks beside the board and invites Patch forward. The dog puts one tan foot on the wood, then another, and trots across. Salim keeps the lead in his hand as they take a few paces along the street. Mina gives a small clap. ‘Its feet are still dry,’ she says. The board remains across the puddle behind Patch."
       "Patch crossed and walked a few paces with Salim."
       :after #("span-puddle")
       :reveal #(#(patch.id far-side))
       :pattern "invite patch across with ?thing")

      (Beat "rescue-drawing" "rescue-drawing" mina.id
       "Mina kneels at the wet patch. You hold one edge while she lifts the drawing. Rain has washed part of the black back into a gray blur. Mina turns it toward Mara, then pulls it close. ‘I want to make that bit again,’ she says. Mara agrees to wait for another picture rather than take the one Mina wants to mend."
       "Mina picked up the washed drawing and wants to draw it again."
       :after #("cross-puddle")
       :reveal #(#(drawing mina.id))
       :pattern "rescue the drawing with ?thing")

      (Beat "walk-end" "walk-end" salim.id
       "The bell rings. Mara gives Mina a quick wave and sets off toward the bakehouse without the picture. Salim looks back at Patch, standing on the far side of the puddle. ‘That was a short walk, but it was a walk,’ he says. Mina holds her wet drawing by its dry corner and studies the gray blur, already thinking where to begin again."
       "Mara left without the drawing after Patch's short walk."
       :after #("rescue-drawing")
       :reveal #(#(mara.id None))
       :pattern "finish the short walk with ?thing")

      (Beat "picture-wish" "picture-wish" mina.id
       "Mina describes the picture she made for Mara. ‘Patch is looking at the window, but I drew its tail first. The tail nearly didn't fit.’ She holds her hands wide, then laughs at how much wider she has made it in the air. She wanted the picture to be where people could see it while they waited for bread."
       "Mina described the picture and where she wanted it."
       :pattern "ask ?thing about the picture")

      (Beat "patch-voice" "patch-voice" salim.id
       "Salim watches Patch's ears. ‘It likes to stop and take things in,’ he says. ‘A few paces can take a while.’ He gives the green lead a little room in his hand. He would rather have a short walk with the dog than pull it along for a longer one. Patch turns its head toward his voice and then looks back along the street."
       "Salim described the kind of walk he wants for Patch."
       :pattern "ask ?thing about the walk")

      (Beat "window-wish" "window-wish" mara.id
       "Mara says the bakehouse window gets the soft morning light. ‘A picture there can make waiting for bread more interesting,’ she says. She traces a small square in the air with one finger. Mina corrects her: ‘It needs more room than that. The tail goes right across.’ Mara makes the square wider and gives Mina a firm nod."
       "Mara and Mina imagined the picture in the window."
       :pattern "ask ?thing about the window")

      (Beat "wind-story" "wind-story" mina.id
       "Mina looks toward the crate and remembers the gust. ‘I thought the sides were high enough. I didn't see the wind come over the top.’ She moves her hand above her head to show its path. Next time, she says, she wants to watch a loose corner before letting go. She does not say the wall would have been better."
       "Mina described what she missed about the wind."
       :after #("try-wall")
       :pattern "ask ?thing about the gust")

      (Beat "lead-story" "lead-story" salim.id
       "Salim shows you the green strap in his hand. The gray trim runs along its edge, and the nylon feels smooth where he lets you touch it. ‘It lives on the hook at home,’ he says. He brought it out for Patch and means to keep hold of it himself. Patch looks up at him when the strap shifts."
       "Salim described and kept hold of Patch's lead."
       :pattern "ask ?thing about the green lead")

      (Beat "mara-work" "mara-work" mara.id
       "Mara brushes a little flour from her sleeve. ‘At the bell I need to be at the bakehouse. I can't keep the bread waiting for a picture, no matter how good the tail is.’ She says it softly, and Mina makes a face at the thought of a loaf waiting at a window. Mara laughs. ‘All right. The people waiting for the bread.’"
       "Mara explained why she must leave at the bell."
       :after #("hear-bell-plan")
       :pattern "ask ?thing about the bread")

      (Beat "board-idea" "board-idea" salim.id
       "Salim holds his hands at the width of the board. ‘A carpenter is supposed to have an answer for a piece of wood,’ he says. ‘Today I had two, and they didn't fit together.’ He describes the flat face that could carry paper and the long edge that could reach across water. He smiles at Mina. ‘You saw both of them too.’"
       "Salim described the board's two possible uses."
       :after #("test-board")
       :pattern "ask ?thing about the board")

      (Beat "another-picture" "another-picture" mina.id
       "Mina says she has another idea for a picture as well. ‘Patch could be looking at a loaf this time. A very big loaf.’ Mara says she would like to see that one too. Mina adds a round shape in the air and puts two small ears beside it. ‘No, not a loaf with ears. Patch is behind it.’"
       "Mina imagined another picture for Mara."
       :pattern "ask ?thing about another picture"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {salim.id street.id
           mina.id street.id
           patch.id street.id
           mara.id street.id}
    :props {lead.id salim.id
            crate street.id
            board crate
            drawing mina.id
            wet street.id
            ledge street.id
            puddle street.id
            far-side street.id}
    :local {crate (Entity "feature" "the low crate" #("crate")
                          "A low wooden crate beside the path.")
            board (Entity "item" "the narrow board" #("board")
                          "A light wooden board with a flat face.")
            drawing (Entity "item" "Mina's drawing" #("drawing" "picture")
                            "Mina's paper drawing of Patch.")
            wet (Entity "feature" "the wet patch" #("wet patch")
                        "A wet patch on the paving beside the crate.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                          "A low, dry ledge with room for the board.")
            puddle (Entity "feature" "the puddle" #("puddle")
                           "Water spread across a narrow part of the path.")
            far-side (Entity "feature" "the far side" #("far side")
                             "The paving beyond the puddle.")}
    :fixtures [lead.id patch.id crate board drawing wet ledge puddle far-side]
    :open-holders {crate "on" wet "on" ledge "on" puddle "on"
                   far-side "on" board "on"}
    :aliases {salim.id #("salim")
              mina.id #("mina")
              patch.id #("patch")
              mara.id #("mara")
              lead.id #("lead")}
    :answers {"where is the board" board-place
              "where is the drawing" drawing-place
              "where is patchs lead" lead-place
              "which errand was chosen" chosen-errand
              "what has patch done" patch-progress
              "has the bell rung" bell-progress
              "what happened to the drawing" drawing-trouble}
    :village v))

(setv common
  #("try the wall with mina"
    "what happened to the drawing"
    "where is the drawing"
    "watch the puddle with salim"
    "ask mara about the bell"
    "test the board with salim"
    "where is the board"))

(setv drawing-route
  #("choose the drawing with mina"
    "where is the board"
    "where is the drawing"
    "set the board on the ledge with mina"
    "where is the board"
    "where is the drawing"
    "lift the drawing with mina"
    "where is the board"
    "where is the drawing"
    "hand the board to mara"
    "where is the board"
    "where is the drawing"
    "hear the bell with salim"))

(setv walk-route
  #("choose the walk with salim"
    "where is the board"
    "span the puddle with salim"
    "where is the board"
    "what has patch done"
    "invite patch across with salim"
    "what has patch done"
    "where is the drawing"
    "rescue the drawing with mina"
    "where is the drawing"
    "what happened to the drawing"
    "finish the short walk with salim"))

(setv walkthroughs
  {"drawing-end" (+ common drawing-route)
   "walk-end" (+ common walk-route)})

(setv optional-walkthroughs
  {"drawing-end"
   (+ common
      #("ask mina about the picture"
        "ask salim about the walk"
        "ask mara about the window"
        "ask mina about the gust"
        "ask salim about the green lead"
        "ask mara about the bread"
        "ask salim about the board"
        "ask mina about another picture")
      drawing-route)})
