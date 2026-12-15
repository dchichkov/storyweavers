"An uncertain cloth outside the Violet Watchmaker."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      wipe (v.fact "violet-watchmaker-glass-bell-wipe")
      shop (v.fact "violet-watchmaker")
      bell (v.fact "violet-watchmaker-glass-bell")
      road (v.fact "violet-row")
      dian (v.fact "dian-webb")
      abel (v.fact "abel-nunn"))

(assert (and (= (wipe.one "owner") shop.id)
             (= (wipe.one "kept-at") bell.id)))
(assert (and (= (wipe.attribute "base") "linen")
             (= (wipe.attribute "trim") "gray")))
(assert (wipe.allowed? "shift" dian.id))
(assert (and (= (get shop.fields "access") "staff")
             (= (get bell.fields "access") "staff")))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get abel.fields "pronouns") "he")
             (in abel.id (shop.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("violet-watchmaker-glass-bell-wipe"
                     "violet-watchmaker"
                     "violet-watchmaker-glass-bell"
                     "violet-row"
                     "dian-webb"
                     "abel-nunn")
      lost "bell-search-lost-cloth"
      tray "bell-search-tray"
      board "bell-search-board"
      card "bell-search-card"
      envelope "bell-search-envelope")

(defn lost-place [w]
  (at-item w lost))

(defn wipe-place [w]
  (at-item w wipe.id))

(defn cloth-owner [w]
  (cond
    (in "compare-cloths" w.story)
      "The lost cloth is not the Glass Bell wipe: both were seen together. Dian and Abel each remember a cloth like the lost one, but neither has shown that it is theirs."
    (in "abel-guess" w.story)
      "Abel thinks the lost cloth might be the Glass Bell wipe. Dian has not yet compared it with the wipe on the shelf."
    True
      "Dian and Abel each think the lost cloth could be theirs. Nobody has shown whose it is."))

(defn spot-answer [w]
  (cond
    (in "spot-test" w.story)
      "Dian's dark spot was a shadow at the fold. When the corner was opened, the spot went away."
    (in "first-idea" w.story)
      "Dian thinks she can see a dark spot at the fold. She has not opened the corner to check it."
    True
      "Dian has not yet said what she thinks she sees at the fold."))

(defn plan-answer [w]
  (cond
    (in "display-end" w.story)
      "The lost cloth was left on the board with a card saying it has not been claimed."
    (in "packet-end" w.story)
      "The lost cloth went in an open envelope with the visitor, to be compared another day."
    (in "write-card" w.story)
      "The lost cloth is on the board with a card. Dian has not yet returned the Glass Bell wipe."
    (in "board-move" w.story)
      "The lost cloth was moved to the board. Its card has not yet been added."
    (in "choose-board" w.story)
      "The board was chosen, but the lost cloth has not yet been moved there."
    (in "packet-pack" w.story)
      "The lost cloth is in the open envelope. The visitor was given the envelope."
    (in "receive-cloth" w.story)
      "Dian has the lost cloth. She has not yet put it in the envelope."
    (in "choose-packet" w.story)
      "Dian's envelope was chosen, but the lost cloth has not yet been moved."
    True
      "No place has been chosen for the lost cloth."))

(defn dian-memory [w]
  (cond
    (in "spot-test" w.story)
      "Dian first thought a dark spot was ink. She saw it disappear when the folded corner was opened."
    (in "first-idea" w.story)
      "Dian thinks the dark patch at the fold may be ink. She has not tested it."
    True
      "Dian remembers a small cloth from home. She has not yet described the patch at this fold."))

(setv story-type
  (connected-story
    "Dian and the Two Tan Cloths"
    road.id
    "A tan cloth lands on a tray with a soft sound. Dian has just caught it beside the curb on Violet Row; the breeze brought it along the pavement. Abel comes out of the Violet Watchmaker and stops beside her. Both remember a cloth that could look like this one. Across the tray, an empty board waits in the shade."
    "Find out what the cloth can and cannot tell you, then decide where to leave it."
    {"display-end" #("cloth-on-board"
                     "The lost cloth is visible on the board, beside a card that leaves its owner open.")
     "packet-end" #("cloth-in-envelope"
                    "The lost cloth travels in the visitor's open envelope, with its owner still unknown.")}
    #((Beat "notice-cloth" "notice-cloth" dian.id
       "Dian keeps one hand near the tray as the cloth settles. ‘I had one this colour at home,’ she says. Abel bends to look without touching it. ‘So did I, in my coat pocket. I noticed it was gone this morning.’ The cloth is small and tan, with a gray edge. Neither person saw where the breeze picked it up."
       "Dian and Abel both remember a similar cloth."
       :pattern "ask ?thing about the cloth")

      (Beat "first-idea" "first-idea" dian.id
       "You suggest giving the cloth to Dian. She reaches toward it, then stops. ‘That dark spot could be the ink on mine,’ she says. Abel shakes his head. ‘Could be, but I don't want to lose mine because it could be yours.’ He asks for a closer look first. Dian leaves the cloth on the tray; no one has taken it."
       "Abel said he was against giving Dian the cloth without a closer look."
       :after #("notice-cloth")
       :pattern "suggest giving it to ?thing")

      (Beat "abel-guess" "abel-guess" abel.id
       "Abel squints at the gray edge. ‘Wait. The Glass Bell wipe has an edge like that. I may have seen it on the shelf and thought of my own cloth.’ He looks toward the workshop door. ‘If the wipe is missing, this could belong there instead.’ Dian says the two of them can check, but a colour alone will not tell them."
       "Abel guessed that the lost cloth might be the Glass Bell wipe."
       :after #("first-idea")
       :pattern "consider the shelf with ?thing")

      (Beat "fetch-wipe" "fetch-wipe" dian.id
       "Dian goes through the workshop door and returns with the Glass Bell wipe in her hand. ‘It was on its high shelf,’ she says. The lost cloth remains on the tray where everyone can see it. Abel looks surprised. He had been ready to call it the workshop wipe, but Dian has brought that very wipe outside for a comparison."
       "Dian brought the Glass Bell wipe from its shelf."
       :after #("abel-guess")
       :reveal #(#(wipe.id dian.id))
       :pattern "ask ?thing to fetch the wipe")

      (Beat "compare-cloths" "compare-cloths" dian.id
       "Dian lays the Glass Bell wipe on the empty board. The two cloths can now be seen at once: tan linen, gray edges, and a small round shape. Abel lets out a breath. ‘There goes my idea. The one on the tray can't also be the one from the shelf.’ He still wants to know whether the lost cloth is his."
       "Seeing both cloths showed that the lost one is not the Glass Bell wipe."
       :after #("fetch-wipe")
       :reveal #(#(wipe.id board))
       :pattern "compare the cloths with ?thing")

      (Beat "spot-test" "spot-test" lost
       "You lift the corner of the lost cloth and open the fold. The dark spot Dian saw stretches into a thin line, then vanishes in the light. It was a shadow, not a spot of ink. ‘Oh,’ Dian says, leaning closer. ‘I was so sure.’ She smiles at Abel, a little red in the face, and does not claim the cloth."
       "The dark spot disappeared when the fold was opened."
       :after #("compare-cloths")
       :pattern "open the folded corner of ?thing")

      (Beat "hear-claims" "hear-claims" abel.id
       "Abel remembers carrying a small cloth in his coat, but cannot say what mark it had. Dian remembers a tan cloth at home, though she cannot say when she last saw it. ‘I want mine back,’ Abel says. ‘I do too,’ Dian replies, ‘but not by taking yours.’ They look to you for a way to keep the question open."
       "Both memories fit the cloth without proving who owns it."
       :after #("spot-test")
       :pattern "weigh the memories with ?thing")

      (Beat "choose-board" "choose-board" abel.id
       "You suggest leaving the cloth on the board outside the workshop, with a card to show that its owner is not known. Abel likes the idea: he can see it when he comes out and ask again if he remembers more. Dian agrees to wait before claiming it. The cloth is still on the tray; the board is only a plan."
       "The board was chosen; the lost cloth remains on the tray."
       :after #("hear-claims")
       :group "cloth-place"
       :pattern "suggest the board to ?thing")

      (Beat "board-move" "board-move" lost
       "You lift the lost cloth from the tray and spread it on the board beside the Glass Bell wipe. The two gray edges almost meet. Abel holds the board steady while Dian looks for a piece of card. The tray is empty now. The lost cloth is still in plain view, not in either person's pocket or hand."
       "The visitor moved the lost cloth from the tray to the board."
       :after #("choose-board")
       :reveal #(#(lost board))
       :pattern "spread ?thing on the board")

      (Beat "write-card" "write-card" abel.id
       "Abel writes ‘Owner not yet known’ on a small card and sets it beside the lost cloth. His letters lean a little, but the words are clear. ‘That leaves room for a better memory,’ he says. Dian points out that the card is not a name tag. Abel grins. ‘Good. I don't want it to be one.’"
       "Abel placed a card beside the lost cloth."
       :after #("board-move")
       :reveal #(#(card board))
       :pattern "ask ?thing to mark the board")

      (Beat "display-end" "display-end" dian.id
       "Dian picks up the Glass Bell wipe, carries it inside, and returns it to the high shelf. When she comes back, the other cloth is still spread on the board with Abel's card beside it. A breeze lifts one edge; Abel sets the card across that edge. ‘There,’ he says. ‘We can see it without making up a name.’"
       "Dian returned the wipe; the lost cloth remains on the board."
       :after #("write-card")
       :reveal #(#(wipe.id bell.id))
       :pattern "finish the board plan with ?thing")

      (Beat "choose-packet" "choose-packet" dian.id
       "You suggest taking the cloth in an open envelope, so Dian and Abel can each compare it with what they find later. Dian likes that better than leaving it outside. Abel pauses, then asks you to keep the envelope open so the cloth can be seen. The cloth remains on the tray while Dian goes to get the envelope."
       "The envelope was chosen; the lost cloth remains on the tray."
       :after #("hear-claims")
       :group "cloth-place"
       :pattern "suggest the envelope to ?thing")

      (Beat "receive-cloth" "receive-cloth" dian.id
       "Dian brings an empty envelope to the board. At your invitation, she lifts the lost cloth from the tray and holds it while Abel checks that the envelope is wide enough. ‘I won't call it mine,’ she says. ‘I'm only holding it for a moment.’ The empty tray rocks once against the pavement and settles."
       "Dian lifted the lost cloth from the tray and holds it."
       :after #("choose-packet")
       :reveal #(#(lost dian.id) #(envelope dian.id))
       :pattern "ask ?thing to lift the cloth")

      (Beat "packet-pack" "packet-pack" dian.id
       "Dian slides the lost cloth into the envelope without closing the flap. She hands you the envelope, and the gray edge remains visible inside. Abel peers over your shoulder. ‘Yes, I can still see which one it is.’ The Glass Bell wipe stays on the board for now; it has not gone into the envelope with the lost cloth."
       "Dian placed the lost cloth in the envelope and gave it to the visitor."
       :after #("receive-cloth")
       :reveal #(#(lost envelope) #(envelope "pack"))
       :pattern "accept the open envelope from ?thing")

      (Beat "packet-check" "packet-check" abel.id
       "You hold the open envelope while Abel looks at the edge inside. He remembers that his own cloth was small, but he cannot remember whether its edge was gray. ‘I hoped seeing it again would do it,’ he says. Dian suggests they each look for their own cloth before asking you for this one. Abel nods, still watching the envelope."
       "Abel could not identify the cloth by its edge."
       :after #("packet-pack")
       :carry #(envelope)
       :pattern "show the open envelope to ?thing")

      (Beat "packet-end" "packet-end" dian.id
       "Dian lifts the Glass Bell wipe from the board and takes it back to its high shelf. Outside again, she asks you to keep the lost cloth in the open envelope for the next comparison. Abel touches his coat pocket and laughs at himself. ‘I'll look there properly this time.’ You carry the envelope away with the cloth still inside."
       "Dian returned the wipe; the visitor carries the lost cloth in its envelope."
       :after #("packet-check")
       :carry #(envelope)
       :reveal #(#(wipe.id bell.id))
       :pattern "finish the envelope plan with ?thing")

      (Beat "abel-memory" "abel-memory" abel.id
       "Abel describes the moment he noticed his coat pocket was empty. He had reached in for his cloth before coming out, and found only the pocket lining. ‘I didn't see anything fall,’ he says. He gives the tray a glance, thinking. His empty pocket is a reason to look for a cloth, not proof about the one found here."
       "Abel remembered an empty pocket, not a falling cloth."
       :after #("first-idea")
       :pattern "ask ?thing about his pocket")

      (Beat "wipe-details" "wipe-details" dian.id
       "Dian describes the Glass Bell wipe she brought out: small, tan linen, with a gray trim and no mark. ‘It was made for wiping,’ she says. ‘I know the shelf where it is kept.’ She runs a finger along the edge in the air, not reaching for either cloth. Its familiar colour was enough to give Abel an idea, but not an answer."
       "Dian described the Glass Bell wipe."
       :after #("compare-cloths")
       :pattern "ask ?thing about the wipe")

      (Beat "dian-memory" "dian-memory" dian.id
       "Dian remembers using a little cloth at home and setting it aside. She cannot remember which day that was, or where she set it. ‘I thought the dark patch here was ink,’ she says, ‘but opening the fold showed it wasn't.’ She presses her lips together, then smiles. ‘I should look at home before I say any more.’"
       "Dian separated her memory from the shadow she thought was ink."
       :after #("spot-test")
       :pattern "ask ?thing about her memory")

      (Beat "edge-memory" "edge-memory" abel.id
       "Abel rubs his thumb along his coat cuff while he thinks. He remembers his cloth being soft, but not the colour of its edge. ‘I could tell you what I want it to be,’ he says, ‘and that wouldn't help much.’ Dian offers to ask him again if he remembers something else. For now he has no new mark to offer."
       "Abel could not remember a useful edge mark."
       :after #("hear-claims")
       :pattern "ask ?thing about the edge")

      (Beat "light-detail" "light-detail" dian.id
       "Dian points toward the light falling across the board. ‘From the side, a fold can look much darker than it is,’ she says. Abel changes his place and sees what she means. He adds that even a real mark would need to match a memory made before either of them saw it. They leave the cloths where they are."
       "Dian and Abel discussed light and useful memories."
       :after #("compare-cloths")
       :pattern "discuss the light with ?thing"))
    :rooms [road.id shop.id bell.id]
    :closed [shop.id bell.id]
    :cast {dian.id road.id abel.id road.id}
    :props {wipe.id bell.id
            lost tray
            tray road.id
            board road.id
            card None
            envelope None}
    :local {lost (Entity "feature" "the lost cloth" #("lost cloth" "cloth")
                         "A small tan cloth with a gray edge.")
            tray (Entity "feature" "the shallow tray" #("tray")
                         "A shallow tray beside the curb.")
            board (Entity "feature" "the outside board" #("board")
                          "A flat board in the shade outside the workshop.")
            card (Entity "feature" "the owner card" #("card")
                         "A small card with clear writing.")
            envelope (Entity "item" "the open envelope" #("envelope")
                             "An envelope with a wide opening.")}
    :fixtures [wipe.id lost tray board card]
    :open-holders {tray "on" board "on" envelope "in"}
    :aliases {dian.id #("dian")
              abel.id #("abel")
              wipe.id #("wipe" "glass bell wipe")}
    :answers {"where is the lost cloth" lost-place
              "where is the glass bell wipe" wipe-place
              "who owns the lost cloth" cloth-owner
              "what happened to the spot" spot-answer
              "what is the plan" plan-answer
              "what did dian see" dian-memory}
    :village v))

(setv common
  #("ask dian about the cloth"
    "where is the lost cloth"
    "suggest giving it to dian"
    "consider the shelf with abel"
    "where is the glass bell wipe"
    "ask dian to fetch the wipe"
    "where is the glass bell wipe"
    "where is the lost cloth"
    "compare the cloths with dian"
    "where is the glass bell wipe"
    "what happened to the spot"
    "open the folded corner of cloth"
    "what happened to the spot"
    "weigh the memories with abel"
    "who owns the lost cloth"))

(setv walkthroughs
  {"display-end"
   (+ common
      #("suggest the board to abel"
        "what is the plan"
        "where is the lost cloth"
        "spread cloth on the board"
        "where is the lost cloth"
        "ask abel to mark the board"
        "what is the plan"
        "where is the glass bell wipe"
        "finish the board plan with dian"
        "where is the glass bell wipe"
        "where is the lost cloth"))
   "packet-end"
   (+ common
      #("suggest the envelope to dian"
        "what is the plan"
        "where is the lost cloth"
        "ask dian to lift the cloth"
        "where is the lost cloth"
        "accept the open envelope from dian"
        "where is the lost cloth"
        "show the open envelope to abel"
        "where is the glass bell wipe"
        "finish the envelope plan with dian"
        "where is the glass bell wipe"
        "where is the lost cloth"))})

(setv optional-common
  #("ask dian about the cloth"
    "suggest giving it to dian"
    "ask abel about his pocket"
    "consider the shelf with abel"
    "ask dian to fetch the wipe"
    "compare the cloths with dian"
    "ask dian about the wipe"
    "discuss the light with dian"
    "open the folded corner of cloth"
    "ask dian about her memory"
    "weigh the memories with abel"
    "ask abel about the edge"))

(setv optional-walkthroughs
  {"display-end"
   (+ optional-common
      #("suggest the board to abel"
        "spread cloth on the board"
        "ask abel to mark the board"
        "finish the board plan with dian"))
   "packet-end"
   (+ optional-common
      #("suggest the envelope to dian"
        "ask dian to lift the cloth"
        "accept the open envelope from dian"
        "show the open envelope to abel"
        "finish the envelope plan with dian"))})
