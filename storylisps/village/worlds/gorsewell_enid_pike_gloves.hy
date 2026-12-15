"Enid's gloves and a rumor on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "enid-pike-gloves")
      enid (v.fact "enid-pike")
      jemal (v.fact "jemal-kade")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-31-well-steps")
      street (v.fact "well-steps")
      hut (v.fact "haw-garden-hut")
      scrap "pike-rumor-blue-scrap"
      tray "pike-rumor-tray"
      tote "pike-rumor-tote")

(assert (and (= (gloves.one "owner") enid.id)
             (= (gloves.attribute "base") "wool")
             (gloves.allowed? "shift" enid.id)))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")
             (= (gloves.one "kept-at") home.id)))
(assert (and (= (get enid.fields "pronouns") "she")
             (= (get jemal.fields "pronouns") "he")
             (= (get lou.fields "pronouns") "they")))
(assert (and (in jemal.id (enid.targets "neighbor"))
             (in lou.id (enid.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (hut.one "street") street.id)
             (in jemal.id (hut.targets "stewards"))))

(setv entry-room street.id
      anchor-facts #("enid-pike-gloves" "enid-pike" "jemal-kade"
                     "lou-hart" "gorsewell-31-well-steps" "well-steps"
                     "haw-garden-hut"))

(defn glove-place [w]
  (cond
    (in "tuck-gloves" w.story)
    "Enid put her gloves in her bag. The gloves are out of sight."
    (in "show-gloves" w.story)
    "Enid's gloves are on the tray, where the blue wool and gray trim can be seen."
    (in "fetch-gloves" w.story)
    "Enid has her gloves. They aren't on the tray."
    True
    "Enid's gloves are at 31 Well Steps. She hasn't brought them outside."))

(defn scrap-place [w]
  (cond
    (in "lend-scrap" w.story)
    "Lou has the blue scrap. It isn't on the tray now."
    (in "lift-scrap" w.story)
    "The blue scrap is on the tray."
    True
    "The blue scrap is on the paving beside the tray."))

(defn rumor-state [w]
  (cond
    (in "test-rumor" w.story)
    "Jemal knows he made a guess sound like a fact. The scrap doesn't establish that Enid lost a glove."
    (in "trace-words" w.story)
    "Jemal has said which part was his own guess; the blue scrap has not settled who it belongs to."
    (in "hear-lou" w.story)
    "Lou saw a blue shape and thought about whether it was a glove. Jemal repeated the idea as if it were certain."
    True
    "Jemal has said that Enid lost a glove. It isn't yet clear what he or Lou saw."))

(defn comparison-state [w]
  (cond
    (in "compare-edges" w.story)
    "Lou compared the visible scrap with Enid's gloves. The gloves have gray trim; the scrap has no trim or mark to settle where it came from."
    (in "test-rumor" w.story)
    "Enid showed her gloves for a moment. The scrap is blue, but that alone doesn't establish that it came from one of them."
    (in "fetch-gloves" w.story)
    "Enid has brought her gloves out, but nobody has compared them with the scrap yet."
    True
    "The gloves haven't been brought out for a comparison."))

(defn plan-state [w]
  (cond
    (in "open-end" w.story)
    "The gloves and scrap remain on the tray for the open comparison."
    (in "quiet-end" w.story)
    "Enid's gloves are in her bag and Lou has the scrap."
    (in "tuck-gloves" w.story)
    "Enid has tucked the gloves into her bag. Lou has the scrap."
    (in "lend-scrap" w.story)
    "Lou has the scrap; Enid hasn't tucked her gloves away yet."
    (in "show-gloves" w.story)
    "Enid has placed the gloves on the tray beside the scrap."
    (in "choose-open" w.story)
    "Enid chose an open comparison. She hasn't put the gloves on the tray yet."
    (in "choose-quiet" w.story)
    "Enid chose to put her gloves away. Neither object has moved as a result of that choice yet."
    (in "weigh-plans" w.story)
    "Enid can show the gloves on the tray or put them away while Lou holds the scrap."
    True
    "Enid hasn't chosen what to do with the gloves and scrap."))

(defn lou-memory [w]
  (if (in "hear-lou" w.story)
      "Lou saw a small blue shape on the paving before a cart passed. They thought it might be a glove, but couldn't see whose it was."
      "Lou hasn't yet explained what they saw."))

(setv story-type
  (connected-story
    "The Blue Scrap on Enid's Steps"
    street.id
    "‘Enid's lost a glove!’ Jemal calls across Well Steps. Lou turns so quickly that their satchel swings against their knee. Beside a shallow tray, a scrap of blue lies on the paving. Enid comes up the path with her bag and gives them a questioning look. ‘Lost which glove?’ she asks. Jemal opens his mouth, then looks at Lou."
    "Find out what Lou saw, what Jemal added, and what Enid wants done with her gloves."
    {"open-end" #("open-comparison" "The gloves and the scrap remain side by side on the tray.")
     "quiet-end" #("quiet-return" "Enid's gloves are in her bag, and Lou holds the scrap.")}

    #((Beat "suggest-hook" "suggest-hook" enid.id
       "You suggest checking the hook at Enid's home. She shakes her head. ‘I'd rather bring my gloves out myself. First, what made Jemal say that?’ Her voice is warm, but she doesn't move toward the door yet. Lou looks down at the little blue scrap. Jemal rubs his chin, suddenly less certain than his shout made him sound."
       "Enid declined the visitor's first idea and asked about the claim."
       :pattern "suggest checking the hook with ?thing")

      (Beat "hear-lou" "hear-lou" lou.id
       "‘I saw a blue bit on the paving,’ Lou says. ‘A cart passed, and I couldn't see it for a moment. I said it might be a glove. I didn't say I knew whose.’ They point toward the scrap beside the tray. ‘That may be what I saw, but I didn't get close enough to tell at the time.’"
       "Lou described a brief sighting and an uncertain guess."
       :after #("suggest-hook")
       :pattern "ask ?thing what they saw")

      (Beat "trace-words" "trace-words" jemal.id
       "Jemal gives a short, awkward laugh. ‘I heard “blue” and “glove” and thought of Enid. Then I called out as if I'd seen the whole thing.’ He hadn't seen a glove go missing, he admits. Enid folds her arms. ‘Well, that's a longer road than the one your shout took.’ Lou's mouth moves slightly, but they let him finish."
       "Jemal admitted that he turned a guess into a claim."
       :after #("hear-lou")
       :pattern "trace the words with ?thing")

      (Beat "lift-scrap" "lift-scrap" scrap
       "You lift the blue scrap from the paving and lay it on the shallow tray. It is a little piece of wool, with a ragged edge and no gray trim that you can see. Lou bends close without touching it. ‘I couldn't have made out an edge from where I stood,’ they say. The clear patch of paving is empty now."
       "The visitor moved the blue scrap from the paving to the tray."
       :after #("trace-words")
       :reveal #(#(scrap tray))
       :pattern "lift the ?thing")

      (Beat "fetch-gloves" "fetch-gloves" enid.id
       "Enid goes up her path and comes back with her gloves. She holds the small blue pair together in one hand; a little gray shows at the edge. ‘They were on my hook,’ she says. ‘I brought both out, but that doesn't tell us where this scrap came from.’ She keeps the gloves with her as Lou makes room beside the tray."
       "Enid brought her own gloves out from their hook."
       :after #("lift-scrap")
       :reveal #(#(gloves.id enid.id))
       :pattern "ask ?thing to bring out the gloves")

      (Beat "offer-view" "offer-view" lou.id
       "You invite Lou to look at the scrap on the tray rather than guess from the road. They lean in, then pull back. ‘Blue wool, yes. I can't see a name or a mark.’ Enid listens, holding her gloves close. Jemal starts to say that the color settles it, but Lou lifts a finger and he stops."
       "Lou looked closely at the scrap without claiming an owner."
       :after #("fetch-gloves")
       :pattern "offer a closer view to ?thing")

      (Beat "test-rumor" "test-rumor" jemal.id
       "Enid briefly holds her gloves up beside the tray. Jemal can see a pair, not a single glove, and the gray trim stands out against the blue. ‘I was wrong to say she'd lost one,’ he says. ‘The scrap might be from something else.’ Enid lowers her hand again. Lou nods; they still can't say where the scrap began."
       "Jemal corrected his claim after Enid showed the pair."
       :after #("offer-view")
       :pattern "test the rumor with ?thing")

      (Beat "weigh-plans" "weigh-plans" enid.id
       "Enid considers the tray. ‘I could set the gloves beside it for a longer look. Or I could put them in my bag, and Lou could hold the scrap while we think what to do with it.’ Lou likes the second idea; they don't want the small piece blowing away. Jemal wants a closer comparison. Enid asks you which plan to try."
       "Enid offered two ways to handle the gloves and scrap."
       :after #("test-rumor")
       :pattern "weigh the plans with ?thing")

      (Beat "choose-open" "choose-open" enid.id
       "You suggest a longer look on the tray. Enid agrees, though Lou puts a hand near the rim in case a breeze comes up. ‘All right,’ Enid says, ‘but a match in color won't be a name.’ Jemal steps to the side to give her room. She still has the gloves; she hasn't put them down yet."
       "Enid chose the open comparison without moving the gloves yet."
       :after #("weigh-plans")
       :group "pike-rumor-choice"
       :pattern "choose the open comparison with ?thing")

      (Beat "show-gloves" "show-gloves" enid.id
       "Enid lays her gloves on the tray beside the scrap, with the gray trim showing. The two gloves stay together, their rounded ends pointing toward the rim. Lou steadies the tray with one hand. In the soft light the blue is close, but the scrap's torn edge gives no neat place to match against a glove."
       "Enid placed her gloves on the tray beside the scrap."
       :after #("choose-open")
       :reveal #(#(gloves.id tray))
       :pattern "ask ?thing to set out the gloves")

      (Beat "compare-edges" "compare-edges" lou.id
       "Lou bends over the tray and follows the gray trim with a finger in the air. ‘That edge is clear. The scrap doesn't have it.’ Jemal peers from the other side. ‘So it isn't proof either way?’ ‘That's what I can see,’ Lou says. They don't pull at the scrap or turn the gloves over to make an edge fit."
       "Lou compared the visible edges without claiming a match."
       :after #("show-gloves")
       :pattern "compare the edges with ?thing")

      (Beat "open-end" "open-end" enid.id
       "Enid looks at the little pair and smiles. ‘I know where these are now. The scrap can wait here while we ask about it.’ Jemal offers to stay by the tray for a little while, and Lou shifts to give him room. Enid leaves the gloves beside the scrap for this look; nobody has found an owner for the loose piece."
       "The gloves and scrap stayed visible on the tray."
       :after #("compare-edges")
       :pattern "finish the open look with ?thing")

      (Beat "choose-quiet" "choose-quiet" enid.id
       "You suggest putting the gloves away and letting Lou hold the scrap. Enid nods. ‘I'd like my hands free, and I don't need my gloves on show.’ Jemal looks a little disappointed, then asks whether Lou will let him know if they find out more. The gloves are still with Enid, and the scrap is still on the tray."
       "Enid chose the quiet return without moving either object yet."
       :after #("weigh-plans")
       :group "pike-rumor-choice"
       :pattern "choose the quiet return with ?thing")

      (Beat "lend-scrap" "lend-scrap" lou.id
       "You lift the scrap from the tray and hand it to Lou. They cup it in their palm, then close their fingers gently around it. ‘I'll keep it until we can ask about it,’ they say. The tray is clear again. Jemal watches the little transfer and asks Lou not to call it a glove when they ask."
       "The visitor handed the scrap to Lou."
       :after #("choose-quiet")
       :reveal #(#(scrap lou.id))
       :pattern "hand the scrap to ?thing")

      (Beat "tuck-gloves" "tuck-gloves" enid.id
       "Enid opens her bag and slips both gloves inside. The blue wool disappears below the top of the bag, and she brings the handles together over it. ‘That's better,’ she says, moving her empty fingers. Lou keeps the scrap in their hand. Jemal glances at the tray, then catches himself before asking Enid to take the gloves out again."
       "Enid put her gloves in her bag."
       :after #("lend-scrap")
       :reveal #(#(gloves.id tote))
       :pattern "ask ?thing to tuck away the gloves")

      (Beat "quiet-end" "quiet-end" lou.id
       "Lou holds up their closed hand. ‘A blue scrap, found on Well Steps. That's all I'll say until I know more.’ Jemal gives them a nod of approval. Enid takes her bag by the handles and asks whether anyone wants to walk as far as the hut. Lou says yes, still keeping the small piece safe in their hand."
       "Lou kept the scrap while Enid's gloves remained in her bag."
       :after #("tuck-gloves")
       :pattern "finish the quiet return with ?thing")

      (Beat "lou-distance" "lou-distance" lou.id
       "Lou points to the place where they stood before the cart passed. ‘From there I could see blue, not a seam. I thought of a glove because it was about that size.’ They pause. ‘I should have left more room around my guess when I told Jemal.’ Their voice is gentle; they aren't trying to put all the mistake on him."
       "Lou explained the limits of their earlier view."
       :after #("hear-lou")
       :pattern "ask ?thing about the distance")

      (Beat "jemal-shout" "jemal-shout" jemal.id
       "‘My shout got to Enid before my question did,’ Jemal says. ‘I wanted her to know quickly if something of hers was on the road. I didn't stop to ask Lou what they could actually see.’ He lifts and lowers his shoulders slightly. ‘Next time I can still speak quickly. I can say I don't know, too.’"
       "Jemal explained why he called out."
       :after #("trace-words")
       :pattern "ask ?thing about the shout")

      (Beat "enid-wool" "enid-wool" enid.id
       "‘My gloves are wool,’ Enid says. ‘They're blue with gray trim, and I keep them for warm hands.’ She rubs a thumb against her palm. ‘Lots of things can be made of blue wool. A color is useful to notice, but I wouldn't give it a name just for looking familiar.’ She asks Lou what the scrap's edge was like."
       "Enid described her gloves and the limit of a color match."
       :after #("fetch-gloves")
       :pattern "ask ?thing about the wool")

      (Beat "tray-detail" "tray-detail" tray
       "You run a finger along the shallow rim of the tray. It gives a small piece of wool a place above the paving, though it wouldn't stop a strong wind. Lou watches your hand and says, ‘I can stand near it if we use it.’ The light reaches the flat surface, making a pale edge easier to see."
       "The visitor checked the tray's rim and light."
       :after #("weigh-plans")
       :pattern "check the rim of ?thing")

      (Beat "hut-detail" "hut-detail" jemal.id
       "Jemal points along Well Steps toward Haw Garden Hut. ‘I help look after the hut. I was on my way there when Lou spoke.’ He smiles at Enid. ‘I thought I could call across and save you a walk.’ Enid smiles back. ‘You may still have company to the hut, if you can manage a quieter voice.’"
       "Jemal described where he was going when he heard Lou."
       :after #("suggest-hook")
       :pattern "ask ?thing about the hut"))

    :rooms [street.id home.id hut.id]
    :closed [home.id]
    :cast {enid.id street.id jemal.id street.id lou.id street.id}
    :props {gloves.id home.id scrap street.id tray street.id tote enid.id}
    :local {scrap (Entity "feature" "blue scrap" #("scrap")
                    "A small blue piece of wool with a ragged edge.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray with a low rim and a flat surface.")
            tote (Entity "feature" "Enid's tote" #("tote")
                   "Enid's bag has two handles.")}
    :fixtures [gloves.id scrap tray tote]
    :open-holders {tray "on"}
    :aliases {enid.id #("enid") jemal.id #("jemal") lou.id #("lou")
              gloves.id #("gloves")}
    :answers {"where are enids gloves" glove-place
              "where is the blue scrap" scrap-place
              "what happened to the rumor" rumor-state
              "what did the comparison show" comparison-state
              "what is the plan" plan-state
              "what did lou see" lou-memory}
    :village v))

(setv common
  #("suggest checking the hook with enid"
    "what did lou see"
    "ask lou what they saw"
    "trace the words with jemal"
    "where is the blue scrap"
    "lift the blue scrap"
    "where is the blue scrap"
    "where are enids gloves"
    "ask enid to bring out the gloves"
    "where are enids gloves"
    "offer a closer view to lou"
    "test the rumor with jemal"
    "weigh the plans with enid"))

(setv open-route
  #("choose the open comparison with enid"
    "what is the plan"
    "where are enids gloves"
    "ask enid to set out the gloves"
    "where are enids gloves"
    "compare the edges with lou"
    "what did the comparison show"
    "finish the open look with enid"))

(setv quiet-route
  #("choose the quiet return with enid"
    "what is the plan"
    "where is the blue scrap"
    "hand the scrap to lou"
    "where is the blue scrap"
    "where are enids gloves"
    "ask enid to tuck away the gloves"
    "where are enids gloves"
    "finish the quiet return with lou"))

(setv walkthroughs
  {"open-end" (+ common open-route)
   "quiet-end" (+ common quiet-route)})

(setv optional-walkthroughs
  {"open-end"
   (+ common
      #("ask lou about the distance"
        "ask jemal about the shout"
        "ask enid about the wool"
        "check the rim of tray"
        "ask jemal about the hut")
      open-route)
   "quiet-end"
   (+ common
      #("ask lou about the distance"
        "ask jemal about the shout"
        "ask enid about the wool"
        "check the rim of tray"
        "ask jemal about the hut")
      quiet-route)})
