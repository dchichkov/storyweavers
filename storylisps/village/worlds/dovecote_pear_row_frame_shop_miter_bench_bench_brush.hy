"Tim finds a line that Billy's brush leaves behind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "pear-row-frame-shop-miter-bench-bench-brush")
      shop (v.fact "pear-row-frame-shop")
      bench (v.fact "pear-row-frame-shop-miter-bench")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      street (v.fact "dove-street"))

(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "use") "sweep")
             (= (brush.one "kept-at") bench.id)))
(assert (and (= (brush.one "owner") shop.id)
             (brush.allowed? "shift" billy.id)
             (brush.allowed? "lend" billy.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get bench.fields "access") "staff")
             (= (bench.one "building") shop.id)))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get tim.fields "pronouns") "he")
             (< (get tim.fields "age") (get billy.fields "age"))
             (in billy.id (tim.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (= (shop.one "street") street.id)
             (= (bench.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("pear-row-frame-shop-miter-bench-bench-brush"
                     "pear-row-frame-shop" "pear-row-frame-shop-miter-bench"
                     "billy-dean" "tim-dean" "dove-street")
      tray "brush-line-tray"
      near "brush-line-near-pad"
      far "brush-line-far-pad"
      sheet "brush-line-sheet"
      edge "brush-line-edge"
      shavings "brush-line-shavings"
      stone "brush-line-stone")

(defn brush-place [w] (at-item w brush.id))
(defn shaving-place [w] (at-item w shavings))
(defn sheet-place [w] (at-item w sheet))

(defn prediction [w]
  (if (in "predict" w.story)
    "Tim predicted that some shavings would stay by the raised edge. Billy thought the brush would clear them."
    "Tim and Billy haven't said what they expect the brush to do yet."))

(defn first-sweep [w]
  (if (in "first-sweep" w.story)
    "On the first sweep, some shavings stayed in a line at the paper's edge."
    "The first sweep hasn't happened yet."))

(defn edge-plan [w]
  (cond
    (in "flatten-sweep" w.story)
      "The stone is on the sheet. Billy swept the shavings off the edge and onto the tray."
    (in "weight-edge" w.story)
      "The stone is on the sheet, holding the edge flat. The shavings haven't been swept again."
    (in "turn-sweep" w.story)
      "The sheet is on the far pad. Billy swept again, and the shavings stayed at its edge."
    (in "turn-sheet" w.story)
      "The sheet is on the far pad. It has been turned, but Billy hasn't swept it again."
    (in "choose-weight" w.story)
      "You chose to hold the edge flat. The stone hasn't been moved yet."
    (in "choose-turn" w.story)
      "You chose to turn the sheet. It hasn't been moved yet."
    (in "compare" w.story)
      "You can hold the edge flat or turn the sheet and try the brush again."
    True "No second test has been chosen."))

(setv story-type
 (connected-story "Tim and the Line That Stayed" street.id
  "A brush comes out of the frame shop, and a gust sends pale shavings across Billy's tray. Tim catches the paper before it can follow them. One edge rises up under his thumb. ‘Will your brush get them all?’ he asks. Billy looks at the little blue brush in his hand, then at the shavings. There's room to try it outside on Dove Street."
  "Predict what the brush will do, then help Tim and Billy test the line it leaves."
  {"weight-end" #("edge-held-flat" "The stone holds the paper flat; the shavings are on the tray.")
   "turn-end" #("edge-turned" "The turned paper carries the line of shavings on its edge.")}
  #((Beat "predict" "hear-prediction" tim.id
     "Tim lets the paper edge lift a little. ‘I think some will stay there,’ he says, pointing to the shavings nearest it. ‘The brush might push them into the fold instead of off the paper.’ His voice is quiet, but he waits for Billy to look. A few thin pieces move as Tim breathes; the rest lie pale against the sheet."
     "Tim predicted that the raised edge would catch some shavings."
     :pattern "hear ?thing predict the sweep")
    (Beat "billy-guess" "hear-guess" billy.id
     "Billy gives the brush a small turn in his hand. ‘I'd say they'll all come off. The bristles can reach right across that paper.’ He smiles at Tim. ‘Let's see which of us is right, rather than brushing it clean before we look.’ Tim keeps a finger near the sheet, ready to stop it blowing away."
     "Billy expected the brush to clear all the shavings."
     :after #("predict") :pattern "hear ?thing guess about the brush")
    (Beat "set-brush" "set-brush" billy.id
     "Billy sets the blue brush on the tray, its wooden back facing up. He brought it out from the Miter Bench inside the shop for this little test. ‘I'll use it,’ he says. ‘You can help us get the paper ready.’ Tim moves his finger from the middle of the sheet to a corner, leaving the shavings where they fell."
     "Billy placed the bench brush on the tray."
     :after #("billy-guess") :reveal #(#(brush.id tray))
     :pattern "ask ?thing to set out the brush")
    (Beat "square-sheet" "square-sheet" sheet
     "You slide the sheet onto the near pad of the tray and square it with the edge of the pad. The shavings travel with the paper. Tim lifts his finger and the far edge curls up again, just enough to make a little wall. ‘There,’ he says. Billy leans closer, keeping his hands clear until you have finished."
     "You moved the sheet onto the near pad."
     :after #("set-brush") :reveal #(#(sheet near))
     :pattern "square ?thing on the tray")
    (Beat "first-sweep" "sweep-first" billy.id
     "Billy draws the brush across the sheet in one smooth stroke. Most of the shavings slide ahead of the bristles, but a thin line stays at the raised edge. The brush makes a soft rasp, then rests on the tray. Billy blinks. ‘I thought that would clear them.’ Tim bends low enough to see the little line from the side."
     "The first sweep left a line at the paper's edge."
     :after #("square-sheet") :reveal #(#(shavings edge))
     :pattern "ask ?thing to sweep the sheet")
    (Beat "correction" "hear-correction" tim.id
     "‘It isn't only the wind,’ Tim says. Billy had begun to look up the street, but Tim points at the paper. ‘The edge is up. You pushed the pieces against it.’ Billy bends beside him and sees the shavings caught there. ‘You're right. I looked at the line, not what was holding it.’ Tim's quick smile gives him away."
     "Tim corrected Billy's first thought about the line."
     :after #("first-sweep") :pattern "hear ?thing explain the line")
    (Beat "compare" "compare-tests" billy.id
     "Billy points first to the small stone on the tray, then to the empty far pad. ‘We could hold that edge down and sweep again. Or we could turn the paper and see whether the line follows its edge.’ Tim likes the second idea; Billy wants to know if a flat edge will clear. They leave the decision to you."
     "Billy offered two different tests of the raised edge."
     :after #("correction") :pattern "compare the tests with ?thing")

    (Beat "choose-weight" "choose-weight" tim.id
     "You choose to hold the edge flat. Tim nods, though he had wanted to turn the sheet. ‘If the little wall is gone, I think the brush will push the line away.’ Billy holds the brush ready but does not touch the shavings. The stone is still on the tray, and the edge is still raised."
     "You chose the flat-edge test without moving the stone."
     :after #("compare") :group "brush-line-test"
     :pattern "choose the flat edge with ?thing")
    (Beat "weight-edge" "weight-edge" stone
     "You set the stone on the paper edge. The sheet settles against the pad with a faint crackle. A few shavings shift under the stone, but the line is still there. Tim peers along the surface. ‘I can't see the wall now.’ Billy waits until your hand is away, the brush resting across his fingers."
     "You moved the stone onto the sheet to hold its edge flat."
     :after #("choose-weight") :reveal #(#(stone sheet))
     :pattern "press the edge with ?thing")
    (Beat "flatten-sweep" "sweep-flat" billy.id
     "Billy sweeps from the middle toward the weighted edge. This time the shavings pass over it and land on the bare tray with a dry little patter. He sets the brush back down. Tim follows the last piece with his finger but doesn't push it. ‘That changed it,’ Billy says. ‘The stone didn't have to touch every bit of the shavings.’"
     "With the edge held flat, Billy swept the shavings onto the tray."
     :after #("weight-edge") :reveal #(#(shavings tray))
     :pattern "ask ?thing to sweep the flat edge")
    (Beat "flat-result" "study-flat" tim.id
     "Tim looks from the bare edge to the shavings on the tray. ‘They had a way over it this time.’ He puts his eye level with the paper again, then straightens. ‘I still want to try turning it another day.’ Billy grins. ‘And I want to look at the edge before I blame the wind.’ The stone stays where you put it."
     "Tim compared the flat edge with the result of the first sweep."
     :after #("flatten-sweep") :pattern "study the flat edge with ?thing")
    (Beat "weight-end" "finish-flat" billy.id
     "Billy picks up his brush from the tray and holds it by its wooden back. ‘I'll take this back inside in a moment.’ Tim watches one last bit of the shavings settle on the tray beside the paper. He taps the stone gently. ‘It can stay there while we look.’ Billy leaves the sheet and stone just as they are."
     "Billy picked up the brush; the stone and shavings remain visible."
     :after #("flat-result") :reveal #(#(brush.id billy.id))
     :pattern "finish the flat test with ?thing")

    (Beat "choose-turn" "choose-turn" tim.id
     "You choose to turn the sheet. Tim's face looks brighter. ‘If the line goes with the edge, we can try the brush from this side too.’ Billy points to the far pad, where there is room for the paper. Neither of them moves it yet; the shavings are still at the raised edge on the near pad."
     "You chose the turning test without moving the sheet."
     :after #("compare") :group "brush-line-test"
     :pattern "choose the turning test with ?thing")
    (Beat "turn-sheet" "turn-sheet" sheet
     "You lift and turn the sheet, then settle it on the far pad. The raised edge is now on the other side of the tray. The line of shavings comes with it rather than staying on the near pad. Tim bends over the tray. ‘There it is!’ Billy puts a hand beside the paper to keep it still."
     "You turned the sheet onto the far pad, carrying the line with it."
     :after #("choose-turn") :reveal #(#(sheet far))
     :pattern "turn ?thing onto the far pad")
    (Beat "turn-sweep" "sweep-turned" billy.id
     "Billy takes the brush and sweeps across the turned sheet toward its raised edge. The bristles rasp softly, and the shavings gather at that edge again. He rests the brush on the paper. ‘The line went with the paper, and it stayed there when I swept from this side.’ Tim points to the empty near pad and gives a small laugh."
     "After the sheet turned, another sweep left the shavings at its edge."
     :after #("turn-sheet") :reveal #(#(brush.id sheet))
     :pattern "ask ?thing to sweep the turned sheet")
    (Beat "turn-result" "study-turn" tim.id
     "Tim points to the edge, then to the place where it had been before you turned the paper. ‘The wind didn't carry the line across the tray. We did, with the sheet.’ Billy looks at the raised edge from both sides. ‘And my brush still pushed the pieces against it.’ Tim says he would like to try the stone another day."
     "Tim compared the turned sheet with its earlier position."
     :after #("turn-sweep") :pattern "study the turned edge with ?thing")
    (Beat "turn-end" "finish-turn" billy.id
     "Billy lifts the brush from the sheet, leaving the line of shavings undisturbed. ‘I'll take the brush back inside in a moment,’ he says. Tim holds the far corner of the paper and looks at the empty near pad. ‘I didn't expect the line to look so much the same after we turned it.’ Billy smiles and looks again."
     "Billy picked up the brush; the turned sheet and line remain visible."
     :after #("turn-result") :reveal #(#(brush.id billy.id))
     :pattern "finish the turning test with ?thing")

    (Beat "brush-detail" "discuss-brush" billy.id
     "Billy turns the brush so Tim can see its plain wooden back and the gray trim. ‘It's light in the hand, but that doesn't tell us where the shavings will go,’ he says. ‘Look at the edge of the paper as well as the bristles.’ Tim runs a finger along the tray, away from the little pieces."
     "Billy described the brush and where to watch."
     :after #("set-brush") :pattern "discuss the brush with ?thing")
    (Beat "paper-detail" "discuss-paper" tim.id
     "Tim says the paper was already lifting at one edge when he caught it. ‘I saw that before Billy swept. I didn't know exactly how many pieces would stay there.’ He holds his thumb and finger a short way apart to show the height he remembers. ‘It wasn't a big wall. It didn't need to be.’"
     "Tim described the edge he saw before the first sweep."
     :after #("first-sweep") :pattern "discuss the paper with ?thing")
    (Beat "mistake-detail" "discuss-wind" billy.id
     "Billy gives a low laugh. ‘I looked up the street because I felt that first gust. Then Tim showed me the edge.’ He spreads his hands. ‘The gust brought us the shavings, but I shouldn't have guessed it was holding the line there.’ Tim says nothing for a moment, then makes the sound of a gust through his teeth."
     "Billy recalled why he first thought the wind was to blame."
     :after #("correction") :pattern "discuss the wind with ?thing")
    (Beat "tests-detail" "discuss-tests" tim.id
     "‘The two tests ask a little different thing,’ Tim says. ‘Holding the edge down lets us see what the brush does without that wall. Turning the paper lets us see where the line goes with the wall still up.’ He traces two small arrows in the air. ‘I want to watch the paper, not just the brush.’"
     "Tim described what each proposed test could show."
     :after #("compare") :pattern "discuss both tests with ?thing"))
  :rooms [street.id shop.id bench.id]
  :closed [shop.id bench.id]
  :cast {billy.id street.id tim.id street.id}
  :props {brush.id billy.id tray street.id near tray far tray
          sheet tray edge sheet shavings sheet stone tray}
  :local {tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow tray with two padded areas and room around them.")
          near (Entity "feature" "the near pad" #("near pad")
                 "A flat pad on one side of the tray.")
          far (Entity "feature" "the far pad" #("far pad")
                "A flat pad on the other side of the tray.")
          sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                  "A sheet of paper with an edge that can be held flat.")
          edge (Entity "feature" "the paper edge" #("edge")
                 "The edge of the paper where the line was seen.")
          shavings (Entity "feature" "the wood shavings" #("shavings")
                     "Small pale pieces of wood.")
          stone (Entity "feature" "the small stone" #("stone")
                  "A small smooth stone, heavy enough to hold the paper.")}
  :fixtures [brush.id tray near far sheet edge shavings stone]
  :open-holders {tray "on" near "on" far "on" sheet "on" edge "on"}
  :aliases {billy.id #("billy") tim.id #("tim") brush.id #("brush" "bench brush")}
  :answers {"where is the brush" brush-place
            "where are the shavings" shaving-place
            "where is the sheet" sheet-place
            "what did tim predict" prediction
            "what happened on the first sweep" first-sweep
            "what is the second test" edge-plan}
  :village v))

(setv common
  #("hear tim predict the sweep"
    "hear billy guess about the brush"
    "where is the brush"
    "ask billy to set out the brush"
    "where is the brush"
    "where is the sheet"
    "square sheet on the tray"
    "where is the sheet"
    "where are the shavings"
    "ask billy to sweep the sheet"
    "where are the shavings"
    "hear tim explain the line"
    "compare the tests with billy"))

(setv flat-route
  #("choose the flat edge with tim"
    "what is the second test"
    "press the edge with stone"
    "what is the second test"
    "where are the shavings"
    "ask billy to sweep the flat edge"
    "where are the shavings"
    "study the flat edge with tim"
    "where is the brush"
    "finish the flat test with billy"))

(setv turn-route
  #("choose the turning test with tim"
    "what is the second test"
    "where is the sheet"
    "turn sheet onto the far pad"
    "where is the sheet"
    "what is the second test"
    "where are the shavings"
    "ask billy to sweep the turned sheet"
    "where are the shavings"
    "study the turned edge with tim"
    "where is the brush"
    "finish the turning test with billy"))

(setv walkthroughs
  {"weight-end" (+ common flat-route)
   "turn-end" (+ common turn-route)})

(setv optional-common
  #("hear tim predict the sweep"
    "hear billy guess about the brush"
    "ask billy to set out the brush"
    "discuss the brush with billy"
    "square sheet on the tray"
    "ask billy to sweep the sheet"
    "discuss the paper with tim"
    "hear tim explain the line"
    "discuss the wind with billy"
    "compare the tests with billy"
    "discuss both tests with tim"))

(setv optional-walkthroughs
  {"weight-end" (+ optional-common flat-route)
   "turn-end" (+ optional-common turn-route)})
