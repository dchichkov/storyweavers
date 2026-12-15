"Edna's missing middle and Oona's shopping bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "oona-bell-cloth-bag")
      oona (v.fact "oona-bell")
      edna (v.fact "edna-marsh")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      rise (v.fact "kite-rise")
      red "bell-game-red-pebble"
      blue "bell-game-blue-pebble"
      mat "bell-game-mat"
      patch "bell-game-patch")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.one "owner") oona.id)))
(assert (bag.allowed? "shift" oona.id))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get oona.fields "pronouns") "she")
             (= (get edna.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (in rise.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("oona-bell-cloth-bag" "oona-bell" "edna-marsh"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise"))

(defn red-place [w] (at-item w red))
(defn blue-place [w] (at-item w blue))
(defn bag-place [w] (at-item w bag.id))

(defn prediction-state [w]
  (cond
    (in "tilt-mat" w.story)
      "You predicted that the red pebble would stay. When you raised the mat, it rolled onto the patch."
    (in "predict-stay" w.story)
      "You predicted that the red pebble would stay on the mat. The mat has not been raised yet."
    True
      "You have not made a prediction about the red pebble yet."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
      "Edna has played the middle she remembered. The red pebble came out of the bag."
    (in "new-end" w.story)
      "Oona and Edna played a new middle. You have the red pebble."
    (in "old-choice" w.story)
      "You chose to try Edna's remembered middle. She is still working it out."
    (in "new-choice" w.story)
      "You chose to make a new middle with Oona and Edna."
    (in "compare-games" w.story)
      "Edna wants to try remembering; Oona would also like to make a new middle. The choice is yours."
    True
      "Edna remembers the beginning and the end of a game, but not its middle."))

(defn memory-state [w]
  (cond
    (in "recall-seam" w.story)
      "The sight of the seam brought a middle back to Edna: hide the red pebble in the bag, then guess."
    (in "old-choice" w.story)
      "Edna is trying to remember the middle, but it has not come back yet."
    True
      "Edna remembers a pebble at the beginning and a guess at the end. She has not recalled the middle."))

(setv story-type
  (connected-story
    "Oona's Bag and the Missing Middle"
    street.id
    "A red pebble rolls across Birch Walk toward your boot. Oona reaches for it and misses. Beside her, Edna gives a small shout, then laughs. ‘That's how the game began! But what came between the pebble and the guess?’ Oona wants to play now, not wait all afternoon for the missing part."
    "Help Oona and Edna test the pebble, then play a remembered or a new middle."
    {"old-end" #("remembered-middle"
                  "The bag lies on the mat beside the two pebbles. Edna is looking at the seam with a smile.")
     "new-end" #("new-middle"
                  "You hold the red pebble. The blue one rests on the patch, and Oona has her bag.")}

    #((Beat "catch-pebble" "catch-pebble" oona.id
       "You stop the red pebble with your boot and pick it up before it reaches the curb. Oona bends beside you, her glasses low on her nose. ‘I nearly had it,’ she says. Edna opens her hand for the pebble, but waits for you to offer it. The little stone feels cool and smooth against your palm."
       "You caught the rolling red pebble."
       :reveal #(#(red "pack"))
       :pattern "catch the rolling pebble with ?thing")

      (Beat "offer-pebble" "offer-pebble" edna.id
       "You give Edna the red pebble. She closes her fingers around it and says, ‘There was a pebble, and at the end somebody had to guess. I can't get from one to the other.’ Oona leans forward. ‘Was there a bag?’ Edna thinks for a moment. ‘There might have been. I don't want to say yes just because you did.’"
       "Edna holds the red pebble and cannot remember the middle."
       :after #("catch-pebble")
       :reveal #(#(red edna.id))
       :pattern "offer the pebble to ?thing")

      (Beat "fetch-bag" "fetch-bag" oona.id
       "Oona says, ‘I've got my shopping bag inside. I'll fetch it.’ She goes up the front path and comes back with the small brown cloth bag in her hand. Its gray trim follows the round edge. ‘You can help us play with it,’ she says. Edna looks at the bag but does not yet say she remembers it."
       "Oona brought her own bag outside."
       :after #("offer-pebble")
       :reveal #(#(bag.id oona.id))
       :pattern "invite ?thing to fetch her bag")

      (Beat "spread-mat" "spread-mat" oona.id
       "Oona spreads a small cloth mat on the pavement and sets a blue pebble on it. ‘That can be the other one,’ she says. The bag stays in her hand. Edna watches the blue pebble settle near the middle. ‘We had a place for the stones, I'm sure of that. But perhaps we didn't have a mat quite like this.’"
       "Oona spread a mat and set the blue pebble on it."
       :after #("fetch-bag")
       :reveal #(#(mat street.id) #(blue mat))
       :pattern "spread the game mat with ?thing")

      (Beat "set-red" "set-red" edna.id
       "Edna puts the red pebble near the edge of the mat, a little way from the blue one. Oona points at the cloth. ‘If we lift this side just a bit, will the red one stay?’ Edna peers at the pebble and says she thinks it will. She keeps her hand back so that you can make your own guess."
       "Edna placed the red pebble on the mat."
       :after #("spread-mat")
       :reveal #(#(red mat))
       :pattern "ask ?thing to set the red pebble")

      (Beat "predict-stay" "predict-stay" oona.id
       "You predict that the red pebble will stay on the mat when its edge is raised. Oona makes a small circle with her finger above the stone, without touching it. ‘I think it might go,’ she says. Edna says she expects it to stay too. Nobody lifts the mat yet; the red pebble is still where Edna placed it."
       "You predicted that the red pebble would stay."
       :after #("set-red")
       :pattern "predict the red pebble will stay with ?thing")

      (Beat "tilt-mat" "tilt-mat" oona.id
       "You raise the edge of the mat with Oona. The red pebble rolls across the cloth and drops onto the clear patch beside it. The blue pebble stays where it is. ‘Oh!’ says Edna. ‘I was wrong too. I thought the cloth would hold it.’ Oona lowers the mat again and points to the red stone on the pavement."
       "The red pebble rolled onto the patch; the blue pebble stayed."
       :after #("predict-stay")
       :reveal #(#(red patch))
       :pattern "tilt the mat with ?thing")

      (Beat "recover-red" "recover-red" edna.id
       "Edna bends carefully and picks up the red pebble from the patch. ‘It went farther than I thought,’ she says. Oona grins. ‘My guess was right that time. Can we play the other game now?’ Edna turns the pebble in her fingers. She would like to remember the missing part, but she does not want Oona to wait forever."
       "Edna picked up the red pebble."
       :after #("tilt-mat")
       :reveal #(#(red edna.id))
       :pattern "recover the red pebble with ?thing")

      (Beat "compare-games" "compare-games" edna.id
       "Edna says, ‘We could try to bring the old middle back. The bag might help me remember.’ Oona has another idea: leave one pebble on the mat, move the other, and make a new guessing game. ‘Then we can play it today,’ she says. Edna looks at you. Neither has moved a pebble for either game yet."
       "Edna and Oona offered two ways to play."
       :after #("recover-red")
       :pattern "compare the two games with ?thing")

      (Beat "old-choice" "old-choice" edna.id
       "You choose to try the old middle. Edna presses the red pebble lightly between finger and thumb. ‘Give me a moment,’ she says. Oona is ready with her bag, though she hasn't handed it over or put anything in it. The blue pebble stays on the mat. Edna asks to see the bag a little closer."
       "You chose to help Edna remember."
       :after #("compare-games")
       :group "middle-choice"
       :pattern "choose the remembered middle with ?thing")

      (Beat "recall-seam" "recall-seam" oona.id
       "Oona turns the bag so Edna can see its seam. Edna touches the trim and gives a quick smile. ‘I remember now! The red pebble went inside, and someone guessed where it was before we showed it.’ Oona asks, ‘Can I be the one who opens it?’ Edna agrees. Oona still holds the empty bag."
       "The seam helped Edna remember a hidden pebble and a guess."
       :after #("old-choice")
       :pattern "show the bag seam to ?thing")

      (Beat "hide-red" "hide-red" edna.id
       "Edna slips the red pebble into Oona's bag. Oona sets the bag on the mat, keeping its opening turned away from you. The blue pebble remains in sight beside it. ‘Now you have to say where the red one is,’ Edna says. Her voice is quiet, but she is watching your face with a quick, pleased smile."
       "Edna hid the red pebble in the bag; Oona set the bag on the mat."
       :after #("recall-seam")
       :reveal #(#(red bag.id) #(bag.id mat))
       :pattern "hide the red pebble with ?thing")

      (Beat "guess-bag" "guess-bag" oona.id
       "‘In the bag,’ you say. Oona opens it and tips the red pebble onto the mat beside the blue one. It gives a soft tap against the other stone. ‘You knew because you saw us,’ she says with a laugh. Edna laughs too. ‘That's a good way to learn the middle. Next time we'll ask you to shut your eyes.’"
       "Oona tipped the red pebble from the bag onto the mat."
       :after #("hide-red")
       :reveal #(#(red mat))
       :pattern "guess the bag with ?thing")

      (Beat "old-end" "old-end" edna.id
       "Edna taps the cloth beside the pebbles. ‘That's the part I couldn't find. First the pebble, then the bag, then the guess.’ Oona runs a finger along the gray trim. ‘Next time I'll do the hiding,’ she says. Edna gives her a careful look. ‘Then next time I may have to close my eyes.’"
       "Edna and Oona played the remembered middle."
       :after #("guess-bag")
       :pattern "finish the remembered game with ?thing")

      (Beat "new-choice" "new-choice" oona.id
       "You choose to make a new middle. Oona gives Edna a bright look. ‘We can use both colors, and you can make a guess too.’ Edna opens her hand just enough to look at the red pebble. She has not put it down. Oona keeps hold of her bag; the blue pebble stays on the mat."
       "You chose to make a new middle."
       :after #("compare-games")
       :group "middle-choice"
       :pattern "choose a new middle with ?thing")

      (Beat "set-two" "set-two" edna.id
       "Edna sets the red pebble on the mat beside the blue one. Oona says, ‘Let's see both colors first. Then one can go to the patch, and one can go in a hand.’ Edna looks from the mat to your hand. ‘I'll try to remember which goes where. Don't tell me until I've made my guess.’"
       "Edna placed the red pebble beside the blue one."
       :after #("new-choice")
       :reveal #(#(red mat))
       :pattern "set out both colors with ?thing")

      (Beat "slide-blue" "slide-blue" oona.id
       "You slide the blue pebble off the mat and onto the clear patch. It makes a little sound on the pavement. The red pebble remains on the cloth. Oona watches your hand, then asks Edna to turn away for the next move. Edna turns her head toward the street with a smile. ‘I can still hear you both,’ she says."
       "You moved the blue pebble onto the patch."
       :after #("set-two")
       :reveal #(#(blue patch))
       :pattern "slide the blue pebble with ?thing")

      (Beat "pocket-red" "pocket-red" edna.id
       "While Edna faces the street, you pick up the red pebble from the mat and close your hand around it. Oona says, ‘All right, Edna. Which color is in the visitor's hand?’ Edna turns back. She saw both stones on the mat earlier; now she can see the blue one on the patch, but not the red one."
       "You picked up the red pebble while Edna looked away."
       :after #("slide-blue")
       :reveal #(#(red "pack"))
       :pattern "hide a color from ?thing")

      (Beat "new-end" "new-end" oona.id
       "‘Red,’ says Edna. You open your hand and show her the pebble. Oona claps once. ‘You could see the blue one!’ Edna nods. ‘That helped. Next time we might hide both and listen instead.’ Oona keeps her bag in her hand and asks whether Edna wants another turn. Edna says yes before Oona has finished asking."
       "Edna guessed red in the new game."
       :after #("pocket-red")
       :pattern "finish the new game with ?thing")

      (Beat "bag-talk" "bag-talk" oona.id
       "Oona says the little cloth bag is hers and she uses it for shopping. She likes its firm grip and the gray trim around the edge. ‘It doesn't have a picture on either side,’ she says. ‘I can tell it's mine anyway.’ She suggests looking at the seam if Edna wants something to help her think."
       "Oona described her shopping bag."
       :after #("fetch-bag")
       :pattern "ask ?thing about her shopping bag")

      (Beat "memory-talk" "memory-talk" edna.id
       "Edna says she remembers playing a guessing game, but she cannot tell you every time she played it or who first thought of it. ‘A game can change when people play,’ she says. ‘I like hearing what Oona wants to try as well.’ Oona says that a game with two colors sounds better than a game with none."
       "Edna spoke about remembering and changing games."
       :after #("compare-games")
       :pattern "ask ?thing about remembering games")

      (Beat "roll-talk" "roll-talk" oona.id
       "Oona remembers watching the red pebble roll when you lifted the mat together. ‘I thought it would move, but I didn't know it would go right off,’ she says. She holds her hands a short way apart to show how far she expected it to travel. ‘The blue one stayed. Perhaps its place on the mat mattered.’"
       "Oona described what she saw during the test."
       :after #("tilt-mat")
       :pattern "ask ?thing about the rolling test"))

    :rooms [street.id rise.id home.id]
    :closed [home.id]
    :cast {oona.id street.id edna.id street.id}
    :props {bag.id home.id red street.id blue None mat None patch street.id}
    :local {red (Entity "item" "red pebble" #("red stone")
                        "A small, smooth red pebble.")
            blue (Entity "item" "blue pebble" #("blue stone")
                         "A small blue pebble.")
            mat (Entity "feature" "game mat" #("mat")
                        "A small cloth mat for the pebbles.")
            patch (Entity "feature" "clear patch" #("patch")
                          "A clear patch of pavement beside the game.")}
    :fixtures [bag.id red blue mat patch]
    :open-holders {mat "on" patch "on"}
    :aliases {oona.id #("oona") edna.id #("edna") bag.id #("bag")}
    :answers {"where is the red pebble" red-place
              "where is the blue pebble" blue-place
              "where is oonas bag" bag-place
              "what was the prediction" prediction-state
              "which game are we playing" game-state
              "what does edna remember" memory-state}
    :village v))

(setv common
  #("catch the rolling pebble with oona"
    "where is the red pebble"
    "offer the pebble to edna"
    "where is the red pebble"
    "where is oonas bag"
    "invite oona to fetch her bag"
    "where is oonas bag"
    "where is the blue pebble"
    "spread the game mat with oona"
    "where is the blue pebble"
    "where is the red pebble"
    "ask edna to set the red pebble"
    "where is the red pebble"
    "what was the prediction"
    "predict the red pebble will stay with oona"
    "what was the prediction"
    "tilt the mat with oona"
    "what was the prediction"
    "where is the red pebble"
    "recover the red pebble with edna"
    "where is the red pebble"
    "compare the two games with edna"))

(setv walkthroughs
  {"old-end"
   (+ common
      #("which game are we playing"
        "choose the remembered middle with edna"
        "which game are we playing"
        "what does edna remember"
        "show the bag seam to oona"
        "what does edna remember"
        "where is oonas bag"
        "where is the red pebble"
        "hide the red pebble with edna"
        "where is oonas bag"
        "where is the red pebble"
        "guess the bag with oona"
        "where is the red pebble"
        "finish the remembered game with edna"))

   "new-end"
   (+ common
      #("which game are we playing"
        "choose a new middle with oona"
        "which game are we playing"
        "where is the red pebble"
        "set out both colors with edna"
        "where is the red pebble"
        "where is the blue pebble"
        "slide the blue pebble with oona"
        "where is the blue pebble"
        "where is the red pebble"
        "hide a color from edna"
        "where is the red pebble"
        "finish the new game with oona"))})

(setv optional-walkthroughs
  {"old-end"
   (+ common
      #("ask oona about her shopping bag"
        "ask edna about remembering games"
        "ask oona about the rolling test"
        "choose the remembered middle with edna"
        "show the bag seam to oona"
        "hide the red pebble with edna"
        "guess the bag with oona"
        "finish the remembered game with edna"))
   "new-end"
   (+ common
      #("choose a new middle with oona"
        "set out both colors with edna"
        "slide the blue pebble with oona"
        "hide a color from edna"
        "ask oona about her shopping bag"
        "ask edna about remembering games"
        "ask oona about the rolling test"
        "finish the new game with oona"))})
