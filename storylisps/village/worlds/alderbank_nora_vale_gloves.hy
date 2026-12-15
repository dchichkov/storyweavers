"Kit's gray bundle sends a rumor along Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "nora-vale-gloves")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      salim (v.fact "salim-dari")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      rail "glove-rumor-rail"
      tray "glove-rumor-tray"
      cloth "glove-rumor-cloth"
      curb "glove-rumor-curb")

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "form") "pair")))
(assert (and (= (gloves.one "owner") nora.id)
             (gloves.allowed? "shift" nora.id)))
(assert (and (= (gloves.one "kept-at") home.id)
             (= (get home.fields "access") "family")))
(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (= (get salim.fields "pronouns") "he")))
(assert (and (= (lane.attribute "access") "open")
             (in "alder-close" (lane.targets "joins"))
             (in salim.id (nora.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("nora-vale-gloves" "nora-vale" "kit-vale"
                     "salim-dari" "four-wren-lane" "wren-lane"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn kit-memory [w]
  (if (in "hear-kit" w.story)
    "Kit saw a gray shape by Salim's hand from across the lane. He thought it was Nora's gloves; he didn't see it close up."
    "Kit has said Salim took Nora's gloves, but he hasn't yet explained what he saw."))

(defn salim-account [w]
  (if (in "hear-salim" w.story)
    "Salim said he had a gray cloth in his pocket and had not borrowed Nora's gloves. Kit saw him with something gray earlier; Salim didn't know what Kit could make out."
    "Salim hasn't yet given his account of the gray shape."))

(defn prediction [w]
  (cond
    (in "guess-same" w.story) "You predicted that the gray shape could be Nora's gloves."
    (in "guess-separate" w.story) "You predicted that the gray shape was something separate from Nora's gloves."
    True "You haven't made a prediction about the gray shape."))

(defn comparison [w]
  (if (or (in "compare-tray" w.story) (in "compare-hand" w.story))
    "The gray shape Salim showed you was one cloth with a cut corner and a red thread. Nora showed you a separate pair of gray wool gloves."
    "The cloth and Nora's gloves haven't yet been shown together for comparison."))

(defn nora-account [w]
  (cond
    (or (in "fetch-tray" w.story) (in "fetch-hand" w.story))
      "Nora said she last saw her gloves on the hook at home. She has since brought the pair outside."
    (in "hear-nora" w.story)
      "Nora said she last saw her gloves on the hook at home. She hasn't yet gone to bring them out."
    True "Nora hasn't yet said when she last saw her gloves."))

(setv story-type
  (connected-story
    "Kit's Gray Shape" lane.id
    "A gray shape darts past Kit's hand as he points across Wren Lane. ‘Salim took Mum's gloves,’ he tells you, loud enough for Salim to hear. Salim stops beside a low rail, and Nora turns at the sound of her name. A little tray rests on the rail. The lane smells of grass and warm wood; Kit's face is suddenly as bright as his voice."
    "Find out what Kit could see, make a prediction, and help the three neighbors compare the gray things."
    {"tray-end" #("gloves-on-tray" "Nora's gloves remain on the tray. Salim has his cloth back.")
     "hand-end" #("gloves-with-nora" "Nora keeps her gloves in her pocket. Salim's cloth rests on the tray.")}
    #(
      (Beat "hear-kit" "hear-kit" kit.id
        "Kit draws a line in the air with one finger. ‘I was over there. Salim had something gray by his hand, and Mum's gloves are gray. I thought he had taken them.’ He looks at Salim, then at the ground. ‘I didn't see fingers on the thing. I couldn't get close enough.’ He wants Salim to know he wasn't trying to make trouble."
        "Kit described the distant gray shape and his guess."
        :pattern "hear the rumor from ?thing")

      (Beat "hear-salim" "hear-salim" salim.id
        "Salim pats his coat pocket. ‘I had a gray cloth with me. I use it to wipe my hands when I work.’ His voice is warm, but he keeps his hand over the pocket. ‘I haven't borrowed Nora's gloves. I didn't know Kit was watching me, and I can't say what he could see from the other side of the lane.’"
        "Salim identified his cloth and said he didn't borrow the gloves."
        :after #("hear-kit")
        :pattern "ask ?thing about the gray shape")

      (Beat "hear-nora" "hear-nora" nora.id
        "Nora holds up her bare hands. ‘My pair is small and gray, and the wool keeps my hands warm. I last saw them on our hook before I came out.’ She glances toward home. ‘That's what I remember, not what I can see now. I can go and get them if you want to compare them with Salim's cloth.’"
        "Nora recalled seeing her gloves on the hook earlier."
        :after #("hear-kit")
        :pattern "ask ?thing when she saw the gloves")

      (Beat "view-distance" "view-distance" curb
        "You stand at the curb where Kit points and look toward the rail. A hand at the rail is easy to see; a small gray thing beside it is much less clear. Kit comes to stand beside you. ‘It was about this far,’ he says. He can show you where he stood, but the shape he saw earlier is no longer in that position."
        "You checked the distance from Kit's earlier position."
        :after #("hear-kit")
        :pattern "check the distance from ?thing")

      (Beat "make-plan" "make-plan" nora.id
        "Nora sets the little tray flat on the rail. ‘Let's make a guess before I fetch anything,’ she says. ‘If you think Salim had my gloves, I'll lay my pair on the tray for a close look. If you think he had something else, I'll hold my pair up beside it. Either way, Salim can show his cloth, and Kit can look from here.’"
        "Nora proposed two ways to compare the things."
        :after #("hear-salim" "hear-nora")
        :pattern "settle a test with ?thing")

      (Beat "guess-same" "guess-same" kit.id
        "You tell Kit that you think the gray shape could have been Nora's gloves. He gives a quick nod, then stops himself. ‘That's what I thought. But I only saw gray, not the whole thing.’ Nora points to the empty tray. She will bring her pair out and lay it there after Salim shows his cloth. Nothing has been moved for the comparison yet."
        "You predicted the shape could have been Nora's gloves."
        :after #("make-plan") :group "gray-prediction"
        :pattern "predict the gloves with ?thing")

      (Beat "guess-separate" "guess-separate" kit.id
        "You tell Kit that you think the gray shape was something other than Nora's gloves. He folds his arms, thinking about that. ‘Then I made a very big guess from a little bit of gray.’ Nora says she will hold her pair up beside Salim's cloth so everyone can see. The cloth is still in Salim's pocket, and she hasn't fetched her gloves yet."
        "You predicted the shape was separate from Nora's gloves."
        :after #("make-plan") :group "gray-prediction"
        :pattern "predict another thing with ?thing")

      (Beat "show-tray-cloth" "show-tray-cloth" salim.id
        "Salim takes the gray cloth from his pocket and unfolds it on the rail beside the tray. One corner is cut square, and a red thread runs near the edge. ‘There. I had this in my hand when I crossed the lane,’ he says. Kit leans forward but doesn't touch it. Nora starts toward her door, leaving the empty tray where it is."
        "Salim placed his cloth on the rail."
        :after #("guess-same")
        :reveal #(#(cloth rail))
        :pattern "unfold the cloth with ?thing")

      (Beat "show-hand-cloth" "show-hand-cloth" salim.id
        "Salim takes the gray cloth from his pocket and spreads it on the rail. A red thread crosses one edge, and a corner has been cut square. ‘This is what was in my hand,’ he says. Kit bends close, then looks back toward the curb. Nora turns toward home to fetch her pair; for now the cloth is the only gray thing on the rail."
        "Salim placed his cloth on the rail."
        :after #("guess-separate")
        :reveal #(#(cloth rail))
        :pattern "show the cloth with ?thing")

      (Beat "fetch-tray" "fetch-tray" nora.id
        "Nora goes home and returns with her small wool gloves. She lays the pair on the tray, separate from the cloth on the rail. ‘They were on the hook where I remembered them,’ she says. Kit reaches out, then rests his hand on the edge of the tray instead. From here he can see both gray things without guessing at their shape."
        "Nora brought her gloves out and placed them on the tray."
        :after #("show-tray-cloth")
        :reveal #(#(gloves.id tray))
        :pattern "fetch the tray pair with ?thing")

      (Beat "fetch-hand" "fetch-hand" nora.id
        "Nora goes home and comes back with her small wool gloves. ‘They were on the hook,’ she says. She holds the pair up beside Salim's cloth, then folds them into her coat pocket while Kit moves closer. Salim leaves the cloth on the rail. Kit can ask Nora to show the pair again; he can't see them inside her pocket."
        "Nora brought her gloves out and put them in her pocket."
        :after #("show-hand-cloth")
        :reveal #(#(gloves.id nora.id))
        :pattern "fetch the held pair with ?thing")

      (Beat "compare-tray" "compare-tray" kit.id
        "You point from the gloves on the tray to the cloth on the rail. Kit follows your finger. ‘Two gloves, one cloth. I was wrong,’ he says. Nora turns one glove so he can see its rounded end, while Salim shows him the cut corner of the cloth. Your prediction doesn't fit what is here: Salim's cloth and Nora's pair are separate things."
        "Kit compared the separate cloth and pair; the glove prediction was wrong."
        :after #("fetch-tray")
        :pattern "compare the pair with ?thing")

      (Beat "compare-hand" "compare-hand" kit.id
        "Nora takes her gloves from her pocket and holds them beside the cloth. Kit counts softly. ‘One cloth, two gloves. You were right; they aren't the same thing.’ He points out the red thread on the cloth, and Nora shows him the rounded ends of her pair. She folds the gloves back into her pocket; the cloth stays on the rail."
        "Kit compared the separate cloth and pair; the other thing prediction was right."
        :after #("fetch-hand")
        :pattern "compare the held pair with ?thing")

      (Beat "return-cloth" "return-cloth" salim.id
        "At your request, Salim folds the cloth along its red thread and slips it back into his pocket. ‘I can use it again,’ he says, giving Kit a small smile. The gloves stay on Nora's tray, their gray wool clear against the wood. Kit looks from the tray to Salim's pocket. He can no longer see the cloth, but he remembers its cut corner."
        "Salim returned the cloth to his pocket."
        :after #("compare-tray")
        :reveal #(#(cloth salim.id))
        :pattern "ask ?thing to pocket the cloth")

      (Beat "lay-cloth" "lay-cloth" cloth
        "Salim says you may move his cloth. You lift it from the rail and lay it flat on the tray, with the red thread showing. He touches the cut corner. ‘That's the one I had,’ he says. Nora keeps her gloves in her pocket. Kit now has a close view of the cloth without the pair beside it, and points out the thread himself."
        "You moved Salim's cloth from the rail to the tray."
        :after #("compare-hand")
        :reveal #(#(cloth tray))
        :pattern "lay ?thing on the tray")

      (Beat "tray-end" "tray-finish" kit.id
        "Kit calls after Salim, ‘I said you took Mum's gloves. I'm sorry. I saw something gray and thought it was her pair.’ Salim accepts the apology. Nora leaves the gloves on the tray for a moment and puts one bare hand over Kit's. ‘You can tell me when you're not sure,’ she says. Kit looks again at the two rounded ends."
        "Kit corrected his claim; Nora left her gloves on the tray."
        :after #("return-cloth")
        :pattern "correct the glove claim with ?thing")

      (Beat "hand-end" "hand-finish" kit.id
        "Kit tells Salim, ‘I said you took Mum's gloves, but I saw your cloth. I'm sorry.’ Salim gives him a nod. Nora keeps her gloves in her pocket and lets Kit point out the red thread on the cloth on the tray. ‘I can see that now,’ Kit says. ‘From the curb, I just saw gray.’ Salim smiles at him."
        "Kit corrected his claim; Nora kept her gloves in her pocket."
        :after #("lay-cloth")
        :pattern "correct the gray claim with ?thing")

      (Beat "kit-voice" "kit-voice" kit.id
        "Kit speaks more quietly now. ‘I wanted Mum to have her gloves if her hands got cold. I thought telling you fast would help.’ He picks at his sleeve. ‘I didn't ask Salim first. I only saw his hand and a gray bit beside it.’ He looks toward Salim, waiting to see whether his neighbor will still listen to him."
        "Kit explained why he repeated his guess."
        :after #("hear-kit")
        :pattern "ask ?thing why he spoke")

      (Beat "salim-work" "salim-work" salim.id
        "Salim rubs a thumb along his palm. ‘I had been working with wood, and I wanted a cloth for the dust. Gray doesn't show every mark.’ He gives a little laugh. ‘That isn't much help if someone is trying to tell it from a gray glove at a distance.’ He wants Kit to know that asking him would have been all right."
        "Salim explained why he had a gray cloth."
        :after #("hear-salim")
        :pattern "ask ?thing about his work cloth")

      (Beat "nora-warmth" "nora-warmth" nora.id
        "Nora curls her fingers against the air. ‘The gloves are wool, and I like them when my hands are cold. I keep them on the hook at home so I can find them before I go out.’ She smiles at Kit. ‘You were thinking of my hands. Next time, ask me what I know as well as telling me what you think.’"
        "Nora explained why she values the gloves."
        :after #("hear-nora")
        :pattern "ask ?thing about warm hands")

      (Beat "kit-distance" "kit-distance" kit.id
        "Kit holds his thumb up at arm's length. ‘From my side of the lane, the gray bit was smaller than this. I couldn't see a seam or a thread.’ He lowers his hand. ‘I did see Salim, though. That part wasn't a guess.’ He wants you to keep the part he saw separate from the part he added."
        "Kit separated his sighting of Salim from his guess about the shape."
        :after #("make-plan")
        :pattern "ask ?thing about the distant view")
     )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {nora.id lane.id kit.id lane.id salim.id lane.id}
    :props {gloves.id home.id rail lane.id tray rail cloth salim.id curb lane.id}
    :local {rail (Entity "feature" "the low rail" #("rail")
                   "A low wooden rail beside the lane.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A small wooden tray with room for a pair of gloves.")
            cloth (Entity "feature" "the gray cloth" #("cloth")
                    "A gray cloth with a cut corner and a red thread near one edge.")
            curb (Entity "feature" "the curb" #("curb")
                   "The curb across the lane from the low rail.")}
    :fixtures [gloves.id rail tray cloth curb]
    :open-holders {rail "on" tray "on"}
    :aliases {nora.id #("nora") kit.id #("kit") salim.id #("salim")
              gloves.id #("gloves" "noras gloves")}
    :answers {"where are noras gloves" glove-place
              "where is the cloth" cloth-place
              "what did kit see" kit-memory
              "what did salim say" salim-account
              "what did nora remember" nora-account
              "what did i predict" prediction
              "what did the comparison show" comparison}
    :village v))

(setv common
  #("hear the rumor from kit"
    "what did kit see"
    "ask salim about the gray shape"
    "ask nora when she saw the gloves"
    "where are noras gloves"
    "where is the cloth"
    "what did the comparison show"
    "settle a test with nora"))

(setv walkthroughs
  {"tray-end"
   (+ common
      #("predict the gloves with kit"
        "what did i predict"
        "where is the cloth"
        "unfold the cloth with salim"
        "where is the cloth"
        "where are noras gloves"
        "fetch the tray pair with nora"
        "where are noras gloves"
        "what did the comparison show"
        "compare the pair with kit"
        "what did the comparison show"
        "where is the cloth"
        "ask salim to pocket the cloth"
        "where is the cloth"
        "correct the glove claim with kit"))
   "hand-end"
   (+ common
      #("predict another thing with kit"
        "what did i predict"
        "where is the cloth"
        "show the cloth with salim"
        "where is the cloth"
        "where are noras gloves"
        "fetch the held pair with nora"
        "where are noras gloves"
        "what did the comparison show"
        "compare the held pair with kit"
        "what did the comparison show"
        "where is the cloth"
        "lay gray cloth on the tray"
        "where is the cloth"
        "correct the gray claim with kit"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ #("hear the rumor from kit"
        "check the distance from curb"
        "ask kit why he spoke"
        "ask salim about the gray shape"
        "ask salim about his work cloth"
        "ask nora when she saw the gloves"
        "ask nora about warm hands"
        "settle a test with nora"
        "ask kit about the distant view")
      #("predict the gloves with kit"
        "unfold the cloth with salim"
        "fetch the tray pair with nora"
        "compare the pair with kit"
        "ask salim to pocket the cloth"
        "correct the glove claim with kit"))
   "hand-end"
   (+ #("hear the rumor from kit"
        "check the distance from curb"
        "ask salim about the gray shape"
        "ask nora when she saw the gloves"
        "settle a test with nora"
        "predict another thing with kit"
        "show the cloth with salim"
        "fetch the held pair with nora"
        "compare the held pair with kit"
        "ask kit why he spoke"
        "ask salim about his work cloth"
        "ask nora about warm hands"
        "ask kit about the distant view"
        "lay gray cloth on the tray"
        "correct the gray claim with kit")
      #())})
