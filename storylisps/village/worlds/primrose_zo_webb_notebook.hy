"A paper bridge and a blue mark on Violet Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "zo-webb-notebook")
      zo (v.fact "zo-webb")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-25-violet-row")
      road (v.fact "violet-row"))

(assert (and (= (notebook.one "owner") zo.id)
             (notebook.allowed? "shift" zo.id)))
(assert (= (notebook.attribute "base") "paper"))
(assert (and (= (get zo.fields "pronouns") "they")
             (= (get dian.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "rose-bend" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("zo-webb-notebook" "zo-webb" "dian-webb"
                     "primrose-25-violet-row" "violet-row")
      tray "blue-bridge-tray"
      stand "blue-bridge-stand"
      bridge "blue-bridge-model"
      strip "blue-bridge-strip"
      band "blue-bridge-band"
      card "blue-bridge-card")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn strip-place [w]
  (at-item w strip))

(defn band-place [w]
  (at-item w band))

(defn bridge-place [w]
  (at-item w bridge))

(defn bridge-state [w]
  (cond
    (in "test-repair" w.story)
      "The paper band is on the bridge. Zo tested the join with a light touch."
    (in "press-band" w.story)
      "The paper band is pressed around the join. Zo has not tested it yet."
    (in "add-band" w.story)
      "The paper band is around the join, but it has not been pressed down."
    (in "mount-evidence" w.story)
      "The bridge is on the stand with its split join open to view."
    (in "steady" w.story)
      "The bridge is on the tray. Its join is split."
    True
      "The bridge has fallen on the tray. Its join is split."))

(defn choice-state [w]
  (cond
    (in "choose-repair" w.story)
      "Zo chose to repair the join now."
    (in "choose-evidence" w.story)
      "Zo chose to keep the split join visible."
    (in "discuss" w.story)
      "Zo has heard both plans but has not chosen one."
    True
      "Zo has not yet decided what to do with the split join."))

(defn clue-state [w]
  (cond
    (in "study-strip" w.story)
      "You saw a blue line on the strip, with a pale gap across it. The line stopped at the gap, not at the end of the paper."
    (in "shield-strip" w.story)
      "The strip was put away before you studied its mark. Dian saw blue on it, but she cannot say exactly where the line stopped."
    (in "steady" w.story)
      "A strip is visible on the tray. There is a blue mark on it."
    True
      "The paper under the fallen bridge has not yet been lifted into view."))

(defn sight-state [w]
  (cond
    (in "steady" w.story)
      "Dian saw the bridge tip when she pushed the tray. She first thought the paper had simply slipped; she now knows the join is split."
    True
      "Dian saw the bridge tip when she pushed the tray. She has not yet looked under it."))

(setv story-type
 (connected-story
  "Zo and the Blue Line"
  road.id
  "A little paper bridge tips over with a dry snap. Dian catches its tray before it reaches the curb, but the bridge folds across the middle. Zo crouches beside it, their small cream notebook held against their coat. ‘That was my bridge,’ they say. ‘I wanted to show how it stood.’ Dian looks at her hand on the tray. ‘I only meant to turn it toward the light.’"
  "Help Zo decide whether to repair the bridge now or leave its split join visible."
  {"repair-end" #("bridge-repaired" "The band holds the join on the tray. Zo can show the bridge standing again.")
   "evidence-end" #("split-on-show" "The split bridge rests on the stand, where its broken join can be seen.")}
  #(
    (Beat "steady" "steady-bridge" zo.id
     "You hold the tray while Zo lifts one edge of the fallen bridge. A narrow strip of paper lies underneath, with a blue mark across it. Dian leans close. ‘I thought it had just slipped,’ she says. The split in the join tells her otherwise. Zo leaves the strip on the tray for a moment, while the light reaches it."
     "The bridge was lifted enough to show the marked strip."
     :reveal #(#(strip tray))
     :pattern "steady the bridge with ?thing")

    (Beat "study-strip" "study-strip" strip
     "The blue line crosses the strip, then stops at a pale gap. It starts again on the other side. The gap lines up with the split in the bridge when Zo holds the two pieces near each other. ‘I made that line before it fell,’ they say. Dian bends down too, but keeps her hands away from the paper."
     "The line has a gap where the bridge join split."
     :after #("steady")
     :pattern "study ?thing under the light")

    (Beat "shield-strip" "shield-strip" zo.id
     "A breeze lifts one end of the strip. Zo catches it against their sleeve before it can blow away, folds it once and slips it into their pocket. ‘I want to keep that,’ they say. The mark is no longer in view. Dian steadies the tray without touching the bridge again, and waits for Zo to look at the split."
     "Zo put the marked strip in their pocket."
     :after #("steady")
     :reveal #(#(strip zo.id))
     :pattern "save the loose strip with ?thing")

    (Beat "compare" "compare-join" dian.id
     "Dian points, not quite touching. One side of the join is bent up; the other lies flat. ‘When I turned the tray, I pushed here,’ she says. ‘I thought the whole thing would turn with it.’ Zo brings the edges close without joining them. The bent edge rises over the flat one, and the bridge tips again."
     "Dian found that she had pushed against one side of the join."
     :after #("shield-strip")
     :pattern "compare the split edges with ?thing")

    (Beat "record" "record-fall" zo.id
     "Zo opens their small notebook on the clear end of the tray. With their left hand they draw the tray, the two sides of the bridge and an arrow for Dian's push. ‘I want to remember which way it went,’ they say. Dian watches the pencil move. Zo leaves the notebook open, with the drawing beside the bridge."
     "Zo drew the fall in their notebook and left it on the tray."
     :after #("compare")
     :reveal #(#(notebook.id tray))
     :pattern "draw the fall with ?thing")

    (Beat "discuss" "discuss-bridge" zo.id
     "Zo looks from the drawing to the split. ‘I could put a paper band around it and make it stand again. Or I could leave it open and show the two edges.’ Dian likes the first idea: she wants to see the bridge standing. Zo also wants someone to see how it broke. They ask you to help them choose."
     "Zo considered whether to repair the join or keep the split visible."
     :after #("record")
     :pattern "weigh the two plans with ?thing")

    (Beat "choose-repair" "choose-repair" zo.id
     "‘Let's make it stand,’ Zo says. ‘I have the drawing, and I want to try the bridge again.’ Dian smiles, then waits rather than reaching for it. You agree to help Zo fit a band around the join. The bridge is still on the tray, and its two edges are still apart. Zo points to the place that needs the band."
     "Zo chose a paper band; the bridge has not yet moved."
     :after #("discuss") :group "bridge-choice"
     :pattern "choose the band with ?thing")

    (Beat "add-band" "add-band" zo.id
     "Zo brings out a short paper band. You hold the bridge steady while they slide the band around its middle. The split edges meet inside it, though the band stands away from the paper at one corner. ‘Not too tight,’ Zo says. Dian keeps the tray level. The little bridge is still resting on its side."
     "Zo fitted a paper band around the join."
     :after #("choose-repair")
     :reveal #(#(band bridge))
     :pattern "fit the band with ?thing")

    (Beat "press-band" "press-band" dian.id
     "Dian puts a finger against the loose corner while you support the other side. Zo presses along the band with a thumb, working from the middle to each edge. The paper makes a soft crackle. ‘There,’ Dian says, then takes her finger away. The band stays flat, but nobody has yet tried to stand the bridge."
     "The band was pressed flat around the join."
     :after #("add-band")
     :pattern "press the band with ?thing")

    (Beat "test-repair" "test-repair" zo.id
     "You and Zo turn the bridge upright on the tray. Zo touches its top very lightly. It moves from side to side, and Dian's hand starts forward, but the bridge settles without falling. Zo laughs. ‘You can let it stand for a breath!’ Dian draws her hand back. The paper band remains wrapped around the middle."
     "Zo tested the repaired bridge with a light touch."
     :after #("press-band")
     :pattern "test the standing bridge with ?thing")

    (Beat "repair-end" "finish-repair" dian.id
     "Dian bends until her eyes are level with the little bridge. ‘I nearly caught it again,’ she says. Zo grins and points to the band. ‘This time it stayed up.’ The notebook lies open beside it, with the arrow still showing Dian's push. Zo leaves the bridge standing on the tray for Dian to see."
     "The repaired bridge stands on the tray."
     :after #("test-repair")
     :pattern "show the standing bridge to ?thing")

    (Beat "choose-evidence" "choose-evidence" zo.id
     "‘Let's leave the split,’ Zo says. ‘The drawing helps, but I want to show the real edges too.’ Dian looks at the bridge for a moment, then nods. ‘I did want to see it stand. I can wait for that.’ The bridge remains on the tray, still split; the stand beside the tray is empty."
     "Zo chose to keep the split visible; nothing has moved yet."
     :after #("discuss") :group "bridge-choice"
     :pattern "choose the split with ?thing")

    (Beat "mount-evidence" "mount-evidence" zo.id
     "You lift the bridge with Zo, one of you at each end, and set it on the low stand. The split edges face upward rather than meeting. Zo adjusts their end a little so the raised edge throws a thin shadow. Dian leans in. ‘I can see where my push bent it,’ she says, without putting a hand on it."
     "The split bridge was moved from the tray to the stand."
     :after #("choose-evidence")
     :reveal #(#(bridge stand))
     :pattern "set the split bridge with ?thing")

    (Beat "place-card" "place-card" zo.id
     "Zo finds a small blank card and writes ‘Dian pushed this way’ beside an arrow. You place the card on the stand, pointing toward the bent edge. ‘That sounds as if I did it on purpose,’ Dian says. Zo adds ‘by mistake’ and shows her. She laughs, and the card stays beside the open join."
     "A card with Zo's arrow was placed beside the bridge."
     :after #("mount-evidence")
     :reveal #(#(card stand))
     :pattern "place the arrow card with ?thing")

    (Beat "show-split" "show-split" dian.id
     "Dian follows the arrow with one finger in the air. She stops above the bent edge and looks along the split. ‘I see it now. I pushed the side, not the whole tray.’ Zo turns the notebook so she can compare the drawing with the bridge. The card and the bridge remain on the stand."
     "Dian compared Zo's arrow with the visible split."
     :after #("place-card")
     :pattern "follow the arrow with ?thing")

    (Beat "evidence-end" "finish-evidence" zo.id
     "Zo steps back from the stand. The bent edge casts its narrow shadow across the flat one, and the arrow card points toward it. ‘I can show someone before I mend it,’ they say. Dian asks whether she may come back for that. ‘Yes,’ Zo says, ‘but no pushing this time.’ Dian puts both hands behind her back."
     "Zo left the split bridge and arrow card on the stand."
     :after #("show-split")
     :pattern "finish the bridge display with ?thing")

    (Beat "ask-sight" "ask-sight" dian.id
     "‘I saw the tray turn and the bridge tip,’ Dian says. ‘I didn't see the join give way. The snap came so quickly that I thought the bridge had only slid.’ She shows the direction of her push with a hand in the air. ‘That part I remember. What happened underneath is harder to say.’"
     "Dian distinguished the push she saw from the join she missed."
     :after #("steady")
     :pattern "ask ?thing what she saw")

    (Beat "ask-pressure" "ask-pressure" dian.id
     "Dian holds a palm flat, then moves one finger against its edge. ‘I pushed from the side like this, not down from the top. I didn't mean to press the paper at all.’ She looks at Zo. ‘Next time I'll ask where to hold the tray.’ Zo tells her the two hands in her demonstration look rather like a sea animal with a shell and two pinching arms."
     "Dian showed the direction of her push."
     :after #("compare")
     :pattern "ask ?thing to show the push")

    (Beat "ask-notebook" "ask-notebook" zo.id
     "Zo taps the edge of their notebook. ‘It's mine. I brought it out because I wanted to draw the bridge when it was standing.’ They turn a page toward themselves, then back to the drawing. ‘A picture can show the direction, but the paper can show a bend I didn't think to draw.’ Dian considers the two for a moment."
     "Zo explained why they brought their notebook."
     :after #("record")
     :pattern "ask ?thing about the notebook")

    (Beat "ask-sound" "ask-sound" dian.id
     "‘It was a little snap, not a bang,’ Dian says. She makes the sound with her tongue and then shakes her head. ‘No, the paper was softer than that.’ Zo tries a quiet crackle with their fingers. Both laugh. Dian says she heard only one snap, although she cannot tell whether both edges gave way at once."
     "Dian remembered a single soft snap."
     :after #("compare")
     :pattern "ask ?thing about the sound")

    (Beat "ask-wish" "ask-wish" zo.id
     "‘I made it to stand across a gap,’ Zo says, holding their hands apart. ‘I liked the space under it as much as the top.’ They look at Dian. ‘I also like knowing why things fall, even when I wish they hadn't.’ Dian says she likes a bridge she can see across; Zo says a fallen one has a view too."
     "Zo described what they liked about the bridge."
     :after #("discuss")
     :pattern "ask ?thing what they like")

    (Beat "ask-light" "ask-light" dian.id
     "Dian moves her hand above the tray and watches its shadow travel across the paving. ‘The light was better on this side,’ she says. ‘That's why I turned the tray.’ Zo asks her to move her hand back and forth once more. The shadow crosses their boots, then the curb. Dian smiles and lifts her hand away."
     "Dian explained why she turned the tray toward the light."
     :after #("steady")
     :pattern "ask ?thing about the light")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {zo.id road.id dian.id road.id}
  :props {notebook.id zo.id
          tray road.id
          stand road.id
          bridge tray
          strip None
          band None
          card None}
  :local {
    tray (Entity "feature" "the paper tray" #("tray")
          "A shallow tray with room for Zo's paper bridge and notebook.")
    stand (Entity "feature" "the low stand" #("stand")
           "A low stand beside the tray, with a flat top.")
    bridge (Entity "feature" "the paper bridge" #("bridge")
            "Zo's little paper bridge has two sides and a join in the middle.")
    strip (Entity "feature" "the blue strip" #("strip")
           "A narrow paper strip with a blue line and a pale gap across the line.")
    band (Entity "feature" "the paper band" #("band")
          "A short band of paper, sized to go around the bridge join.")
    card (Entity "feature" "the arrow card" #("card")
          "A small card with Zo's arrow and the words ‘by mistake’ beside it.")}
  :fixtures [notebook.id tray stand bridge strip band card]
  :open-holders {tray "on" stand "on" bridge "on"}
  :aliases {zo.id #("zo") dian.id #("dian") notebook.id #("notebook")}
  :answers {
    "where is zos notebook" notebook-place
    "where is the blue strip" strip-place
    "where is the paper band" band-place
    "where is the bridge" bridge-place
    "what happened to the bridge" bridge-state
    "what has zo chosen" choice-state
    "what was on the strip" clue-state
    "what did dian see" sight-state}
  :village v))

(setv common
  #("steady the bridge with zo"
    "study the blue strip under the light"
    "save the loose strip with zo"
    "compare the split edges with dian"
    "draw the fall with zo"
    "weigh the two plans with zo"))

(setv repair-route
  #("choose the band with zo"
    "fit the band with zo"
    "press the band with dian"
    "test the standing bridge with zo"
    "show the standing bridge to dian"))

(setv evidence-route
  #("choose the split with zo"
    "set the split bridge with zo"
    "place the arrow card with zo"
    "follow the arrow with dian"
    "finish the bridge display with zo"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "evidence-end" (+ common evidence-route)})

(setv optional-common
  #("steady the bridge with zo"
    "ask dian what she saw"
    "ask dian about the light"
    "study the blue strip under the light"
    "save the loose strip with zo"
    "compare the split edges with dian"
    "ask dian to show the push"
    "ask dian about the sound"
    "draw the fall with zo"
    "ask zo about the notebook"
    "weigh the two plans with zo"
    "ask zo what they like"))

(setv optional-walkthroughs
  {"repair-end" (+ optional-common repair-route)
   "evidence-end" (+ optional-common evidence-route)})
