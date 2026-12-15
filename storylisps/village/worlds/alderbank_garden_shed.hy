(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shed (v.fact "alderbank-garden-shed")
      street (v.fact "alder-close")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      nora (v.fact "nora-vale")
      window (v.fact "tool-window")
      bed (v.fact "bed-three"))

(assert (= (get shed.fields "access") "staff"))
(assert (shed.allowed? "unlock" salim.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get nora.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (and (= (get window.fields "setting") "outside")
             (= (get bed.fields "setting") "outside")
             (= (shed.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("alderbank-garden-shed" "alder-close" "salim-dari"
                     "mina-dari" "nora-vale" "tool-window" "bed-three")
      counter "shed-surprise-counter"
      board "shed-surprise-board"
      cloth "shed-surprise-cloth"
      sheet "shed-surprise-sheet"
      pavement "shed-surprise-pavement"
      ledge "shed-surprise-ledge"
      stone "shed-surprise-stone"
      box "shed-surprise-box"
      lid "shed-surprise-lid")

(defn sheet-place [w]
  (if (not (in "slip" w.story))
    "The folded sheet is under the cloth on the board."
    (at-item w sheet)))

(defn cloth-place [w]
  (at-item w cloth))

(defn stone-place [w]
  (at-item w stone))

(defn lid-place [w]
  (at-item w lid))

(defn mina-plan [w]
  (cond
    (in "box-end" w.story)
    "Mina's folded picture is in the closed box. Nora can open it when Mina is ready."
    (in "ledge-end" w.story)
    "Mina's folded picture is on the ledge under a stone. Nora has not opened it."
    (in "listen" w.story)
    "Mina wants Nora to get her picture as a surprise. She wants help with the folded sheet without showing the inside yet."
    True
    "Mina has something she wants to tell you quietly."))

(defn nora-knowledge [w]
  (cond
    (in "measure" w.story)
    "Nora knows the folded sheet is about one hand wide and two hands long. She has not seen the picture inside."
    (in "ask-nora" w.story)
    "Nora knows Mina wants help with a folded sheet, but she has not been told its size."
    True
    "Nora has not yet been asked to help with Mina's sheet."))

(defn accident [w]
  (if (in "slip" w.story)
    "Salim pulled the cloth, thinking the folded sheet would stay on the board. It slid onto the pavement instead."
    "Salim has not yet pulled the cloth."))

(defn chosen-place [w]
  (cond
    (in "close-box" w.story) "Mina chose the box, and its lid is closed over the sheet."
    (in "box-sheet" w.story) "Mina chose the box. The sheet is in it, and the lid is still beside it."
    (in "choose-box" w.story) "Mina chose the box, but the sheet has not been moved there yet."
    (in "weight-sheet" w.story) "Mina chose the ledge. The sheet is there under a stone."
    (in "ledge-sheet" w.story) "Mina chose the ledge. The sheet is there, without a weight on it yet."
    (in "choose-ledge" w.story) "Mina chose the ledge, but the sheet has not been moved there yet."
    True "Mina has not chosen a place for the sheet yet."))

(setv story-type
  (connected-story
    "Mina's Picture Under the Cloth"
    street.id
    "A cloth slips across a board at the Garden Tool Window. Something folded sticks out beneath it. Mina catches the cloth with one finger, but the board rocks and Salim puts out a hand. Nora is only a few paces away, looking for a way to help. ‘Don't open it!’ Mina says, rather louder than she meant to."
    "Help Mina keep her picture a surprise while Nora finds out enough to help."
    {"ledge-end" #("picture-on-ledge" "The folded picture waits on the dry ledge, held by the stone.")
     "box-end" #("picture-in-box" "The folded picture waits inside the closed box.")}
    #(
      (Beat "listen" "hear-mina" mina.id
        "Mina draws you close enough to whisper. ‘It's a picture for Nora. I want her to open it herself, later.’ She points at the folded sheet under the cloth, then at the board. ‘Dad said we could use the window counter for a moment. Please help me get it somewhere it won't fall, without showing her the inside.’"
        "Mina wants to keep her picture a surprise."
        :pattern "listen to ?thing quietly")

      (Beat "ready" "ready-cloth" salim.id
        "Salim holds the board steady. ‘I can pull the cloth away, and the paper should stay put,’ he says. Mina looks at the edge sticking out. ‘Should?’ Salim smiles, but his hand stays on the cloth. The counter is low enough for Mina to reach; the dry ledge by Bed Three is several paces away."
        "Salim plans to pull the cloth off the board."
        :after #("listen") :pattern "ask ?thing to free the cloth")

      (Beat "slip" "pull-cloth" salim.id
        "Salim draws the cloth toward him. The folded sheet catches on a corner, slides over the board and lands blank side up on the pavement. ‘Oh! I thought it would stay,’ he says. He drops the cloth beside the counter. Mina reaches out, then stops; the fold is still closed and Nora is looking toward the sound."
        "Salim's pull sent the sheet onto the pavement."
        :after #("ready")
        :reveal #(#(sheet pavement) #(cloth street.id))
        :pattern "watch ?thing pull the cloth")

      (Beat "ask-nora" "invite-nora" nora.id
        "Nora comes a little closer but keeps her hands at her sides. ‘I heard the paper fall. Do you want me to fetch it?’ Mina shakes her head. ‘Not yet, please. It's for you.’ Nora looks surprised. ‘Then tell me what I can do without looking. I don't need to know what's inside.’"
        "Nora offers help without asking to see the picture."
        :after #("slip") :pattern "invite ?thing to help")

      (Beat "measure" "show-size" mina.id
        "You hold your hands apart above the pavement without touching the sheet. Mina checks the space and nods. ‘One hand across, two hands along, when it's folded.’ Nora makes the same shape with her hands. ‘That tells me which places are big enough,’ she says. The blank side remains up; nobody opens the fold."
        "Nora learned the size of the folded sheet."
        :after #("ask-nora") :pattern "show ?thing the space between your hands")

      (Beat "compare" "compare-places" mina.id
        "Mina looks from the dry ledge to an empty box on the counter. The ledge is several paces away, and the sheet could sit there under a small stone. The box is close, with a lid beside it. Nora offers to keep watch while you and Mina move the paper. ‘Which place do you want?’ you ask."
        "Mina has two places to consider."
        :after #("measure") :pattern "compare the places with ?thing")

      (Beat "secret" "hear-secret" mina.id
        "Mina keeps her voice low. ‘It's a picture I made for Nora. I folded it with the drawing inside because I want to see her face when she opens it.’ She rubs a finger along her sleeve. ‘She can know how big it is. She just can't see the drawing yet.’ She gives you a quick smile."
        "Mina explained what she wants to keep secret."
        :after #("listen") :pattern "ask ?thing about the surprise")

      (Beat "nora-space" "hear-space" nora.id
        "‘A size is useful,’ Nora says. She makes a small space between her hands, then a larger one. ‘I can tell whether a place will hold something without knowing what the thing says or shows.’ She glances toward Mina and lowers her voice. ‘I'll let her decide when she wants me to look inside.’"
        "Nora explained the information she needs."
        :after #("ask-nora") :pattern "ask ?thing what would help")

      (Beat "salim-slip" "recall-slip" salim.id
        "Salim looks at the board. ‘I pulled the cloth as if there was nothing resting against it. I should have looked at that corner first.’ He shows you the place where he saw the paper catch. ‘I saw the fold stay shut when it fell. I didn't see the drawing, and I won't guess what Mina made.’"
        "Salim recalled how the paper caught on the cloth."
        :after #("slip") :pattern "ask ?thing how it caught")

      (Beat "shed-talk" "hear-shed" salim.id
        "Salim taps the wooden wall beside the window. ‘I look after the shed. The counter is here outside, so we can use it without going through the door.’ He looks toward the low tin roof. ‘There's enough room for the board and the box, but that doesn't make the edge any farther away.’"
        "Salim described the shed and its outside counter."
        :after #("listen") :pattern "ask ?thing about the shed")

      (Beat "picture-talk" "hear-picture" mina.id
        "‘I drew it myself,’ Mina says. ‘There are little bits Nora will have to come close to see. I don't want to tell her which bits, because then she'll know where to look first.’ She presses her lips together to stop a smile. ‘I can wait a little longer, as long as the paper stays folded.’"
        "Mina described how she hopes Nora will look at her picture."
        :after #("listen") :pattern "ask ?thing about her picture")

      (Beat "watch-talk" "hear-watch" nora.id
        "Nora points to her own eyes and then away from the folded paper. ‘I can watch the path and tell you if anyone is coming close. I can also wait until Mina asks me to look.’ She smiles at Mina. ‘You don't have to tell me what you drew just because I'm curious.’"
        "Nora offered to watch the path without opening the paper."
        :after #("ask-nora") :pattern "ask ?thing about watching")

      (Beat "choose-ledge" "choose-ledge" mina.id
        "Mina points toward the dry ledge by Bed Three. ‘There. I can give it to Nora from there when I'm ready.’ Salim looks at the small stone near the pavement and nods. The ledge is not within reach from the window; someone will have to carry the folded sheet the few paces over to it."
        "Mina chose the dry ledge; the sheet has not moved."
        :after #("compare") :group "picture-place"
        :pattern "choose the ledge with ?thing")

      (Beat "ledge-sheet" "carry-to-ledge" mina.id
        "You lift the folded sheet by its edges, keeping the blank side up. Mina walks beside you to the dry ledge, and you lay the sheet down there. Nora stays near the window and watches the path instead of the paper. ‘It's a good fit,’ Mina says, holding her hands over the ledge without touching the fold."
        "The visitor carried the folded sheet to the ledge."
        :after #("choose-ledge")
        :reveal #(#(sheet ledge))
        :pattern "carry the sheet to the ledge with ?thing")

      (Beat "weight-sheet" "weight-paper" salim.id
        "Salim brings the small stone from beside the pavement and sets it on the corner of the folded sheet. It holds the paper against the ledge without covering the fold. Mina leans close and gently nudges the stone. ‘There,’ she says. ‘I can lift it off when I want Nora to open the picture.’"
        "Salim placed the stone on the sheet at the ledge."
        :after #("ledge-sheet")
        :reveal #(#(stone ledge))
        :pattern "ask ?thing to weight the sheet")

      (Beat "ledge-signal" "signal-ledge" nora.id
        "You tell Nora the sheet has reached the ledge and that a stone is holding it down. She gives a small wave from the window. ‘Shall I come over?’ Mina calls, ‘In a minute!’ Nora turns back toward the path. Salim stays near the ledge while Mina considers where she wants Nora to stand."
        "Nora knows the sheet is on the ledge."
        :after #("weight-sheet") :pattern "signal to ?thing about the ledge")

      (Beat "ledge-end" "finish-ledge" mina.id
        "Mina stands beside the ledge and calls Nora over, but puts a hand up before Nora reaches for the paper. ‘Not quite yet. Stand here first.’ Nora follows her directions, trying not to smile too much. The folded sheet stays under the stone. Mina takes a breath, ready to give Nora the picture in her own time."
        "Mina is ready to give Nora the picture from the ledge."
        :after #("ledge-signal") :pattern "leave the picture ready with ?thing")

      (Beat "choose-box" "choose-box" mina.id
        "Mina points to the empty box on the counter. ‘That one. Nora can lift the lid when I say so.’ She checks the space with the shape of her hands. The box is close to the pavement, but the sheet is still where it fell. Salim moves his hands away so you have room to reach it."
        "Mina chose the box; the sheet has not moved."
        :after #("compare") :group "picture-place"
        :pattern "choose the box with ?thing")

      (Beat "box-sheet" "place-in-box" mina.id
        "You pick up the folded sheet by its edges and set it inside the empty box. Mina peers at the blank side from the end of the counter. The lid is still beside the box, so she can see that the fold is closed. ‘It fits,’ she says. Nora watches the path, leaving Mina to check the paper."
        "The visitor placed the folded sheet in the open box."
        :after #("choose-box")
        :reveal #(#(sheet box))
        :pattern "place the sheet in the box with ?thing")

      (Beat "close-box" "cover-box" salim.id
        "Salim picks up the lid and holds it over the box. Mina checks once more that no paper sticks over the edge. ‘All clear,’ she says. He lowers the lid, and the folded sheet disappears beneath it. Mina taps the top with one finger. ‘Now she can open the box without me having to hold it shut.’"
        "Salim covered the box with its lid."
        :after #("box-sheet")
        :reveal #(#(lid box))
        :pattern "ask ?thing to cover the box")

      (Beat "box-signal" "signal-box" nora.id
        "You tell Nora that Mina's folded sheet is in a closed box on the counter. Nora comes close enough to see the lid but doesn't touch it. ‘A box I can open myself?’ she asks. Mina nods. ‘When I say.’ Nora folds her hands and looks up at the tin roof instead."
        "Nora knows the closed box is ready on the counter."
        :after #("close-box") :pattern "signal to ?thing about the box")

      (Beat "box-end" "finish-box" mina.id
        "Mina stands beside Nora at the counter. ‘Put your hands here,’ she says, showing her the sides of the lid without lifting it. Nora does as she asks. Salim steps back from the window, and Mina takes a breath. The picture remains inside the closed box, ready for Nora to open when Mina gives the word."
        "Mina is ready to let Nora open the box."
        :after #("box-signal") :pattern "leave the box ready with ?thing")
      )
    :rooms [street.id shed.id]
    :closed [shed.id]
    :cast {salim.id street.id mina.id street.id nora.id street.id}
    :props {counter street.id board counter cloth board sheet board
            pavement street.id ledge street.id stone pavement
            box counter lid counter}
    :local {
      counter (Entity "feature" "the window counter" #("counter")
        "A low counter outside the Garden Tool Window.")
      board (Entity "feature" "the small board" #("board")
        "A small board resting on the window counter.")
      cloth (Entity "feature" "the soft cloth" #("cloth")
        "A soft cloth, big enough to cover the board.")
      sheet (Entity "feature" "the folded sheet" #("sheet" "paper")
        "A folded sheet of paper, with its blank side outward.")
      pavement (Entity "feature" "the clear pavement" #("pavement")
        "A clear patch of pavement beside the window.")
      ledge (Entity "feature" "the dry ledge" #("ledge")
        "A dry ledge by Garden Bed Three, several paces from the window.")
      stone (Entity "feature" "the small stone" #("stone")
        "A small, smooth stone.")
      box (Entity "feature" "the paper box" #("box")
        "A box large enough for the folded sheet.")
      lid (Entity "feature" "the box lid" #("lid")
        "A lid that fits the paper box.")}
    :fixtures [counter board cloth sheet pavement ledge stone box lid]
    :open-holders {counter "on" board "on" pavement "on" ledge "on" box "in"}
    :holder-covers {board cloth box lid}
    :aliases {salim.id #("salim") mina.id #("mina") nora.id #("nora")}
    :answers {
      "where is the folded sheet" sheet-place
      "where is the cloth" cloth-place
      "where is the stone" stone-place
      "where is the lid" lid-place
      "what does mina want" mina-plan
      "what does nora know" nora-knowledge
      "what happened to the paper" accident
      "which place did mina choose" chosen-place}
    :village v))

(setv common
  #("listen to mina quietly"
    "what does mina want"
    "ask salim to free the cloth"
    "where is the folded sheet"
    "where is the cloth"
    "watch salim pull the cloth"
    "where is the folded sheet"
    "where is the cloth"
    "invite nora to help"
    "what does nora know"
    "show mina the space between your hands"
    "what does nora know"
    "compare the places with mina"))

(setv ledge-route
  #("choose the ledge with mina"
    "which place did mina choose"
    "where is the folded sheet"
    "carry the sheet to the ledge with mina"
    "where is the folded sheet"
    "where is the stone"
    "ask salim to weight the sheet"
    "where is the stone"
    "signal to nora about the ledge"
    "leave the picture ready with mina"))

(setv box-route
  #("choose the box with mina"
    "which place did mina choose"
    "where is the folded sheet"
    "place the sheet in the box with mina"
    "where is the folded sheet"
    "where is the lid"
    "ask salim to cover the box"
    "where is the lid"
    "signal to nora about the box"
    "leave the box ready with mina"))

(setv walkthroughs
  {"ledge-end" (+ common ledge-route)
   "box-end" (+ common box-route)})

(setv optional-common
  #("ask mina about the surprise"
    "ask nora what would help"
    "ask salim how it caught"
    "ask salim about the shed"
    "ask mina about her picture"
    "ask nora about watching"
    "what happened to the paper"))

(setv optional-walkthroughs
  {"ledge-end" (+ common optional-common ledge-route)
   "box-end" (+ common optional-common box-route)})
