"On the Far Side of Nila's Screen"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "nila-kaur-cloth-bag")
      nila (v.fact "nila-kaur")
      june (v.fact "june-cope")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      screen "nila-rumor-screen"
      near-mark "nila-rumor-near-mark"
      far-mark "nila-rumor-far-mark"
      mat "nila-rumor-mat")

(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (bag.one "owner") nila.id)
             (bag.allowed? "shift" nila.id)
             (bag.allowed? "lend" nila.id)))
(assert (and (= (get nila.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in "bell-green" (street.targets "joins"))
             (in selma.id (june.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("nila-kaur-cloth-bag" "nila-kaur" "june-cope"
                     "selma-kaur" "coppermead-21-copper-way"
                     "copper-way" "bell-green"))

(defn bag-place [w]
  (at-item w bag.id))

(defn screen-place [w]
  (at-item w screen))

(defn june-memory [w]
  (cond
    (in "june-corrects" w.story)
      "June saw a gray edge pass behind the screen. She now says she did not see Nila leave a bag there."
    (in "june-angle" w.story)
      "June saw a gray edge disappear behind the screen from the bend. She has not yet tested what the screen hid."
    (in "june-source" w.story)
      "June says she saw gray cloth disappear, then thought Nila had left the bag."
    True
      "June has not yet described what she saw."))

(defn selma-memory [w]
  (cond
    (in "tell-selma" w.story)
      "Selma heard June say that Nila had left her bag. She has since heard that June saw only a gray edge disappear."
    (in "selma-rumor" w.story)
      "Selma heard June say that Nila had left her bag. Selma did not see the turn herself."
    True
      "Selma has not yet told you what she heard."))

(defn bag-plan [w]
  (cond
    (in "lend-bag" w.story)
      "Nila lent the bag to you for the short walk."
    (in "mat-bag" w.story)
      "Nila placed the bag on the mat so she could use both hands."
    (in "choose-lend" w.story)
      "Nila chose to lend you the bag, but has not handed it over yet."
    (in "choose-mat" w.story)
      "Nila chose the mat, but has not placed the bag there yet."
    (in "nila-wants" w.story)
      "Nila wants a free hand. She has not yet chosen the mat or a short loan."
    True
      "Nila has not yet discussed what she wants to do with the bag."))

(defn june-view [w]
  (setv place (.get w.positions bag.id))
  (cond
    (= (.get w.positions screen) near-mark)
      "From June's earlier place at the bend, the screen hides part of Nila's hand."
    (= place nila.id)
      "The screen is clear of June's earlier sightline. Nila has the bag close to her; June cannot see all of it."
    (= place "pack")
      "The screen is clear of June's earlier sightline. The bag is in your pack, out of June's view."
    (= place mat)
      "The screen is clear of June's earlier sightline. The gray bag is on the mat."
    (= place street.id)
      "The screen is clear of June's earlier sightline. The bag is on the street."
    True
      (+ "The screen is clear of June's earlier sightline. " (at-item w bag.id))))

(setv story-type
  (connected-story
    "On the Far Side of Nila's Screen"
    street.id
    "‘Nila left her bag behind!’ Selma calls. June stops beside a canvas screen on Copper Way, her face suddenly red. Nila has just come out from home with her gray cloth bag close to her side. She took it from its hook for a shop visit. ‘I didn't leave it,’ she says. June looks back toward the bend. ‘Then what did I see?’"
    "Find out how the story started, then help Nila make room for what she wants to do."
    {"lend-end" #("bag-on-loan" "Nila walks beside you with a free hand. Her bag is on a short loan.")
     "mat-end" #("bag-on-mat" "Nila has had room to use both hands beside the mat.")}
    #(
      (Beat "selma-rumor" "hear-rumor" selma.id
        "‘June told me Nila had left her bag behind the screen,’ Selma says. Her warm voice drops. ‘I was going to call her back before she got far.’ Nila looks doubtful but lets her finish. Selma admits she wasn't at the bend and didn't see the bag there. She wants to know whether she has sent anyone after something that isn't lost."
        "Selma repeated June's account without seeing the turn."
        :pattern "ask ?thing what she heard")

      (Beat "june-source" "trace-rumor" june.id
        "June rubs her thumb against her coat. ‘I saw gray cloth go behind that screen. Then I saw Nila come out past it, and I couldn't see the bag. I thought she'd left it.’ She told Selma as soon as they met. Nila says, ‘You could have asked me.’ June nods. ‘I should have. I was in a hurry to help.’"
        "June named the sight and the guess she passed on."
        :after #("selma-rumor") :pattern "ask ?thing about the gray shape")

      (Beat "june-angle" "find-angle" june.id
        "June points back toward the bend in Copper Way. From there, the canvas stands between a passer and the side of Nila nearest the house. June holds up one hand to show the small piece of gray she remembers. ‘About that much. I could see Nila move on, but not that hand.’ The screen gives a soft flap as the air moves."
        "June showed where she stood and what the canvas hid."
        :after #("june-source") :pattern "ask ?thing where she stood")

      (Beat "nila-account" "hear-turn" nila.id
        "‘I had the bag in my right hand,’ Nila says. ‘I came around the screen and drew it close because the handle caught my cuff.’ She lets you see the edge of gray cloth, then holds it close again. ‘I didn't put it down.’ Her bright voice turns a little sharp. She wants June to understand why being called back bothered her."
        "Nila described carrying the bag around the screen."
        :after #("june-source") :pattern "ask ?thing about the turn")

      (Beat "shift-screen" "slide-screen" screen
        "June holds the canvas steady while you slide its feet from the near mark to the far mark. The feet scrape over the paving; a loose corner taps June's sleeve. She goes back toward her earlier place and looks again. Now the screen no longer cuts across Nila's hand. ‘Oh,’ June says, very quietly. ‘There was room for the whole bag to be hidden.’"
        "The screen moved to the far mark, clearing the earlier sightline."
        :after #("june-angle" "nila-account")
        :reveal #(#(screen far-mark))
        :pattern "slide ?thing toward the far mark")

      (Beat "june-corrects" "correct-sight" june.id
        "June comes back from the bend. ‘I saw something gray disappear. I saw Nila come past. I didn't see her put the bag down.’ She lets out a breath. ‘I made that part up in my head, and then I said it as if I'd seen it.’ Nila's shoulders ease. ‘That's the part I want Selma to hear,’ she says."
        "June corrected her claim after the sightline test."
        :after #("shift-screen") :pattern "ask ?thing what she can say")

      (Beat "tell-selma" "carry-correction" selma.id
        "You tell Selma what June saw and where her view stopped. June adds, ‘I said Nila left it, but I didn't see that happen.’ Selma presses a hand to her cheek. ‘And I sent the story on as if I knew.’ She turns to Nila. ‘I'm sorry I called after you. Next time I'll ask what you need before I call you back.’"
        "Selma heard June's correction and said sorry to Nila."
        :after #("june-corrects") :pattern "tell ?thing what june saw")

      (Beat "nila-wants" "ask-next" nila.id
        "Nila opens her hand and looks at her cuff. ‘I still want to fix this before I go to the shop. The handle keeps catching it, and I need both hands for a moment.’ She could leave the bag on the little mat beside her, or lend it to you for the short walk. ‘I haven't chosen yet,’ she says. ‘Which would you rather help with?’"
        "Nila asked for help making one hand free."
        :after #("tell-selma") :pattern "ask ?thing what she wants next")

      (Beat "choose-lend" "choose-loan" nila.id
        "You offer to carry the bag for Nila. She considers the mat, then gives a quick smile. ‘All right. I'll lend it to you as far as the shop. I can sort my cuff while we walk.’ She keeps the bag in her hand for now and asks you to make room in your pack before she hands it over."
        "Nila chose a short loan; she still has the bag."
        :after #("nila-wants") :group "bag-plan"
        :pattern "offer to carry the bag for ?thing")

      (Beat "lend-bag" "accept-loan" nila.id
        "You open your pack, and Nila passes you her bag by its firm handle. The gray cloth is light against your hand before you place it in the pack. Nila pulls her cuff straight and bends her wrist once. ‘Much better. Please give it back when we reach the shop,’ she says. Selma watches the handover with a small smile."
        "Nila lent the actual bag to the visitor."
        :after #("choose-lend") :reveal #(#(bag.id "pack"))
        :pattern "accept the bag from ?thing")

      (Beat "loan-grip" "test-loan" nila.id
        "You take a few steps beside Nila and adjust your pack so the bag doesn't catch at the opening. Nila tries her cuff again, this time without the handle in the way. ‘I can use my hand now,’ she says. June moves the loose edge of her own coat clear of the screen and calls, ‘I hope the shop has what you need.’"
        "The visitor tested the short carry while Nila adjusted her cuff."
        :after #("lend-bag") :carry #(bag.id)
        :pattern "test the bag grip with ?thing")

      (Beat "lend-end" "finish-loan" nila.id
        "Nila falls into step beside you on Copper Way. Her cuff sits flat, and she has both hands free. ‘I'll ask for my bag when we get there,’ she says. Selma waves from beside the screen. June starts to call something, stops, and asks instead, ‘Would you like me to come too?’ Nila grins. ‘Only if you can keep up.’"
        "Nila set off with her bag on loan."
        :after #("loan-grip") :carry #(bag.id)
        :pattern "walk on with ?thing")

      (Beat "choose-mat" "choose-mat" nila.id
        "You offer Nila the clear mat by the screen. She looks at its dry surface and nods. ‘I'll use that. I want to sort this cuff before I carry anything farther.’ She keeps the bag in her hand while you flatten one lifted corner with your shoe. June holds the screen out of the way. Nila has not put the bag down yet."
        "Nila chose the mat; she still has the bag."
        :after #("nila-wants") :group "bag-plan"
        :pattern "offer the clear mat to ?thing")

      (Beat "mat-bag" "settle-bag" nila.id
        "Nila lowers her bag onto the mat. Its handle falls in a loop over the plain gray side, and the cloth makes hardly a sound. With both hands free, she pulls her cuff out and smooths it down. ‘There,’ she says. ‘It was only a little fold, but it kept catching.’ You can now see the bag on the mat without reaching behind anyone."
        "Nila placed her bag on the mat."
        :after #("choose-mat") :reveal #(#(bag.id mat))
        :pattern "place the bag with ?thing")

      (Beat "mat-seam" "check-seam" bag.id
        "You follow the round edge with your eyes and find the seam in the gray cloth. Nila points to the handle. ‘That was the part on my cuff. The bag itself is all right.’ June leans nearer, then stops short of touching it. ‘I had much less to go on at the bend,’ she says. Nila answers, ‘Yes. Now you can ask me.’"
        "The visitor saw the bag's seam and Nila identified the handle."
        :after #("mat-bag") :pattern "check the seam on ?thing")

      (Beat "mat-end" "finish-mat" nila.id
        "Nila opens and closes her free hand and gives her cuff one last pull. ‘I can carry it without that catching now.’ Selma offers to walk with her to the shop, and Nila accepts. June folds her arms against the breeze and smiles at them. ‘I'll tell you before I move the screen again,’ she says. ‘Then you can get past without a surprise.’"
        "Nila finished adjusting her cuff after using the mat."
        :after #("mat-seam") :pattern "finish by the mat with ?thing")

      (Beat "selma-words" "repeat-words" selma.id
        "Selma takes care with the words. ‘June said Nila had left her bag behind the screen. I didn't hear her say she saw it lying there.’ Selma looks toward June, then back at you. ‘I added that picture when I called out. It seemed so clear in my head that I didn't notice I was adding anything.’"
        "Selma separated June's words from the picture she imagined."
        :after #("selma-rumor") :pattern "ask ?thing to repeat the words")

      (Beat "june-bend" "describe-bend" june.id
        "June points along the low curve of the road. ‘I was coming around there. I could see Nila's face, and I saw the gray edge for a moment. The canvas covered the rest of her side from where I stood.’ She holds her fingers a little apart. ‘I didn't walk around the screen to check. I met Selma first and spoke too soon.’"
        "June described her earlier position at the bend."
        :after #("june-angle") :pattern "ask ?thing about the bend")

      (Beat "nila-shop" "hear-shop" nila.id
        "‘I want to go to the shop while there's still time to choose,’ Nila says. She won't say what she's buying, though she lets a smile escape. ‘It's not lost, and it isn't a secret problem. I just don't want to tell you yet.’ Selma laughs. ‘That sounds like a present.’ Nila taps the side of her nose and says nothing."
        "Nila explained why she wanted to continue to the shop."
        :after #("nila-account") :pattern "ask ?thing about her shop visit")

      (Beat "screen-cloth" "feel-canvas" screen
        "You run a hand over the canvas. It is thick enough that you can't see a hand through it, though light shows around its edge. June taps the wooden frame. ‘I set it here for a little shade while I waited. I didn't think about what it would hide from someone coming around the bend.’ The canvas gives another soft flap."
        "The canvas was thick enough to hide a hand behind it."
        :after #("shift-screen") :pattern "feel the canvas on ?thing")

      (Beat "nila-cloth" "hear-cloth" nila.id
        "‘It's my shop bag,’ Nila says. ‘The cloth is gray on both sides, and there isn't a mark to tell one side from the other.’ She makes a small oval with her hands. ‘I know the handle, though. It has a firm grip.’ She says she took it from the hook at home before coming out, planning to use it today."
        "Nila described her own plain gray cloth bag."
        :after #("nila-account") :pattern "ask ?thing about the cloth")

      (Beat "selma-telling" "hear-apology" selma.id
        "‘I can tell June what I added to her words,’ Selma says. ‘She ought to know what I called out in her name.’ She gives June a shy look. ‘I pictured a bag on the ground. You didn't say that.’ June shakes her head. ‘No, I didn't. But I did say Nila left it. We both have something to put right.’"
        "Selma told June about the detail she had imagined."
        :after #("tell-selma") :pattern "ask ?thing about telling june")
    )
    :rooms [street.id "bell-green" home.id]
    :closed [home.id]
    :cast {nila.id street.id june.id street.id selma.id street.id}
    :props {bag.id nila.id
            screen near-mark
            near-mark street.id
            far-mark street.id
            mat street.id}
    :local {screen (Entity "feature" "canvas screen" #("screen")
                    "A canvas screen on a wooden frame. Its feet can slide over the paving.")
            near-mark (Entity "feature" "near mark" #()
                       "A small mark on the paving near the bend.")
            far-mark (Entity "feature" "far mark" #()
                      "A small mark on the paving clear of the earlier sightline.")
            mat (Entity "feature" "clear mat" #("mat")
                  "A small dry mat on the public path, with room for a bag.")}
    :details {bag.id "Nila's plain gray cloth bag has a firm handle and a round seam."
              street.id "Copper Way curves past the houses. A canvas screen stands on the paved edge of the public path."}
    :aliases {nila.id #("nila") june.id #("june") selma.id #("selma")
              bag.id #("bag" "cloth bag")}
    :fixtures [screen near-mark far-mark mat]
    :open-holders {near-mark "on" far-mark "on" mat "on"}
    :answers {"where is nilas bag" bag-place
              "where is the screen" screen-place
              "what did june see" june-memory
              "what did selma hear" selma-memory
              "what has nila chosen" bag-plan
              "what can june see now" june-view}
    :village v))

(setv common
  #("ask selma what she heard"
    "what did selma hear"
    "ask june about the gray shape"
    "ask june where she stood"
    "ask nila about the turn"
    "where is the screen"
    "what can june see now"
    "slide screen toward the far mark"
    "where is the screen"
    "what can june see now"
    "ask june what she can say"
    "what did june see"
    "tell selma what june saw"
    "ask nila what she wants next"
    "what has nila chosen"
    "where is nilas bag"))

(setv loan-route
  #("offer to carry the bag for nila"
    "what has nila chosen"
    "where is nilas bag"
    "accept the bag from nila"
    "what has nila chosen"
    "where is nilas bag"
    "what can june see now"
    "test the bag grip with nila"
    "walk on with nila"))

(setv mat-route
  #("offer the clear mat to nila"
    "what has nila chosen"
    "where is nilas bag"
    "place the bag with nila"
    "what has nila chosen"
    "where is nilas bag"
    "what can june see now"
    "check the seam on bag"
    "finish by the mat with nila"))

(setv extra
  #("ask selma to repeat the words"
    "ask june about the bend"
    "ask nila about her shop visit"
    "feel the canvas on screen"
    "ask nila about the cloth"
    "ask selma about telling june"))

(setv walkthroughs
  {"lend-end" (+ common loan-route)
   "mat-end" (+ common mat-route)})

(setv optional-walkthroughs
  {"lend-end" (+ common extra loan-route)
   "mat-end" (+ common extra mat-route)})
