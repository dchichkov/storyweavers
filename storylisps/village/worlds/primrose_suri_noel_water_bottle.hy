"An oversized gift finds two ways to meet its owner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "suri-noel-water-bottle")
      suri (v.fact "suri-noel")
      sacha (v.fact "sacha-noel")
      farah (v.fact "farah-bakr")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      shop (v.fact "primrose-cake-shop")
      picture "noel-gift-picture"
      patch "noel-gift-patch"
      box "noel-gift-box"
      mat "noel-gift-mat"
      jug "noel-gift-jug"
      stand "noel-gift-stand"
      trolley "noel-gift-trolley"
      counter "noel-gift-counter")

(assert (and (= (bottle.one "owner") suri.id)
             (bottle.allowed? "shift" suri.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "water") "none")))
(assert (and (= (get suri.fields "pronouns") "she")
             (= (get sacha.fields "pronouns") "they")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in shop.id (road.targets "buildings"))
             (= (shop.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("suri-noel-water-bottle" "suri-noel" "sacha-noel"
                     "farah-bakr" "primrose-21-primrose-road"
                     "primrose-road" "primrose-cake-shop"))

(defn picture-place [w]
  (at-item w picture))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn water-state [w]
  (if (in "pour-water" w.story)
    "Sacha poured water into Suri's bottle, and Suri had a drink. There is some water left."
    "Suri's bottle was empty when she brought it out. Sacha hasn't poured any water into it yet."))

(defn picture-test [w]
  (cond
    (in "box-slip" w.story)
    "The picture slipped from the box when Sacha tried to lift it. It was intact."
    (in "balance-picture" w.story)
    "The picture is balanced on the box, but nobody has tried lifting the box yet."
    True
    "The picture hasn't been tried on the box yet."))

(defn travel-plan [w]
  (cond
    (in "shop-end" w.story)
    "Suri went to the cake shop. The picture is on the counter there."
    (in "road-end" w.story)
    "Suri stayed on Primrose Road, and Farah came back to see the picture."
    (in "roll-trolley" w.story)
    "Suri and Sacha went to the cake shop with the picture on the trolley."
    (in "fetch-farah" w.story)
    "Sacha fetched Farah from the cake shop. Suri stayed on Primrose Road."
    (in "choose-shop" w.story)
    "Suri chose to visit Farah at the cake shop. The trip is still being arranged."
    (in "choose-road" w.story)
    "Suri chose to stay on Primrose Road and invite Farah back."
    True
    "Suri hasn't chosen who will travel yet."))

(defn farah-place [w]
  (at-item w farah.id))

(defn suri-wish [w]
  (cond
    (in "notice-suri" w.story)
    "Suri wanted to carry the picture herself. After the box slipped, she said she needed a drink and didn't want to carry it."
    True
    "Suri wants to carry her picture to Farah herself."))

(setv story-type
  (connected-story
    "Suri's Picture and the Empty Bottle"
    road.id
    "A big picture tips toward you on Primrose Road. Suri catches one corner, but the wooden frame is much wider than she is. ‘It's for Farah!’ she says. Sacha steadies the other side while Farah watches. The picture is too big for Suri to carry alone, and Farah has to go to the cake shop. Suri has her small brown water bottle with her."
    "Help Suri and Sacha find a way for Farah to see her gift."
    {"road-end" #("picture-on-road" "Farah stays on the road to enjoy Suri's picture.")
     "shop-end" #("picture-at-shop" "Farah has Suri's picture at the cake shop.")}
    #(
      (Beat "hear-picture" "hear-picture" suri.id
        "Suri points to the painted flowers inside the frame. ‘I made the red ones. They're for Farah.’ She wants to carry the whole picture herself, with the flowers facing out. Farah smiles, but the frame reaches past both of Suri's hands. Sacha lowers it onto a clear patch beside the path and keeps a hand near the edge."
        "Suri wants to carry her flower picture to Farah."
        :pattern "ask ?thing about the picture")

      (Beat "suggest-box" "suggest-box" sacha.id
        "Sacha looks at a low box beside the path. ‘Maybe the box will give us something to hold under it,’ they say. ‘Let's try the picture on top first.’ Farah leans forward to see the flowers, then checks the cake shop along the road. ‘I can wait a little,’ she says. Suri keeps her hands ready at her side."
        "Sacha suggested trying the picture on the box."
        :after #("hear-picture")
        :pattern "discuss the box with ?thing")

      (Beat "balance-picture" "balance-picture" sacha.id
        "You and Sacha lift the frame by its edges and balance it across the box. The ends stick out on both sides. Suri crouches to look underneath. ‘A little bridge,’ she says, and Farah laughs. Sacha tests the box with one hand but hasn't lifted it. The picture is still resting on top, with its painted side facing up."
        "The picture is balanced across the box."
        :after #("suggest-box")
        :reveal #(#(picture box))
        :pattern "balance the picture with ?thing")

      (Beat "box-slip" "box-slip" sacha.id
        "Sacha lifts one side of the box. The frame slides, knocks softly against the edge and slips onto the clear patch. You catch one corner before it turns over. Sacha sets the box down. ‘I thought it would stay there. I was wrong.’ The flowers aren't marked, but the wide frame won't sit still on the narrow box."
        "The picture slipped from the box onto the patch."
        :after #("balance-picture")
        :reveal #(#(picture patch))
        :pattern "test the box with ?thing")

      (Beat "notice-suri" "notice-suri" suri.id
        "Suri has gone quiet. When you crouch beside her, she says, ‘I don't want it to fall again. And my mouth is dry.’ She lifts her bottle, then tips it: no water comes out. She had wanted to carry the frame herself, but now she shakes her head. ‘Can I have a drink before I choose where to go?’"
        "Suri changed her mind about carrying the frame and asked for a drink."
        :after #("box-slip")
        :pattern "notice the pause with ?thing")

      (Beat "set-bottle" "set-bottle" suri.id
        "Suri sets her small brown bottle on the mat beside Sacha's jug. Its steel base makes a light tap. ‘Mine,’ she says, keeping a hand close until it is steady. Sacha has water in the jug and asks if she would like some in her bottle. Suri nods. The picture remains on the clear patch nearby."
        "Suri set her bottle on the mat for Sacha to fill."
        :after #("notice-suri")
        :reveal #(#(bottle.id mat))
        :pattern "make room for water with ?thing")

      (Beat "pour-water" "pour-water" sacha.id
        "Sacha pours from the jug into Suri's bottle. A little water runs down the side, and they wipe it with their sleeve. Suri drinks, then sets the bottle back on the mat. ‘Better,’ she says. There is water left for later. Farah gives her time to finish and looks again toward the cake shop."
        "Sacha filled Suri's bottle; Suri drank some water."
        :after #("set-bottle")
        :pattern "pour water with ?thing")

      (Beat "farah-ahead" "farah-ahead" farah.id
        "Farah bends to see a red flower without touching the frame. ‘I'd like to see all of it, but I need to call at the cake shop now,’ she says. Sacha offers to come and find her after they make a plan. Farah walks to the shop. Suri watches her go, with her bottle still on the mat."
        "Farah went to the cake shop while the others make a plan."
        :after #("pour-water")
        :reveal #(#(farah.id shop.id))
        :pattern "send ?thing ahead to the shop")

      (Beat "choose-road" "choose-road" suri.id
        "Suri looks from the frame to the stand beside the path. ‘I want to stay here. Could Farah come back?’ Sacha says they can fetch her from the shop once the picture is ready. Suri points to the stand, but nobody lifts the frame yet. Her bottle remains on the mat, close enough for her to see it."
        "Suri chose to stay on the road and invite Farah back."
        :after #("farah-ahead")
        :group "meeting-place"
        :pattern "choose the road with ?thing")

      (Beat "clear-stand" "clear-stand" sacha.id
        "You and Sacha look at the low stand. It has a broad top, and the picture can lie flat without either end hanging over. Sacha brushes a few dry leaves away with their sleeve. ‘That will let Farah come right up to it,’ they say. Suri chooses which way the red flowers should face."
        "Sacha prepared the stand for the picture."
        :after #("choose-road")
        :pattern "prepare the stand with ?thing")

      (Beat "place-stand" "place-stand" sacha.id
        "You take one edge of the frame and Sacha takes the other. Together you lift it from the patch and lay it flat on the stand. Suri walks around to the far side. ‘That way!’ she says, pointing to a red flower nearest the road. The frame stays on the broad top when Sacha lets go."
        "The picture was moved from the patch to the stand."
        :after #("clear-stand")
        :reveal #(#(picture stand))
        :pattern "lay the picture on the stand with ?thing")

      (Beat "fetch-farah" "fetch-farah" sacha.id
        "Sacha walks to the cake shop to find Farah. Suri stays by the stand with you and counts the red flowers under her breath. Soon Sacha returns with Farah, who comes along the road at an easy pace. ‘I didn't know you had made it so big,’ she says when she sees the frame from a little way off."
        "Sacha fetched Farah, who returned to the road."
        :after #("place-stand")
        :reveal #(#(farah.id road.id))
        :pattern "fetch farah with ?thing")

      (Beat "road-view" "road-view" farah.id
        "Farah comes to the stand and bends over the picture. She follows a crooked green stem with one finger in the air, without touching the paint. ‘This one looks as if it's dancing,’ she says. Suri points out a small yellow flower Farah had missed. Sacha stands back so both of them can see."
        "Farah saw the picture on the stand."
        :after #("fetch-farah")
        :pattern "show the flowers to ?thing")

      (Beat "road-end" "road-end" suri.id
        "Suri picks up her bottle from the mat and holds it against her coat. She stands beside Farah and points to the red flower again. ‘That one is the biggest.’ Farah agrees that it is, though she likes the little yellow one too. The picture stays flat on the stand while they look at it together."
        "Suri took her bottle; Farah saw the gift on the road."
        :after #("road-view")
        :reveal #(#(bottle.id suri.id))
        :pattern "finish beside the stand with ?thing")

      (Beat "choose-shop" "choose-shop" suri.id
        "Suri looks toward the cake shop. ‘I want to go to Farah,’ she says. ‘But I don't want to carry the big picture.’ Sacha points out a low trolley with a broad tray. They can try the frame there, then roll it rather than ask Suri to lift it. For now the picture stays on the patch."
        "Suri chose to visit Farah at the shop without carrying the picture."
        :after #("farah-ahead")
        :group "meeting-place"
        :pattern "choose the shop with ?thing")

      (Beat "load-trolley" "load-trolley" sacha.id
        "You and Sacha lift the frame onto the trolley tray. Its edges stay within the broad sides. Suri peers at the wheels and gives one a gentle turn while Sacha holds the trolley still. ‘The flowers can ride,’ she says. Sacha checks that the picture is lying flat before either of them tries to move the trolley."
        "The picture was moved from the patch onto the trolley."
        :after #("choose-shop")
        :reveal #(#(picture trolley))
        :pattern "load the picture with ?thing")

      (Beat "roll-trolley" "roll-trolley" sacha.id
        "Suri takes her bottle from the mat. Sacha pushes the trolley along the road toward the cake shop, with Suri walking beside them. The wheels make a soft sound on the paving; the frame stays flat on the tray. They go into the public shop, where Farah is waiting. You can follow them there."
        "Suri and Sacha went to the shop with the picture and bottle."
        :after #("load-trolley")
        :reveal #(#(bottle.id suri.id) #(trolley shop.id)
                  #(suri.id shop.id) #(sacha.id shop.id))
        :pattern "roll the picture to the shop with ?thing")

      (Beat "shop-view" "shop-view" farah.id
        "Farah comes over to the trolley and looks down at the flowers. ‘You brought the whole garden!’ she says. Suri points to a red flower and tells her it is the biggest. Farah finds a little yellow one beside it. Sacha keeps the trolley still while the two of them follow the green stems across the paper."
        "Farah saw the picture on the trolley at the shop."
        :after #("roll-trolley")
        :pattern "share the flowers with ?thing")

      (Beat "place-counter" "place-counter" sacha.id
        "There is room on the public counter for the frame. You and Sacha lift it from the trolley and set it flat there, with the flowers facing Farah. The tray is empty now. Suri stands beside Sacha, holding her bottle, while Farah leans closer to see a small green leaf at the edge."
        "The picture was moved from the trolley to the counter."
        :after #("shop-view")
        :reveal #(#(picture counter))
        :pattern "lift the picture to the counter with ?thing")

      (Beat "shop-end" "shop-end" suri.id
        "Suri puts a finger beside the yellow flower, careful not to touch the paint. ‘You found the little one,’ she tells Farah. Farah smiles and asks her to show it to Sacha too. Suri keeps her bottle tucked against her coat. The picture lies on the counter, and the trolley stands empty beside it."
        "Suri showed Farah her picture at the shop."
        :after #("place-counter")
        :pattern "finish beside the counter with ?thing")

      (Beat "box-memory" "box-memory" sacha.id
        "Sacha rubs the side of the box where the frame knocked it. ‘I saw the ends sticking out, but I thought the middle would hold,’ they say. ‘Once I lifted the box, the picture could slide.’ They smile at Suri's name for it. ‘A little bridge needs something better underneath than that narrow top.’"
        "Sacha explained why the box test failed."
        :after #("box-slip")
        :pattern "ask ?thing about the slipping frame")

      (Beat "flower-story" "flower-story" suri.id
        "Suri says she made the red flowers first. ‘Then I made a tiny yellow one, so Farah could find it.’ She holds her thumb and finger close together to show how small she means. ‘The green bits are stems,’ she adds. She likes the big red flower best, but she hopes Farah will look for the little one."
        "Suri explained the flowers she painted."
        :after #("notice-suri")
        :pattern "ask ?thing about the little flower")
    )
    :rooms [road.id shop.id home.id]
    :closed [home.id]
    :cast {suri.id road.id sacha.id road.id farah.id road.id}
    :props {bottle.id suri.id picture patch patch road.id box road.id
            mat road.id jug road.id stand road.id trolley road.id counter shop.id}
    :local {
      picture (Entity "feature" "the flower picture" #("picture" "frame")
                "A wide wooden frame holds Suri's picture of red and yellow flowers.")
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch beside the public path.")
      box (Entity "feature" "the low box" #("box")
            "A low box with a narrow top.")
      mat (Entity "feature" "the small mat" #("mat")
            "A small mat beside the path.")
      jug (Entity "feature" "the water jug" #("jug")
            "A jug of water Sacha brought outside.")
      stand (Entity "feature" "the broad stand" #("stand")
              "A low stand with a broad, flat top.")
      trolley (Entity "feature" "the low trolley" #("trolley" "tray")
                "A low trolley with wheels and a broad tray.")
      counter (Entity "feature" "the public counter" #("counter")
                "A clear part of the public counter at the cake shop.")}
    :fixtures [bottle.id picture patch box mat jug stand trolley counter]
    :open-holders {patch "on" box "on" mat "on" stand "on"
                   trolley "on" counter "on"}
    :aliases {suri.id #("suri") sacha.id #("sacha") farah.id #("farah")
              bottle.id #("bottle" "water bottle")}
    :answers {"where is the picture" picture-place
              "where is suris bottle" bottle-place
              "what happened to the water" water-state
              "what happened with the box" picture-test
              "who will travel" travel-plan
              "where is farah" farah-place
              "what does suri want" suri-wish}
    :village v))

(setv common
  #("ask suri about the picture"
    "discuss the box with sacha"
    "balance the picture with sacha"
    "test the box with sacha"
    "notice the pause with suri"
    "make room for water with suri"
    "pour water with sacha"
    "send farah ahead to the shop"))

(setv walkthroughs
  {"road-end"
   (+ common
      #("choose the road with suri"
        "prepare the stand with sacha"
        "lay the picture on the stand with sacha"
        "fetch farah with sacha"
        "show the flowers to farah"
        "finish beside the stand with suri"))
   "shop-end"
   (+ common
      #("choose the shop with suri"
        "load the picture with sacha"
        "roll the picture to the shop with sacha"
        "go to primrose cake shop"
        "share the flowers with farah"
        "lift the picture to the counter with sacha"
        "finish beside the counter with suri"))})

(setv optional-walkthroughs
  {"road-end"
   (+ #("ask suri about the picture"
        "discuss the box with sacha"
        "balance the picture with sacha"
        "test the box with sacha"
        "ask sacha about the slipping frame"
        "notice the pause with suri"
        "ask suri about the little flower"
        "make room for water with suri"
        "pour water with sacha"
        "send farah ahead to the shop")
      #("choose the road with suri"
        "prepare the stand with sacha"
        "lay the picture on the stand with sacha"
        "fetch farah with sacha"
        "show the flowers to farah"
        "finish beside the stand with suri"))})
