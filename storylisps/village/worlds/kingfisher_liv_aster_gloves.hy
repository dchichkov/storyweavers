"Rusk chooses the paper, and Liv changes the next try."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "liv-aster-gloves")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      rusk "aster-paper-rusk"
      tray "aster-paper-tray"
      patch "aster-paper-patch"
      sheet "aster-paper-sheet")

(assert (= (gloves.one "owner") liv.id))
(assert (= (gloves.attribute "base") "wool"))
(assert (gloves.allowed? "lend" liv.id))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))

(setv entry-room road.id
      anchor-facts #("liv-aster-gloves" "liv-aster" "mo-aster"
                     "kingfisher-23-leat-road" "leat-road"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn paper-place [w]
  (at-item w sheet))

(defn rusk-choice [w]
  (cond
    (in "paper-again" w.story)
      "Rusk chose the paper again after the gloves fell. Rusk had the paper in their mouth; that was earlier, not necessarily where it is now."
    (in "free-paper" w.story)
      "Rusk chose the paper rather than the gloves at the start. The paper came free when you gently pulled it out."
    True
      "Rusk has chosen the paper rather than the gloves. The paper is in Rusk's mouth."))

(defn mo-discovery [w]
  (cond
    (in "paper-again" w.story)
      "Mo saw the gloves fall when they pushed the tray. Then Rusk chose the paper again, while the gloves were with Liv."
    (in "slip" w.story)
      "Mo saw their push send the gloves off the tray. They wanted to make space, not knock the gloves down."
    True
      "Mo thought Rusk would choose the wool gloves. Rusk chose the paper instead."))

(defn next-plan [w]
  (cond
    (in "lend-visitor" w.story)
      "Liv lent you her gloves after the try with the paper on the patch."
    (in "lend-mo" w.story)
      "Liv lent Mo her gloves after the try with Mo holding the paper."
    (in "clear-choice" w.story)
      (if (in "park-paper" w.story)
        "The chosen plan puts the paper on the patch, away from the tray. "
        "Mo chose the patch for the paper; it has not been moved there by that choice. ")
    (in "hold-choice" w.story)
      (if (in "hold-paper" w.story)
        "The chosen plan has Mo hold the paper away from the tray."
        "Mo chose to hold the paper; the choice itself did not move it.")
    (in "return-paper" w.story)
      "The paper is back on the tray. Mo can choose the patch or hold it for the next try."
    True
      "They have not settled on a next try yet."))

(defn lending [w]
  (cond
    (in "lend-visitor" w.story)
      "Liv owns the gloves and has lent them to you for now."
    (in "lend-mo" w.story)
      "Liv owns the gloves and has lent them to Mo for now."
    True
      "The gloves belong to Liv. She can decide whether to lend them."))

(setv story-type
 (connected-story
  "Rusk and the Runaway Paper"
  road.id
  "Rusk has a sheet of paper in their mouth. Mo looks on. ‘Not the gloves?’ Liv's cream gloves are still on a low tray on Leat Road. Liv laughs once, then reaches toward the paper and stops. She and Mo were about to try passing the gloves without Rusk taking them. Now the paper is pulling at Rusk's mouth, and Mo wants to get it back."
  "Help Liv and Mo change their next try, then see where Liv lends her gloves."
  {"lend-visitor" #("gloves-with-visitor"
                    "The paper rests on the patch, and Liv's gloves are in your care.")
   "lend-mo" #("gloves-with-mo"
               "Mo holds both the paper and the gloves Liv lent them.")}
  #(
   (Beat "free-paper" "ease-paper" rusk
    "You hold the loose edge of the paper and ease it toward Rusk. For a moment it stays where it is. Then Rusk lets go, and you lay it on the low tray beside Liv's gloves. Mo lets out a long breath. ‘I thought the wool would be the best bit,’ they say. Rusk looks at the paper, not at the cream pair."
    "You freed the paper and laid it beside the gloves."
    :reveal #(#(sheet tray))
    :pattern "ease the paper from ?thing")

   (Beat "slip" "watch-slip" mo.id
    "Mo pushes the tray a little, trying to leave more room around the paper. The tray catches on the paving. The gloves slide off its edge and land on the clear patch beside it. ‘Oh! I meant the other way,’ Mo says. Liv bends to see where they fell, but she doesn't pick them up yet. The paper is still on the tray."
    "Mo's push sent Liv's gloves onto the patch."
    :after #("free-paper")
    :reveal #(#(gloves.id patch))
    :pattern "watch the tray with ?thing")

   (Beat "recover" "recover-gloves" liv.id
    "Liv reaches down and lifts her gloves from the patch. She brushes the palms with her thumb and holds the pair together. ‘That was a quick slide,’ she says, with a smile for Mo. Mo points to the edge of the tray that caught. The paper has stayed on top, with one corner lifting in the little breeze."
    "Liv picked up her gloves and holds them."
    :after #("slip")
    :reveal #(#(gloves.id liv.id))
    :pattern "recover the gloves with ?thing")

   (Beat "paper-again" "watch-rusk" rusk
    "Rusk noses the lifting corner and pulls the paper off the tray. This time Mo sees it happen from the beginning. ‘Again! Rusk wants that one,’ they say. Liv holds her gloves close while Rusk stands with the paper. The empty tray gives Mo a clear view of the edge that caught on the paving. No one has started the next try yet."
    "Rusk took the paper a second time."
    :after #("recover")
    :reveal #(#(sheet rusk))
    :pattern "watch the choice of ?thing")

   (Beat "return-paper" "release-paper" rusk
    "You offer Rusk the loose edge again. Rusk releases it, and you set the paper back on the tray. Mo looks from the paper to Liv. ‘We could put it somewhere else. Or I could hold it,’ they say. Liv likes having two plans. She keeps her gloves in her hand while Mo thinks about what to do with the paper."
    "You returned the paper to the tray for Mo's choice."
    :after #("paper-again")
    :reveal #(#(sheet tray))
    :pattern "free the paper from ?thing")

   (Beat "clear-choice" "choose-patch" mo.id
    "Mo points to the clear patch. ‘There. Then I can see it, but it won't be next to the gloves.’ Liv asks if Mo wants to move the paper before she sets the gloves down. Mo nods. The paper is still on the tray, and Liv is still holding the gloves. Choosing the patch has not moved either thing."
    "Mo chose to place the paper on the patch."
    :after #("return-paper") :group "paper-plan"
    :pattern "choose the clear patch with ?thing")

   (Beat "park-paper" "park-paper" mo.id
    "You and Mo lift the paper from the tray and lay it flat on the clear patch. Mo presses the corners for a moment, then takes their hands away. The paper stays there. Rusk turns toward it; Liv waits with the gloves while Rusk looks. ‘Now the tray is just for the gloves,’ Mo says, pleased to have made the space."
    "You and Mo moved the paper onto the patch."
    :after #("clear-choice")
    :reveal #(#(sheet patch))
    :pattern "lay the paper on the patch with ?thing")

   (Beat "clear-try" "try-clear-tray" liv.id
    "Liv sets her gloves on the tray, with the paper apart from them on the patch. Rusk goes to the paper and noses its edge; the gloves stay where Liv put them. Mo watches both at once, then grins at you. ‘I can tell which one moved!’ Liv says the tray will stay still for this try, rather than being pushed along."
    "Liv placed the gloves on the tray for the patch try."
    :after #("park-paper")
    :reveal #(#(gloves.id tray))
    :pattern "try the clear tray with ?thing")

   (Beat "clear-lift" "lift-clear-gloves" liv.id
    "Liv picks the gloves up from the tray and holds them out together, palms up. Mo watches the paper rather than reaching for it. ‘Rusk went for the paper again,’ they say. Liv agrees that they saw that happen this time. She turns to you. ‘Would you like to carry my gloves for a little while? You helped us make room.’"
    "Liv lifted the gloves and offered to lend them to you."
    :after #("clear-try")
    :reveal #(#(gloves.id liv.id))
    :pattern "lift the tray gloves with ?thing")

   (Beat "lend-visitor" "accept-gloves" liv.id
    "You accept Liv's offer, and she places the cream wool gloves in your hands. They are small and light, with gray trim and no mark on the plain backs. ‘They're warm,’ Liv says. Mo points at the paper on the patch and asks Rusk what was so good about it. Rusk gives no answer, but Mo laughs anyway."
    "Liv lent her gloves to you."
    :after #("clear-lift")
    :reveal #(#(gloves.id "pack"))
    :pattern "accept the glove loan from ?thing")

   (Beat "hold-choice" "choose-holding" mo.id
    "Mo puts their hands out. ‘I'll hold the paper. Then I can lift it if Rusk comes close.’ Liv asks them to stand beside her, away from the tray. Mo agrees, but waits for you before reaching for the sheet. The choice has not moved it: the paper is still on the tray and the gloves are still with Liv."
    "Mo chose to hold the paper."
    :after #("return-paper") :group "paper-plan"
    :pattern "choose to hold the paper with ?thing")

   (Beat "hold-paper" "hold-paper" mo.id
    "You lift the sheet from the tray and give it to Mo. They fold it once, loosely, and hold it at their side. ‘I can see Rusk from here,’ they say. Rusk looks up at the moving paper, then stands beside the empty tray. Liv keeps the gloves in her hand until Mo says they are ready."
    "Mo took and holds the paper."
    :after #("hold-choice")
    :reveal #(#(sheet mo.id))
    :pattern "give the paper to ?thing")

   (Beat "held-try" "try-held-paper" liv.id
    "Liv sets her gloves on the tray. Mo holds the folded paper at their side, and Rusk turns toward Mo instead of the wool. Mo lifts the paper a little higher; Rusk watches it. The gloves remain on the tray. ‘I don't have enough hands for everything,’ Mo says, and Liv smiles. ‘Then we'll do one thing at a time.’"
    "Liv placed the gloves on the tray while Mo held the paper."
    :after #("hold-paper")
    :reveal #(#(gloves.id tray))
    :pattern "try the held paper with ?thing")

   (Beat "held-lift" "lift-held-gloves" liv.id
    "Liv takes her gloves from the tray. Mo tucks the folded paper under one arm and opens their hands. ‘Could I hold the gloves too? I won't push the tray this time.’ Liv looks at the paper under their arm, then at the free hands. ‘Yes, for a little while,’ she says. She has not passed the gloves over yet."
    "Liv lifted the gloves and agreed to lend them to Mo."
    :after #("held-try")
    :reveal #(#(gloves.id liv.id))
    :pattern "lift the gloves for mo with ?thing")

   (Beat "lend-mo" "lend-mo-gloves" liv.id
    "Liv places the gloves in Mo's waiting hands. Mo holds the pair together, with the paper still tucked under their arm. Rusk looks up at the paper, and Mo turns a little so it doesn't slip. ‘Two hands for the gloves,’ they say. Liv reaches out to steady the paper's loose edge until Mo has a comfortable grip."
    "Liv lent her gloves to Mo."
    :after #("held-lift")
    :reveal #(#(gloves.id mo.id))
    :pattern "lend the gloves to mo with ?thing")

   (Beat "why-gloves" "hear-glove-plan" liv.id
    "Liv tells you why the gloves were on the tray. She wanted to show Mo a slow handoff, and the tray gave them a place to set the pair between hands. ‘I thought we'd be watching the wool,’ she says. ‘Mo thought so too.’ She glances at Rusk. ‘We didn't give the paper much thought at first.’"
    "Liv explained the first handoff plan."
    :after #("free-paper")
    :pattern "hear the glove plan from ?thing")

   (Beat "mo-prediction" "hear-prediction" mo.id
    "Mo rubs a thumb over their sleeve. ‘I thought Rusk would go straight for the soft gloves. They're little and light, and I like how they feel.’ They pull a face at their own guess. ‘But Rusk pulled the paper instead. I saw the corner move first.’ Mo asks whether you saw that corner too."
    "Mo described their guess and what they saw."
    :after #("free-paper")
    :pattern "hear the first guess from ?thing")

   (Beat "tray-edge" "study-tray-edge" mo.id
    "You crouch beside Mo and look at the tray's low edge. Mo shows you the direction they pushed it earlier, without pushing it again. ‘It caught there, and the gloves went over here.’ They point toward the patch. From down here the edge looks small, but Mo's hands show just how little the gloves had to slide."
    "Mo showed how the tray caught when they pushed it."
    :after #("slip")
    :pattern "study the tray edge with ?thing")

   (Beat "liv-wool" "hear-wool" liv.id
    "Liv describes her gloves: cream wool, gray trim, and a plain back on each hand. She likes them because they keep her hands warm. ‘They're mine,’ she says, ‘but I can lend them if I choose.’ She cups one hand as if showing you their small size, then asks Mo whether they remember which pair she means."
    "Liv described her gloves and their use."
    :after #("recover")
    :pattern "hear about the wool from ?thing")

   (Beat "second-look" "hear-second-look" mo.id
    "Mo tells you what they saw the second time Rusk chose. ‘The corner went up, then Rusk got it. The gloves weren't on the tray then.’ They spread their hands as if the empty space is still in front of them, then stop. ‘That was before we got the paper back,’ they add. ‘I didn't see Rusk take a glove.’"
    "Mo described the second paper choice as an earlier sight."
    :after #("paper-again")
    :pattern "hear the second sight from ?thing")

   (Beat "ask-space" "discuss-space" liv.id
    "Liv looks along the paving and points out the small clear patch beside the tray. ‘We can use a little space between things,’ she says. ‘Or Mo can hold the paper. Either way, I'd rather leave the tray still for the next try.’ She asks you to let Mo make the paper choice; they have been watching Rusk closely."
    "Liv suggested separating the paper from the gloves."
    :after #("return-paper")
    :pattern "discuss the space with ?thing")

   (Beat "ask-hands" "discuss-hands" mo.id
    "Mo opens both hands and counts them aloud. ‘One, two. If I hold something, I have to think about the other thing too.’ They tuck an arm against their side to show how they might hold a sheet, then let it fall. ‘Or the patch can hold it. The patch has lots of room, but it doesn't have hands.’"
    "Mo compared their hands with the clear patch."
    :after #("return-paper")
    :pattern "discuss the hands with ?thing")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {liv.id road.id mo.id road.id}
  :props {gloves.id tray
          rusk road.id
          tray road.id
          patch road.id
          sheet rusk}
  :local {rusk (Entity "feature" "Rusk" #("rusk")
                 "Liv's pet Rusk is close enough to watch.")
          tray (Entity "feature" "the low tray" #("tray")
                 "A low tray with a shallow edge.")
          patch (Entity "feature" "the clear patch" #("patch")
                  "A clear patch of paving beside the tray.")
          sheet (Entity "feature" "the paper sheet" #("paper" "sheet")
                  "A small sheet of plain paper.")}
  :details {road.id "Leat Road is paved, with a low curb and a gravel edge. There is room beside the path for a low tray."
            home.id "Liv and Mo's home stands off Leat Road."
            gloves.id "Liv's gloves are a small, light pair of cream wool with gray trim and plain backs."}
  :aliases {liv.id #("liv") mo.id #("mo") gloves.id #("gloves")}
  :fixtures [gloves.id rusk tray patch sheet]
  :open-holders {tray "on" patch "on"}
  :answers {"where are livs gloves" gloves-place
            "where is the paper" paper-place
            "what did rusk choose" rusk-choice
            "what did mo discover" mo-discovery
            "what is the next plan" next-plan
            "who can lend the gloves" lending}
  :village v))

(setv common
 #("ease the paper from rusk"
   "watch the tray with mo"
   "recover the gloves with liv"
   "watch the choice of rusk"
   "free the paper from rusk"))

(setv walkthroughs
 {"lend-visitor"
  (+ common #("choose the clear patch with mo"
              "lay the paper on the patch with mo"
              "try the clear tray with liv"
              "lift the tray gloves with liv"
              "accept the glove loan from liv"))
  "lend-mo"
  (+ common #("choose to hold the paper with mo"
              "give the paper to mo"
              "try the held paper with liv"
              "lift the gloves for mo with liv"
              "lend the gloves to mo with liv"))})

(setv optional-walkthroughs
 {"lend-visitor"
  (+ common #("hear the glove plan from liv"
              "hear the first guess from mo"
              "study the tray edge with mo"
              "hear about the wool from liv"
              "hear the second sight from mo"
              "discuss the space with liv"
              "discuss the hands with mo"
              "choose the clear patch with mo"
              "lay the paper on the patch with mo"
              "try the clear tray with liv"
              "lift the tray gloves with liv"
              "accept the glove loan from liv"))
  "lend-mo"
  (+ common #("hear the glove plan from liv"
              "hear the first guess from mo"
              "study the tray edge with mo"
              "hear about the wool from liv"
              "hear the second sight from mo"
              "discuss the space with liv"
              "discuss the hands with mo"
              "choose to hold the paper with mo"
              "give the paper to mo"
              "try the held paper with liv"
              "lift the gloves for mo with liv"
              "lend the gloves to mo with liv"))})
