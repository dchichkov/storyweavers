"A parcel goes to a shop or across the sea on Haw Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "sena-yildiz-notebook")
      sena (v.fact "sena-yildiz")
      osman (v.fact "osman-yildiz")
      meera (v.fact "meera-patel")
      home (v.fact "gorsewell-25-haw-lane")
      street (v.fact "haw-lane"))

(assert (= (notebook.one "owner") sena.id))
(assert (and (notebook.allowed? "shift" sena.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get sena.fields "pronouns") "she")
             (= (get osman.fields "pronouns") "he")
             (= (get meera.fields "pronouns") "she")
             (< (get meera.fields "age") (get sena.fields "age"))
             (< (get meera.fields "age") (get osman.fields "age"))))
(assert (and (= (street.attribute "access") "open")
             (in sena.id (osman.targets "child"))))

(setv entry-room street.id
      anchor-facts #("sena-yildiz-notebook" "sena-yildiz" "osman-yildiz"
                     "meera-patel" "gorsewell-25-haw-lane" "haw-lane")
      patch "parcel-play-patch"
      parcel "parcel-play-parcel"
      ticket "parcel-play-ticket"
      board "parcel-play-board"
      tray "parcel-play-tray")

(defn parcel-place [w] (at-item w parcel))
(defn ticket-place [w] (at-item w ticket))
(defn notebook-place [w] (at-item w notebook.id))

(defn correction [w]
  (cond
    (in "read-ticket" w.story)
      "Meera showed Osman that the arrow was a boat, not an address. He had guessed before the ticket fell."
    (in "tip-ticket" w.story)
      "Osman guessed that the mark was an address. The ticket fell before Meera could show him the other side."
    True
      "Meera has not shown Osman the mark on the ticket yet."))

(defn route [w]
  (cond
    (in "choose-board" w.story)
      "You chose the shop counter. The choice did not move the parcel."
    (in "choose-tray" w.story)
      "You chose the sea journey. The choice did not move the parcel."
    True
      "You have not chosen the parcel's route."))

(defn writing [w]
  (cond
    (in "mark-board" w.story)
      "Sena drew a little shop window in her notebook for this game."
    (in "mark-tray" w.story)
      "Sena drew a boat in her notebook for this game."
    (in "open-book" w.story)
      "Sena opened her notebook for the game, but has not drawn the chosen route."
    True
      "Sena has not opened her notebook for the game."))

(setv story-type
  (connected-story
    "Meera's Parcel and Sena's Green Book"
    street.id
    "A paper parcel rolls across Haw Lane and stops against Meera's boot. A little ticket goes along on top. ‘That's the last one for my shop,’ she says, and calls after it as if it can hear. Sena has her small green notebook; Osman is already trying to read the ticket. Meera asks you to be the person who decides where the parcel goes."
    "Help Meera settle the parcel's journey and let Sena record the route she chooses to draw."
    {"board-end" #("shop-delivery" "The parcel rests on the shop counter, beside Sena's notebook.")
     "tray-end" #("sea-delivery" "The parcel rests on the sea tray, and Sena holds her notebook.")}

    #((Beat "greet-parcel" "greet-parcel" meera.id
       "Meera stops the parcel with the side of her boot. ‘It's not a real shop yet,’ she says. ‘But this is the last parcel, and you can decide where it goes.’ The folded paper has a ticket on top and makes a dry little sound as it settles. Sena smiles over her green notebook. Osman bends to see the ticket."
       "Meera gave the visitor the parcel's destination to choose."
       :pattern "ask ?thing about the parcel")

      (Beat "tip-ticket" "tip-ticket" osman.id
       "Osman squints at the mark on the ticket. ‘That must be an address,’ he says, and tips the parcel to see it better. The ticket slips off and lands on the clear patch, the other side up. He puts the parcel back where it was. ‘Oh. I thought the paper was fixed on.’ Meera reaches toward the fallen ticket."
       "Osman tipped the parcel and the ticket fell onto the patch."
       :after #("greet-parcel") :reveal #(#(ticket patch))
       :pattern "show ?thing the ticket")

      (Beat "read-ticket" "read-ticket" meera.id
       "Meera points to the mark now showing on the ticket. ‘It's a boat, not an address. See the little sail?’ Osman looks again and gives a short laugh. ‘I saw the point and thought it was an arrow.’ Meera leaves the ticket on the patch. She says the boat means the parcel could travel by sea, if the visitor wants."
       "Meera corrected Osman's guess about the mark."
       :after #("tip-ticket") :pattern "ask ?thing to read the mark")

      (Beat "offer-book" "offer-book" sena.id
       "Sena holds up her green notebook. Its gray trim catches the soft light. ‘I use this to record things,’ she says. ‘I could draw where the parcel goes, if you pick a route. I'll handle my book myself.’ Meera likes the idea of a record for the shop. Osman asks whether a boat can have a shop, and Meera says, ‘Of course.’"
       "Sena offered to make a record in her own notebook."
       :after #("read-ticket") :pattern "ask ?thing about her notebook")

      (Beat "open-book" "open-book" sena.id
       "Sena sets her notebook on the flat board and opens it to a clear page. She keeps her pencil in her hand. The board is now a place for her record as well as a possible shop counter. ‘There's room for the parcel beside the book,’ she says. ‘Or the tray can be the sea, with the parcel on it.’"
       "Sena placed and opened her notebook on the board."
       :after #("offer-book") :reveal #(#(notebook.id board))
       :pattern "invite ?thing to open the notebook")

      (Beat "compare-routes" "compare-routes" meera.id
       "Meera points first to the board, then to the shallow tray. ‘At the counter the parcel can wait for a customer. On the tray it can be a boat going somewhere nobody has named yet.’ Osman wants to know what's inside. ‘You don't have to know,’ Meera says. ‘The person sending it gets to keep that part secret.’ She turns to you."
       "Meera offered a counter delivery or an imagined sea journey."
       :after #("open-book") :pattern "compare the routes with ?thing")

      (Beat "choose-board" "choose-board" meera.id
       "You choose the shop counter. Meera makes a little bell sound with her voice. ‘A customer will come for it, but not just yet. Let them wonder what they ordered.’ Osman puts a hand over his heart and says he can be a very patient customer. The parcel has not moved from the patch; Meera waits for you to send it."
       "The visitor chose the counter; the parcel stayed on the patch."
       :after #("compare-routes") :group "parcel-route"
       :pattern "choose the counter with ?thing")

      (Beat "send-board" "send-board" meera.id
       "You lift the paper parcel from the patch and set it on the board beside Sena's notebook. It gives a soft rustle, but stays folded. Meera leans close. ‘The shop is open!’ Osman steps up to the board and looks at the parcel without touching it. ‘I'd like to know if my order has arrived,’ he says in a very careful voice."
       "The visitor moved the parcel from the patch onto the board."
       :after #("choose-board") :reveal #(#(parcel board))
       :pattern "deliver the parcel with ?thing")

      (Beat "mark-board" "mark-board" sena.id
       "Sena draws a small square window in her notebook, with the parcel just behind it. ‘That way I can tell this was the shop,’ she says. Meera adds a bell sound again, much louder this time. Osman asks whether the shop has quiet bells for sale. Sena looks at her drawing and says the bell can be as loud as Meera likes."
       "Sena drew the shop window in her notebook."
       :after #("send-board") :pattern "draw the window with ?thing")

      (Beat "board-end" "board-end" osman.id
       "Osman gives a bow to the parcel. ‘I'll come back for my order when the shop owner is ready.’ Meera tells him the shop owner is having tea and may take some time. He steps away from the board with a patient sigh. The parcel stays beside the open notebook, where Sena's little window can be seen. Meera gives the bell one last ring."
       "The parcel remains on the board beside Sena's notebook."
       :after #("mark-board") :pattern "leave the order with ?thing")

      (Beat "choose-tray" "choose-tray" meera.id
       "You choose the sea journey. Meera spreads her arms. ‘Then the tray is the sea, and the parcel is the boat. It doesn't need an address until it lands.’ Osman asks how a paper boat will keep dry. ‘It's a paper sea,’ she says. The parcel is still on the patch; she waits for you to launch it."
       "The visitor chose the sea; the parcel stayed on the patch."
       :after #("compare-routes") :group "parcel-route"
       :pattern "choose the sea with ?thing")

      (Beat "send-tray" "send-tray" meera.id
       "You lift the parcel from the patch and set it in the shallow tray. Its folded bottom rests flat. Meera makes the sound of water against a boat, then a much bigger sound for a wave. Osman holds his breath until she says the wave has passed. The parcel has not opened. Sena watches from the board with her pencil ready."
       "The visitor moved the parcel from the patch into the tray."
       :after #("choose-tray") :reveal #(#(parcel tray))
       :pattern "launch the parcel with ?thing")

      (Beat "mark-tray" "mark-tray" sena.id
       "Sena lifts her notebook from the board and holds it while she draws a boat. ‘I want to see the tray from here,’ she says. She adds a small sail like the one on Meera's ticket. Meera makes the water sound again, this time very softly. Osman says he can almost see the far shore, but won't name it for her."
       "Sena took her notebook from the board and drew a boat."
       :after #("send-tray") :reveal #(#(notebook.id sena.id))
       :pattern "draw the boat with ?thing")

      (Beat "tray-end" "tray-end" osman.id
       "Osman puts one hand above his eyes and looks past the tray. ‘Land ahead,’ he says. Meera asks him to wait: the boat has not reached it yet. He lowers his hand and lets the sea stay wide. The parcel remains in the tray, still folded. Sena holds her notebook and asks Meera what the shore might look like."
       "The parcel remains in the tray while Sena holds her notebook."
       :after #("mark-tray") :pattern "watch for land with ?thing")

      (Beat "ask-secret" "ask-secret" meera.id
       "‘What's in the parcel?’ you ask. Meera presses her lips together, then smiles. ‘It could be a bell that only rings when nobody asks it to. Or a pair of socks for a very small bear. I haven't decided, and I like it that way.’ She glances at Osman. ‘You can guess, but a guess isn't the same as knowing.’"
       "Meera kept the parcel's imagined contents open."
       :after #("greet-parcel") :pattern "ask ?thing about the secret")

      (Beat "ask-mistake" "ask-mistake" osman.id
       "Osman rubs a finger along his forehead. ‘I saw a point on that mark and called it an arrow before I looked at the rest. Meera showed me the sail.’ He makes a little triangle in the air. ‘A boat makes a much better story than my address did, though I might have made a good address if I'd been given time.’"
       "Osman described his earlier guess and Meera's correction."
       :after #("read-ticket") :pattern "ask ?thing about his guess")

      (Beat "ask-record" "ask-record" sena.id
       "Sena says a drawing can help her remember a game without telling the whole story. ‘A square might be a window to me and a box to someone else. I can tell you which I meant, but the picture doesn't have to say everything.’ She taps her pencil against her sleeve and asks Meera to keep making the sea sound."
       "Sena explained what she likes about a small drawing."
       :after #("offer-book") :pattern "ask ?thing about drawing")

      (Beat "ask-bell" "ask-bell" meera.id
       "Meera tries three shop bells: a tiny ‘clink,’ a deep ‘clunk,’ and a long sound that makes Osman turn around. ‘That one means the shop owner is asleep,’ she says. Sena says she would wake up for the first one. Meera tries it again, softer, and listens to it disappear into the ordinary sound of steps on the lane."
       "Meera tried out sounds for her imagined shop bell."
       :after #("compare-routes") :pattern "ask ?thing for a bell")

      (Beat "ask-customer" "ask-customer" osman.id
       "‘I could be a customer who has forgotten what he ordered,’ Osman says. ‘Or the person who waits at the shore and waves at every boat.’ He tries a small wave, then a large one. Meera says the large one can be seen from farther away. Osman tries the small one again anyway, and Sena laughs at him."
       "Osman offered two parts he could play."
       :after #("compare-routes") :pattern "ask ?thing for a part")

      (Beat "ask-ticket" "ask-ticket" meera.id
       "Meera remembers drawing the sail on the ticket before the parcel rolled away. ‘I wanted it to mean the parcel could go farther than the end of the lane. But a shop can be farther away too, if we say it is.’ She points down the street, then back to the game. ‘We don't have to go there in person.’"
       "Meera explained why she drew the sail."
       :after #("read-ticket") :pattern "ask ?thing about the sail")

      (Beat "ask-page" "ask-page" sena.id
       "Sena says she likes having a page for a game because she can come back to it later. ‘I might remember the sound of the bell, or I might remember that Osman thought the sail was an arrow.’ Osman says he hopes she remembers his very fine wave as well. Sena considers that, then gives him a quick smile."
       "Sena described what a page might help her remember."
       :after #("open-book") :pattern "ask ?thing about the page"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {sena.id street.id osman.id street.id meera.id street.id}
    :props {notebook.id sena.id
            patch street.id parcel patch ticket parcel
            board street.id tray street.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved way.")
            parcel (Entity "feature" "the paper parcel" #("parcel")
                     "A small folded paper parcel for Meera's game.")
            ticket (Entity "feature" "the paper ticket" #("ticket")
                     "A little paper ticket with a mark on it.")
            board (Entity "feature" "the flat board" #("board" "counter")
                    "A flat board with room for a notebook and a parcel.")
            tray (Entity "feature" "the shallow tray" #("tray" "sea")
                   "A shallow tray that can be a sea in Meera's game.")}
    :fixtures [notebook.id patch parcel ticket board tray]
    :open-holders {patch "on" parcel "on" board "on" tray "in"}
    :aliases {sena.id #("sena") osman.id #("osman") meera.id #("meera")
              notebook.id #("notebook" "green notebook")}
    :answers {"where is the parcel" parcel-place
              "where is the ticket" ticket-place
              "where is senas notebook" notebook-place
              "what did meera correct" correction
              "which route did i choose" route
              "what has sena drawn" writing}
    :village v))

(setv common
  #("ask meera about the parcel"
    "where is the ticket"
    "show osman the ticket"
    "where is the ticket"
    "ask meera to read the mark"
    "ask sena about her notebook"
    "where is senas notebook"
    "invite sena to open the notebook"
    "where is senas notebook"
    "compare the routes with meera"
    "where is the parcel"))

(setv walkthroughs
  {"board-end"
    (+ common #("choose the counter with meera"
                "where is the parcel"
                "deliver the parcel with meera"
                "where is the parcel"
                "draw the window with sena"
                "leave the order with osman"))
   "tray-end"
    (+ common #("choose the sea with meera"
                "where is the parcel"
                "launch the parcel with meera"
                "where is the parcel"
                "where is senas notebook"
                "draw the boat with sena"
                "where is senas notebook"
                "watch for land with osman"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common #("ask meera about the secret"
                "ask osman about his guess"
                "ask sena about drawing"
                "ask meera for a bell"
                "ask osman for a part"
                "ask meera about the sail"
                "ask sena about the page"
                "choose the counter with meera"
                "deliver the parcel with meera"
                "draw the window with sena"
                "leave the order with osman"))
   "tray-end"
    (+ common #("ask meera about the secret"
                "ask osman about his guess"
                "ask sena about drawing"
                "ask meera for a bell"
                "ask osman for a part"
                "ask meera about the sail"
                "ask sena about the page"
                "choose the sea with meera"
                "launch the parcel with meera"
                "draw the boat with sena"
                "watch for land with osman"))})
