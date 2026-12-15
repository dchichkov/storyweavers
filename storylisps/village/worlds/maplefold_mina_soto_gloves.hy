"Two doors and one pair of gloves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mina-soto-gloves")
      mina (v.fact "mina-soto")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      home (v.fact "maplefold-21-maple-drive")
      shop (v.fact "acorn-woodshop")
      road (v.fact "maple-drive")
      red (v.fact "red-sill"))

(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (gloves.one "owner") mina.id)
             (gloves.allowed? "lend" mina.id)
             (gloves.allowed? "shift" mina.id)))
(assert (and (= (get home.fields "access") "family")
             (= (get shop.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (in red.id (road.targets "joins"))
             (= (home.one "street") road.id)
             (= (shop.one "street") red.id)))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get ray.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("mina-soto-gloves" "mina-soto" "tom-soto" "ray-soto"
                     "maplefold-21-maple-drive" "acorn-woodshop"
                     "maple-drive" "red-sill")
      tray "soto-door-tray"
      home-card "soto-door-home-card"
      shop-card "soto-door-shop-card"
      paper "soto-door-paper-glove"
      home-stand "soto-door-home-stand"
      shop-stand "soto-door-shop-stand")

(defn glove-place [w]
  (at-item w gloves.id))

(defn paper-place [w]
  (at-item w paper))

(defn joke-state [w]
  (if (in "uncover-joke" w.story)
    "Ray took the paper glove off Tom's back. Tom saw it and gave a laugh."
    "Ray has fixed a paper glove to Tom's back. Tom hasn't seen it yet."))

(defn guess-state [w]
  (cond
    (in "question-guess" w.story)
      "Tom guessed that Mina meant the home door. Mina said she had been thinking of the woodshop door."
    (in "follow-guess" w.story)
      "Tom has guessed that Mina means the home door. Mina hasn't answered his guess yet."
    (in "show-shop" w.story)
      "Tom has shown a reading for each door, but hasn't yet said which one Mina meant."
    (in "hear-tom" w.story)
      "Tom heard two possible doors in the same words."
    True
      "Tom hasn't yet explained what he heard in the instruction."))

(defn wording-state [w]
  (cond
    (in "settle-words" w.story)
      "They agreed to name the place as well as the door: the home door or the woodshop door."
    (in "name-shop" w.story)
      "Ray has named both doors in turn; Mina hasn't yet settled on the words."
    (in "name-home" w.story)
      "Ray has tried naming the home door. The woodshop wording is still to come."
    (in "question-guess" w.story)
      "Mina wants a place named, not just the words by the door."
    True
      "The instruction is still simply: leave the gloves by the door."))

(defn choice-state [w]
  (cond
    (in "choose-home" w.story)
      "Mina chose the home door. The choice itself did not move her gloves."
    (in "choose-shop" w.story)
      "Mina chose the woodshop door. The choice itself did not move her gloves."
    (in "lend-gloves" w.story)
      "Mina has lent you the gloves, but has not chosen a door."
    True
      "Mina has not chosen a door."))

(defn loan-state [w]
  (if (in "lend-gloves" w.story)
    "Mina lent her own gloves to you for this errand. Their present position may have changed since the loan."
    "Mina has not yet lent you her gloves."))

(setv story-type
  (connected-story
    "Mina's Gloves and the Two Doors"
    road.id
    "A gray paper glove is stuck to Tom's back. Ray is trying not to laugh. Mina says, ‘Leave my gloves by the door,’ and Tom takes a step toward home. On a little tray, Ray has drawn their home door on one card and the woodshop door on another. Mina has her real wool gloves with her. Two small stands wait outside, one on each street."
    "Find out which door Mina means, make the instruction clearer, and help her leave her gloves where she chooses."
    {"home-end" #("gloves-by-home" "The gloves have a place outside the home door.")
     "shop-end" #("gloves-by-shop" "The gloves have a place outside the woodshop door.")}
    #(
      (Beat "uncover-joke" "uncover-joke" ray.id
        "Ray points at Tom's back, his face going red as he tries to keep quiet. You catch the edge of the paper glove and show Tom. ‘I thought you might need a third hand,’ Ray says. Tom turns, misses it, then laughs as Ray lifts it off his coat and sets it on the tray. The two door cards stay where they are."
        "Ray's paper glove came off Tom's coat and onto the tray."
        :reveal #(#(paper tray))
        :pattern "uncover the joke with ?thing")

      (Beat "hear-tom" "hear-tom" tom.id
        "Tom rubs the place on his coat where the paper was. ‘You said by the door,’ he tells Mina. ‘I started toward our door. But you visit the woodshop, and that has a door too.’ He holds a finger over each of Ray's cards without moving either one. ‘A good fit in my head isn't the same as knowing what you meant.’"
        "Tom heard two possible doors in Mina's instruction."
        :after #("uncover-joke")
        :pattern "ask ?thing what the words mean")

      (Beat "show-home" "show-home" ray.id
        "Ray slides the paper glove onto the home card. The little drawing has a square window and a dark door. ‘This could be it,’ he says. He points from the card toward the real home, then stops at the edge of the tray. The paper is only a stand-in: Mina still has her real gloves, and nobody has moved them."
        "Ray showed the home reading with the paper glove."
        :after #("hear-tom")
        :reveal #(#(paper home-card))
        :pattern "show the home reading with ?thing")

      (Beat "show-shop" "show-shop" tom.id
        "Tom moves the paper glove from the home card to the woodshop card. Ray has drawn a round window on this one, with a dark door below it. ‘Or the very same words could take us there,’ Tom says. He looks toward Red Sill. Mina's real gloves remain with her; the paper can travel between the drawings without deciding their place."
        "Tom showed the woodshop reading with the paper glove."
        :after #("show-home")
        :reveal #(#(paper shop-card))
        :pattern "show the shop reading with ?thing")

      (Beat "follow-guess" "follow-guess" tom.id
        "Tom puts the paper glove back on the home card. ‘Still, I think you meant our door,’ he says. ‘Your gloves usually stay at home, so that was the first door I saw in my head.’ Ray nods at the drawing. Tom starts to name the little stand outside their home as the place for the real pair, but Mina raises a hand."
        "Tom guessed the home door and moved the paper glove there."
        :after #("show-shop")
        :reveal #(#(paper home-card))
        :pattern "follow the guess with ?thing")

      (Beat "question-guess" "question-guess" mina.id
        "‘I was thinking of the woodshop door,’ Mina says quietly. ‘I should have said so.’ Tom looks at the paper glove on the home card, then at her. ‘I nearly sent them the other way.’ Mina smiles, but doesn't pick a stand yet. She wants to decide where she will need the gloves, and she wants the words to make that place clear."
        "Mina revealed that Tom's first guess was not the door she had in mind."
        :after #("follow-guess")
        :pattern "question the guess with ?thing")

      (Beat "name-home" "name-home" ray.id
        "You ask Ray to try the first instruction again. He taps the home card, leaving the paper glove where it is. ‘Leave Mina's gloves on the stand outside the home door,’ he says, slowly this time. Tom follows the words with his finger and lands beside the square window. ‘I don't have to guess which door now.’ Mina asks for the other reading too."
        "Ray named the home door and its outside stand."
        :after #("question-guess")
        :pattern "name the home door with ?thing")

      (Beat "name-shop" "name-shop" ray.id
        "Ray moves the paper glove to the card with the round window. ‘Leave Mina's gloves on the stand outside the woodshop door.’ Tom follows the words again and points to the same card as Ray. ‘That works too,’ he says. The paper has changed cards; Mina's real pair has not gone to either stand. Mina looks from one drawing to the other."
        "Ray named the woodshop door and moved the paper glove to its card."
        :after #("name-home")
        :reveal #(#(paper shop-card))
        :pattern "name the shop door with ?thing")

      (Beat "settle-words" "settle-words" mina.id
        "Mina tries each sentence aloud. ‘Home door; woodshop door.’ Her voice is quiet, but the two place names are easy to hear. ‘Either could have been what I meant. Let's use the whole place name when I choose.’ Ray grins at Tom. Tom grins back, then points at his own back. ‘And tell me if there's another hand there.’"
        "Mina agreed to name the place as well as the door."
        :after #("name-shop")
        :pattern "settle the wording with ?thing")

      (Beat "lend-gloves" "lend-gloves" mina.id
        "Mina brings out her gray wool gloves, a plain pair with soft, round edges. ‘I'll lend these to you for the short errand,’ she says, and puts them in your hands. They are light and dry. ‘I want them ready for my hands, not lost under a coat.’ She has not yet chosen either stand. Ray keeps the paper glove on the tray."
        "Mina lent the visitor her gloves for the errand."
        :after #("settle-words")
        :reveal #(#(gloves.id "pack"))
        :pattern "borrow the gloves from ?thing")

      (Beat "choose-home" "choose-home" mina.id
        "Mina looks along Maple Drive toward home. ‘I could use them when I come back this way. Let's choose the stand outside the home door.’ She says the whole place name once more, and Ray points to the matching card. The decision moves neither the paper glove nor the real pair. Mina asks you to keep the gloves with you until the stand is ready."
        "Mina chose the home stand without moving the gloves."
        :after #("lend-gloves")
        :group "door-choice"
        :pattern "choose the home door with ?thing")

      (Beat "prepare-home" "prepare-home" mina.id
        "Mina goes a few steps to the small stand on the public side of the home path. She brushes a leaf off its flat top and comes back. ‘There's room for the pair there,’ she says. ‘The door can stay shut.’ Ray looks pleased that his square-window card has found a use after the joke. You still have the job of placing the real gloves."
        "Mina cleared the outside home stand."
        :after #("choose-home")
        :pattern "prepare the home stand with ?thing")

      (Beat "confirm-home" "confirm-home" tom.id
        "Tom points toward the stand, then gives the instruction without using the words he guessed from before. ‘Leave Mina's gloves on the stand outside the home door.’ He pauses. ‘That gets me to this stand, not the one on Red Sill.’ Ray puts his finger by the home drawing in the air, without touching the paper glove on the other card."
        "Tom used the place name for the home stand."
        :after #("prepare-home")
        :pattern "confirm the home words with ?thing")

      (Beat "home-end" "finish-home" gloves.id
        "You carry the wool pair to the small stand and lay them side by side on its flat top. The gray gloves are easy to see against the wood. Mina comes close enough to see them and nods. ‘Outside the home door,’ she says. Ray points to the actual door this time. Tom checks his back for another paper hand and finds none."
        "The visitor placed Mina's gloves on the outside home stand."
        :after #("confirm-home")
        :carry #(gloves.id)
        :reveal #(#(gloves.id home-stand))
        :pattern "leave ?thing on the home stand")

      (Beat "choose-shop" "choose-shop" mina.id
        "Mina looks toward Red Sill. ‘I was thinking of the woodshop, and I'll need the gloves on that side today. Let's use the stand outside the woodshop door.’ Ray points to his round-window card. Her choice has not moved either pair of gloves. She asks you to bring the real ones along while she goes ahead to the outside stand."
        "Mina chose the woodshop stand without moving the gloves."
        :after #("lend-gloves")
        :group "door-choice"
        :pattern "choose the shop door with ?thing")

      (Beat "mina-walks" "mina-walks" mina.id
        "Mina sets off along Maple Drive and turns onto Red Sill. She stops outside the woodshop, beside the small stand on the public street. ‘I'll wait here,’ she calls before she turns the corner. Tom stays with Ray and the tray. The gloves are still yours to bring; Mina has not carried them away, and she hasn't gone inside the shop."
        "Mina went to the outside stand on Red Sill."
        :after #("choose-shop")
        :reveal #(#(mina.id red.id))
        :pattern "send ?thing toward red sill")

      (Beat "check-shop" "check-shop" shop-stand
        "The small stand is outside the woodshop, close enough to see the door but on the public street. Mina brushes a little dust from its flat top. ‘This is the one I meant,’ she says. The wood smells a little sweet in the cool air. She leaves space for the pair and steps aside, so you can set them down without reaching past her."
        "Mina cleared the outside woodshop stand."
        :after #("mina-walks")
        :pattern "check the outside space at ?thing")

      (Beat "shop-end" "finish-shop" gloves.id
        "You lay the gray wool gloves side by side on the stand outside the woodshop door. Mina looks from the pair to the door, then back at you. ‘That's the place I had in my head,’ she says. From here, the home door is out of sight. Ray's other card is useful to remember, even though this is the stand Mina chose."
        "The visitor placed Mina's gloves on the outside woodshop stand."
        :after #("check-shop")
        :carry #(gloves.id)
        :reveal #(#(gloves.id shop-stand))
        :pattern "leave ?thing on the shop stand")

      (Beat "tom-joke" "recall-joke" tom.id
        "Tom smooths the back of his coat with both hands. ‘A third hand! I was wondering why Ray kept standing behind me.’ He gives a small bow toward his son. ‘Next time I'll check before I turn around in circles.’ Ray says that would make the joke too short. Tom answers, ‘Then you'll have to think of a new one.’"
        "Tom and Ray spoke about the paper glove joke."
        :after #("uncover-joke")
        :pattern "recall the joke with ?thing")

      (Beat "ray-cards" "recall-cards" ray.id
        "Ray points out the two windows he drew. ‘The square one is home. The round one is the woodshop. I made the doors dark on both so you could tell what they were.’ He remembers the paper glove traveling between them. ‘The same paper could go on either card. That didn't tell Tom which real door Mina had in mind.’"
        "Ray explained how his drawings showed the two readings."
        :after #("show-shop")
        :pattern "hear about the drawings from ?thing")

      (Beat "mina-wool" "discuss-wool" mina.id
        "Mina rubs her hands together. ‘I keep the gloves for warmth,’ she says. ‘They're wool, and they're a pair, so I'd like both together when I need them.’ She remembers bringing them out from home. ‘I can lend them for this, but please let me decide where they go.’ Her quick smile makes the request sound like an invitation to help."
        "Mina explained why she wants the pair kept together."
        :after #("uncover-joke")
        :pattern "discuss the wool with ?thing")
    )
    :rooms [road.id red.id home.id shop.id]
    :closed [home.id shop.id]
    :cast {mina.id road.id tom.id road.id ray.id road.id}
    :props {gloves.id mina.id
            tray road.id
            home-card tray
            shop-card tray
            paper tom.id
            home-stand road.id
            shop-stand red.id}
    :local {tray (Entity "feature" "the drawing tray" #("tray")
                         "A small tray carries two door cards.")
            home-card (Entity "feature" "the home card" #("home card")
                              "A card with a dark door and a square window.")
            shop-card (Entity "feature" "the shop card" #("shop card")
                              "A card with a dark door and a round window.")
            paper (Entity "feature" "the paper glove" #("paper glove")
                          "A gray paper glove, cut to look like a hand.")
            home-stand (Entity "feature" "the home stand" #("home stand")
                               "A small wooden stand outside the home, on the public side of the path.")
            shop-stand (Entity "feature" "the shop stand" #("shop stand")
                               "A small wooden stand outside the woodshop, on Red Sill.")}
    :fixtures [tray home-card shop-card paper home-stand shop-stand]
    :open-holders {tray "on" home-card "on" shop-card "on"
                   home-stand "on" shop-stand "on"}
    :aliases {mina.id #("mina")
              tom.id #("tom")
              ray.id #("ray")
              gloves.id #("gloves" "wool gloves")}
    :answers {"where are minas gloves" glove-place
              "where is the paper glove" paper-place
              "what was rays joke" joke-state
              "what did tom guess" guess-state
              "what words did they settle on" wording-state
              "what has mina chosen" choice-state
              "did mina lend the gloves" loan-state}
    :village v))

(setv common-start
  #("where is the paper glove"
    "uncover the joke with ray"
    "where is the paper glove"))

(setv common
  (+ common-start
     #("ask tom what the words mean"
       "where is the paper glove"
       "show the home reading with ray"
       "where is the paper glove"
       "show the shop reading with tom"
       "where is the paper glove"
       "follow the guess with tom"
       "where is the paper glove"
       "question the guess with mina"
       "name the home door with ray"
       "where is the paper glove"
       "name the shop door with ray"
       "where is the paper glove"
       "settle the wording with mina"
       "where are minas gloves"
       "borrow the gloves from mina"
       "where are minas gloves")))

(setv home-route
  #("choose the home door with mina"
    "prepare the home stand with mina"
    "confirm the home words with tom"
    "where are minas gloves"
    "leave gloves on the home stand"))

(setv shop-route
  #("choose the shop door with mina"
    "send mina toward red sill"
    "go to red sill"
    "check the outside space at shop stand"
    "where are minas gloves"
    "leave gloves on the shop stand"))

(setv walkthroughs
  {"home-end" (+ common home-route)
   "shop-end" (+ common shop-route)})

(setv optional-common
  (+ common-start
     #("recall the joke with tom"
       "discuss the wool with mina"
       "ask tom what the words mean"
       "show the home reading with ray"
       "show the shop reading with tom"
       "hear about the drawings from ray"
       "follow the guess with tom"
       "question the guess with mina"
       "name the home door with ray"
       "name the shop door with ray"
       "settle the wording with mina"
       "borrow the gloves from mina")))

(setv optional-walkthroughs
  {"home-end" (+ optional-common home-route)
   "shop-end" (+ optional-common shop-route)})
