"Two Endings Under the Screen"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "tool-window-marker")
      window (v.fact "tool-window")
      shed (v.fact "alderbank-garden-shed")
      street (v.fact "alder-close")
      road (v.fact "wren-lane")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      tray "ending-screen-tray"
      screen "ending-screen-panel"
      seed-card "ending-screen-seed-card"
      wind-card "ending-screen-wind-card"
      counter "ending-screen-counter")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") shed.id)))
(assert (and (marker.allowed? "shift" salim.id)
             (marker.allowed? "lend" salim.id)))
(assert (and (= (get window.fields "access") "public")
             (= (get shed.fields "access") "staff")))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")
             (in salim.id (mina.targets "parent"))))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("tool-window-marker" "tool-window"
                     "alderbank-garden-shed" "alder-close"
                     "salim-dari" "mina-dari" "wren-lane"))

(defn marker-place [w]
  (at-item w marker.id))

(defn screen-place [w]
  (at-item w screen))

(defn ending-choice [w]
  (cond
    (in "seed-told" w.story)
      "Mina told the ending in which the seed stays and grows."
    (in "wind-told" w.story)
      "Salim told the ending in which the wind carries the seed away."
    (in "seed-marked" w.story)
      "The marker is on the seed card. Mina has not told her ending yet."
    (in "wind-marked" w.story)
      "The marker is on the wind card. Salim has not told his ending yet."
    (in "choose-seed" w.story)
      "You pointed to Mina's seed card. The marker has not been placed on it."
    (in "choose-wind" w.story)
      "You pointed to Salim's wind card. The marker has not been placed on it."
    True
      "Neither ending has been chosen."))

(defn tray-view [w]
  (cond
    (in "seed-marked" w.story)
      "Both cards are visible on the tray, with the green marker on the seed card."
    (in "wind-marked" w.story)
      "Both cards are visible on the tray, with the green marker on the wind card."
    (in "clear-screen" w.story)
      "Both cards are visible on the tray. Neither has the marker on it."
    (in "screen-mistake" w.story)
      "The screen covers the cards on the tray."
    True
      "The tray is clear. Mina has the two cards."))

(defn screen-history [w]
  (cond
    (in "clear-screen" w.story)
      "Mina set the screen over the cards by mistake. You lifted it off the tray."
    (in "screen-mistake" w.story)
      "Mina set the screen over the cards by mistake; it is still on the tray."
    True
      "The screen has not been set over the cards."))

(defn marker-plan [w]
  (cond
    (or (in "seed-marked" w.story) (in "wind-marked" w.story))
      "Salim moved the shed's marker to the card you chose."
    (in "bring-marker" w.story)
      "Salim brought the shed's marker from the window and is holding it."
    (in "send-salim" w.story)
      "Salim has gone to the window for the shed's marker."
    True
      "Salim can shift the shed's marker; it has not been brought to the tray."))

(defn story-start [w]
  (if (in "hear-start" w.story)
    "Mina began with a seed that came to a patch of earth. The two endings are still hers and Salim's to tell."
    "Mina has not begun her seed story yet."))

(setv story-type
  (connected-story
    "Mina's Seed and Salim's Wind"
    street.id
    "A paper seed flies past your face on Alder Close. Mina catches it against a tray, but Salim says, ‘That seed wasn't meant to land yet.’ Mina has two cards and an ending of her own. A folding screen leans nearby. They want an audience, and you have arrived just as their story is about to go two ways."
    "Help Mina and Salim make their two endings visible, then choose who tells the last part."
    {"seed-end" #("seed-stays" "The green marker rests on Mina's seed card.")
     "wind-end" #("seed-flies" "The green marker rests on Salim's wind card.")}
    #(
      (Beat "hear-start" "hear-start" mina.id
        "Mina holds up a paper seed between two fingers. ‘Once a seed came to a patch of earth,’ she begins, very quietly. Salim makes a sound like wind through his teeth. Mina stops and gives him a look. ‘That is the beginning, not your ending.’ He grins, and she asks you to listen before either of them goes any farther."
        "Mina began the shared story."
        :pattern "hear the beginning from ?thing")

      (Beat "screen-mistake" "screen-mistake" mina.id
        "Mina lays both picture cards on the tray. The paper seed keeps sliding, so she sets the folding screen over the tray to stop it. The seed stays still, but the screen covers both pictures. Salim bends down and finds he can't see either one. Mina presses her lips together. ‘Oh. I wanted you to see those.’"
        "Mina covered the cards while trying to keep the seed still."
        :after #("hear-start")
        :reveal #(#(seed-card tray) #(wind-card tray) #(screen tray))
        :pattern "watch the cards with ?thing")

      (Beat "clear-screen" "clear-screen" screen
        "You lift the screen off the tray and set it on the pavement. The two cards come into view: a seed above a little patch of earth, and a seed beside curling lines of wind. Mina keeps the loose paper seed under her hand this time. ‘I can hold this bit,’ she says. Salim glances at the screen, thinking."
        "You moved the screen off the cards."
        :after #("screen-mistake")
        :reveal #(#(screen street.id))
        :pattern "lift ?thing off the tray")

      (Beat "seed-voice" "seed-voice" mina.id
        "Mina points to the card with the patch of earth. ‘Mine stays,’ she says. ‘It gets wet, and a little green bit comes up. It takes a long time, so I can tell it slowly.’ She draws a tiny line upward in the air. ‘I want the last word to be leaves.’ Salim listens without making his wind sound."
        "Mina offered an ending in which the seed grows."
        :after #("clear-screen")
        :pattern "hear the seed ending from ?thing")

      (Beat "wind-voice" "wind-voice" salim.id
        "Salim points toward the other card. ‘I want the wind to take it over the roofs,’ he says. His warm voice drops as he follows the path with one finger. ‘Not lost. Just going somewhere we can't see yet.’ Mina asks whether it ever comes down. ‘Perhaps,’ he says, ‘but that's for another story.’ She considers that with her head on one side."
        "Salim offered an ending in which the seed travels."
        :after #("clear-screen")
        :pattern "hear the wind ending from ?thing")

      (Beat "send-salim" "send-salim" salim.id
        "‘Pointing is quick,’ Salim says, ‘but I want Mina to be able to see your choice while the ending is being told.’ He remembers the plain green marker at the Garden Tool Window. ‘I can shift that for a little while.’ He walks over to the window, leaving Mina beside the tray. She keeps her hand on the paper seed."
        "Salim went to the window for a visible marker."
        :after #("seed-voice" "wind-voice")
        :reveal #(#(salim.id window.id))
        :pattern "ask ?thing for a way to choose")

      (Beat "bring-marker" "bring-marker" salim.id
        "At the public window, Salim picks up the small green wooden marker from the counter. Its oval edge is round, and neither face has a mark. ‘This will do without changing either picture,’ he says. He carries it back to Mina and holds it while he waits for you. The counter is empty where the marker lay; the shed door stays shut."
        "Salim shifted the marker from the window and carries it to the tray."
        :after #("send-salim")
        :reveal #(#(marker.id salim.id) #(salim.id street.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "choose-seed" "choose-seed" seed-card
        "You point to the seed above the patch of earth. Mina draws in a breath, then looks at Salim rather than starting at once. He holds the marker above the tray but does not put it down. ‘That one?’ he asks. Your finger stays by the picture. The two cards are still side by side, and the marker is still in his hand."
        "You chose Mina's ending without moving the marker."
        :after #("bring-marker")
        :group "ending-choice"
        :pattern "choose the ending on ?thing")

      (Beat "seed-marked" "seed-marked" salim.id
        "At your request Salim lowers the green marker onto Mina's seed card. It covers a corner of the patch but leaves the seed visible. Mina moves her finger along the uncovered edge and smiles. The other card stays on the tray, its lines of wind plain to see. Salim takes his hand away, leaving the choice where both people telling the story can see it."
        "Salim placed the marker on the seed card."
        :after #("choose-seed")
        :reveal #(#(marker.id seed-card))
        :pattern "ask ?thing to mark the seed")

      (Beat "seed-told" "seed-told" mina.id
        "Mina waits until Salim's hand is clear. ‘The seed stayed in the earth,’ she says. ‘Rain came, and the seed had a drink. It pushed up a little green bit, and then it had two leaves.’ She opens two fingers beside the card. Salim leans close to see them. This time he makes no wind sound at all."
        "Mina told the growing ending."
        :after #("seed-marked")
        :pattern "invite ?thing to tell the growing ending")

      (Beat "seed-end" "seed-end" salim.id
        "Salim looks from Mina's two raised fingers to the green marker. ‘Two leaves,’ he says. ‘I was ready to send that seed over every roof in the village, and now I want to know how tall it gets.’ Mina says he can ask tomorrow. The marker stays on her card, and she keeps her fingers raised a moment longer."
        "Salim heard Mina's ending; the marker remains on her card."
        :after #("seed-told")
        :pattern "share the leaves with ?thing")

      (Beat "choose-wind" "choose-wind" wind-card
        "You point to the card with the curling lines. Salim raises the hair above his eyes, pleased, but keeps the marker in his hand. Mina follows your finger to the picture and holds her paper seed up to the air. Neither card has moved, and Salim has not set the marker down. ‘All right,’ Mina says. ‘Let me see where it goes.’"
        "You chose Salim's ending without moving the marker."
        :after #("bring-marker")
        :group "ending-choice"
        :pattern "choose the journey on ?thing")

      (Beat "wind-marked" "wind-marked" salim.id
        "At your request Salim places the green marker on his wind card. The oval rests across one curling line, leaving the other lines and the seed in view. Mina leans around him to see. The card with the patch of earth remains beside it. Salim lifts his hand away and lets the marker speak for your choice."
        "Salim placed the marker on the wind card."
        :after #("choose-wind")
        :reveal #(#(marker.id wind-card))
        :pattern "ask ?thing to mark the wind")

      (Beat "wind-told" "wind-told" salim.id
        "Salim takes a breath. ‘The wind lifted the seed above the shed, then above the roofs. It passed a high window, turned once, and went on into the wide sky.’ He follows it with his hand until his arm is straight. Mina watches his fingertip. ‘Is it still going?’ she asks. ‘In this story, yes,’ he says."
        "Salim told the traveling ending."
        :after #("wind-marked")
        :pattern "invite ?thing to tell the traveling ending")

      (Beat "wind-end" "wind-end" mina.id
        "Mina holds her paper seed above her head. ‘I can't see the ground from up here,’ she says, and Salim laughs. She makes the seed turn once, as his hand did, then brings it down to her own palm. ‘Mine can come home later.’ The green marker remains across the line on Salim's card."
        "Mina answered Salim's ending; the marker remains on his card."
        :after #("wind-told")
        :pattern "share the sky with ?thing")

      (Beat "seed-question" "seed-question" mina.id
        "‘Why a seed?’ Mina turns the little paper shape over in her hand. ‘Because it doesn't look like much at first. You have to wait to find out what it is.’ She makes her voice very small for the first words and lets it grow louder at the end. Salim tries to copy her, and she asks him to start smaller."
        "Mina explained why she picked a seed."
        :after #("hear-start")
        :pattern "ask ?thing why a seed")

      (Beat "wind-question" "wind-question" salim.id
        "Salim says he likes the part of a story that goes past the edge of a picture. ‘You can follow it in your head even when you can't see it on the card.’ He traces a long curve in the air, then stops short of the tray. ‘Mina likes to know what grows. I like to wonder where a thing goes.’"
        "Salim explained why he wants the seed to travel."
        :after #("hear-start")
        :pattern "ask ?thing why the wind")

      (Beat "mistake-question" "mistake-question" mina.id
        "Mina remembers setting the screen over the tray. ‘I saw the paper seed sliding, and I thought only about stopping it. I didn't think about the pictures underneath.’ She presses a finger to her nose. ‘The screen did what I wanted and what I didn't want at the same time.’ Salim says he has done that with a piece of wood."
        "Mina explained her mistake."
        :after #("screen-mistake")
        :pattern "ask ?thing about the screen")

      (Beat "marker-question" "marker-question" salim.id
        "‘The marker belongs to the shed,’ Salim says. ‘I can shift it, so I'll do that part. It's small and green, and its two faces are plain. We don't need to write on it for this.’ He holds his finger and thumb apart to show its size. Mina says an oval is a good shape for a seed story."
        "Salim described the shed's marker and his part in moving it."
        :after #("hear-start")
        :pattern "ask ?thing about the marker")

      (Beat "edge-question" "edge-question" mina.id
        "Mina shows you the edge of each card. The seed card has a short line under the patch; the wind card has a line that curls back on itself. She drew them so she could tell the pictures apart quickly. ‘I thought you might be standing farther away than me,’ she says. Salim tries the view from the other side of the tray."
        "Mina showed the different lines on the cards."
        :after #("clear-screen")
        :pattern "trace the card edges with ?thing")

      (Beat "audience-question" "audience-question" mina.id
        "‘An audience can change the story,’ Mina says, ‘but it can't tell both endings at once.’ She puts one hand over her mouth and then the other. Salim tries to speak through both hands and makes her laugh. ‘One voice at a time,’ she says, letting him go. ‘Then we can hear the last word properly.’"
        "Mina explained what she wants from an audience."
        :after #("seed-voice" "wind-voice")
        :pattern "ask ?thing about the audience")
    )
    :rooms [street.id window.id road.id shed.id]
    :closed [shed.id]
    :cast {salim.id street.id mina.id street.id}
    :props {marker.id counter
            tray street.id
            screen street.id
            seed-card mina.id
            wind-card mina.id
            counter window.id}
    :local {tray (Entity "feature" "the story tray" #("tray")
                       "A shallow tray for the two story cards.")
            screen (Entity "feature" "the folding screen" #("screen")
                         "A small folding screen, wide enough to cover the tray.")
            seed-card (Entity "feature" "the seed card" #("seed card")
                            "A card showing a seed above a patch of earth.")
            wind-card (Entity "feature" "the wind card" #("wind card")
                            "A card showing a seed beside curling lines.")
            counter (Entity "feature" "the window counter" #("counter")
                            "The public counter at the Garden Tool Window.")}
    :details {marker.id "A small green oval wooden marker, plain on both faces."
              street.id "The paved way passes the garden shed and its public tool window."
              window.id "The Garden Tool Window has a low public counter outside the shed."}
    :aliases {salim.id #("salim")
              mina.id #("mina")
              marker.id #("marker")
              street.id #("alder close")
              window.id #("tool window")
              road.id #("wren lane")}
    :fixtures [marker.id tray screen seed-card wind-card counter]
    :open-holders {tray "on" seed-card "on" wind-card "on" counter "on"}
    :holder-covers {tray screen}
    :answers {"where is the marker" marker-place
              "where is the screen" screen-place
              "who is to tell the ending" ending-choice
              "what can be seen on the tray" tray-view
              "what happened to the screen" screen-history
              "what is salim doing with the marker" marker-plan
              "how did the story begin" story-start}
    :village v))

(setv common
  #("hear the beginning from mina"
    "what can be seen on the tray"
    "watch the cards with mina"
    "what can be seen on the tray"
    "what happened to the screen"
    "lift screen off the tray"
    "what can be seen on the tray"
    "hear the seed ending from mina"
    "hear the wind ending from salim"
    "ask salim for a way to choose"
    "go to garden tool window"
    "where is the marker"
    "ask salim to bring the marker"
    "where is the marker"
    "go to alder close"))

(setv seed-route
  #("who is to tell the ending"
    "choose the ending on seed card"
    "who is to tell the ending"
    "where is the marker"
    "ask salim to mark the seed"
    "where is the marker"
    "what can be seen on the tray"
    "invite mina to tell the growing ending"
    "share the leaves with salim"))

(setv wind-route
  #("who is to tell the ending"
    "choose the journey on wind card"
    "who is to tell the ending"
    "where is the marker"
    "ask salim to mark the wind"
    "where is the marker"
    "what can be seen on the tray"
    "invite salim to tell the traveling ending"
    "share the sky with mina"))

(setv walkthroughs
  {"seed-end" (+ common seed-route)
   "wind-end" (+ common wind-route)})

(setv optional-common
  #("hear the beginning from mina"
    "ask mina why a seed"
    "ask salim why the wind"
    "ask salim about the marker"
    "watch the cards with mina"
    "ask mina about the screen"
    "what can be seen on the tray"
    "lift screen off the tray"
    "trace the card edges with mina"
    "hear the wind ending from salim"
    "hear the seed ending from mina"
    "ask mina about the audience"
    "ask salim for a way to choose"
    "go to garden tool window"
    "ask salim to bring the marker"
    "go to alder close"))

(setv optional-walkthroughs
  {"seed-end" (+ optional-common seed-route)
   "wind-end" (+ optional-common wind-route)})
