"A count at the blue door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "mill-bakehouse-order-shelf-stock-slip")
      bakehouse (v.fact "mill-bakehouse")
      shelf (v.fact "mill-bakehouse-order-shelf")
      road (v.fact "miller-row")
      salim (v.fact "salim-dari")
      mara (v.fact "mara-venn")
      tray "slip-count-tray"
      rolls "slip-count-rolls"
      band "slip-count-band"
      plate "slip-count-plate"
      stand "slip-count-stand")

(assert (and (= (get slip.fields "count") 12)
             (= (get slip.fields "commodity") "rolls")
             (= (slip.attribute "base") "paper")))
(assert (and (= (slip.one "owner") bakehouse.id)
             (= (slip.one "kept-at") shelf.id)))
(assert (and (slip.allowed? "shift" salim.id)
             (not (slip.allowed? "take" salim.id))))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")
             (in mara.id (bakehouse.targets "workers"))))
(assert (and (= (road.attribute "access") "open")
             (in "alder-close" (road.targets "joins"))
             (= (get shelf.fields "access") "public")))

(setv entry-room road.id
      anchor-facts #("mill-bakehouse-order-shelf-stock-slip"
                     "mill-bakehouse" "mill-bakehouse-order-shelf"
                     "miller-row" "salim-dari" "mara-venn"))

(defn slip-place [w] (at-item w slip.id))
(defn rolls-place [w] (at-item w rolls True))
(defn band-place [w] (at-item w band))

(defn count-meaning [w]
  (if (in "count-stock" w.story)
    "Mara counted twelve rolls in the stock, including the two already promised. Twelve in stock is not twelve free for a new order."
    "Salim says the stock slip is for twelve rolls. The number does not say how many are free for a new order."))

(defn salim-thought [w]
  (cond
    (in "tell-mara" w.story)
      "Salim first thought all twelve rolls were free. After the band was found, he accepted that two were already promised."
    (in "find-band" w.story)
      "Salim thought all twelve rolls were free. You have found a band saying two were saved, but Mara has not heard about it yet."
    (in "ask-routine" w.story)
      "Salim thinks all twelve rolls are free for a new order."
    True "Salim has not yet explained what he thinks about the rolls."))

(defn band-discovery [w]
  (if (in "find-band" w.story)
    "You lifted a paper band from under the two rolls. It says they were saved."
    "The two rolls are on the tray. You have not yet found what is under them."))

(defn chosen-plan [w]
  (cond
    (in "plate-end" w.story)
      "The two rolls and their band are on the plate. Salim returned the slip to the Order Shelf."
    (in "return-slip" w.story)
      "The two rolls and their band are on the plate. Salim has picked up the slip but has not returned it yet."
    (in "move-rolls" w.story)
      "The two rolls and their band are on the plate. The slip is still on the tray."
    (in "choose-plate" w.story)
      "Mara chose the plate and the shelf. Nothing has moved because of that choice yet."
    (in "stand-end" w.story)
      "The two rolls remain on the tray, with the band on them. The slip is on the stand."
    (in "stand-slip" w.story)
      "The two rolls remain on the tray, with the band on them. Salim has placed the slip on the stand."
    (in "band-rolls" w.story)
      "The two rolls remain on the tray, with the band on them. The slip is still on the tray."
    (in "choose-tray" w.story)
      "Mara chose to leave the rolls on the tray and use the stand for the slip. Nothing has moved because of that choice yet."
    (in "discuss-options" w.story)
      "Mara has described two ways to keep the saved rolls apart from a new order. She has not chosen one yet."
    True "Mara has not yet chosen what to do with the rolls and the slip."))

(setv story-type
  (connected-story
    "The Band Under Two Rolls"
    road.id
    "A paper band slides out from under two rolls as Salim lifts the edge of a tray outside Mill Bakehouse. He catches the tray before it tips. Mara comes to the blue door, drawn by the clatter. Salim says there are twelve rolls for a new order; Mara wants to know why two have been set apart."
    "Find out what the band means, then help Mara and Salim make a place for the saved rolls and the stock slip."
    {"plate-end" #("rolls-on-plate" "The plate stays outside with the saved rolls, and the stock slip is back at the Order Shelf.")
     "stand-end" #("rolls-on-tray" "The saved rolls stay on the tray, and the stock slip is on the stand outside.")}

    #((Beat "ask-routine" "ask-routine" salim.id
       "Salim steadies the tray with both hands. ‘I came to see about a new order,’ he says. ‘The stock slip is for twelve rolls, so I thought all twelve were free.’ Mara gives him a doubtful look. The warm smell from the bakehouse reaches the street. ‘I set two aside earlier,’ she says, ‘but I can't see my band.’"
       "Salim explained his first reading of the count."
       :pattern "ask ?thing about the count")

      (Beat "find-band" "find-band" rolls
       "You lift the edge of the two rolls just enough to draw out a narrow paper band. On it is the word ‘saved’. You lay the band beside the rolls on the tray. Salim looks at it, then at Mara. ‘I saw twelve,’ he says, ‘and forgot that a count can include something already promised.’"
       "The visitor found the band and placed it on the tray."
       :after #("ask-routine")
       :reveal #(#(band tray))
       :pattern "draw the band from under ?thing")

      (Beat "tell-mara" "tell-mara" mara.id
       "You tell Mara what the band says. She smiles, but only for a moment. ‘Those two are for an order I took earlier. I brought them out while I made room inside, and the band must have slipped under them.’ Salim lets go of the tray. ‘Then my new order can't have all twelve,’ he says."
       "Mara identified the two rolls as already promised."
       :after #("find-band")
       :pattern "tell ?thing about the band")

      (Beat "fetch-slip" "fetch-slip" salim.id
       "Salim goes into the public part of the bakehouse and reaches the high Order Shelf. He brings the small red stock slip out in his own hand. Its faces are plain, without a mark. ‘This is the one for the twelve,’ he says. ‘I'd like to check the stock before we decide where it goes.’"
       "Salim brought the stock slip outside."
       :after #("tell-mara")
       :reveal #(#(slip.id salim.id))
       :pattern "ask ?thing to bring the slip")

      (Beat "set-slip" "set-slip" salim.id
       "Salim places the slip on the clear side of the tray, away from the rolls. The red paper lies flat in the soft light; its round edge nearly touches the band. ‘I can shift it,’ he says. ‘Let's keep it where we can see it while we work out what the count is for.’"
       "Salim placed the slip on the tray."
       :after #("fetch-slip")
       :reveal #(#(slip.id tray))
       :pattern "ask ?thing to set out the slip")

      (Beat "count-stock" "count-stock" mara.id
       "Mara counts the two rolls outside, then steps in to count the others. When she comes back, she holds up ten fingers and nods at the pair. ‘Twelve in the stock, yes. Two are already saved, so ten are free for the new order.’ Salim grins. ‘My twelve just got a little smaller.’"
       "Mara counted twelve in stock and ten free."
       :after #("set-slip")
       :pattern "ask ?thing to count the stock")

      (Beat "discuss-options" "discuss-options" mara.id
       "Mara points to a small plate and a low stand beside the door. ‘We could put the saved pair and their band on the plate, then Salim could return the slip to the shelf. Or leave the pair on the tray, put the band on them, and use the stand for the slip.’ She waits for your view."
       "Mara offered two ways to arrange the rolls and slip."
       :after #("count-stock")
       :pattern "discuss the two places with ?thing")

      (Beat "choose-plate" "choose-plate" mara.id
       "You suggest the plate. Mara likes being able to carry the saved pair separately when their order is collected. Salim says he can return the stock slip to its shelf after the rolls are clear. For now the rolls, band and slip are still on the tray. Mara holds the plate steady and asks you to help."
       "Mara chose the plate and a return to the shelf."
       :after #("discuss-options") :group "place-choice"
       :pattern "suggest the plate to ?thing")

      (Beat "move-rolls" "move-rolls" rolls
       "With Mara holding the plate, you move the two rolls onto it and lay their band beside them. A few crumbs stay on the tray. The plate is wide enough for the pair without stacking them. Mara turns it so the word on the band faces outward. Salim reaches toward the slip, but waits for a clear hand."
       "The visitor moved the rolls and band to the plate."
       :after #("choose-plate")
       :reveal #(#(rolls plate) #(band plate))
       :pattern "shift ?thing onto the plate")

      (Beat "return-slip" "return-slip" salim.id
       "Salim picks up the red slip from the tray. He holds it by its rounded edge and looks toward the bakehouse. ‘The plate will tell us which two are saved,’ Mara says. ‘The slip can go back where you found it.’ Salim nods, keeping the paper in his hand while she checks the band."
       "Salim picked up the slip for its return."
       :after #("move-rolls")
       :reveal #(#(slip.id salim.id))
       :pattern "ask ?thing to pick up the slip")

      (Beat "plate-end" "plate-end" salim.id
       "Salim takes the slip inside and returns it to the high Order Shelf, then comes back to the street. Mara leaves the plate outside while she waits for the earlier order. She looks at the two rolls and then at Salim. ‘They've got their own plate now,’ she says. ‘I hope they don't ask for chairs.’"
       "Salim returned the slip to the Order Shelf."
       :after #("return-slip")
       :reveal #(#(slip.id shelf.id))
       :pattern "ask ?thing to return the slip")

      (Beat "choose-tray" "choose-tray" mara.id
       "You suggest leaving the pair on the tray and using the stand for the slip. Mara likes keeping the rolls near the door for the person who ordered them. Salim agrees that the stand will give the paper a place of its own. The choice has not moved anything yet. Mara points to the band beside the rolls."
       "Mara chose the tray and the stand."
       :after #("discuss-options") :group "place-choice"
       :pattern "suggest the tray to ?thing")

      (Beat "band-rolls" "band-rolls" band
       "You lift the band and lay it across the two rolls. Its word can now be seen without anyone looking under them. Mara moves the tray a little with her hand, then leaves it where it is. The band stays in place. ‘That will do,’ she says. Salim looks at the empty stand beside the door."
       "The visitor placed the band on the rolls."
       :after #("choose-tray")
       :reveal #(#(band rolls))
       :pattern "lay ?thing across the rolls")

      (Beat "stand-slip" "stand-slip" salim.id
       "Salim lifts the red slip from the tray and places it on the low stand. The plain paper stands out against the wood. Mara checks that the band is still easy to see on the rolls. ‘Now the slip has a place, and so do they,’ she says. Salim brushes a crumb from his sleeve."
       "Salim moved the stock slip to the stand."
       :after #("band-rolls")
       :reveal #(#(slip.id stand))
       :pattern "ask ?thing to use the stand")

      (Beat "stand-end" "stand-end" mara.id
       "Mara leaves the tray by the door for the earlier order. Salim leaves the slip on the stand for the moment, where he can see it when he comes back. The band rests across the two rolls. Mara gives the pair a small nod. ‘They look very pleased with their hat,’ she says."
       "The rolls with the band remain on the tray and the slip on the stand."
       :after #("stand-slip")
       :pattern "settle the tray with ?thing")

      (Beat "routine-detail" "routine-detail" salim.id
       "Salim rubs a hand over his short hair. ‘I came in with a number already in my head,’ he says. ‘When I saw the tray tip, I was thinking about catching it, not looking underneath.’ He laughs softly. ‘The band was doing its job. I was doing a different one rather loudly.’"
       "Salim described how he missed the band."
       :after #("find-band")
       :pattern "ask ?thing about his mistake")

      (Beat "count-detail" "count-detail" mara.id
       "Mara explains that her count included the pair outside as well as the ten she counted inside. ‘A saved roll is still a roll,’ she says. ‘It just isn't one I can offer to the next person.’ She taps a finger against her palm. ‘I should have made the band easier to see when I set them out.’"
       "Mara explained what her count included."
       :after #("count-stock")
       :pattern "ask ?thing about the saved pair")

      (Beat "shelf-detail" "shelf-detail" salim.id
       "Salim describes the slip: small, red and oval, with plain faces. He knows it as the stock slip for the rolls; the paper itself has no written number. ‘The shelf is high,’ he says. ‘I can reach it. What matters is knowing what the twelve includes, not adding a mark to the paper.’"
       "Salim described the plain slip and its usual shelf."
       :after #("discuss-options")
       :pattern "ask ?thing about the shelf"))

    :rooms [road.id shelf.id]
    :cast {salim.id road.id mara.id road.id}
    :props {slip.id shelf.id
            tray road.id rolls tray band None plate road.id stand road.id}
    :local {tray (Entity "feature" "the tray" #("tray")
                         "A tray outside the bakehouse, with room for rolls and paper.")
            rolls (Entity "feature" "the two rolls" #("rolls" "pair")
                          "Two rolls with crisp brown tops.")
            band (Entity "feature" "the paper band" #("band")
                         "A narrow paper band with the word saved on it.")
            plate (Entity "feature" "the small plate" #("plate")
                          "A small plate wide enough for two rolls.")
            stand (Entity "feature" "the low stand" #("stand")
                          "A low wooden stand beside the bakehouse door.")}
    :fixtures [slip.id tray rolls band plate stand]
    :open-holders {tray "on" plate "on" stand "on" rolls "on"}
    :aliases {salim.id #("salim") mara.id #("mara") slip.id #("stock slip" "slip")}
    :answers {"where is the stock slip" slip-place
              "where are the two rolls" rolls-place
              "where is the paper band" band-place
              "what does the count mean" count-meaning
              "what did salim think" salim-thought
              "what did i find" band-discovery
              "what is the plan" chosen-plan}
    :village v))

(setv common
  #("ask salim about the count"
    "where is the stock slip"
    "draw the band from under rolls"
    "where is the stock slip"
    "tell mara about the band"
    "where is the stock slip"
    "ask salim to bring the slip"
    "where is the stock slip"
    "ask salim to set out the slip"
    "where is the stock slip"
    "ask mara to count the stock"
    "where is the stock slip"
    "discuss the two places with mara"
    "where is the stock slip"))

(setv plate-route
  #("suggest the plate to mara"
    "where is the stock slip"
    "shift rolls onto the plate"
    "where is the stock slip"
    "ask salim to pick up the slip"
    "where is the stock slip"
    "ask salim to return the slip"))

(setv tray-route
  #("suggest the tray to mara"
    "where is the stock slip"
    "lay band across the rolls"
    "where is the stock slip"
    "ask salim to use the stand"
    "where is the stock slip"
    "settle the tray with mara"))

(setv walkthroughs
  {"plate-end" (+ common plate-route)
   "stand-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"plate-end" (+ common
                   #("ask salim about his mistake"
                     "ask mara about the saved pair"
                     "ask salim about the shelf"
                     "what did i find"
                     "what does the count mean"
                     "what is the plan")
                   plate-route)
   "stand-end" (+ common
                   #("ask salim about his mistake"
                     "ask mara about the saved pair"
                     "ask salim about the shelf"
                     "where is the paper band"
                     "what did salim think"
                     "what is the plan")
                   tray-route)})
