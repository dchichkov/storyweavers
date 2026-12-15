"Two places for Mina's gloves, and a drawing that remembers one of them."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mina-dari-gloves")
      mina (v.fact "mina-dari")
      kit (v.fact "kit-vale")
      nora (v.fact "nora-vale")
      home (v.fact "six-alder-close")
      bed (v.fact "bed-three")
      street (v.fact "alder-close"))

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") mina.id)
             (gloves.allowed? "shift" mina.id)))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (= (get nora.fields "pronouns") "she")))
(assert (and (= (get bed.fields "access") "public")
             (= (bed.one "street") street.id)))
(assert (and (= (get home.fields "access") "family")
             (= (gloves.one "kept-at") home.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("mina-dari-gloves" "mina-dari" "kit-vale" "nora-vale"
                    "six-alder-close" "bed-three" "alder-close")
      mat "glove-memory-mat"
      ledge "glove-memory-ledge"
      board "glove-memory-board"
      tray "glove-memory-tray"
      drawing "glove-memory-drawing")

(defn glove-place [w] (at-item w gloves.id))
(defn drawing-place [w] (at-item w drawing))

(defn mina-memory [w]
  (if (in "mina-remembers" w.story)
    "Mina remembers setting the gloves on the wooden edge of Garden Bed Three. She remembers that part clearly, but not exactly when they fell."
    "Mina hasn't told you what she remembers of the afternoon yet."))

(defn kit-memory [w]
  (cond
    (in "compare-times" w.story)
      "Kit remembers the gloves on the gravel. The drawing has made him think that his memory may come after Mina's, rather than instead of it."
    (in "kit-remembers" w.story)
      "Kit remembers the gloves on the gravel and thinks Mina is wrong about the wooden edge."
    True "Kit hasn't told you his memory of the afternoon yet."))

(defn drawing-evidence [w]
  (cond
    (in "compare-times" w.story)
      "Kit's drawing shows the gloves on the wooden edge. Kit says he drew it before he heard the gloves fall; it doesn't show where they went afterward."
    (in "trace-corner" w.story)
      "The corner of Kit's drawing shows the gloves on the wooden edge. The picture alone doesn't tell you what happened afterward."
    (in "show-drawing" w.story)
      "Kit has shown his drawing. There is a small tan shape in one corner."
    True "Kit hasn't shown his drawing yet."))

(defn nora-account [w]
  (cond
    (in "choose-edge" w.story)
      "You told Nora about the gloves on the wooden edge. You chose that part because Kit's drawing shows it."
    (in "choose-fall" w.story)
      "You told Nora about the gloves falling onto the gravel. You chose that part because Kit remembers hearing the fall."
    (in "weigh-stories" w.story)
      "Nora has heard that the two memories may belong to different moments. She is waiting for you to choose a part to show her."
    True "Nora hasn't heard the two memories compared yet."))

(defn next-place [w]
  (cond
    (in "edge-gloves" w.story)
      "Mina has set the gloves on the tray."
    (in "fall-gloves" w.story)
      "Mina has set the gloves back on the cloth."
    (in "choose-edge" w.story)
      "Mina has agreed to set the gloves on the tray, but she hasn't moved them there yet."
    (in "choose-fall" w.story)
      "Mina has agreed to set the gloves on the cloth, but she hasn't moved them there yet."
    (in "lift-gloves" w.story)
      "Mina picked up the gloves. No new place has been chosen for them."
    True "The gloves fell onto the cloth; Mina hasn't picked them up yet."))

(setv story-type
  (connected-story
    "The Corner of Kit's Drawing"
    street.id
    "A tan glove lands on a cloth with a soft thump, and the other glove follows. Mina catches her breath. She brought her wool gloves out from home, but a gust has taken them from her hands. Kit points at the cloth. ‘Just like the garden!’ Mina says, ‘No, it wasn't like that at all.’ Nora, passing on Alder Close, stops beside them."
    "Help Mina and Kit compare their memories, then choose which part to show Nora."
    {"edge-end" #("edge-shown"
                  "The drawing and the gloves remain out where Nora can see the part you chose.")
     "fall-end" #("fall-told"
                  "The gloves remain on the cloth, and Kit keeps his drawing for another day.")}
    #(
      (Beat "notice-gloves" "notice-gloves" mina.id
        "Mina crouches beside the cloth without touching the gloves yet. ‘I had them both,’ she says, looking at the two tan shapes. ‘Kit says they fell on the gravel at the garden. I remember putting them on the wooden edge.’ Kit folds his arms. ‘I heard them fall.’ Nora looks from one friend to the other. ‘Perhaps you can show me what each of you means.’"
        "Mina and Kit disagree about an afternoon at the garden."
        :pattern "notice the gloves with ?thing")

      (Beat "lift-gloves" "lift-gloves" mina.id
        "You ask Mina if she wants to pick up her gloves. ‘Yes, before the wind has another go.’ She lifts the pair from the cloth and holds them together. Their wool is dry, and the gray trim shows against her sleeve. Kit reaches toward the cloth, then stops. ‘I wasn't going to take them,’ he says. ‘I just wanted to show where they landed.’"
        "Mina lifted her gloves from the cloth and holds them."
        :after #("notice-gloves")
        :reveal #(#(gloves.id mina.id))
        :pattern "ask ?thing to lift the gloves")

      (Beat "mina-remembers" "mina-remembers" mina.id
        "‘I put them on the wooden edge of Garden Bed Three,’ Mina says. Her voice is quiet, but she points as if the edge is right in front of her. ‘I wanted my hands free. Kit was drawing, and I didn't want wool in his picture.’ She frowns at Kit. ‘You keep saying gravel as if I never put them on the wood at all.’"
        "Mina remembers placing the gloves on the bed's wooden edge."
        :after #("lift-gloves")
        :pattern "hear the edge from ?thing")

      (Beat "kit-remembers" "kit-remembers" kit.id
        "Kit taps his boot against the paving. ‘I heard a little thump and looked down. Both gloves were on the gravel beside the bed.’ He is sure of the sound, and he wants Mina to stop saying he made it up. Nora asks whether he saw them on the wood first. ‘I don't think so,’ he says, though his hands are already opening in doubt."
        "Kit remembers finding the gloves on the gravel."
        :after #("mina-remembers")
        :pattern "hear the fall from ?thing")

      (Beat "show-drawing" "show-drawing" kit.id
        "Kit pulls a folded drawing from his pocket and opens it on the little ledge beside the street. ‘I was drawing the bed that afternoon,’ he says. The paper has a soft crease across it. There is a wooden edge, a few leaves, and a small tan shape in a corner. Mina leans close. ‘You drew more than I thought you did.’"
        "Kit placed his drawing on the ledge."
        :after #("kit-remembers")
        :reveal #(#(drawing ledge))
        :pattern "ask ?thing to show the drawing")

      (Beat "trace-corner" "trace-corner" drawing
        "You trace the corner of the drawing with a finger, without covering the pencil lines. Two little tan shapes sit across the wooden edge. One gray line runs along each. Mina gives a quick smile. ‘Those are my gloves.’ Kit bends close enough for his shadow to cross the paper. ‘I remember making the gray lines. I didn't remember drawing the gloves at all.’"
        "The drawing shows the gloves on the wooden edge."
        :after #("show-drawing")
        :pattern "trace the corner on ?thing")

      (Beat "compare-times" "compare-times" kit.id
        "‘I drew the gray lines before the thump,’ Kit says slowly. ‘Then I looked down and saw the gloves on the gravel.’ Mina blinks. ‘So they could have been on the wood first and fallen afterward.’ Kit nods, looking a little cross with himself. He had taken the last thing he saw for the whole afternoon. The drawing doesn't show how the gloves fell."
        "Kit placed his memory of the fall after making the drawing."
        :after #("trace-corner")
        :pattern "compare the times with ?thing")

      (Beat "weigh-stories" "weigh-stories" nora.id
        "Nora studies the drawing, then looks at the cloth. ‘I can see why you both held on to your own bit,’ she says. ‘Which part would you like me to see?’ You could show her the gloves on the edge, with the drawing beside them, or show her the fall Kit remembers. Mina offers her gloves for either display; she will place them herself."
        "Nora asked which part of the afternoon to show."
        :after #("compare-times")
        :pattern "weigh the two parts with ?thing")

      (Beat "wool-detail" "wool-detail" mina.id
        "Mina rubs a thumb against her sleeve. ‘They're wool. I like the gray trim best, even though it's only a little bit.’ She says she brought the gloves outside herself because her hands were cold. At home they have a hook. ‘I know where they belong,’ she adds, with a quick smile at the cloth. ‘That doesn't mean they always stay there.’"
        "Mina described her wool gloves and their hook at home."
        :after #("lift-gloves")
        :pattern "ask ?thing about the wool")

      (Beat "sound-detail" "sound-detail" kit.id
        "Kit remembers looking down at the gravel and seeing both gloves together. ‘I thought that meant they'd been there all the time. I was too quick to think that.’ He pauses. ‘But I did hear them fall. I don't want to lose that part just because the drawing shows the wood.’ He asks Mina if she remembers the sound. She shakes her head."
        "Kit described the sound and the limit of what he saw."
        :after #("kit-remembers")
        :pattern "ask ?thing about the sound")

      (Beat "nora-detail" "nora-detail" nora.id
        "‘A drawing can hold still for you,’ Nora says. ‘A memory doesn't have to stand in one place so neatly.’ She points to the clear space on the board and the cloth below. Either could help her see a different part of the afternoon. ‘I'd like a part that you can explain, not one you have to pretend you saw yourself.’"
        "Nora explained why she wants a part the visitor can explain."
        :after #("weigh-stories")
        :pattern "ask ?thing about showing")

      (Beat "picture-detail" "picture-detail" mina.id
        "‘I didn't know Kit had drawn my gloves,’ Mina says. ‘I thought he was only drawing the leaves.’ She remembers him sitting close to the bed, with his head bent over the paper. ‘He asked me not to stand in his light. I was trying to help.’ Her smile returns. ‘I can still like my memory of the wood, even if the gloves fell later.’"
        "Mina recalled Kit drawing beside the bed."
        :after #("trace-corner")
        :pattern "ask ?thing about the picture")

      (Beat "gravel-detail" "gravel-detail" kit.id
        "Kit remembers looking down at the gravel and seeing both gloves together. ‘I thought that meant they'd been there all the time. I was too quick to think that.’ He pauses. ‘But I did hear them fall. I don't want to lose that part just because the drawing shows the wood.’ He asks Mina if she remembers the sound. She shakes her head."
        "Kit distinguished the fall he remembers from his earlier guess."
        :after #("compare-times")
        :pattern "ask ?thing about the gravel")

      (Beat "listen-detail" "listen-detail" nora.id
        "Nora says she is glad Kit and Mina let each other finish. ‘I nearly asked which one was right before I'd heard either story.’ She gives Kit a sideways smile. ‘A bookkeeper can make a mistake by adding too soon.’ Kit laughs, then makes the little thump sound against his palm again. Nora listens this time without offering an answer."
        "Nora admitted she nearly decided before listening."
        :after #("weigh-stories")
        :pattern "ask ?thing about listening")

      (Beat "choose-edge" "choose-edge" nora.id
        "You tell Nora you want to show her the gloves on the wooden edge. The drawing gives her something to see as well as a story to hear. Mina points to the tray as a stand for the edge. ‘I'll set them there,’ she says. The gloves are still in her hands; the drawing is still on the ledge. Kit finds a clear place on the board."
        "You chose to show Nora the edge; nothing moved yet."
        :after #("weigh-stories") :group "glove-memory-choice"
        :pattern "tell the edge to ?thing")

      (Beat "edge-gloves" "edge-gloves" mina.id
        "Mina sets both gloves side by side on the tray. She turns the gray trim toward Nora, as Kit drew it. ‘Not exactly the garden,’ she says, ‘but it was a wooden edge about like this.’ Nora bends to see. The gloves stay on the tray when Mina lets go, and Mina keeps one hand nearby until the last little movement has stopped."
        "Mina placed the gloves on the tray."
        :after #("choose-edge")
        :reveal #(#(gloves.id tray))
        :pattern "ask ?thing to set the edge")

      (Beat "edge-picture" "edge-picture" drawing
        "You lift the drawing from the ledge and slide it onto the board, where Nora can see it beside the tray. Kit holds one corner while you smooth the crease. ‘There,’ he says. ‘That's the line I made before I heard the thump.’ The little gray marks in the picture face the gray trim on the real gloves. Mina grins at the match."
        "You moved Kit's drawing from the ledge to the board."
        :after #("edge-gloves")
        :reveal #(#(drawing board))
        :pattern "slide the picture onto ?thing")

      (Beat "edge-end" "edge-end" nora.id
        "Nora points first to the picture and then to the gloves on the tray. ‘I can see the part Mina remembered,’ she says. Kit adds, ‘And after I drew that, I heard them fall.’ Nora nods at him without moving the drawing. Mina leaves her gloves on the tray for the moment, and Kit steps back so Nora can have a clear view."
        "Nora saw the edge shown by the drawing and the gloves."
        :after #("edge-picture")
        :pattern "finish the edge with ?thing")

      (Beat "choose-fall" "choose-fall" nora.id
        "You tell Nora you want to show her the fall Kit remembers. It is less tidy than the picture of gloves on wood, but it gives Kit's sound and his look at the gravel a place in the story. Mina points to the cloth. ‘I'll set them there again.’ The gloves are still in her hands, and Kit's drawing is still on the ledge."
        "You chose to tell Nora about the fall; nothing moved yet."
        :after #("weigh-stories") :group "glove-memory-choice"
        :pattern "tell the fall to ?thing")

      (Beat "fall-gloves" "fall-gloves" mina.id
        "Mina lowers the gloves onto the cloth, close together but not quite straight. ‘The gravel was lower than the wood,’ she says, ‘like the cloth is lower than the tray.’ She doesn't drop them this time. Kit makes his soft thump against his palm, and Nora looks down. The cloth keeps the wool clear of the paving while she sees the place he means."
        "Mina placed the gloves on the cloth."
        :after #("choose-fall")
        :reveal #(#(gloves.id mat))
        :pattern "ask ?thing to set the fall")

      (Beat "fall-picture" "fall-picture" drawing
        "You lift the drawing from the ledge and hand it back to Kit. ‘Keep this part too,’ you say. He folds it along its old crease and holds it carefully. With the board clear, Nora can look down at the gloves without mistaking the picture for the fall. Kit likes the picture, but he likes having room to make his thump sound even more."
        "You returned the drawing to Kit."
        :after #("fall-gloves")
        :reveal #(#(drawing kit.id))
        :pattern "return the picture with ?thing")

      (Beat "fall-end" "fall-end" nora.id
        "Kit makes the soft thump once more. Nora looks at the gloves on the cloth and says, ‘Now I can picture what made you look down.’ Mina adds that they had been on the wooden edge first; the drawing showed that. ‘Both bits fit,’ Kit says. He holds his folded drawing while Nora looks at the low place a little longer."
        "Nora heard about the fall and saw the gloves in a low place."
        :after #("fall-picture")
        :pattern "finish the fall with ?thing")
      )
    :rooms [street.id bed.id home.id]
    :closed [home.id]
    :cast {mina.id street.id kit.id street.id nora.id street.id}
    :props {gloves.id mat mat street.id ledge street.id board street.id
            tray street.id drawing kit.id}
    :local {mat (Entity "feature" "the cloth" #("cloth")
                  "A clean cloth lies flat beside the public path.")
            ledge (Entity "feature" "the little ledge" #("ledge")
                    "A low ledge beside the path has room for a sheet of paper.")
            board (Entity "feature" "the board" #("board")
                    "A flat board beside the ledge has room to show a drawing.")
            tray (Entity "feature" "the tray" #("tray")
                   "A shallow wooden tray stands beside the board.")
            drawing (Entity "feature" "the drawing" #("drawing" "picture")
                      "Kit's drawing shows a garden bed, a few leaves, and two small tan shapes at one edge.")}
    :fixtures [gloves.id mat ledge board tray drawing]
    :open-holders {mat "on" ledge "on" board "on" tray "on"}
    :aliases {mina.id #("mina") kit.id #("kit") nora.id #("nora")
              gloves.id #("gloves")}
    :answers {"where are minas gloves" glove-place
              "where is kits drawing" drawing-place
              "what does mina remember" mina-memory
              "what does kit remember" kit-memory
              "what does the drawing show" drawing-evidence
              "what did nora hear" nora-account
              "where will the gloves rest" next-place}
    :village v))

(setv common
  #("notice the gloves with mina"
    "ask mina to lift the gloves"
    "hear the edge from mina"
    "hear the fall from kit"
    "ask kit to show the drawing"
    "trace the corner on drawing"
    "compare the times with kit"
    "weigh the two parts with nora"))

(setv edge-route
  #("tell the edge to nora"
    "ask mina to set the edge"
    "slide the picture onto drawing"
    "finish the edge with nora")
  fall-route
  #("tell the fall to nora"
    "ask mina to set the fall"
    "return the picture with drawing"
    "finish the fall with nora")
  optional-commands
  #("ask mina about the wool"
    "ask kit about the sound"
    "ask nora about showing"
    "ask mina about the picture"
    "ask kit about the gravel"
    "ask nora about listening"))

(setv walkthroughs
  {"edge-end" (+ common edge-route)
   "fall-end" (+ common fall-route)}
  optional-walkthroughs
  {"edge-end" (+ common optional-commands edge-route)
   "fall-end" (+ common optional-commands fall-route)})
