"A listening round on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "lou-hart-gloves")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-21-gorse-way")
      road (v.fact "gorse-way")
      mat "listening-round-mat"
      board "listening-round-board"
      tray "listening-round-tray"
      clapper "listening-round-clapper")

(assert (= (get lou.fields "pronouns") "they"))
(assert (= (get kit.fields "pronouns") "he"))
(assert (and (= (gloves.one "owner") lou.id)
             (= (gloves.attribute "base") "wool")
             (gloves.allowed? "shift" lou.id)
             (gloves.allowed? "lend" lou.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in usha.id (lou.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("lou-hart-gloves" "lou-hart" "kit-hart"
                     "usha-patel" "gorsewell-21-gorse-way" "gorse-way"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn kit-role [w]
  (cond
    (in "swap-roles" w.story)
      "Kit opened his eyes halfway through the round. He is the sound guide now."
    (in "hear-answer" w.story)
      "Kit has his eyes shut. He heard the tap beside the gloves and is ready to change roles."
    (in "lay-gloves" w.story)
      "Kit has his eyes shut and is listening for a sound that will tell him where the gloves are."
    True
      "Kit has his eyes shut for the listening round. He is waiting for a sound."))

(defn lou-role [w]
  (if (in "swap-roles" w.story)
    "Lou has their eyes shut for the second half. They are listening while Kit makes the sound."
    "Lou can see during the first half. They are watching Kit and keeping their eyes open."))

(defn clapper-place [w]
  (at-item w clapper))

(defn round-plan [w]
  (cond
    (in "choose-tray" w.story)
      "The tray is the chosen place. Choosing it did not move the gloves."
    (in "choose-hand" w.story)
      "Kit's hand is the chosen place. Choosing it did not move the gloves."
    (in "weigh-places" w.story)
      "The tray and Kit's hand are both possible places. Nobody has chosen one yet."
    True
      "There is no second-half place chosen yet."))

(defn wrong-guess [w]
  (cond
    (in "kit-guesses" w.story)
      "Kit heard a tap at the board and guessed that the gloves were there. Lou saw him reach toward the board; the gloves were on the mat."
    (in "tap-board" w.story)
      "The tap came from the board. Kit has not yet said where he thinks the gloves are."
    True
      "Kit has not yet made a guess about the gloves."))

(setv story-type
  (connected-story
    "Lou's Quiet Gloves"
    road.id
    "A sharp clack comes from the pavement, and Kit reaches the wrong way. He has shut his eyes for a listening game with Lou's gloves. The gloves themselves make no sound. Lou is holding them, Usha has stopped beside the game, and Kit wants a fair chance to find them by hearing. You have an idea about how to help."
    "Help Kit hear where the gloves are, then change the listening round so Lou can take a turn."
    {"tray-end" #("gloves-on-tray"
                  "The red gloves remain on the tray while Lou listens to Kit's last tap.")
     "hand-end" #("gloves-in-hand"
                  "Lou has the red gloves in their hand, and Kit holds the clapper.")}

    #((Beat "wave-idea" "wave-idea" lou.id
       "You wave toward Lou's gloves. Kit keeps his eyes shut and turns his head toward your sleeve, but the wool gives him nothing to hear. ‘No,’ Lou says, not in a rude way. ‘A wave won't reach him while he's listening.’ Kit grins. ‘I heard your coat, not the gloves.’ Usha folds her arms against the cool air. ‘Give the boy a sound with a place,’ she says."
       "A wave failed to tell Kit where the silent gloves were."
       :pattern "wave to ?thing about the gloves")

      (Beat "lay-gloves" "lay-gloves" lou.id
       "Lou kneels and lays their red wool gloves on a small mat on the pavement. They keep the pair together. Kit listens hard, but the soft wool makes no clear sound as it settles. ‘They're down,’ Lou says. Kit holds out his hands without moving his feet. ‘That tells me when,’ he says, ‘not where.’ Usha points out a wooden board a little way from the mat."
       "Lou placed the gloves on the mat."
       :after #("wave-idea")
       :reveal #(#(gloves.id mat))
       :pattern "lay the gloves with ?thing")

      (Beat "tap-board" "tap-board" board
       "You tap the wooden board with a finger. The dry knock is easy to hear, much louder than the gloves settling on the mat. Kit turns toward it at once. Usha opens her mouth, then waits to see what he will say. The board is a little way from the mat; the sound has given Kit a place, but not the place you meant."
       "The visitor tapped the board away from the gloves."
       :after #("lay-gloves")
       :pattern "tap ?thing with a finger")

      (Beat "kit-guesses" "kit-guesses" kit.id
       "‘There!’ Kit says, and reaches toward the board. His fingers meet wood, not wool. He opens his hand flat and feels only the hard surface. ‘I thought the knock was beside them.’ Lou's face goes tight. ‘I thought it would be clear too. We heard the right sound but gave you the wrong place.’ Kit keeps his eyes shut. He wants another try, not an answer shown to him."
       "Kit guessed the board and found wood rather than gloves."
       :after #("tap-board")
       :pattern "invite ?thing to guess")

      (Beat "usha-witness" "usha-witness" usha.id
       "‘I saw his hand go to the board,’ Usha says. ‘The tap was there, so I would have guessed there too.’ She bends a finger and knocks once against her own palm. ‘The sound has to be close to what he's finding. A loud sound on its own won't do it.’ Kit says he likes the knock; he just wants it in the right place."
       "Usha described Kit's earlier reach and suggested a closer sound."
       :after #("kit-guesses")
       :pattern "ask ?thing what she saw")

      (Beat "lend-clapper" "lend-clapper" lou.id
       "Lou brings out a little wooden clapper. ‘You can borrow this for the round,’ they say, and place it in your hand. Its two pieces click when you press them together. ‘Try making the sound beside the gloves instead of over by the board.’ Kit raises his chin toward the click. ‘Don't tell me yet,’ he says. ‘Let me hear where you put it.’"
       "Lou lent the clapper to the visitor."
       :after #("kit-guesses")
       :reveal #(#(clapper "pack"))
       :pattern "borrow the clapper from ?thing")

      (Beat "tap-mat" "tap-mat" mat
       "You crouch at the mat and press the clapper beside the red gloves. Click. The sound is small but clear in the quiet air. You leave the gloves where Lou put them. Kit turns away from the board and toward the new sound. Usha watches his hands instead of pointing. ‘Again, please,’ Kit says, and you give him one more click from the same place."
       "The visitor sounded the clapper beside the gloves."
       :after #("lend-clapper")
       :carry #(clapper)
       :pattern "tap beside the gloves on ?thing")

      (Beat "hear-answer" "hear-answer" kit.id
       "Kit points toward the mat. ‘There, by that click.’ Lou looks from his finger to the gloves and laughs. ‘Yes. You found the place by hearing it.’ Kit lets his hands fall rather than reaching for the pair. ‘My turn to make the sound now,’ he says. ‘Lou, will you listen?’ Lou agrees, though they ask for a moment to stop their laughs first."
       "Kit identified the mat by the sound beside the gloves."
       :after #("tap-mat")
       :pattern "hear the answer from ?thing")

      (Beat "swap-roles" "swap-roles" kit.id
       "You pass the clapper to Kit. He opens his eyes and looks at the mat; Lou shuts theirs. ‘I can see where the gloves are now,’ Kit says. ‘I'll make the sound, and you can find them.’ Lou holds out an empty hand with a smile. Usha stands where she can watch both of them. The gloves stay on the mat while the players change jobs."
       "Kit took the clapper and became the guide; Lou became the listener."
       :after #("hear-answer")
       :carry #(clapper)
       :reveal #(#(clapper kit.id))
       :pattern "change roles with ?thing")

      (Beat "weigh-places" "weigh-places" usha.id
       "Usha points out a shallow tray beside the mat. ‘Kit could move the gloves there and sound the tray,’ she says. Kit has another idea: ‘Or I could hold the gloves and click by my hand. Lou could come to me.’ Lou keeps their eyes shut. ‘You choose,’ they tell you. ‘I want to find them either way.’ Neither suggestion moves the gloves."
       "Usha and Kit offered two places for the second half."
       :after #("swap-roles")
       :pattern "weigh the two places with ?thing")

      (Beat "choose-tray" "choose-tray" kit.id
       "You choose the tray. Kit looks at its shallow sides and nods. ‘I can click against the edge, then Lou can feel for the gloves inside.’ Usha likes that the tray will give Lou a clear edge to find. Lou waits with their eyes shut and hands still. Kit has agreed to the plan, but the gloves remain on the mat until he moves them."
       "The visitor chose the tray; the gloves stayed on the mat."
       :after #("weigh-places")
       :group "glove-place"
       :pattern "choose the tray with ?thing")

      (Beat "tray-move" "tray-move" kit.id
       "Kit lifts the gloves together from the mat and sets them in the shallow tray. One red cuff falls over the edge; he draws it back inside so Lou will find the pair together. The mat is empty now. Lou hears the tray give a faint rattle, but waits for Kit's clear signal. ‘Nearly ready,’ he says, holding the clapper above the rim."
       "Kit moved Lou's gloves from the mat into the tray."
       :after #("choose-tray")
       :reveal #(#(gloves.id tray))
       :pattern "shift the gloves onto the tray with ?thing")

      (Beat "tray-sound" "tray-sound" kit.id
       "Kit taps the clapper against the tray's edge. The sound has a hard little ring after the click. Lou turns toward it, then stops. ‘Once more, please.’ Kit taps again without moving the tray. Usha watches Lou's hand come forward and says nothing; the sound is doing the work. Kit looks pleased that the second tap came from the same place as the first."
       "Kit sounded the tray beside the gloves."
       :after #("tray-move")
       :pattern "sound the tray with ?thing")

      (Beat "tray-follow" "tray-follow" lou.id
       "Lou follows the sound with an open hand. Their fingertips meet the tray's edge, then the soft wool inside. ‘Found it,’ they say, touching a cuff without lifting the gloves. Kit lets the clapper rest in his hand. ‘You found the edge first,’ he says. ‘That helped,’ Lou answers. Usha smiles at the little red pair still resting inside the tray."
       "Lou found the tray and felt the gloves without lifting them."
       :after #("tray-sound")
       :pattern "follow the tray sound with ?thing")

      (Beat "tray-end" "tray-end" lou.id
       "Lou leaves the gloves in the tray and keeps a finger on its rim. ‘I thought I'd reach straight for the wool,’ they say. ‘The edge gave me somewhere to begin.’ Kit makes one last quiet click beside the tray, and Lou points toward it. Usha laughs. ‘Now I know where to find my listeners if my lunch gets cold.’ Kit offers her a turn."
       "The gloves remained in the tray at the end of the round."
       :after #("tray-follow")
       :pattern "leave the gloves on the tray with ?thing")

      (Beat "choose-hand" "choose-hand" kit.id
       "You choose Kit's hand. ‘I'll hold the gloves together and click beside them,’ he says. Lou turns their empty palm upward, ready to listen. Usha asks Kit to stand still for the signal, and he plants both boots on the pavement. The gloves have not moved yet; they are still on the mat. Kit waits until Lou says they are ready."
       "The visitor chose Kit's hand; the gloves stayed on the mat."
       :after #("weigh-places")
       :group "glove-place"
       :pattern "choose a hand with ?thing")

      (Beat "hand-lift" "hand-lift" kit.id
       "Kit picks up the gloves from the mat and holds them together in one hand. The red cuffs hang over his fingers; the mat is empty. In his other hand he holds the clapper. Lou keeps their eyes shut and listens to the small movement of his boots. ‘That's me getting ready,’ Kit says. ‘The click will be beside the gloves.’"
       "Kit lifted Lou's gloves from the mat and held them."
       :after #("choose-hand")
       :reveal #(#(gloves.id kit.id))
       :pattern "lift the gloves with ?thing")

      (Beat "hand-sound" "hand-sound" kit.id
       "Kit clicks the clapper close to the hand holding the gloves. Lou turns toward him. He clicks again, keeping both hands in the same place. ‘I can hear you,’ Lou says. ‘A little to my left.’ Usha watches the space between their hands. Kit's voice is quiet, but the wooden click carries clearly; he waits for Lou to reach toward it."
       "Kit clicked beside the gloves in his hand."
       :after #("hand-lift")
       :pattern "sound the hand with ?thing")

      (Beat "hand-pass" "hand-pass" lou.id
       "Lou reaches toward the click and finds Kit's hand. ‘Here they are,’ he says. He places the pair in Lou's open palm and lets go. Lou closes their fingers around the soft wool, keeping their eyes shut. ‘I heard the click, then felt your hand,’ they say. Usha watches Kit move his empty hand away while he keeps the clapper in the other."
       "Kit passed the gloves into Lou's hand."
       :after #("hand-sound")
       :reveal #(#(gloves.id lou.id))
       :pattern "pass the gloves to ?thing")

      (Beat "hand-end" "hand-end" lou.id
       "Lou holds the gloves against their coat. ‘I didn't know whether I'd find your hand or the gloves first,’ they tell Kit. ‘Your hand was a good place to start.’ Kit clicks once more and Lou points toward the sound. Usha gives a low laugh. ‘You two can make a game out of almost anything.’ Kit asks whether she would like the next turn."
       "Lou held the gloves at the end of the round."
       :after #("hand-pass")
       :pattern "finish the hand round with ?thing")

      (Beat "usha-morning" "usha-morning" usha.id
       "‘I've been up since the bread needed me,’ Usha says. ‘I came out because I wanted a quiet bit of air before lunch. Then I heard a clack and Kit saying, “Not fair!”’ She gives him a quick smile. ‘I don't mind waiting a little. I want to see whether you can make a sound that tells someone where to reach.’ Kit promises to make it a good one."
       "Usha described why she stopped to watch."
       :after #("wave-idea")
       :pattern "ask ?thing about her morning")

      (Beat "lou-wool" "lou-wool" lou.id
       "‘The gloves are wool, and the red is easy to see,’ Lou says. ‘They're for keeping my hands warm, not for making a noise.’ They rub a thumb against a finger as if feeling the soft surface. ‘I brought them out from their hook at home. If you want to borrow them another time, ask me first.’ Kit says that the absence of noise makes the game harder."
       "Lou described their wool gloves and how they use them."
       :after #("wave-idea")
       :pattern "ask ?thing about the wool"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lou.id road.id kit.id road.id usha.id road.id}
    :props {gloves.id lou.id
            mat road.id
            board road.id
            tray road.id
            clapper lou.id}
    :local {mat (Entity "feature" "small mat" #("mat")
                        "A small mat lies on the pavement.")
            board (Entity "feature" "wooden board" #("board")
                          "A wooden board lies a little way from the mat.")
            tray (Entity "feature" "shallow tray" #("tray")
                         "A shallow tray has a hard edge and room for a pair of gloves.")
            clapper (Entity "item" "wooden clapper" #("clapper")
                            "Two small pieces of wood make a click when pressed together.")}
    :details {gloves.id "A pair of plain red wool gloves with gray trim."
              road.id "The paved way is quiet enough to hear a small wooden click."}
    :aliases {lou.id #("lou")
              kit.id #("kit")
              usha.id #("usha")
              gloves.id #("gloves")}
    :fixtures [gloves.id mat board tray]
    :open-holders {mat "on" board "on" tray "in"}
    :answers {"where are lous gloves" gloves-place
              "how is kit playing" kit-role
              "how is lou playing" lou-role
              "where is the clapper" clapper-place
              "what is the plan" round-plan
              "what was the wrong guess" wrong-guess}
    :village v))

(setv common
  #("wave to lou about the gloves"
    "where are lous gloves"
    "lay the gloves with lou"
    "where are lous gloves"
    "tap board with a finger"
    "invite kit to guess"
    "what was the wrong guess"
    "ask usha what she saw"
    "borrow the clapper from lou"
    "where is the clapper"
    "tap beside the gloves on mat"
    "hear the answer from kit"
    "how is kit playing"
    "change roles with kit"
    "how is kit playing"
    "how is lou playing"
    "where is the clapper"
    "weigh the two places with usha"))

(setv tray-route
  #("choose the tray with kit"
    "what is the plan"
    "where are lous gloves"
    "shift the gloves onto the tray with kit"
    "where are lous gloves"
    "sound the tray with kit"
    "follow the tray sound with lou"
    "leave the gloves on the tray with lou"))

(setv hand-route
  #("choose a hand with kit"
    "what is the plan"
    "where are lous gloves"
    "lift the gloves with kit"
    "where are lous gloves"
    "sound the hand with kit"
    "pass the gloves to lou"
    "where are lous gloves"
    "finish the hand round with lou"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common #("ask usha about her morning"
                           "ask lou about the wool") tray-route)
   "hand-end" (+ common #("ask usha about her morning"
                           "ask lou about the wool") hand-route)})
