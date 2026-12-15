"An awkward fold at Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "eli-fay-pocket-tin")
      eli (v.fact "eli-fay")
      zora (v.fact "zora-fay")
      vik (v.fact "vik-crow")
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end")
      patch "tin-slip-patch"
      card "tin-slip-card"
      board "tin-slip-board"
      cloth "tin-slip-cloth"
      paper "tin-slip-drawing"
      trial "tin-slip-trial"
      weight "tin-slip-weight")

(assert (and (= (get eli.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get vik.fields "pronouns") "he")))
(assert (= (tin.attribute "base") "tin"))
(assert (and (= (tin.one "owner") eli.id)
             (tin.allowed? "shift" eli.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in eli.id (zora.targets "child"))
             (in vik.id (zora.targets "neighbor"))))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("eli-fay-pocket-tin" "eli-fay" "zora-fay"
                     "vik-crow" "kingfisher-27-dock-end" "dock-end"))

(defn drawing-place [w]
  (at-item w paper))

(defn tin-place [w]
  (at-item w tin.id))

(defn paper-history [w]
  (cond
    (in "notice-fold" w.story)
    "Eli's first try left a crease across the little boat. Zora noticed that the crease crossed the drawing, not the blank end."
    (in "try-fit" w.story)
    "Eli tried the drawing in the tin. The paper caught at the edge, and he laid it back on the card."
    (in "catch-drawing" w.story)
    "You caught the drawing and laid it on the card before the breeze could take it."
    True
    "The drawing slipped out when the tin fell. Its edge is lifting on the paving."))

(defn eli-wish [w]
  (cond
    (in "show-end" w.story)
    "Eli wanted Vik to see his boat. He chose the board for the drawing."
    (in "tin-end" w.story)
    "Eli wanted to keep his boat with him. He chose the tin for the drawing."
    (in "choose-show" w.story)
    "Eli wants Vik to see his boat and has chosen the board; the choice itself did not move the drawing."
    (in "choose-tin" w.story)
    "Eli wants to carry his boat in the tin and has chosen a short fold; the choice itself did not move the drawing."
    (in "hear-boat" w.story)
    "Eli wants to keep his boat drawing and show it to Vik."
    True
    "Eli is trying to stop his drawing from blowing away."))

(defn test-history [w]
  (cond
    (in "test-fold" w.story)
    "You folded a blank strip across its short end. The test showed Eli a fold that would leave the middle of his drawing flat."
    (in "notice-fold" w.story)
    "Zora has noticed where the first crease falls. The blank strip has not been tested yet."
    True
    "No one has tested the blank strip yet."))

(defn plan-state [w]
  (cond
    (in "show-end" w.story)
    "Eli chose the board, placed the drawing there and kept it from lifting with the small stone."
    (in "tin-end" w.story)
    "Eli chose the tin, folded the blank end of the drawing and put it inside."
    (in "weight-drawing" w.story)
    "Eli chose the board. The drawing is on it, with a stone at one end."
    (in "place-drawing" w.story)
    "Eli chose the board and placed the drawing on it; the stone has not been set on its end."
    (in "settle-tin" w.story)
    "Eli chose the tin. The drawing is inside, and the tin is on the cloth."
    (in "tuck-drawing" w.story)
    "Eli chose the tin and put the drawing inside. He has not yet moved the tin to the cloth."
    (in "choose-show" w.story)
    "Eli chose the board, but has not moved the drawing there yet."
    (in "choose-tin" w.story)
    "Eli chose the tin, but has not put the drawing inside yet."
    True
    "Eli has not chosen where to keep the drawing."))

(defn crease-history [w]
  (cond
    (in "notice-fold" w.story)
    "Zora saw a crease across the boat after Eli's first try. It is part of the drawing now."
    (in "try-fit" w.story)
    "Eli's first try left a crease, but no one has stopped to see where it falls."
    True
    "The first try at fitting the drawing has not happened."))

(setv story-type
 (connected-story
  "Eli's Boat Takes a Turn"
  road.id
  "Clink! Eli's blue pocket tin has slipped from his pocket onto the paving of Dock End. A narrow drawing has fallen beside it, and a breeze is lifting one end. Eli makes a quick grab and misses. Zora has a flat card beside her; Vik is coming along the path. The little paper boat on the drawing is almost at the edge of the patch."
  "Catch the drawing, find out why it will not fit as Eli expects, and help him choose what to do with it."
  {"tin-end" #("boat-in-tin" "The drawing travels in Eli's tin, with the first crease still across its boat.")
   "show-end" #("boat-on-board" "The drawing stays visible on the board, held at one end by the stone.")}
  #((Beat "catch-drawing" "catch-drawing" eli.id
     "You catch the lifting end before it clears the patch and lay the drawing on Zora's flat card. Eli drops to his knees beside you. ‘That's my boat! I thought the tin was shut.’ The tin is still on the paving, its lid a little open. Vik stops a pace away, leaving the card clear of his boots."
     "You caught the drawing and placed it on the card."
     :reveal #(#(paper card))
     :pattern "catch the drawing with ?thing")

    (Beat "hear-boat" "hear-boat" eli.id
     "Eli points to a boat drawn in pencil, with one very tall sail. ‘I made it long so the sail could have a shadow,’ he says. He wants Vik to see it, but he also wants to keep it in his tin when they walk on. Zora turns the card toward him. There is a blank end beyond the pencil line."
     "Eli wants to show and keep his drawing."
     :after #("catch-drawing")
     :pattern "hear the boat story from ?thing")

    (Beat "try-fit" "try-fit" eli.id
     "Zora suggests bringing the long sides together. Eli tries it, holding the paper over his own tin. The paper catches on the round edge, and a sharp little crease appears. ‘Oh,’ he says. He lays the drawing back on the card without putting it inside. Vik bends for a closer look but does not touch it."
     "Eli's first attempt made a crease; the drawing stayed outside."
     :after #("hear-boat")
     :pattern "try the fit with ?thing")

    (Beat "notice-fold" "notice-fold" zora.id
     "Zora moves her head until the soft light falls across the paper. ‘I told you the wrong way,’ she says. The crease runs right through the boat. Eli presses his lips together, then follows her finger with his eyes. Beyond the sail, the blank end has no pencil on it. ‘We could try that end instead,’ he says."
     "Zora noticed the crease and admitted her mistake."
     :after #("try-fit")
     :pattern "find the crease with ?thing")

    (Beat "test-fold" "test-fold" zora.id
     "You take the blank test strip from the card and fold one short end over, then set it on the board. The middle stays flat. Eli holds his hands apart to show the width of his tin. ‘That way goes in,’ he says. Zora lets him compare it with the drawing without folding the drawing again yet."
     "A short-end fold left the middle of the test strip flat."
     :after #("notice-fold")
     :reveal #(#(trial board))
     :pattern "test the short fold with ?thing")

    (Beat "choose-tin" "choose-tin" eli.id
     "Eli looks from the test strip to his tin. ‘I want my boat to come with me,’ he says. He chooses to fold the blank end and put the drawing inside. Vik offers to look at it before they walk on. Eli nods, but keeps his hands off the drawing for a moment; choosing has not moved it."
     "Eli chose the tin; the drawing has not moved."
     :after #("test-fold")
     :group "drawing-place"
     :pattern "choose the tin with ?thing")

    (Beat "tuck-drawing" "tuck-drawing" eli.id
     "Eli folds the blank end across, using the test strip as a guide. The old crease still crosses the boat, but the new fold does not. He opens his tin, slips the drawing inside and closes the lid. You can see the blue tin on the paving, but the drawing is hidden inside it. Eli pats the lid once."
     "Eli folded the blank end and put the drawing in his tin."
     :after #("choose-tin")
     :reveal #(#(paper tin.id))
     :pattern "tuck the drawing with ?thing")

    (Beat "settle-tin" "settle-tin" eli.id
     "Eli lifts the closed tin from the paving and sets it on Zora's folded cloth. The gray trim catches a little light. ‘I'm going to show Vik the boat when I open it again,’ he says. Vik agrees to wait. Zora picks a speck from the cloth beside the tin, leaving the lid just as Eli closed it."
     "Eli moved the closed tin onto the cloth."
     :after #("tuck-drawing")
     :reveal #(#(tin.id cloth))
     :pattern "settle the tin with ?thing")

    (Beat "tin-end" "tin-end" eli.id
     "Vik holds out his hands as if they were the sides of a very small boat. Eli laughs and taps the closed lid instead. He says he will show Vik the drawing when he is ready to open the tin. The tin rests on the cloth for now. ‘My boat has a blue house,’ Eli says, ‘and no windows.’"
     "Eli keeps the drawing in his closed tin."
     :after #("settle-tin")
     :pattern "finish the tin plan with ?thing")

    (Beat "choose-show" "choose-show" eli.id
     "Eli looks at Vik and then at the broad board on the patch. ‘I want you to see the sail now,’ he says. He chooses the board instead of folding the drawing again. Zora offers him the small stone beside it to hold the paper down. The drawing is still on the card; Eli has only made his choice."
     "Eli chose the board; the drawing has not moved."
     :after #("test-fold")
     :group "drawing-place"
     :pattern "choose the board with ?thing")

    (Beat "place-drawing" "place-drawing" eli.id
     "Eli lifts the drawing by its blank end and carries it the short distance from the card to the board. He lays it beside the test strip, pencil side up. Vik can see the long sail and the crease across the boat. The loose end of the drawing rises a little in the breeze. Eli holds his hand nearby."
     "Eli placed the drawing on the board."
     :after #("choose-show")
     :reveal #(#(paper board))
     :pattern "spread the drawing with ?thing")

    (Beat "weight-drawing" "weight-drawing" zora.id
     "You bring the small stone from the patch and set it on the blank end of the drawing, where Eli points. The paper settles against the board. Zora leans down beside Vik, and the three of you can see the pencil boat without holding its edges. The stone is at the end, not on the sail or the crease."
     "You placed the stone at the drawing's blank end."
     :after #("place-drawing")
     :reveal #(#(weight board))
     :pattern "steady the drawing with ?thing")

    (Beat "show-end" "show-end" eli.id
     "Vik follows the pencil line from the bow to the tall sail. ‘That is a fine shadow,’ he says. Eli studies the crease too, then points to the other side of it. The drawing stays on the board under the stone while they look. ‘The boat has a hill in it now,’ he says. ‘It can sail uphill.’"
     "Eli left the drawing visible for Vik."
     :after #("weight-drawing")
     :pattern "finish the board plan with ?thing")

    (Beat "vik-saw" "recall-the-try" vik.id
     "Vik keeps his voice low. ‘I saw the paper catch as Eli brought the sides together. I thought it was only the edge at first.’ He makes a small curve with one finger in the air, not on the drawing. ‘Then Eli laid it down and I saw the line. It happened quickly; I didn't see the crease being made.’"
     "Vik described what he saw during the first try."
     :after #("try-fit")
     :pattern "ask ?thing what he saw")

    (Beat "zora-light" "recall-the-light" zora.id
     "‘I nearly missed it,’ Zora says. ‘From where I stood, the pencil line and the fold were close together. When I moved my head, the light showed a little shadow along the fold.’ She smiles at Eli. ‘You spotted the blank end. I was busy looking at the boat.’ Her finger draws a short line in the air."
     "Zora described how she noticed the crease."
     :after #("notice-fold")
     :pattern "ask ?thing about the light")

    (Beat "eli-sail" "remember-the-sail" eli.id
     "Eli holds a finger high above his head. ‘The sail is taller than the boat because the wind is big,’ he says. ‘I drew the shadow after the boat. It goes this way.’ His finger travels down and across the air. He grins at Vik. ‘If the wind gets tired, the shadow can have a turn.’"
     "Eli explained his tall sail and its shadow."
     :after #("hear-boat")
     :pattern "ask ?thing about the sail")

    (Beat "eli-tin" "tell-about-the-tin" eli.id
     "‘It's mine,’ Eli says. ‘It usually lives on the shelf at home, but I brought it out with the drawing.’ He shapes an oval with both hands and shows how it fits in one palm. ‘I like the blue. It's not shiny, so I can see the gray bit all the way around.’ He makes the oval once more, smaller this time."
     "Eli described his tin and where he usually keeps it."
     :after #("catch-drawing")
     :pattern "ask ?thing about the blue tin")

    (Beat "vik-neighbor" "speak-as-neighbor" vik.id
     "Vik says he was glad to meet his neighbors on the path. ‘I had a minute, and then I heard the clink,’ he says. He looks at Eli. ‘I don't know much about boats, but I do like a good drawing.’ Eli asks whether a boat can have a square sail. ‘On your paper,’ Vik says, ‘I think it can.’"
     "Vik offered his neighbor time to look."
     :after #("hear-boat")
     :pattern "ask ?thing about stopping")

    (Beat "compare-plans" "compare-the-plans" zora.id
     "Zora points first to the short fold in the test strip, then to the board. ‘A fold at the blank end could make the drawing short enough for the tin. The board gives us a flat place to see it instead.’ She leaves the decision to Eli. ‘Either way, the first crease is still part of his picture.’"
     "Zora compared the two ways to keep the drawing."
     :after #("test-fold")
     :pattern "compare the plans with ?thing")

    (Beat "zora-crease" "remember-the-crease" zora.id
     "Zora touches her own sleeve where she can see a fold in the cloth. ‘I asked Eli to bring the long sides together, and that was the wrong way for his boat,’ she says. ‘He stopped when it caught. I was glad we could see where the line went before trying another fold.’ She lets her sleeve fall straight again."
     "Zora recalled the first fold and its result."
     :after #("notice-fold")
     :pattern "ask ?thing about the first fold")

    (Beat "trace-crease" "trace-the-crease" paper
     "You follow the crease with a finger just above the paper, without pressing it. It crosses the pencil boat and runs out into the blank space on either side. Eli follows the same line in the air. ‘There's still a bow and a sail,’ he says. Vik tilts his head, trying to see the line from Eli's height."
     "You traced the visible crease without making another fold."
     :after #("notice-fold")
     :pattern "trace ?thing along the crease"))

  :rooms [road.id]
  :cast {eli.id road.id zora.id road.id vik.id road.id}
  :props {tin.id patch
          patch road.id
          card patch
          board patch
          cloth patch
          paper patch
          trial card
          weight patch}
  :local {patch (Entity "feature" "the paving patch" #("patch")
                   "A clear patch of paving beside the path.")
          card (Entity "feature" "the flat card" #("card")
                  "A flat card with room for a narrow strip of paper.")
          board (Entity "feature" "the broad board" #("board")
                   "A broad, flat board lying beside the card.")
          cloth (Entity "feature" "the folded cloth" #("cloth")
                   "Zora's folded cloth lies on the paving.")
          paper (Entity "feature" "the boat drawing" #("drawing" "paper")
                   "A narrow paper drawing of a pencil boat with a tall sail and a blank end.")
          trial (Entity "feature" "the test strip" #("test strip")
                   "A blank strip of paper for trying a fold.")
          weight (Entity "feature" "the small stone" #("stone")
                    "A small, smooth stone.")}
  :details {road.id "The paved path on Dock End runs past the Fay home. A card, a board and a folded cloth lie on a clear patch beside it."
            tin.id "Eli's pocket tin is a matte blue oval with gray trim and a round edge."}
  :aliases {eli.id #("eli")
            zora.id #("zora")
            vik.id #("vik")
            tin.id #("tin" "blue tin")}
  :fixtures [tin.id patch card board cloth paper trial weight]
  :open-holders {patch "on" card "on" board "on" cloth "on"}
  :answers {"where is the drawing" drawing-place
            "where is the tin" tin-place
            "what happened to the drawing" paper-history
            "what does eli want" eli-wish
            "what did the test show" test-history
            "which plan did eli choose" plan-state
            "what happened to the crease" crease-history}
  :village v))

(setv common
 #("catch the drawing with eli"
   "where is the drawing"
   "hear the boat story from eli"
   "where is the drawing"
   "try the fit with eli"
   "where is the drawing"
   "find the crease with zora"
   "where is the drawing"
   "test the short fold with zora"
   "where is the drawing"))

(setv walkthroughs
 {"tin-end"
  (+ common
     #("choose the tin with eli"
       "where is the drawing"
       "tuck the drawing with eli"
       "where is the drawing"
       "settle the tin with eli"
       "where is the drawing"
       "finish the tin plan with eli"))
  "show-end"
  (+ common
     #("choose the board with eli"
       "where is the drawing"
       "spread the drawing with eli"
       "where is the drawing"
       "steady the drawing with zora"
       "where is the drawing"
       "finish the board plan with eli"))})

(setv optional-walkthroughs
 {"show-end"
  (+ common
     #("ask vik what he saw"
       "ask zora about the light"
       "ask eli about the sail"
       "ask eli about the blue tin"
       "ask vik about stopping"
       "compare the plans with zora"
       "ask zora about the first fold"
       "trace drawing along the crease"
       "choose the board with eli"
       "where is the drawing"
       "spread the drawing with eli"
       "where is the drawing"
       "steady the drawing with zora"
       "where is the drawing"
       "finish the board plan with eli"))})
