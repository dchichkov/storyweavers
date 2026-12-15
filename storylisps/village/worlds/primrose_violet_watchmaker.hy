"A wet line outside Violet Watchmaker."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shop (v.fact "violet-watchmaker")
      road (v.fact "violet-row")
      dian (v.fact "dian-webb")
      abel (v.fact "abel-nunn")
      zo (v.fact "zo-webb")
      tray "violet-line-tray"
      ground "violet-line-ground"
      stand "violet-line-stand"
      strip "violet-line-wet-strip"
      dry-strip "violet-line-dry-strip"
      card "violet-line-card"
      screen "violet-line-screen"
      blotter "violet-line-blotter")

(assert (= (get shop.fields "access") "staff"))
(assert (= (road.attribute "access") "open"))
(assert (in shop.id (abel.targets "works-at")))
(assert (shop.allowed? "manage" dian.id))
(assert (= (get zo.fields "pronouns") "they"))

(setv entry-room road.id
      anchor-facts #("violet-watchmaker" "violet-row" "dian-webb" "abel-nunn" "zo-webb"))

(defn strip-place [w] (at-item w strip))
(defn card-place [w] (at-item w card))
(defn screen-place [w] (at-item w screen))
(defn blotter-place [w] (at-item w blotter))

(defn strip-state [w]
  (cond
    (in "press-edge" w.story)
      "The strip was lifted onto the tray and pressed. Five marks can be read; the last is still a blur."
    (in "lift-strip" w.story)
      "The wet strip has been lifted onto the tray. Its last mark is a blur, and its edge has not been pressed yet."
    (in "spill-strip" w.story)
      "Zo's push sent the wet strip off the tray. Its last mark became a blur when the wet edge touched the paving."
    True
      "The marked strip is on the tray. One edge is wet and beginning to curl."))

(defn test-state [w]
  (cond
    (in "test-edge" w.story)
      "Behind the screen, the wet edge kept curling while the dry strip stayed flat. The test shows the wet edge matters here; it doesn't show that wind can never move paper."
    (in "raise-screen" w.story)
      "The screen is up, but Zo hasn't watched the two edges behind it yet."
    (in "compare-edges" w.story)
      "Abel has pointed out a wet edge and a dry strip. They haven't tried the screen yet."
    True
      "Zo thinks wind is lifting the edge. No one has tested that idea yet."))

(defn plan-state [w]
  (cond
    (in "choose-blot" w.story)
      "Dian chose to lift and press the wet strip, keeping the marks that can still be read."
    (in "choose-draw" w.story)
      "Zo chose to draw the five clear marks on the clean card and leave a space for the one that is a blur."
    (in "weigh-choices" w.story)
      "Dian and Zo have two plans, but neither has been chosen."
    True
      "There isn't a plan for the marks yet."))

(defn card-state [w]
  (cond
    (in "mark-card" w.story)
      "Zo drew five marks on the card and left the last space blank."
    (in "set-card" w.story)
      "The clean card is on the stand. Zo hasn't drawn on it yet."
    (in "choose-draw" w.story)
      "Zo wants to draw on the card, but hasn't moved it or marked it yet."
    True
      "The card has no marks from this demonstration."))

(defn witness-state [w]
  (cond
    (in "test-edge" w.story)
      "Zo first thought wind was responsible. They later saw the wet edge curl behind the screen while the dry strip stayed flat."
    (in "spill-strip" w.story)
      "Zo saw the strip fall after they pushed the tray. They haven't watched the screen test yet."
    True
      "Zo has seen the wet edge lift and thinks the wind did it."))

(setv story-type
 (connected-story
  "Zo and the Wet Minute Line"
  road.id
  "A paper edge lifts from a tray outside Violet Watchmaker. ‘Wind!’ says Zo, and reaches for the tray. Abel has drawn a line of minute marks for them to study; Dian wants to keep it readable. A dark wet edge is curling the paper, and the last mark is close to the water. The three of them are on Violet Row, outside the workshop."
  "Find out what is lifting the edge, then help save the clear marks in one of two ways."
  {"blot-end" #("pressed-line" "The pressed strip remains on the tray, with five marks readable.")
   "draw-end" #("drawn-line" "The new card remains on the stand, with five marks and a blank space.")}
  #(
    (Beat "spill-strip" "follow-tray" zo.id
     "Zo nudges the tray toward the screen, hoping to get the paper out of the wind. Instead, the strip slides over the rim and lands on the paving. The wet edge touches the ground; the last mark spreads into a dark blur. ‘Oh. I made it worse,’ they say. Dian stops the tray from following it. The other papers stay where they are."
     "Zo's push sent the wet strip onto the paving."
     :reveal #(#(strip ground))
     :pattern "follow the tray with ?thing")

    (Beat "compare-edges" "compare-edges" abel.id
     "Abel bends beside the fallen strip without picking it up. ‘Feel the air on your hand,’ he says. It is gentle. He points to the dark edge, then to a dry paper strip on the tray. ‘That one is flat. The wet one was lifting before it fell. Let's give them the same shelter and watch, rather than guess from a single edge.’"
     "Abel suggested comparing the wet and dry edges."
     :after #("spill-strip")
     :pattern "compare the edges with ?thing")

    (Beat "raise-screen" "raise-screen" dian.id
     "You and Dian lift the light wooden screen and set it upright on the paving, beside the tray and the fallen strip. Its low panel blocks the air from that side without hiding either paper from view. Dian puts a hand near its edge. ‘Still a little air, but less,’ she says. Zo crouches where they can see the two strips."
     "The screen stands beside both strips."
     :after #("compare-edges")
     :reveal #(#(screen ground))
     :pattern "raise the screen with ?thing")

    (Beat "test-edge" "test-edge" zo.id
     "Zo watches without touching either strip. Behind the screen, the damp edge keeps curling; the dry strip on the tray stays flat. ‘I thought the air was lifting it,’ they say. ‘The wet bit is doing something too.’ Abel nods. The test doesn't tell them what every gust might do, but it gives them a reason to deal with this wet edge."
     "Zo saw the wet edge curl behind the screen."
     :after #("raise-screen")
     :pattern "watch the edges with ?thing")

    (Beat "ask-marks" "ask-marks" abel.id
     "Abel points along the fallen strip. ‘I drew these minute marks to show Zo how a small space can be divided. The first five are clear. The last one ran when the wet edge touched the paving.’ He doesn't want anyone to guess its place and call it his mark. Zo leans close, counting the clear strokes aloud."
     "Five marks remain clear; the last is a blur."
     :after #("test-edge")
     :pattern "ask ?thing about the minute marks")

    (Beat "weigh-choices" "weigh-choices" dian.id
     "Dian looks from the tray to the clean card. ‘We could lift the strip and press its wet edge. We'd keep the original five marks, even if the last stays a blur.’ Zo points at the card. ‘Or I could draw the five clear marks there and leave the last space empty.’ Abel likes both ideas. Neither paper moves while they decide."
     "Dian and Zo offered two different ways to keep the clear marks."
     :after #("ask-marks")
     :pattern "weigh the plans with ?thing")

    (Beat "choose-blot" "choose-blot" dian.id
     "Dian chooses the strip. ‘I want to keep Abel's own strokes where we can see them,’ she says. She asks you to help lift it by the dry end, then use the drying paper on the wet edge. Zo agrees to watch the marks rather than touch them. For now the strip remains on the paving and the drying paper stays beside the tray."
     "Dian chose to lift and press the original strip."
     :after #("weigh-choices")
     :group "line-choice"
     :pattern "choose the original with ?thing")

    (Beat "lift-strip" "lift-strip" dian.id
     "You take the dry end while Dian steadies the other side, and together you lift the strip back onto the tray. The curled wet edge stays away from your fingers. The five clear marks are still visible; the last is a blur. Zo peers over the rim. ‘That one really did spread,’ they say, and keeps their hands back."
     "The original strip is back on the tray."
     :after #("choose-blot")
     :reveal #(#(strip tray))
     :pattern "lift the strip with ?thing")

    (Beat "press-edge" "press-edge" dian.id
     "Dian holds the tray steady while you press the drying paper gently against the wet edge. A dark patch comes through the drying paper. You lift it away and leave it on the tray beside the strip. The edge settles flatter, though the last mark is still a blur. ‘I was hoping for all six,’ Dian says, ‘but I can see which five remain clear.’"
     "The wet edge was pressed; the drying paper is on the tray."
     :after #("lift-strip")
     :reveal #(#(blotter tray))
     :pattern "press the edge with ?thing")

    (Beat "read-line" "read-line" abel.id
     "Abel reads the five clear marks with you, pointing beside each one instead of touching the paper. At the end with the blur he stops. ‘I won't make a sixth out of that,’ he says. Zo counts the spaces between the marks and finds four. Dian smiles at the count; the pressed original stays on the tray for them all to see."
     "Abel read the clear marks without guessing at the blur."
     :after #("press-edge")
     :pattern "read the line with ?thing")

    (Beat "blot-end" "finish-original" dian.id
     "Dian leaves the strip on the tray, where the five clear marks and the end with the blur can be seen together. She turns the drying paper so its dark patch faces up. ‘That's where the water went,’ she says. Zo looks from the patch to the paper. Abel offers to draw another line another day; he doesn't add a mark to this one."
     "The pressed original remains visible on the tray."
     :after #("read-line")
     :pattern "finish the original with ?thing")

    (Beat "choose-draw" "choose-draw" zo.id
     "Zo chooses the clean card. ‘I want to try the spacing myself,’ they say. ‘I'll leave a gap where I can't tell what Abel drew.’ Dian likes that the mark that is a blur won't have to stand in for a clear one. Abel offers to check the spaces when Zo is done. The card is still on the tray; the wet strip is still on the paving."
     "Zo chose to draw a new line on the card."
     :after #("weigh-choices")
     :group "line-choice"
     :pattern "choose a new line with ?thing")

    (Beat "set-card" "set-card" zo.id
     "You lift the clean card from the tray and set it on the little stand. Zo turns the stand so they can see the five clear marks on the fallen strip without leaning over its wet edge. The card is still blank. ‘I can work from here,’ they say. Dian keeps the tray steady while Abel comes round for a better view."
     "The clean card is on the stand."
     :after #("choose-draw")
     :reveal #(#(card stand))
     :pattern "set the card with ?thing")

    (Beat "mark-card" "mark-card" zo.id
     "Zo draws five short strokes on the card, checking each space against the clear part of Abel's line. At the end they lift the pencil. ‘There's room for one more, but I can't see exactly where it was.’ They leave that space blank. The new strokes are a little darker than Abel's, and the wet original remains on the paving."
     "Zo drew five marks and left the last space blank."
     :after #("set-card")
     :pattern "draw the marks with ?thing")

    (Beat "check-spacing" "check-spacing" abel.id
     "Abel bends over the card and counts the four spaces between Zo's five marks. He compares them with the clear spaces on his strip. ‘Close enough to show the idea,’ he says. ‘And that empty space tells me you didn't copy the blur as if it were a mark.’ Zo grins. Dian can see the new line from beside the tray."
     "Abel checked the spacing on Zo's card."
     :after #("mark-card")
     :pattern "check the spaces with ?thing")

    (Beat "draw-end" "finish-card" zo.id
     "Zo leaves the card on the stand and points to the empty space at the end. ‘That part isn't a mistake in my drawing,’ they say. ‘It's the part I couldn't read.’ Dian asks to count the marks once more, and Zo lets her. On the paving, the original strip still shows its five clear strokes and the last one, which is a blur."
     "Zo's card remains on the stand with a blank last space."
     :after #("check-spacing")
     :pattern "finish the new line with ?thing")

    (Beat "workshop-talk" "workshop-talk" abel.id
     "Abel taps the tray's rim. ‘I brought the papers out so Zo could see the marks in the light,’ he says. He works at the watchmaker's, but today the little demonstration is on the street. Through the wide window there is soft light. Zo asks whether the marks are very small; Abel holds two fingers close together and says, ‘Small enough.’"
     "Abel explained why the demonstration is outside."
     :pattern "ask ?thing about the workshop")

    (Beat "dian-route" "dian-route" dian.id
     "Dian says she likes a line she can follow without having to guess at the next mark. ‘When I write something down for a journey, I want to know later which part I could actually read.’ She gives Zo a quick smile. ‘A blank can tell me more than a mark someone has put in the wrong place.’ Zo considers that."
     "Dian explained why a clear line matters to her."
     :after #("spill-strip")
     :pattern "ask ?thing about reading a line")

    (Beat "zo-witness" "zo-witness" zo.id
     "Zo holds a hand up where the strip was before it fell. ‘I saw the edge rise and thought the air was pushing it. Then I moved the tray, and the paper slid off.’ They look at their hand. ‘I didn't see the water make the mark blur until it landed.’ Abel thanks them for saying what they saw."
     "Zo described the fall and what they noticed."
     :after #("test-edge")
     :pattern "ask ?thing what they saw")

    (Beat "abel-water" "abel-water" abel.id
     "Abel says the dark edge was already wet before the strip fell. ‘I didn't see how it got wet, so I can't tell you that,’ he says. He can see what happened to the last mark when the edge touched the paving. Zo asks whether all wet paper curls; Abel says they have only watched this piece today."
     "Abel separated what he saw from what he doesn't know."
     :after #("compare-edges")
     :pattern "ask ?thing about the water")

    (Beat "zo-shelter" "zo-shelter" zo.id
     "Zo describes the test with both hands held flat. One hand stays level; the fingers of the other curl upward. ‘The screen didn't dry it. We could still see the wet edge moving, and the dry one stayed flat.’ They lower their hands and add, ‘I still want to watch what happens on a really windy day.’"
     "Zo described the sheltered comparison."
     :after #("test-edge")
     :pattern "ask ?thing about the shelter")
   )
  :rooms [road.id shop.id]
  :closed [shop.id]
  :cast {dian.id road.id abel.id road.id zo.id road.id}
  :props {tray road.id ground road.id stand road.id
          strip tray dry-strip tray card tray screen road.id blotter road.id}
  :local
   {tray (Entity "feature" "the paper tray" #("tray")
           "A shallow tray with a low rim and room for papers.")
    ground (Entity "feature" "the paving patch" #("patch" "paving")
             "A small patch of paving beside the tray.")
    stand (Entity "feature" "the card stand" #("stand")
            "A little stand with a flat top for a card.")
    strip (Entity "feature" "the wet strip" #("wet strip" "marked strip")
            "A narrow paper strip with small marks along one edge.")
    dry-strip (Entity "feature" "the dry strip" #("dry strip")
                "A narrow strip of dry paper, with no minute marks.")
    card (Entity "feature" "the clean card" #("card")
           "A pale card with room for a short line of marks.")
    screen (Entity "feature" "the wooden screen" #("screen")
             "A light screen with a low wooden panel.")
    blotter (Entity "feature" "the blotter" #("blotter")
              "A small piece of paper for taking up water.")}
  :fixtures [tray ground stand strip dry-strip card screen blotter]
  :open-holders {tray "on" ground "on" stand "on"}
  :aliases {dian.id #("dian") abel.id #("abel") zo.id #("zo")}
  :answers {"where is the wet strip" strip-place
            "where is the clean card" card-place
            "where is the screen" screen-place
            "where is the blotter" blotter-place
            "what happened to the strip" strip-state
            "what did the test show" test-state
            "what is the plan for the marks" plan-state
            "what is on the card" card-state
            "what did zo see" witness-state}
  :village v))

(setv common
 #("ask abel about the workshop"
   "where is the wet strip"
   "follow the tray with zo"
   "where is the wet strip"
   "compare the edges with abel"
   "where is the screen"
   "raise the screen with dian"
   "where is the screen"
   "watch the edges with zo"
   "ask abel about the minute marks"
   "weigh the plans with dian"))

(setv blot-route
 #("choose the original with dian"
   "where is the wet strip"
   "lift the strip with dian"
   "where is the wet strip"
   "where is the blotter"
   "press the edge with dian"
   "where is the blotter"
   "read the line with abel"
   "finish the original with dian"))

(setv draw-route
 #("choose a new line with zo"
   "where is the clean card"
   "set the card with zo"
   "where is the clean card"
   "mark the marks with zo"))

(setv draw-route
 #("choose a new line with zo"
   "where is the clean card"
   "set the card with zo"
   "where is the clean card"
   "draw the marks with zo"
   "check the spaces with abel"
   "finish the new line with zo"))

(setv walkthroughs
 {"blot-end" (+ common blot-route)
  "draw-end" (+ common draw-route)})

(setv optional-walkthroughs
 {"blot-end" (+ common
                #("ask dian about reading a line"
                  "ask zo what they saw"
                  "ask abel about the water"
                  "ask zo about the shelter"
                  "what did the test show"
                  "what is the plan for the marks")
                blot-route)
  "draw-end" (+ common
                #("ask dian about reading a line"
                  "ask zo what they saw"
                  "ask abel about the water"
                  "ask zo about the shelter"
                  "what did zo see"
                  "what is on the card")
                draw-route)})
