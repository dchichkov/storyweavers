"A paper boat gets two possible endings on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "farah-bakr-pocket-ruler")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-23-low-meadow")
      street (v.fact "low-meadow")
      patch "paper-tale-patch"
      puddle "paper-tale-puddle"
      tray "paper-tale-tray"
      island "paper-tale-island"
      hat "paper-tale-hat"
      boat "paper-tale-boat")

(assert (= (ruler.one "owner") farah.id))
(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "loan") "ask")
             (ruler.allowed? "shift" farah.id)))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "primrose-road" (street.targets "joins"))
             (in sacha.id (farah.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("farah-bakr-pocket-ruler" "farah-bakr" "tariq-bakr"
                     "sacha-noel" "primrose-23-low-meadow" "low-meadow"
                     "primrose-road"))

(defn boat-place [w] (at-item w boat))
(defn ruler-place [w] (at-item w ruler.id))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Farah remembered promising to move her own ruler during the game. She has not lent it to anyone."
    "Farah has not yet told you about a promise for this game."))

(defn mistake-state [w]
  (if (in "try-water" w.story)
    "Tariq tried to send the paper boat across the wet patch. It tipped into the puddle instead."
    "Tariq has not yet tried the boat on the water."))

(defn choice-state [w]
  (cond
    (in "finish-island" w.story)
      "The story ended with the boat on the island and its captain asking for a smaller sea."
    (in "finish-hat" w.story)
      "The story ended with the boat in a hat and its captain asking for a larger head."
    (in "island-tale" w.story)
      "Sacha has begun the island ending; the captain has reached land."
    (in "hat-tale" w.story)
      "Sacha has begun the hat ending; the captain has found a new job."
    (in "choose-island" w.story)
      "The island ending was chosen. The choice itself did not move the boat."
    (in "choose-hat" w.story)
      "The hat ending was chosen. The choice itself did not move the boat."
    (in "hear-tale" w.story)
      "Sacha's captain has reached the edge of the story. No ending has been chosen."
    True "Sacha has not yet begun the captain's story."))

(defn measure-state [w]
  (cond
    (in "return-ruler" w.story)
      "Farah measured the gap and returned her ruler to the tray."
    (in "measure-gap" w.story)
      "Farah measured the gap and still has her ruler."
    (in "set-ruler" w.story)
      "Farah set out her ruler, but has not measured the gap."
    True "Farah has not set out her ruler or measured the gap."))

(setv story-type
  (connected-story
    "The Captain and the Borrowed Hat"
    street.id
    "A gust flips Tariq's paper boat onto a dry patch of Low Meadow. It stops a finger's width from a puddle. Sacha bends down with a laugh. ‘The captain has arrived early, and without his trousers.’ Farah has her pocket ruler with her; she brought it from home before meeting Tariq and Sacha outside. Tariq wants the boat to sail. Sacha wants a story with an ending the listener can change."
    "Help Tariq deal with the boat, hear Sacha's story, and give its captain an ending."
    {"finish-island" #("captain-on-island"
                        "The little boat stays on the island while its captain considers the size of the sea.")
     "finish-hat" #("captain-in-hat"
                     "The little boat stays in the hat while its captain considers a new line of work.")}
    #(
      (Beat "hear-trouble" "hear-trouble" tariq.id
        "Tariq crouches beside the paper boat. ‘It was a captain's boat a moment ago. Now it's a captain's shoe.’ He points to the puddle and looks at it with hope. Farah gives him a questioning look; Sacha makes a small sound like a ship's bell. Tariq says he only wants to see whether the boat can cross the water. He hasn't touched it yet."
        "Tariq wants to try the boat on the water."
        :pattern "hear the trouble from ?thing")

      (Beat "try-water" "try-water" tariq.id
        "Tariq nudges the boat toward the water. For a moment it seems to ride the edge. Then one paper side dips, and the boat tips into the puddle with a soft plip. ‘I thought the bottom was flatter,’ he says. Sacha gives the captain a loud shout of surprise. The boat rests in the shallow water, one fold dark with damp."
        "Tariq's attempt put the boat in the puddle."
        :after #("hear-trouble")
        :reveal #(#(boat puddle))
        :pattern "try the water with ?thing")

      (Beat "remember-promise" "remember-promise" farah.id
        "Farah watches the wet fold spread. ‘Before we play, I remember something. I promised I'd be the one to move my ruler whenever we use it in a game.’ She smiles at Tariq. ‘That was after a very busy game with a very quiet lost ruler.’ Tariq puts both hands behind his back. Farah says the promise is still hers to keep."
        "Farah remembered her promise to move her own ruler."
        :after #("try-water")
        :pattern "recall the promise with ?thing")

      (Beat "set-ruler" "set-ruler" farah.id
        "Farah takes her small cream ruler from her pocket and sets it on the tray beside the paper island. Its wood is smooth, with rounded edges. ‘There,’ she says. ‘You can see it, and I can move it when we need it.’ Tariq peers at the plain face. ‘Our captain could use that as a very stern oar.’ Farah keeps her hands free."
        "Farah placed her ruler on the tray."
        :after #("remember-promise")
        :reveal #(#(ruler.id tray))
        :pattern "set out the ruler with ?thing")

      (Beat "hear-tale" "hear-tale" sacha.id
        "Sacha lowers their voice. ‘Once there was a captain who was afraid of dry socks. He sailed all over, even across the breakfast table. One morning his boat stopped beside an island. On the other side sat a very large hat.’ Tariq asks whose hat it was. ‘That,’ says Sacha, ‘depends on what the captain does next.’ They invite you to choose the ending."
        "Sacha began the captain's story and offered the listener an ending."
        :after #("set-ruler")
        :pattern "hear the tale from ?thing")

      (Beat "measure-gap" "measure-gap" farah.id
        "Farah picks up her ruler and holds it beside the space between the tray and the island. ‘The captain says it's a wide sea,’ she says. ‘My ruler says it's a small gap.’ Sacha considers this. ‘A very small captain, then.’ Tariq laughs, and Farah keeps the ruler in her own hand after measuring. The paper boat is not moved."
        "Farah picked up her ruler and measured the gap."
        :after #("hear-tale")
        :reveal #(#(ruler.id farah.id))
        :pattern "measure the gap with ?thing")

      (Beat "return-ruler" "return-ruler" farah.id
        "Farah puts her ruler back on the tray, clear of the damp paper. ‘Even a small sea can be hard to cross in a wet boat,’ she says. Tariq looks from the puddle to the island, then at the hat. Sacha asks him not to tell the captain that a ruler has made the sea smaller. ‘People think well of him, and he wants to keep it that way.’"
        "Farah returned her ruler to the tray."
        :after #("measure-gap")
        :reveal #(#(ruler.id tray))
        :pattern "return the ruler with ?thing")

      (Beat "find-choice" "find-choice" sacha.id
        "Sacha points first to the paper island, then to the little hat beside it. ‘You can give the captain land, or you can give him a hat. The boat will have to come out of that puddle either way.’ Tariq offers you the next move. Farah watches, amused. Sacha waits for your choice without touching the boat or changing the tale."
        "Sacha offered the island and hat endings."
        :after #("return-ruler")
        :pattern "find the endings with ?thing")

      (Beat "choose-island" "choose-island" sacha.id
        "You choose the island. Sacha draws in a breath as if the captain is about to make a great speech, then waits. ‘He can't land until his boat gets there,’ they say. Tariq looks at the wet paper and holds a hand beside the puddle, ready to help if asked. The boat has not moved just because the ending was chosen."
        "The listener chose the island; the boat has not been moved."
        :after #("find-choice")
        :group "ending-choice"
        :pattern "choose the island with ?thing")

      (Beat "lift-island" "lift-island" tariq.id
        "With Tariq holding the paper edge steady, you lift the boat from the puddle and set it on the small island. A drop falls back with a tiny sound. The dark fold stays dark, but the rest of the boat holds its shape. ‘Land!’ Tariq calls in a low captain's voice. Farah laughs and moves her boots aside so everyone can see."
        "The visitor and Tariq moved the boat from the puddle to the island."
        :after #("choose-island")
        :reveal #(#(boat island))
        :pattern "land the boat with ?thing")

      (Beat "island-tale" "island-tale" sacha.id
        "Sacha bends low to the boat. ‘The captain stepped ashore and found a sign that said WELCOME, ONE FOOT AT A TIME. He tried both feet and had to leave again.’ Tariq makes the captain hop in the air with two fingers, without touching the paper. ‘At last he came back properly,’ Sacha says, ‘and asked the island for a towel.’"
        "Sacha gave the landed captain an exciting time on the island."
        :after #("lift-island")
        :pattern "continue the island tale with ?thing")

      (Beat "finish-island" "finish-island" tariq.id
        "Tariq gives the captain one last line: ‘Next time, a smaller sea, please.’ Farah asks whether that would leave room for a boat. ‘A smaller boat too,’ he says. Sacha lets the captain consider this excellent plan in silence. The paper boat remains on the island, with its damp fold showing and a little space between it and Farah's ruler."
        "The island story ended with the boat on the island."
        :after #("island-tale")
        :pattern "finish the island tale with ?thing")

      (Beat "choose-hat" "choose-hat" sacha.id
        "You choose the hat. Sacha puts a hand over their mouth, as if trying not to tell the captain too much. ‘He'll need his boat for this part,’ they say. Tariq kneels beside the puddle and offers to help with the wet fold. The choice has changed the story to come, but the paper boat is still where it tipped."
        "The listener chose the hat; the boat has not been moved."
        :after #("find-choice")
        :group "ending-choice"
        :pattern "choose the hat with ?thing")

      (Beat "lift-hat" "lift-hat" tariq.id
        "You lift the boat by its dry edge while Tariq supports the wet side. Together you set it inside the little hat. It fits, though one paper point rises above the brim. ‘A ship in a hat,’ Tariq says. ‘Or a hat with a ship in it?’ Farah says the captain may have to decide before anyone tries to wear it."
        "The visitor and Tariq moved the boat from the puddle into the hat."
        :after #("choose-hat")
        :reveal #(#(boat hat))
        :pattern "settle the boat with ?thing")

      (Beat "hat-tale" "hat-tale" sacha.id
        "Sacha looks into the hat. ‘The captain found a new job as a hat keeper. His first customer wanted a hat with a boat in it. “At last,” said the captain, “a job for which I am ready.”’ Farah asks what he asked for. ‘One dry sock,’ says Sacha. Tariq says that was far too much, and they both laugh."
        "Sacha gave the captain a job keeping hats."
        :after #("lift-hat")
        :pattern "continue the hat tale with ?thing")

      (Beat "finish-hat" "finish-hat" tariq.id
        "Tariq gives the captain one last line: ‘I need a larger head for this hat.’ Farah offers him an imaginary measuring tape, and he holds it around his curls. Sacha says the captain's head has grown from hearing so many good things about himself. The paper boat remains in the hat, its damp fold visible below the little point above the brim."
        "The hat story ended with the boat in the hat."
        :after #("hat-tale")
        :pattern "finish the hat tale with ?thing")

      (Beat "wet-memory" "wet-memory" tariq.id
        "‘I saw the side go down first,’ Tariq says. He holds one hand flat, then tips it. ‘I thought the bottom was flat enough, but I hadn't looked underneath.’ Sacha says the captain likely said it was the sea that was at fault. Tariq gives them a quick smile. ‘He would. He'd say the sea was on the wrong side of his boat.’"
        "Tariq described what he saw when the boat tipped."
        :after #("try-water")
        :pattern "ask ?thing about the wet paper")

      (Beat "ruler-memory" "ruler-memory" farah.id
        "Farah says the ruler is small enough for her pocket and useful when she wants to measure something. ‘I asked for a quiet minute to find it after that game,’ she says. ‘Tariq helped me look with his eyes, and I promised to do the moving myself next time.’ Tariq says he was excellent at looking. Farah agrees, with a smile."
        "Farah explained the remembered game and her promise."
        :after #("remember-promise")
        :pattern "ask ?thing about the old game")

      (Beat "captain-voice" "captain-voice" sacha.id
        "Sacha tries the captain's voice again: ‘I am not afraid of water. I am afraid of socks that have met water.’ They stop and ask whether that makes sense. Tariq says it makes perfect sense to the socks. Farah gives a warm laugh. Sacha says the captain is not at all afraid when it comes to other people's feet, which is one of the better things about him."
        "Sacha tried the captain's voice for the listeners."
        :after #("hear-tale")
        :pattern "ask ?thing for the captain voice")

      (Beat "puddle-sound" "puddle-sound" tariq.id
        "Tariq taps the pavement beside the puddle. ‘It hardly made a sound when it tipped,’ he says. ‘I expected a great splash.’ Sacha supplies one, much too loudly. Farah looks along the quiet street as if checking who heard. Tariq tries a smaller splash sound, then a very small one. Sacha agrees that the last was just about right."
        "Tariq remembered the small sound of the boat tipping."
        :after #("try-water")
        :pattern "compare the splash with ?thing")

      (Beat "hook-memory" "hook-memory" farah.id
        "Farah says her ruler has a place on a hook at home. ‘When I put it there, I know where to find it for a job at the kiosk or a game out here.’ Tariq asks whether the captain has a hook for his boat. ‘He has an entire sea,’ she says. ‘I hope he can remember which part.’"
        "Farah described the usual place for the ruler at home."
        :after #("remember-promise")
        :pattern "ask ?thing about the hook")
      )
    :rooms [street.id "primrose-road" home.id]
    :closed [home.id]
    :cast {farah.id street.id tariq.id street.id sacha.id street.id}
    :props {ruler.id farah.id
            patch street.id puddle street.id tray street.id
            island street.id hat street.id boat patch}
    :local {
      patch (Entity "feature" "the dry patch" #("dry patch" "patch")
              "A dry patch of pavement beside a shallow puddle.")
      puddle (Entity "feature" "the shallow puddle" #("puddle")
               "A little water in a low place on the pavement.")
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray beside the paper island.")
      island (Entity "feature" "the paper island" #("island")
               "A flat piece of paper makes an island for the game.")
      hat (Entity "feature" "the little hat" #("hat")
            "A little hat sits beside the island, open side up.")
      boat (Entity "feature" "the paper boat" #("boat")
             "A small folded paper boat with two pointed ends.")}
    :fixtures [ruler.id patch puddle tray island hat boat]
    :open-holders {patch "on" puddle "in" tray "on" island "on" hat "in"}
    :aliases {farah.id #("farah") tariq.id #("tariq") sacha.id #("sacha")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the paper boat" boat-place
              "where is farahs ruler" ruler-place
              "what did farah promise" promise-state
              "what happened in the puddle" mistake-state
              "what is the captains ending" choice-state
              "what did farah measure" measure-state}
    :village v))

(setv common
  #("hear the trouble from tariq"
    "where is the paper boat"
    "try the water with tariq"
    "where is the paper boat"
    "recall the promise with farah"
    "where is farahs ruler"
    "set out the ruler with farah"
    "where is farahs ruler"
    "hear the tale from sacha"
    "measure the gap with farah"
    "where is farahs ruler"
    "return the ruler with farah"
    "where is farahs ruler"
    "find the endings with sacha"))

(setv walkthroughs
  {"finish-island"
    (+ common #("choose the island with sacha"
                "where is the paper boat"
                "land the boat with tariq"
                "where is the paper boat"
                "continue the island tale with sacha"
                "finish the island tale with tariq"))
   "finish-hat"
    (+ common #("choose the hat with sacha"
                "where is the paper boat"
                "settle the boat with tariq"
                "where is the paper boat"
                "continue the hat tale with sacha"
                "finish the hat tale with tariq"))})

(setv optional-walkthroughs
  {"finish-island"
    (+ common #("ask tariq about the wet paper"
                "ask farah about the old game"
                "ask sacha for the captain voice"
                "compare the splash with tariq"
                "ask farah about the hook"
                "choose the island with sacha"
                "land the boat with tariq"
                "where is the paper boat"
                "continue the island tale with sacha"
                "finish the island tale with tariq"))})
