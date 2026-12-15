"An interrupted game beside Ginger's lead."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "maplefold-ginger-lead")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay")
      ginger (v.fact "maplefold-ginger")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row"))

(assert (and (= (lead.one "owner") lise.id)
             (= (lead.one "used-with") ginger.id)
             (lead.allowed? "shift" lise.id)))
(assert (= (lead.attribute "base") "nylon"))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get sid.fields "pronouns") "he")
             (= (get ginger.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("maplefold-ginger-lead" "lise-clay" "sid-clay"
                     "maplefold-ginger" "maplefold-25-acorn-row" "acorn-row")
      mat "ginger-turn-mat"
      near-ring "ginger-turn-near-ring"
      middle-ring "ginger-turn-middle-ring"
      far-ring "ginger-turn-far-ring"
      ledge "ginger-turn-ledge"
      pale "ginger-turn-pale-marker"
      dark "ginger-turn-dark-marker"
      card "ginger-turn-arrow-card")

(defn pale-place [w] (at-item w pale))
(defn dark-place [w] (at-item w dark))
(defn card-place [w] (at-item w card))
(defn lead-place [w] (at-item w lead.id))

(defn interrupted-turn [w]
  (cond
    (in "name-turn" w.story)
      "Sid accepts that Lise's turn was interrupted before she moved her marker."
    (in "hear-lise" w.story)
      "Lise says she was reaching to move her marker when Ginger gave a bark."
    True
      "Lise was reaching toward a marker when Ginger gave a bark; Sid has not heard the whole account yet."))

(defn resume-plan [w]
  (cond
    (in "fresh-choice" w.story)
      (cond
        (in "fresh-slide" w.story)
          "Sid gave Lise a fresh try, and she slid her marker into the middle ring."
        (in "fresh-reset" w.story)
          "Sid chose a fresh try, and the pale marker has been reset in the near ring."
        True
          "Sid chose a fresh try for Lise; that choice alone did not move a marker.")
    (in "stand-choice" w.story)
      (if (in "stand-slide" w.story)
        "Sid let the far mark stand and slid his own marker into the middle ring."
        "Sid chose to let the far mark stand; that choice alone did not move a marker.")
    (in "invite-choice" w.story)
      "Sid can give Lise a fresh try or let the far mark stand. He has not chosen yet."
    True
      "Sid has not yet decided how the game will resume."))

(defn arrow-state [w]
  (if (in "turn-card" w.story)
    "The arrow on the card runs from the near ring to the middle ring, then toward the far ring."
    "The card is face down. Its arrow has not been shown."))

(defn sid-memory [w]
  (if (in "hear-sid" w.story)
    "Sid saw Lise reach and heard Ginger bark. He looked away before the marker moved, then guessed where it had landed."
    "Sid has not yet explained what he saw before Ginger gave a bark."))

(setv story-type
  (connected-story
    "Ginger's Bark and the Far Ring"
    road.id
    "Lise's finger is almost against the pale marker when Ginger barks. Sid reaches across the game mat, quick as a flash. ‘It got to the far ring, didn't it?’ he says. Lise opens her mouth, but his hand is already moving. Ginger stands beside her on its gray lead. The little game is spread on the paved edge of Acorn Row, outside the house."
    "Find out whose turn stopped, then let Sid decide how the game continues."
    {"fresh-end" #("fresh-try" "The pale marker rests in the middle ring after Lise's fresh try.")
     "stand-end" #("far-mark-stands" "The pale marker remains in the far ring, and Sid's dark marker is in the middle ring.")}
    #(
      (Beat "catch-slip" "catch-slip" sid.id
        "You call out as Sid's fingers close on the pale marker. He starts, but not quite in time: he slides it from the near ring all the way to the far one. ‘Oh. I thought she'd done that already,’ he says. Lise keeps Ginger's lead in her hand and looks at the mat. The pale marker stays where Sid left it."
        "Sid moved Lise's marker on a mistaken guess."
        :reveal #(#(pale far-ring))
        :pattern "catch the slip with ?thing")

      (Beat "hear-lise" "hear-lise" lise.id
        "Lise holds up one finger. ‘I was reaching for it. I hadn't pushed it anywhere.’ Her voice is low, but Sid stops rubbing the edge of the mat to listen. ‘I wanted the middle ring. Then Ginger gave a bark, and I looked at it.’ She saw Sid's hand cross the mat afterward; she did not see him move his own marker."
        "Lise described her interrupted reach."
        :after #("catch-slip")
        :pattern "ask ?thing about her reach")

      (Beat "hear-sid" "hear-sid" sid.id
        "Sid tucks his hands under his arms. ‘I saw her reach, and then I heard Ginger. I looked away. When I looked back, I thought the pale one had landed at the far end.’ He gives a small, disappointed laugh. ‘I moved it there myself, didn't I? I didn't see it arrive there first. I only guessed.’"
        "Sid admitted that he guessed where the marker had landed."
        :after #("catch-slip")
        :pattern "ask ?thing what he saw")

      (Beat "turn-card" "turn-card" card
        "You lift the small card from the game mat, turn it over, and set it on the low ledge beside the rings. An arrow runs from near to middle and then toward far. Sid leans over it. ‘One ring at a time,’ he says. The card tells you how they play; it cannot tell you where a hand was when the bark came."
        "The arrow card is face up on the ledge."
        :after #("catch-slip")
        :reveal #(#(card ledge))
        :pattern "turn over ?thing")

      (Beat "trace-ring" "trace-ring" near-ring
        "You trace the edge of the near ring with a fingertip. A pale, round patch shows where the marker had rested before Sid moved it. There is also room beside that patch for his dark marker. The patch is useful for finding a starting place, but it does not say who made a move or whether a turn was finished."
        "The near ring still shows where the pale marker started."
        :after #("catch-slip")
        :pattern "trace the edge of ?thing")

      (Beat "compare-clues" "compare-clues" sid.id
        "You point from the near ring to the arrow card, then ask Sid to put his memory beside Lise's. He follows the arrow with a finger, stopping at the middle. ‘I saw the start, not the finish,’ he says. Lise nods. ‘And I didn't even touch it.’ The far ring is quiet now, with the pale marker still in it."
        "Sid compared the card and both accounts."
        :after #("hear-lise" "hear-sid" "turn-card" "trace-ring")
        :pattern "compare the clues with ?thing")

      (Beat "name-turn" "name-turn" sid.id
        "‘Lise's turn was interrupted,’ you tell Sid. He looks at her rather than at the far ring. ‘Yes. I took a guess and made it look like a move she'd finished.’ Lise's quick smile returns. ‘That's the bit I was trying to tell you.’ Neither of them touches a marker while they work out what to do next."
        "Sid accepted that Lise's turn was interrupted."
        :after #("compare-clues")
        :pattern "tell ?thing whose turn stopped")

      (Beat "invite-choice" "invite-choice" sid.id
        "Lise lets the lead rest across her palm. ‘You decide how we start again, Sid. I can take my try from the near ring, or we can leave your move in place and go on.’ Sid studies the two markers. ‘Those aren't the same game,’ he says. He is ready to choose, but his hands remain at his sides."
        "Lise offered Sid the decision about continuing."
        :after #("name-turn")
        :pattern "invite ?thing to decide")

      (Beat "fresh-choice" "fresh-choice" sid.id
        "Sid points to the near ring. ‘I'd like Lise to have the try I stopped. Can we start that bit again?’ Lise says she would like that too. She holds out her free hand, waiting for you to help reset the pale marker. It is still in the far ring; pointing to the near one has not moved it."
        "Sid chose a fresh try for Lise."
        :after #("invite-choice")
        :group "resume-choice"
        :pattern "choose a fresh try with ?thing")

      (Beat "fresh-reset" "fresh-reset" lise.id
        "With Lise beside you, you lift the pale marker from the far ring and place it on the pale patch in the near ring. It makes a small click against the mat. Her lead stays looped across her other hand. Sid watches the marker settle. ‘That's where I saw it before,’ he says, keeping his own hands clear."
        "The pale marker returned to the near ring."
        :after #("fresh-choice")
        :reveal #(#(pale near-ring))
        :pattern "reset the pale marker with ?thing")

      (Beat "fresh-slide" "fresh-slide" lise.id
        "Lise bends and gives the pale marker a short push. It slides over the mat and stops inside the middle ring, not quite at the center. ‘That's the try I wanted,’ she says. Sid grins at the uneven space around it. Ginger turns its head toward her; she keeps the lead in her hand while she straightens."
        "Lise slid the pale marker into the middle ring."
        :after #("fresh-reset")
        :reveal #(#(pale middle-ring))
        :pattern "watch the fresh slide with ?thing")

      (Beat "fresh-response" "fresh-response" sid.id
        "Sid crouches to see the marker from the side. ‘I thought it would go farther,’ he says. Lise taps the mat beside it. ‘I was trying for the middle, not for farther.’ He looks again and laughs at himself. His dark marker remains in the near ring; he has not taken his next turn while they have been talking."
        "Sid noticed where Lise's fresh try stopped."
        :after #("fresh-slide")
        :pattern "hear the fresh result from ?thing")

      (Beat "fresh-end" "fresh-end" lise.id
        "Lise offers Sid the space beside the mat. ‘Your turn when you're ready.’ He kneels, then waits until she has moved her hand clear. The pale marker is in the middle ring, with the far ring empty. Ginger's ears lift at a sound from the road, and Lise gives it a little room while keeping hold of the lead."
        "Lise's fresh try is complete and Sid can play next."
        :after #("fresh-response")
        :pattern "finish the fresh try with ?thing")

      (Beat "stand-choice" "stand-choice" sid.id
        "Sid points at the far ring. ‘I'd rather leave it there. It was my mistake, so I'll play from the board I made.’ Lise considers that and nods. ‘All right. The far mark counts, even though I didn't push it.’ The pale marker stays exactly where it is. Sid has not yet moved his dark one."
        "Sid chose to let the far mark stand."
        :after #("invite-choice")
        :group "resume-choice"
        :pattern "choose to let it stand with ?thing")

      (Beat "stand-slide" "stand-slide" sid.id
        "Sid puts a finger behind his dark marker and slides it from the near ring into the middle one. It stops with a soft scrape. ‘One ring,’ he says, giving the arrow card a glance. The pale marker remains farther ahead. Lise holds Ginger's lead and watches Sid lift his hand away without disturbing either marker again."
        "Sid slid his dark marker into the middle ring."
        :after #("stand-choice")
        :reveal #(#(dark middle-ring))
        :pattern "watch the dark slide with ?thing")

      (Beat "stand-compare" "stand-compare" lise.id
        "Lise bends to the level of the mat. ‘Mine is ahead, but it got there by your hand,’ she says. Sid smiles. ‘I know. I still want to play it that way.’ She points to the clear near ring and the dark marker in the middle. ‘Then I can see where we are.’ Neither marker moves during their talk."
        "Lise and Sid compared the two markers after his slide."
        :after #("stand-slide")
        :pattern "compare the standing marks with ?thing")

      (Beat "stand-response" "stand-response" sid.id
        "Sid holds his finger above the dark marker without touching it. ‘I was going to rush that too,’ he says. He draws his hand back and lets Lise see the rings. She gives him a quick smile. The arrow card is still on the ledge, and the pale marker is still in the far ring where he put it."
        "Sid left the markers in place for Lise to see."
        :after #("stand-compare")
        :pattern "hear the standing result from ?thing")

      (Beat "stand-end" "stand-end" lise.id
        "Lise rests her free hand on her knee. ‘Then we'll go on from here.’ Sid sits back on his heels, looking pleased with his dark marker in the middle. The pale one remains in the far ring, where his mistaken move put it. Ginger gives a quiet huff, and Lise glances down at it before looking back at Sid."
        "The far mark stands and Sid has played his next marker."
        :after #("stand-response")
        :pattern "finish with the far mark with ?thing")

      (Beat "lead-talk" "lead-talk" lise.id
        "Lise lifts the gray strap a little so you can see the nylon against her palm. ‘It's Ginger's lead. I brought it out for our walk, and I'm keeping hold of it while we play.’ The strap is light, with a plain surface. Ginger stands close enough that she can watch it without reaching across the mat or handing the lead away."
        "Lise explained that she holds Ginger's lead."
        :pattern "ask ?thing about the lead")

      (Beat "game-talk" "game-talk" sid.id
        "Sid points along the row of rings without touching a marker. ‘We each have one. On a turn, you try to slide yours one ring along. The far ring is the last one.’ He smiles. ‘It sounds easy until the mat moves or you push too hard.’ He uses two fingers to show the size of a small push in the air."
        "Sid explained the little sliding game."
        :after #("catch-slip")
        :pattern "ask ?thing about the game")

      (Beat "bark-talk" "bark-talk" sid.id
        "‘Ginger's bark surprised me,’ Sid says. ‘I heard it just as Lise was reaching. I looked at Ginger instead of the mat, so I missed what her hand did next.’ He rubs his ear and smiles at the dog. ‘I wasn't watching the marker again until I reached for it myself. That's why I shouldn't have guessed.’"
        "Sid separated the bark from what he actually saw."
        :after #("hear-sid")
        :pattern "ask ?thing about the bark")

      (Beat "arrow-talk" "arrow-talk" sid.id
        "Sid reads the arrow card from its near end to its far end. ‘See? Near, middle, far. It tells us the order, not whose hand was there.’ He runs a finger in the air above the arrow rather than moving the card. ‘We made it because I kept starting at the wrong end when we first played.’"
        "Sid explained the arrow without treating it as a witness."
        :after #("turn-card")
        :pattern "ask ?thing about the arrow")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lise.id road.id sid.id road.id ginger.id road.id}
    :props {lead.id lise.id
            mat road.id near-ring road.id middle-ring road.id far-ring road.id
            ledge road.id pale near-ring dark near-ring card mat}
    :local {
      mat (Entity "feature" "the game mat" #("mat")
            "A small mat lies beside the paved path.")
      near-ring (Entity "feature" "the near ring" #("near ring")
                  "A pale ring at the near end of the mat.")
      middle-ring (Entity "feature" "the middle ring" #("middle ring")
                    "A pale ring between the near and far rings.")
      far-ring (Entity "feature" "the far ring" #("far ring")
                 "A pale ring at the far end of the mat.")
      ledge (Entity "feature" "the low ledge" #("ledge")
              "A low, flat ledge beside the game.")
      pale (Entity "feature" "the pale marker" #("pale marker")
             "A small, round, pale marker.")
      dark (Entity "feature" "the dark marker" #("dark marker")
             "A small, round, dark marker.")
      card (Entity "feature" "the arrow card" #("arrow card" "card")
             "A small card with a pale edge.")}
    :fixtures [lead.id ginger.id mat near-ring middle-ring far-ring ledge pale dark card]
    :open-holders {mat "on" near-ring "in" middle-ring "in" far-ring "in" ledge "on"}
    :aliases {lise.id #("lise") sid.id #("sid") ginger.id #("ginger")
              lead.id #("lead")}
    :answers {"where is the pale marker" pale-place
              "where is the dark marker" dark-place
              "where is the arrow card" card-place
              "where is gingers lead" lead-place
              "whose turn was interrupted" interrupted-turn
              "how will the game resume" resume-plan
              "what does the arrow show" arrow-state
              "what did sid see" sid-memory}
    :village v))

(setv opening-commands
  #("ask lise about the lead"
    "where is the pale marker"
    "where is the dark marker"
    "where is the arrow card"
    "catch the slip with sid"
    "where is the pale marker"
    "ask lise about her reach"
    "ask sid what he saw"
    "where is the arrow card"
    "turn over arrow card"
    "where is the arrow card"
    "trace the edge of near ring"
    "compare the clues with sid"))

(setv common
  (+ opening-commands
     #("tell sid whose turn stopped"
       "invite sid to decide"
       "how will the game resume")))

(setv fresh-route
  #("choose a fresh try with sid"
    "how will the game resume"
    "where is the pale marker"
    "reset the pale marker with lise"
    "where is the pale marker"
    "watch the fresh slide with lise"
    "where is the pale marker"
    "hear the fresh result from sid"
    "finish the fresh try with lise"))

(setv stand-route
  #("choose to let it stand with sid"
    "how will the game resume"
    "where is the dark marker"
    "watch the dark slide with sid"
    "where is the dark marker"
    "compare the standing marks with lise"
    "hear the standing result from sid"
    "finish with the far mark with lise"))

(setv walkthroughs
  {"fresh-end" (+ common fresh-route)
   "stand-end" (+ common stand-route)})

(setv optional-walkthroughs
  {"fresh-end"
   (+ opening-commands
      #("ask sid about the game"
        "ask sid about the bark"
        "ask sid about the arrow"
        "what does the arrow show"
        "what did sid see"
        "tell sid whose turn stopped"
        "whose turn was interrupted"
        "invite sid to decide"
        "how will the game resume")
      fresh-route)
   "stand-end"
   (+ opening-commands
      #("ask sid about the game"
        "ask sid about the bark"
        "ask sid about the arrow"
        "what does the arrow show"
        "tell sid whose turn stopped"
        "whose turn was interrupted"
        "invite sid to decide"
        "how will the game resume")
      stand-route)})
