"A few drops change where Niall leaves his hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "niall-price-rain-hat")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      home (v.fact "kingfisher-29-kingfisher-way")
      way (v.fact "kingfisher-way")
      road (v.fact "leat-road")
      sheet "rain-hat-scene-sheet"
      tray "rain-hat-scene-tray"
      board "rain-hat-scene-board"
      stone "rain-hat-scene-stone")

(assert (= (hat.one "owner") niall.id))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "cream")
             (hat.allowed? "shift" niall.id)))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (in niall.id (zora.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") way.id)))
(assert (and (= (way.attribute "access") "open")
             (in road.id (way.targets "joins"))))

(setv entry-room way.id
      anchor-facts #("niall-price-rain-hat" "niall-price" "zora-fay"
                     "kingfisher-29-kingfisher-way" "kingfisher-way" "leat-road"))

(defn hat-place [w]
  (at-item w hat.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn stone-place [w]
  (at-item w stone))

(defn hat-plan [w]
  (cond
    (in "wear-hat" w.story)
      "Niall chose to wear his hat and has put it on."
    (in "board-hat" w.story)
      "Niall chose the board and has set his hat there."
    (in "choose-wear" w.story)
      "Niall chose to wear his hat, but has not put it on yet."
    (in "choose-board" w.story)
      "Niall chose the board, but his hat is still on the tray."
    (in "notice-drops" w.story)
      "Niall has seen the drops inside his hat and has not chosen where to leave it."
    True
      "Niall has not yet chosen what to do with his hat."))

(defn rain-observation [w]
  (cond
    (in "notice-drops" w.story)
      "Niall saw drops collecting inside the hat after he set it hollow side up."
    (in "set-hat" w.story)
      "Niall set the hat hollow side up on the tray. He has not yet noticed the drops inside it."
    True
      "Niall is holding his hat over Zora's sheet. He has not set it on the tray."))

(defn sheet-story [w]
  (if (in "save-sheet" w.story)
    "You slid Zora's sheet onto the board under the awning. It stays there."
    "Zora's sheet is on the tray, and a corner is lifting."))

(defn stone-story [w]
  (if (in "weight-sheet" w.story)
    "You set the stone on the sheet; its corner is held down."
    "The stone is on the tray. It is not holding the sheet down."))

(setv story-type
  (connected-story
    "Niall's Hat Catches the Rain"
    way.id
    "Niall is trying to hold his cream rain hat over a sheet on a tray, but a corner of the sheet is lifting. Zora reaches for it as the first drops tap the tray. A board waits under the edge of an awning. ‘That's my route,’ she says. ‘I'd like to read it when I get there.’ Niall's hat is still in his hand."
    "Save Zora's sheet, notice what the rain does, and help Niall decide where his hat should go."
    {"wear-end" #("hat-worn" "Niall goes on with his rain hat on his head; the sheet stays on the board.")
     "board-end" #("hat-on-board" "Niall leaves his rain hat on the board beside Zora's sheet.")}
    #(
      (Beat "save-sheet" "slide-sheet" sheet
        "You catch the lifting corner and slide the sheet from the tray onto the board under the awning. It makes a soft scrape against the wood. Zora presses a hand near the edge until it lies still. ‘Oh, good. I can still read it,’ she says. Niall lifts his hat away, and a drop lands on the empty part of the tray."
        "The visitor slid Zora's sheet onto the sheltered board."
        :reveal #(#(sheet board))
        :pattern "slide ?thing to the board")

      (Beat "set-hat" "set-hat" niall.id
        "Niall turns the cap in his hand. ‘I'll put it here for a moment,’ he says, and sets it hollow side up on the tray. He means to keep the outside clear of the drops. Zora pulls her hand back from the sheet and watches a bead of water strike the tray. Niall has not looked inside the hat."
        "Niall set his hat hollow side up on the tray."
        :after #("save-sheet")
        :reveal #(#(hat.id tray))
        :pattern "ask ?thing to set down the hat")

      (Beat "notice-drops" "point-drops" niall.id
        "You point to two small drops inside the cap. Niall bends close, then gives a short laugh. ‘I thought the outside was the part to keep dry. I left the inside open to the sky.’ He touches neither drop. Zora says the board is under the awning, while Niall looks at the hat as if he might put it on."
        "Niall noticed the drops collecting inside his hat."
        :after #("set-hat")
        :pattern "point out the drops to ?thing")

      (Beat "compare-places" "compare-places" zora.id
        "Zora points first to the board, then to Niall. ‘It could rest here, or you could wear it. The board has room beside my sheet.’ Niall says he would like to keep his head dry if he walks on, but he can wait here instead. The hat stays on the tray while he considers the two places. Zora leaves the choice to him."
        "Zora showed Niall two places for his hat."
        :after #("notice-drops")
        :pattern "compare the places with ?thing")

      (Beat "choose-wear" "choose-wear" niall.id
        "Niall looks along the street. ‘I'll wear it. I want to go on, and the brim can keep the drops off my face.’ Zora moves her hand away from the board so he can see the space beside her sheet. He shakes his head with a quick smile. He has chosen to wear the hat, but it is still on the tray."
        "Niall chose to wear the hat; it remains on the tray."
        :after #("compare-places") :group "hat-place-choice"
        :pattern "choose the wearing plan with ?thing")

      (Beat "wipe-hat" "wipe-hat" niall.id
        "Niall takes a cloth from his pocket and wipes the drops from inside the cap while it rests on the tray. He turns the cloth to a dry part for the last bead. ‘There. I don't want that running down my neck.’ Zora watches from beside the board. The cap remains on the tray, and Niall folds the cloth back into his pocket."
        "Niall wiped the inside of his hat while it was on the tray."
        :after #("choose-wear")
        :pattern "ask ?thing to wipe the hat")

      (Beat "wear-hat" "wear-hat" niall.id
        "Niall picks up his own cap and puts it on. He pulls the round edge down a little, then looks toward Zora. ‘How is that?’ The cream nylon sits low over his forehead. She says the brim is clear of his eyes. The tray is empty where the hat rested; the small stone is still at its other edge."
        "Niall moved his hat from the tray onto his head."
        :after #("wipe-hat")
        :reveal #(#(hat.id niall.id))
        :pattern "ask ?thing to wear the hat")

      (Beat "test-brim" "test-brim" niall.id
        "Niall tips his head forward and waits. A drop runs off the edge of the brim onto the pavement, away from Zora's sheet. ‘That's better than the hollow side up,’ he says. Zora smiles, but keeps an eye on her paper rather than the hat. Niall straightens again and leaves the cap on his head."
        "Niall tested the brim with the hat on his head."
        :after #("wear-hat")
        :pattern "watch the brim with ?thing")

      (Beat "wear-end" "finish-wear" niall.id
        "Niall gives the brim a final small touch. ‘I'll go on now. Thanks for seeing those drops before I put it on.’ Zora calls after him that she can read her sheet from here. He smiles and steps along the pavement with his hat on. The board still shelters the sheet, and the stone remains on the tray."
        "Niall leaves wearing his hat."
        :after #("test-brim")
        :pattern "send off ?thing in the hat")

      (Beat "choose-board" "choose-board" niall.id
        "Niall looks at the board under the awning. ‘I'll wait here a little and leave it there. I can put it on when I'm ready to go.’ Zora shifts to one side so he can reach the space beside her sheet. He has chosen the board, but he has not moved the cap; it remains hollow side up on the tray."
        "Niall chose the board; his hat remains on the tray."
        :after #("compare-places") :group "hat-place-choice"
        :pattern "choose the sheltered plan with ?thing")

      (Beat "turn-hat" "turn-hat" niall.id
        "Niall tips the cap over the edge of the tray, letting the two drops run out. Then he turns it so the hollow side faces down. ‘I can stop it catching more while I move it, anyway,’ he says. Zora holds out the dry part of her cloth, but Niall says the inside only needs a moment of air."
        "Niall emptied the drops and turned the hat on the tray."
        :after #("choose-board")
        :pattern "ask ?thing to turn the hat")

      (Beat "board-hat" "board-hat" niall.id
        "Niall lifts his cap from the tray and sets it on the board beside the sheet. The round edge rests on the wood, with the hollow side down. He leaves a little space between the hat and Zora's writing. ‘I can see it from here,’ he says. Zora reads a line on her sheet and nods."
        "Niall moved his hat from the tray to the sheltered board."
        :after #("turn-hat")
        :reveal #(#(hat.id board))
        :pattern "ask ?thing to shelter the hat")

      (Beat "weight-sheet" "weight-sheet" stone
        "The corner of the sheet lifts again in the air moving along the street. You take the little stone from the tray and set it on that corner, clear of the writing. The sheet settles. Zora leans over the board and reads the line beneath it without moving the stone. Niall's cap rests beside the sheet, not on top of it."
        "The visitor moved the stone from the tray onto the sheet."
        :after #("board-hat")
        :reveal #(#(stone sheet))
        :pattern "rest ?thing on the sheet")

      (Beat "board-end" "finish-board" niall.id
        "Niall stands under the awning with Zora. His cap stays on the board, its cream top visible beside the sheet. Zora taps the line she was trying to read. ‘There it is. I thought I'd lost my place.’ Niall says he'll take the hat when he goes on. For now, the stone holds her corner down."
        "Niall leaves his hat on the board while he waits."
        :after #("weight-sheet")
        :pattern "wait under the awning with ?thing")

      (Beat "route-note" "route-note" zora.id
        "‘I wrote the turns down so I wouldn't have to keep them all in my head,’ Zora says. ‘I know the way, but I want the order too.’ She has a soft voice, and she speaks a little faster when she gets to the last turn. She asks you not to read the sheet for her; she wants to find the line herself."
        "Zora explained why she wants to read her own sheet."
        :pattern "ask ?thing about the route")

      (Beat "smooth-sheet" "smooth-sheet" sheet
        "You smooth the fold with the side of your hand. The paper lies flatter on the board, though one corner still has a curl in it. Zora bends to follow a line with her finger. ‘That's the turn I wanted,’ she says. She lets you finish smoothing the edge, then reads on without asking you to move the sheet."
        "The visitor smoothed the sheet on the board."
        :after #("save-sheet")
        :pattern "smooth the fold on ?thing")

      (Beat "cap-detail" "cap-detail" niall.id
        "Niall says the hat is his, a small cream nylon cap with gray trim. ‘It lives on a hook at home when I'm not using it. Today I brought it out because the sky looked like this.’ He traces a round edge in the air with one finger. He does not ask you to take the cap from him."
        "Niall described his own rain hat."
        :after #("set-hat")
        :pattern "ask ?thing about the cap")

      (Beat "zora-saw" "zora-saw" zora.id
        "‘I saw him set it down with the hollow side up,’ Zora says. ‘I was watching my sheet before that, so I can't say when the first drop got inside.’ She holds two fingers a little way apart to show the drops she saw later. ‘You pointed them out before he decided what to do next. That gave him a chance to choose.’"
        "Zora separated what she saw from what she did not see."
        :after #("notice-drops")
        :pattern "ask ?thing what she saw")

      (Beat "niall-wish" "niall-wish" niall.id
        "‘I like to see where I'm going,’ Niall says. ‘That's why I don't pull the brim right over my eyes. A little rain on the edge is better than walking along looking at my boots.’ He gives Zora a quick smile. She says she likes to see her turns for much the same reason, and points to the writing on her sheet."
        "Niall explained how he likes to wear his hat."
        :after #("compare-places")
        :pattern "ask ?thing about the brim")

      (Beat "watch-bend" "watch-bend" road.id
        "From the bend in Leat Road you can see back toward Kingfisher Way. The light is soft, and a few drops shine on the paving. The awning is farther along the way, where Niall and Zora stopped. A breeze moves along the road and slowly stops. You cannot tell from here whether more rain is coming."
        "The visitor watched the bend from Leat Road."
        :after #("notice-drops")
        :pattern "watch the bend at ?thing")

      (Beat "zora-turn" "zora-turn" zora.id
        "Zora taps the air as if marking a turn. ‘The first one is easy. It's the next one I sometimes pass when I'm thinking about something else.’ She laughs at herself. ‘That's why I wrote it down, not because I wanted somebody else to remember it for me.’ She looks toward the sheet, ready to read at her own pace."
        "Zora explained which turn she wanted to remember."
        :after #("compare-places")
        :pattern "ask ?thing about the next turn")
      )
    :rooms [way.id road.id home.id]
    :closed [home.id]
    :cast {niall.id way.id zora.id way.id}
    :props {hat.id niall.id sheet tray tray way.id board way.id stone tray}
    :local {
      sheet (Entity "feature" "the route sheet" #("sheet" "route sheet")
              "A folded sheet with Zora's writing on it.")
      tray (Entity "feature" "the shallow tray" #("tray" "shallow tray")
             "A shallow tray beside the awning.")
      board (Entity "feature" "the sheltered board" #("board" "sheltered board")
              "A flat board under the edge of the awning.")
      stone (Entity "feature" "the small stone" #("stone" "small stone")
              "A small, flat stone.")
      }
    :fixtures [hat.id sheet tray board stone]
    :open-holders {tray "on" board "on" sheet "on"}
    :aliases {niall.id #("niall") zora.id #("zora") hat.id #("hat" "rain hat")}
    :answers {
      "where is nialls hat" hat-place
      "where is the sheet" sheet-place
      "where is the stone" stone-place
      "what is nialls plan" hat-plan
      "what did niall notice" rain-observation
      "what happened to the sheet" sheet-story
      "what is holding the sheet" stone-story
      }
    :village v))

(setv common #("slide sheet to the board"
               "ask niall to set down the hat"
               "point out the drops to niall"
               "compare the places with zora")
      wear-route #("choose the wearing plan with niall"
                   "ask niall to wipe the hat"
                   "ask niall to wear the hat"
                   "watch the brim with niall"
                   "send off niall in the hat")
      board-route #("choose the sheltered plan with niall"
                    "ask niall to turn the hat"
                    "ask niall to shelter the hat"
                    "rest stone on the sheet"
                    "wait under the awning with niall")
      walkthroughs {
        "wear-end" (+ common wear-route)
        "board-end" (+ common board-route)
        }
      optional-walkthroughs {
        "board-end"
          (+ #("slide sheet to the board"
               "where is the sheet"
               "ask zora about the route"
               "smooth the fold on sheet"
               "ask niall to set down the hat"
               "where is nialls hat"
               "ask niall about the cap"
               "point out the drops to niall"
               "what did niall notice"
               "ask zora what she saw"
               "go to leat road"
               "watch the bend at leat road"
               "go to kingfisher way"
               "compare the places with zora"
               "ask niall about the brim"
               "ask zora about the next turn"
               "what is nialls plan"
               "choose the sheltered plan with niall"
               "what is nialls plan"
               "ask niall to turn the hat"
               "ask niall to shelter the hat"
               "where is nialls hat"
               "rest stone on the sheet"
               "what is holding the sheet")
             #("wait under the awning with niall"))
        })
