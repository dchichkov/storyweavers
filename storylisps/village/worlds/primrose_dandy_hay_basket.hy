"Farah's basket meets a gift too wide for the walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "primrose-dandy-hay-basket")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel")
      dandy (v.fact "primrose-dandy")
      home (v.fact "primrose-23-low-meadow")
      street (v.fact "low-meadow"))

(assert (and (= (basket.attribute "base") "reed")
             (= (basket.attribute "size") "medium")))
(assert (and (= (basket.one "owner") farah.id)
             (= (basket.one "used-with") dandy.id)
             (basket.allowed? "shift" farah.id)))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))
(assert (and (= (dandy.one "owner") farah.id)
             (= (get dandy.fields "species") "rabbit")
             (in farah.id (tariq.targets "parent"))
             (in sacha.id (farah.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("primrose-dandy-hay-basket" "farah-bakr" "tariq-bakr"
                     "sacha-noel" "primrose-23-low-meadow" "low-meadow"
                     "primrose-dandy")
      rack "hay-gift-rack"
      curb "hay-gift-curb"
      stand "hay-gift-stand"
      mat "hay-gift-mat"
      tag "hay-gift-tag"
      wedge "hay-gift-wedge")

(defn basket-place [w]
  (at-item w basket.id))

(defn rack-place [w]
  (at-item w rack))

(defn tag-state [w]
  (cond
    (in "pocket-tag" w.story)
      "Sacha picked up the tag and put it in their pocket. It isn't visible now."
    (in "find-tag" w.story)
      "The tag is on the curb patch. Its writing is visible."
    True
      "No tag is visible yet."))

(defn gift-plan [w]
  (cond
    (in "rack-end" w.story)
      "The rack is on the stand by Farah's path, with the basket on it."
    (in "slide-rack" w.story)
      "The rack has reached the stand by Farah's path, with the basket still on it."
    (in "choose-rack" w.story)
      "Farah chose to bring the rack to her side of the street. It hasn't been moved for that plan yet."
    (in "basket-end" w.story)
      "Farah has taken the basket home. The rack is on the curb patch."
    (in "home-basket" w.story)
      "Farah has taken the basket home. The rack is still on the ground."
    (in "lift-basket" w.story)
      "Farah has lifted the basket off the rack and is holding it."
    (in "choose-basket" w.story)
      "Farah chose to take the basket home. It is still on the rack."
    (in "fit-basket" w.story)
      "The basket is on the rack. Farah hasn't chosen where either will go."
    True
      "Farah hasn't chosen where the gift will go."))

(defn trial-state [w]
  (cond
    (in "lift-test" w.story)
      "Tariq tried one end with the basket on the rack. He set it down again; the two together were too wide for him to carry alone."
    (in "try-lift" w.story)
      "Tariq tried the empty rack and set it down. Its width made it awkward to carry alone."
    True
      "Tariq hasn't tried carrying the rack."))

(defn gift-meaning [w]
  (cond
    (in "offer-plan" w.story)
      "Sacha offered Farah the rack as a gift for use with Dandy's basket. Farah is deciding where it should stand."
    True
      "Sacha brought a wide rack as a gift for Farah, to use with Dandy's basket."))

(setv story-type
  (connected-story
    "The Wide Gift on Low Meadow"
    street.id
    "A wooden handle swings across Low Meadow. Tariq catches it before it can hit the curb, but the other handle is still in Sacha's hands. Between them is a rack nearly as wide as Tariq's arms. ‘It's for Dandy's basket,’ Sacha says. Farah looks from the gift to her front path. ‘That's a lovely thought. How are we going to get it there?’"
    "Help Farah and Sacha try the gift with Dandy's basket, then make an arrangement that can actually be carried out."
    {"rack-end" #("rack-by-path" "The wide gift stands by Farah's path, with Dandy's basket on it.")
     "basket-end" #("basket-home" "Dandy's basket is home; Sacha's gift waits on the curb patch.")}

    #((Beat "brace-rack" "brace-rack" sacha.id
       "You take the end Sacha points to and help them ease the rack onto a clear patch by the curb. Its two handles stop swinging. Tariq lets out a breath and shakes his hands. ‘I thought I could catch the whole thing,’ he says. Sacha smiles. ‘I was trying to give it to you, not knock you over with it.’"
       "The rack rests on the curb patch."
       :reveal #(#(rack curb))
       :pattern "brace the gift with ?thing")

      (Beat "try-lift" "try-lift" tariq.id
       "Tariq takes both handles and lifts. For a moment he has the empty rack clear of the curb, but one end swings toward his knee as he turns. He sets it on the ground. ‘I can lift it,’ he says, ‘but I can't see where both ends are going.’ Sacha had thought the light wood would make it easy to carry."
       "Tariq tried the empty rack and set it on the ground."
       :after #("brace-rack")
       :reveal #(#(rack street.id))
       :pattern "try the empty rack with ?thing")

      (Beat "find-tag" "find-tag" sacha.id
       "Sacha crouches beside the rack and opens a folded end of its wrapping. A little tag slips out and lands face up on the curb patch. ‘Oh, there it is,’ they say. ‘I wrote that before I brought it.’ The rack stays on the ground. Farah leans over to see, while Tariq holds the loose wrapping away from her boots."
       "The gift tag is face up on the curb patch."
       :after #("try-lift")
       :reveal #(#(tag curb))
       :pattern "open the wrapping with ?thing")

      (Beat "pocket-tag" "pocket-tag" sacha.id
       "A breeze lifts the corner of the tag. Sacha catches it, folds it once and puts it in their pocket. ‘That would have been a short letter,’ they say. The rack is still on the ground, with its lower edge toward the street. Farah points to that edge. ‘We can try my basket there before we decide where the rack belongs.’"
       "Sacha picked up the tag and put it in a pocket."
       :after #("find-tag")
       :reveal #(#(tag sacha.id))
       :pattern "save the loose tag with ?thing")

      (Beat "fetch-basket" "fetch-basket" farah.id
       "Farah goes up her path and returns with Dandy's hay basket, the brown reed warm in her hands. She places it on a small mat beside the path. ‘It's his basket, but I'm the one who shifts it,’ she says. ‘Let's see whether it sits well on your gift.’ The round edge makes a soft sound against the mat."
       "Farah brought her basket outside and set it on the mat."
       :after #("pocket-tag")
       :reveal #(#(basket.id mat))
       :pattern "bring out the basket with ?thing")

      (Beat "fit-basket" "fit-basket" tariq.id
       "You hold the rack steady while Tariq points to its low edge. Farah lifts her basket from the mat and sets it on the rack, with the low edge facing out. The oval base fits between the handles. Tariq gives the rack a little push; the basket stays where she placed it. ‘That part works,’ he says, pleased."
       "Farah placed the basket on the rack."
       :after #("fetch-basket")
       :reveal #(#(basket.id rack))
       :pattern "fit the basket with ?thing")

      (Beat "lift-test" "lift-test" tariq.id
       "Tariq takes one handle and raises that end just a little. The basket stays on the rack, but the far handle swings wide as he turns. He lowers it again without taking a step. ‘Still too wide for me alone,’ he says. Sacha looks at the space between the handles and nods. ‘I guessed wrong about the carry.’"
       "Tariq tested the loaded rack and set its end down."
       :after #("fit-basket")
       :pattern "test the loaded rack with ?thing")

      (Beat "offer-plan" "offer-plan" farah.id
       "Farah looks at her path, then at Sacha. ‘We could bring the whole rack over there together,’ she says. ‘Or I could take the basket home, and Sacha could leave the rack here while we work out a place for it.’ Sacha likes seeing the basket on the gift. Tariq would rather Farah didn't have to wait for her basket."
       "Farah offered two ways to deal with the rack and basket."
       :after #("lift-test")
       :pattern "weigh the two plans with ?thing")

      (Beat "choose-rack" "choose-rack" farah.id
       "Farah points to the low stand beside her path. ‘Let's bring the gift to me,’ she says. Sacha's face lights up. Tariq offers to take one end, and you can guide the other with Sacha. The basket remains on the rack, and the rack remains on the ground. Farah clears a little space beside the stand with her boot."
       "Farah chose to move the loaded rack to her path."
       :after #("offer-plan") :group "hay-gift-choice"
       :pattern "choose the path stand with ?thing")

      (Beat "slide-rack" "slide-rack" sacha.id
       "You guide one end with Sacha while Tariq takes the other. Together you lift the rack only high enough to move it across the short stretch of pavement, then set it on the stand by Farah's path. The basket travels on the rack and stays in place. ‘Now I can see it from here,’ Sacha says, stepping back."
       "The loaded rack moved to the stand by Farah's path."
       :after #("choose-rack")
       :reveal #(#(rack stand))
       :pattern "bring the rack across with ?thing")

      (Beat "wedge-rack" "wedge-rack" tariq.id
       "The rack rocks a little when Tariq touches one handle. He finds a small wooden wedge among the loose wrapping and asks you to hold the end still. He slides the wedge under that end on the stand. This time the rack stays level when he lets go. Farah watches the basket and smiles at the quiet result."
       "Tariq placed a wedge on the stand under the rack."
       :after #("slide-rack")
       :reveal #(#(wedge stand))
       :pattern "steady the stand with ?thing")

      (Beat "rack-end" "rack-end" farah.id
       "Farah runs her hand along the basket's round edge. ‘Dandy will have to wait for its hay while I decide where this can stand inside,’ she says. ‘For now, I like it here.’ Sacha laughs at the sight of the wide rack on the little stand. Tariq presses the wedge once more; it stays in place."
       "The rack and basket remain together by Farah's path."
       :after #("wedge-rack")
       :pattern "leave the gift by the path with ?thing")

      (Beat "choose-basket" "choose-basket" farah.id
       "Farah looks at the basket and then at her front path. ‘I'll take the basket home first,’ she says. ‘The rack can wait here while we think about it.’ Sacha nods, though they had hoped to see the gift by the door. Nothing has moved yet. Tariq steps aside so Farah can reach the basket from its low edge."
       "Farah chose to take the basket home before moving the rack."
       :after #("offer-plan") :group "hay-gift-choice"
       :pattern "choose the basket first with ?thing")

      (Beat "lift-basket" "lift-basket" farah.id
       "Farah puts both hands around the basket and lifts it off the rack. The rack gives a small knock against the pavement as its weight changes. Tariq catches one handle to keep it from swinging. Farah holds the basket close, its gray trim against her sleeve. ‘The fit was good,’ she tells Sacha. ‘The carry is the part we need to change.’"
       "Farah lifted the basket from the rack and holds it."
       :after #("choose-basket")
       :reveal #(#(basket.id farah.id))
       :pattern "lift the basket free with ?thing")

      (Beat "home-basket" "home-basket" farah.id
       "Farah carries the basket up her path and takes it inside. She returns without it, brushing a bit of reed from her sleeve. ‘That's back where I can use it,’ she says. Tariq is still holding the empty rack steady. Sacha looks toward the curb patch and asks whether you can help them move the rack out of the way."
       "Farah took the basket home and returned to the street."
       :after #("lift-basket")
       :reveal #(#(basket.id home.id))
       :pattern "return the basket home with ?thing")

      (Beat "basket-end" "basket-end" sacha.id
       "You and Sacha lift one end each while Tariq guides the handles. The empty rack settles on the curb patch, where its width is easy to see. ‘I wanted the gift to be ready today,’ Sacha says. Farah touches one handle. ‘It is a gift today. We can find the right place for it another time.’ Sacha gives her a quick smile."
       "The empty rack rests on the curb patch; the basket is home."
       :after #("home-basket")
       :reveal #(#(rack curb))
       :pattern "rest the empty gift with ?thing")

      (Beat "read-tag" "read-tag" tag
       "The little tag says, ‘For Dandy: low edge out.’ An arrow points toward a small drawing of the rack. The pencil is faint, but the words are clear. Sacha peers over your shoulder. ‘I thought that might help when you put the basket on,’ they say. Tariq turns toward the rack to find its lower edge."
       "The tag showed which edge Sacha meant to face out."
       :after #("find-tag")
       :pattern "read the writing on ?thing")

      (Beat "ask-trial" "ask-trial" tariq.id
       "‘I saw the far handle swing when I turned,’ Tariq says. He holds his arms apart to show you how wide it was. ‘The wood wasn't too heavy. I just couldn't keep both ends where I wanted them.’ He grins at Sacha. ‘I was sure I could do it until I tried to turn.’ Sacha answers, ‘So was I.’"
       "Tariq described his earlier attempt with the empty rack."
       :after #("try-lift")
       :pattern "hear about the first lift from ?thing")

      (Beat "ask-basket" "ask-basket" farah.id
       "Farah tells you that the basket is made of reed and is used for Dandy's hay. ‘I brought it out from home to try the rack,’ she says. ‘I wanted to see the real basket there, not just guess at its size.’ She traces an oval in the air with one finger. ‘A round edge can sit differently from a square one.’"
       "Farah explained why she brought out the real basket."
       :after #("fetch-basket")
       :pattern "hear about the reed basket from ?thing")

      (Beat "ask-gift" "ask-gift" sacha.id
       "‘I made a place for the basket, then thought about the walk afterward,’ Sacha says. ‘That was the wrong order for a thing this wide.’ They give Tariq a smile. ‘I wanted Farah to have something that would hold the basket with the low edge easy to reach. I didn't mean to make her carry my surprise alone.’"
       "Sacha explained the gift and their mistake about its width."
       :after #("brace-rack")
       :pattern "hear the gift story from ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {farah.id street.id tariq.id street.id sacha.id street.id}
    :props {basket.id home.id rack street.id curb street.id stand street.id
            mat street.id tag None wedge None}
    :local {rack (Entity "feature" "the wide rack" #("rack" "gift")
                    "A wide wooden rack with two handles and one low edge.")
            curb (Entity "feature" "the curb patch" #("curb patch")
                    "A clear patch beside the curb on Low Meadow.")
            stand (Entity "feature" "the path stand" #("stand")
                     "A low stand beside Farah's front path.")
            mat (Entity "feature" "the basket mat" #("mat")
                   "A small mat beside Farah's path.")
            tag (Entity "feature" "the gift tag" #("tag")
                   "The tag says, ‘For Dandy: low edge out.’ An arrow points to a drawing of the rack.")
            wedge (Entity "feature" "the wooden wedge" #("wedge")
                     "A small wooden wedge under one end of the rack.")}
    :fixtures [basket.id rack curb stand mat tag wedge]
    :open-holders {rack "on" curb "on" stand "on" mat "on"}
    :aliases {farah.id #("farah") tariq.id #("tariq") sacha.id #("sacha")
              basket.id #("hay basket" "basket")}
    :answers {"where is dandys basket" basket-place
              "where is the rack" rack-place
              "where is the tag" tag-state
              "what is farahs plan" gift-plan
              "what happened when tariq lifted the rack" trial-state
              "what is sachas gift" gift-meaning}
    :village v))

(setv common-start
  #("brace the gift with sacha"
    "try the empty rack with tariq"
    "open the wrapping with sacha"))

(setv common
  (+ common-start
     #("save the loose tag with sacha"
       "bring out the basket with farah"
       "fit the basket with tariq"
       "test the loaded rack with tariq"
       "weigh the two plans with farah")))

(setv walkthroughs
  {"rack-end"
    (+ common
       #("choose the path stand with farah"
         "bring the rack across with sacha"
         "steady the stand with tariq"
         "leave the gift by the path with farah"))
   "basket-end"
    (+ common
       #("choose the basket first with farah"
         "lift the basket free with farah"
         "return the basket home with farah"
         "rest the empty gift with sacha"))})

(setv optional-walkthroughs
  {"rack-end"
    (+ common-start
       #("read the writing on gift tag"
         "hear about the first lift from tariq"
         "hear the gift story from sacha"
         "save the loose tag with sacha"
         "bring out the basket with farah"
         "hear about the reed basket from farah"
         "fit the basket with tariq"
         "test the loaded rack with tariq"
         "weigh the two plans with farah"
         "choose the path stand with farah"
         "bring the rack across with sacha"
         "steady the stand with tariq"
         "leave the gift by the path with farah"))
   "basket-end"
    (+ common-start
       #("read the writing on gift tag"
         "hear about the first lift from tariq"
         "hear the gift story from sacha"
         "save the loose tag with sacha"
         "bring out the basket with farah"
         "fit the basket with tariq"
         "test the loaded rack with tariq"
         "weigh the two plans with farah"
         "choose the basket first with farah"
         "lift the basket free with farah"
         "return the basket home with farah"
         "hear about the reed basket from farah"
         "rest the empty gift with sacha"))})
