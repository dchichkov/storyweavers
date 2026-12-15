"An unexpected welcome outside the barber shop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "northmere-barber-shop-coat-peg-location-marker")
      shop (v.fact "northmere-barber-shop")
      peg (v.fact "northmere-barber-shop-coat-peg")
      lane (v.fact "northmere-lane")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      orla (v.fact "orla-finn")
      cloth "welcome-cloth"
      box "welcome-box"
      crossing "welcome-path-strip"
      ledge "welcome-low-ledge"
      away "welcome-away-place")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.one "owner") shop.id)))
(assert (and (marker.allowed? "shift" aled.id)
             (marker.allowed? "lend" aled.id)))
(assert (and (= (peg.one "building") shop.id)
             (= (get (get peg.slots "shelf") "access") "keeper")))
(assert (and (= (lane.attribute "access") "open")
             (= (shop.one "street") lane.id)))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")
             (= (get orla.fields "pronouns") "she")
             (in aled.id (luka.targets "parent"))))

(setv entry-room lane.id
      anchor-facts #("northmere-barber-shop-coat-peg-location-marker"
                     "northmere-barber-shop"
                     "northmere-barber-shop-coat-peg"
                     "northmere-lane"
                     "aled-pond"
                     "luka-pond"
                     "orla-finn"))

(defn cloth-place [w] (at-item w cloth))
(defn marker-place [w] (at-item w marker.id))

(defn path-state [w]
  (cond
    (in "clear-path" w.story)
      "The cloth no longer crosses the path. The strip of paving is clear."
    (in "test-cloth" w.story)
      "The cloth crosses the path where Luka stretched it. There is room to lift it clear."
    True
      "The path is clear. Luka has not stretched the cloth across it."))

(defn arrival-state [w]
  (if (in "orla-arrives" w.story)
    "Orla has arrived on Northmere Lane."
    "Orla has not arrived at the welcome yet."))

(defn welcome-state [w]
  (cond
    (in "fold-end" w.story)
      "Orla has seen the folded cloth welcome."
    (in "voice-end" w.story)
      "Orla has heard the spoken welcome."
    (in "show-fold" w.story)
      "Orla has seen the folded cloth, but the welcome is not finished."
    (in "make-fold" w.story)
      "The cloth is folded on the ledge. Orla has not been shown it yet."
    (in "practice-words" w.story)
      "Luka and the visitor have practiced the words; Orla has not heard the finished welcome."
    (in "choose-fold" w.story)
      "The folded welcome has been chosen. The cloth has not been folded yet."
    (in "choose-voice" w.story)
      "The spoken welcome has been chosen. The words have not been practiced yet."
    True
      "No welcome has been chosen yet."))

(defn scene-state [w]
  (+ (cloth-place w) " " (marker-place w) " "
     (path-state w) " " (arrival-state w)))

(setv story-type
  (connected-story
    "Luka's Welcome at the Ledge"
    lane.id
    "A yellow cloth flicks into the air outside the shut barber shop. Luka catches one corner, but the other nearly brushes the paving. ‘Orla will be here any minute,’ he says. ‘I wanted her welcome to be a surprise.’ Aled stands at the shop door with something small in his hand. People can pass along Northmere Lane, and Luka has not yet decided where the cloth should go."
    "Help Luka make a welcome for Orla without leaving the cloth across the public path."
    {"fold-end" #("folded-welcome" "The yellow fold and the blue marker remain on the ledge.")
     "voice-end" #("spoken-welcome" "Luka holds the cloth; Aled holds the marker. The path is clear.")}
    #(
      (Beat "greet-luka" "greet-welcome" luka.id
        "Luka catches the corner against his coat. ‘Orla said she'd meet us here. I want to give her a welcome she doesn't expect.’ He grins, then lowers his voice. ‘Not a great big one. Just one that says we were glad she came.’ Aled watches the lane. ‘She may be late,’ he says, ‘but we can be ready without taking up the whole path.’"
        "Luka wants a small surprise welcome."
        :pattern "hear the welcome idea from ?thing")
      (Beat "trace-edge" "trace-edge" luka.id
        "You trace a line with your finger beside the shop, leaving the paving free. Luka follows it with his eyes. A low ledge is there, and a small box stands close to the wall. ‘The cloth would show better across the path,’ he says. Aled looks curious. ‘Show me what you mean before we ask anyone to walk past it.’"
        "Luka noticed the ledge but wanted the cloth to show."
        :after #("greet-luka")
        :pattern "trace the open edge with ?thing")
      (Beat "test-cloth" "test-cloth" luka.id
        "Luka stretches the cloth from the box across a strip of the path. For a moment the yellow is bright against the gray paving. Then a passer approaches, sees the cloth and stops short. Luka's smile goes. ‘I thought there was more room,’ he says. The passer waits while Luka holds his end; the cloth still crosses the strip."
        "Luka's test left the cloth across the path."
        :after #("trace-edge")
        :reveal #(#(cloth crossing))
        :pattern "test the cloth idea with ?thing")
      (Beat "clear-path" "clear-welcome-path" cloth
        "You lift the cloth clear and fold it onto the box beside the wall. The passer walks through, giving Luka a quick nod. Luka watches the space the cloth had taken. ‘It looked so small in my hands,’ he says. Aled touches the edge of the box. ‘Now we can see where the welcome can be, and where it can't.’"
        "The visitor lifted the cloth from the path onto the box."
        :after #("test-cloth")
        :reveal #(#(cloth box))
        :pattern "lift ?thing clear of the path")
      (Beat "show-marker" "show-peg-marker" aled.id
        "Aled opens his hand. A small blue oval of wood rests in his palm, plain on both faces. ‘The shop's Coat Peg marker,’ he says. ‘I brought it from its high shelf. I can shift it, and I can lend it if asked.’ He sets it on the box beside the cloth. ‘For now, let's keep it where we can see it.’"
        "Aled placed the shop's marker on the box."
        :after #("clear-path")
        :reveal #(#(marker.id box))
        :pattern "see the marker with ?thing")
      (Beat "orla-arrives" "notice-orla" aled.id
        "Footsteps sound at last. Orla comes along the lane, her gray hair woven into a rope against her coat. ‘Sorry I'm late,’ she says. ‘I stopped to help someone, and now I have only a little time.’ Luka puts a finger to his lips too late; she has already seen his smile. Aled smiles. ‘Then we have time for something small, not nothing.’"
        "Orla arrived late and has only a little time."
        :after #("show-marker")
        :reveal #(#(orla.id lane.id))
        :pattern "watch for orla with ?thing")
      (Beat "discuss-welcome" "weigh-welcome" orla.id
        "Orla looks from Luka to the cloth. ‘I can wait a moment,’ she says, ‘but I'd rather not stand in anyone's way.’ Luka whispers two ideas to you: a fold on the ledge for her to see, or words spoken together. The fold needs careful hands. The words need a good rhythm. Neither idea moves the cloth by itself."
        "Orla can wait while Luka considers two welcomes."
        :after #("orla-arrives")
        :pattern "weigh the welcome with ?thing")

      (Beat "choose-fold" "choose-welcome-fold" luka.id
        "‘The fold,’ Luka whispers when you point toward the ledge. He presses his hands together as if they were the two sides of the cloth. ‘It could open like a little flower.’ Aled turns toward Orla and asks her about her walk, giving you and Luka a moment. The cloth and the marker are still on the box."
        "Luka chose the folded welcome; nothing moved yet."
        :after #("discuss-welcome") :group "welcome-choice"
        :pattern "choose the folded welcome with ?thing")
      (Beat "make-fold" "fold-welcome-cloth" cloth
        "You lift the cloth from the box and fold its corners toward the middle on the low ledge. Luka points out one corner that has come loose, and you tuck it in. The result is not quite a flower, but the yellow folds catch the light. ‘It's better than my idea across the path,’ he whispers. The box still holds the blue marker."
        "The visitor folded the cloth on the ledge."
        :after #("choose-fold")
        :reveal #(#(cloth ledge))
        :pattern "fold ?thing into a welcome")
      (Beat "set-marker" "set-blue-marker" aled.id
        "Aled picks up the blue marker and sets it on the ledge beside the yellow fold. Its plain face makes a little patch of blue. ‘I can take it back to the Coat Peg shelf afterward,’ he says. Luka likes the two colors together. Nothing is written on the marker, and it stays beside the cloth rather than becoming part of the fold."
        "Aled shifted the marker from the box to the ledge."
        :after #("make-fold")
        :reveal #(#(marker.id ledge))
        :pattern "set the blue marker with ?thing")
      (Beat "show-fold" "show-folded-welcome" orla.id
        "You ask Orla to turn toward the ledge. She sees the yellow folds and bends a little to look. ‘A flower that doesn't need watering,’ she says. Luka laughs. ‘I was trying for a flower!’ Orla points to the loose corner he helped you tuck in. ‘That one makes it look as if it's opening.’ Aled leaves the blue marker beside it."
        "Orla saw the folded cloth on the ledge."
        :after #("set-marker")
        :pattern "show the folded welcome to ?thing")
      (Beat "fold-end" "finish-folded-welcome" luka.id
        "Luka gives Orla a small bow, and she gives him one back. ‘Welcome, Orla,’ he says, no longer whispering. She thanks him and stays long enough to see the fold from the other side. Aled waits by the box. The cloth and the marker remain visible on the ledge, away from the path, until he is ready to put the marker back."
        "Orla received the folded welcome."
        :after #("show-fold")
        :pattern "finish the folded welcome with ?thing")

      (Beat "choose-voice" "choose-welcome-voice" luka.id
        "‘The words,’ Luka whispers when you tap a little rhythm on your leg. ‘I want to say them with you, not shout them all by myself.’ Orla is talking quietly with Aled and hasn't heard the plan. Luka listens to your tapping and tries it once with his fingers. The cloth and the marker are still on the box."
        "Luka chose the spoken welcome; nothing moved yet."
        :after #("discuss-welcome") :group "welcome-choice"
        :pattern "choose the spoken welcome with ?thing")
      (Beat "give-cloth" "give-welcome-cloth" cloth
        "You lift the cloth from the box and offer it to Luka. He gathers it in both arms, leaving the box clear except for the marker. ‘I can hold this while we speak,’ he says. The yellow disappears against his coat. Aled glances over and sees that no corner trails onto the path. Luka waits for you to start the rhythm."
        "The visitor gave the cloth to Luka."
        :after #("choose-voice")
        :reveal #(#(cloth luka.id))
        :pattern "give ?thing to luka")
      (Beat "return-marker" "return-blue-marker" aled.id
        "Aled picks up the marker from the box and closes his hand around it. ‘I'll put this back on the Coat Peg shelf after our welcome,’ he says. The box is now clear for a quiet tap. Luka tests the sound with one finger: a small wooden knock, not a bang. Orla hears it and smiles, but Aled keeps her talking for another moment."
        "Aled took the marker from the box into his hand."
        :after #("give-cloth")
        :reveal #(#(marker.id aled.id))
        :pattern "ask ?thing to hold the marker")
      (Beat "practice-words" "practice-welcome-words" luka.id
        "You tap the box twice, then leave a space. Luka tries to fit his words into the taps and gets ahead of you. He stops, takes a breath and tries again. ‘Welcome, Orla. We're glad you're here.’ This time you say it together, softly enough that Orla cannot make out the words. Luka gives you a quick, pleased nod."
        "The visitor and Luka practiced a spoken welcome."
        :after #("return-marker")
        :pattern "practice the welcome with ?thing")
      (Beat "voice-end" "speak-welcome-together" orla.id
        "You tap twice. Luka waits through the little space, then you both say, ‘Welcome, Orla. We're glad you're here.’ She puts a hand to her chest and laughs. ‘I didn't expect a welcome with its own beat.’ Luka holds the cloth close while she thanks him. Aled still has the marker, and the box and the path are clear."
        "Orla heard the spoken welcome."
        :after #("practice-words")
        :pattern "speak the welcome to ?thing")

      (Beat "ask-aled" "ask-about-marker" aled.id
        "‘It belongs to the shop,’ Aled says of the blue oval. ‘The Coat Peg has a high shelf, and that's where I got it. The faces were plain when I brought it out.’ He rubs his thumb against his palm. ‘I didn't need to write anything on it for Luka to notice the color. I'll return it after we finish here.’"
        "Aled explained where he got the marker."
        :after #("show-marker")
        :pattern "ask ?thing about the blue marker")
      (Beat "ask-luka" "ask-about-test" luka.id
        "Luka remembers the passer stopping when the yellow cloth crossed the paving. ‘I could see the color, but I hadn't thought about someone coming the other way,’ he says. ‘When you lifted it, the passer could go through.’ He holds two fingers apart to show the gap he had expected. ‘I was looking at the cloth, not the whole path.’"
        "Luka described what happened during his test."
        :after #("clear-path")
        :pattern "ask ?thing about his test")
      (Beat "ask-orla" "ask-about-delay" orla.id
        "‘Someone needed a hand on the way,’ Orla says. ‘It took longer than I thought, and I didn't want to hurry them.’ She glances down the lane. ‘I can't stay very long now, but I can stay for a little welcome.’ Her voice drops. ‘Luka looks as if he's trying not to tell me something. I won't ask him what it is yet.’"
        "Orla explained her late arrival."
        :after #("orla-arrives")
        :pattern "ask ?thing about her delay")
      (Beat "ask-space" "ask-about-ledge" aled.id
        "Aled points along the edge of the shop. ‘The ledge is low enough for Luka to see what's on it. The box is close to the wall too.’ He steps aside so you can see the paving between the box and the lane. ‘A small thing can look different when it's spread out. We have both places to work with here.’"
        "Aled showed the visitor the space beside the shop."
        :after #("trace-edge")
        :pattern "ask ?thing about the ledge")
      )
    :rooms [lane.id shop.id]
    :closed [shop.id]
    :cast {aled.id lane.id luka.id lane.id orla.id away}
    :props {marker.id aled.id cloth luka.id box lane.id crossing lane.id
            ledge lane.id away None}
    :local {
      cloth (Entity "feature" "yellow cloth" #("cloth")
              "A yellow cloth with four soft corners.")
      box (Entity "feature" "small box" #("box")
            "A small wooden box close to the shop wall.")
      crossing (Entity "feature" "path strip" #("strip" "path")
                 "A strip of public paving in front of the shop.")
      ledge (Entity "feature" "low ledge" #("ledge")
              "A low ledge beside the shop, away from the path.")
      away (Entity "feature" "waiting place" #()
             "A place away from the welcome.")
      }
    :fixtures [marker.id cloth box crossing ledge away]
    :open-holders {box "on" crossing "on" ledge "on"}
    :aliases {aled.id #("aled") luka.id #("luka") orla.id #("orla")
              marker.id #("marker" "blue marker")}
    :details {aled.id "Aled Pond speaks quietly and has a quick smile."
              luka.id "Luka Pond has a bright voice and an eager smile."
              orla.id "Orla Finn speaks softly and wears her gray hair woven into a rope."
              marker.id "A small, light blue oval of wood, plain on both faces."
              lane.id "Northmere Lane has a paved path beside the barber shop."
              shop.id "The barber shop door is shut."}
    :answers {"where is the cloth" cloth-place
              "where is the marker" marker-place
              "is the path clear" path-state
              "has orla arrived" arrival-state
              "what is the welcome" welcome-state
              "where are the welcome things" scene-state}
    :village v))

(setv common
  #("hear the welcome idea from luka"
    "trace the open edge with luka"
    "where are the welcome things"
    "test the cloth idea with luka"
    "where are the welcome things"
    "lift cloth clear of the path"
    "where are the welcome things"
    "see the marker with aled"
    "where are the welcome things"
    "watch for orla with aled"
    "where are the welcome things"
    "weigh the welcome with orla"))

(setv fold-route
  #("choose the folded welcome with luka"
    "where are the welcome things"
    "fold cloth into a welcome"
    "where are the welcome things"
    "set the blue marker with aled"
    "where are the welcome things"
    "show the folded welcome to orla"
    "finish the folded welcome with luka"))

(setv voice-route
  #("choose the spoken welcome with luka"
    "where are the welcome things"
    "give cloth to luka"
    "where are the welcome things"
    "ask aled to hold the marker"
    "where are the welcome things"
    "practice the welcome with luka"
    "speak the welcome to orla"))

(setv walkthroughs
  {"fold-end" (+ common fold-route)
   "voice-end" (+ common voice-route)})

(setv optional-common
  #("hear the welcome idea from Luka Pond"
    "trace the open edge with Luka Pond"
    "ask Aled Pond about the ledge"
    "where are the welcome things"
    "test the cloth idea with Luka Pond"
    "where are the welcome things"
    "lift cloth clear of the path"
    "where are the welcome things"
    "ask Luka Pond about his test"
    "see the marker with Aled Pond"
    "where are the welcome things"
    "ask Aled Pond about the blue marker"
    "watch for orla with Aled Pond"
    "where are the welcome things"
    "ask Orla Finn about her delay"
    "weigh the welcome with Orla Finn"))

(setv optional-walkthroughs
  {"fold-end" (+ optional-common fold-route)
   "voice-end" (+ optional-common voice-route)})
