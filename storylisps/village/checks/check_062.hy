"The Wait Step. Ciro finds a way for Ned to try a crate handle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      scoop (village.fact "market-repair-shed-brass-tray-sorting-scoop")
      clamp (village.fact "market-repair-shed-clamp-bench")
      brush (village.fact "market-repair-shed-clamp-bench-bench-brush")
      rack (village.fact "market-repair-shed-finished-rack")
      peg (village.fact "market-repair-shed-finished-rack-rack-peg")
      step (village.fact "market-repair-shed-wait-step")
      mat (village.fact "market-repair-shed-wait-step-grip-mat")
      key (village.fact "market-repair-shed-kit-bench-key")
      dairy (village.fact "milk-row-dairy")
      crate (village.fact "milk-row-dairy-bottle-crate")
      shed (village.one step.id "building")
      tray (village.one scoop.id "kept-at")
      enzo (village.one shed.id "stewards")
      lia (village.one dairy.id "stewards")
      ciro (village.fact "ciro-lane")
      ned (village.fact "ned-lloyd")
      walk (village.one shed.id "street")
      row (village.one dairy.id "street")
      period "spring-afternoon"
      mat-shelf "mat-drying-shelf"
      stone "low-stone-step"
      practice-board "crate-handling-board"
      handle "rounded-crate-handle"
      guide "ciros-handle-diagram")

(assert (= (ciro.one "parent") enzo.id))
(assert (in dairy.id (lia.targets "visits")))
(assert (in row.id (walk.targets "joins")))
(assert (= (get step.fields "access") (get crate.fields "access") "public"))
(assert (= (crate.one "building") dairy.id))
(for [station [tray clamp rack step]]
  (assert (= (station.one "building") shed.id)))
(for [[tool place slot] [[scoop tray "shelf"] [brush clamp "shelf"] [peg rack "shelf"]
                         [mat step "shelf"] [key shed "hook"]]]
  (assert (= (village.initial-placement tool.id) #(place.id slot)))
  (assert (= (tool.one "owner") shed.id))
  (assert (tool.allowed? "shift" enzo.id))
  (assert (not (tool.allowed? "take" ciro.id))))

(defn trial-answer [world]
  (setv place (.get world.positions handle))
  (cond
    (= place crate.id) "On the dairy's empty bottle crate. Ned showed both grips there."
    (= place practice-board) "The handle is on the little board at the Wait Step. Ned tried both grips there."
    True "Ned hasn't had both grips in his hands yet."))

(setv WaitStep
  (connected-story
    "The Wait Step" step.id
    "You're Ciro Lane. At the dairy on Saturday, Ned set his bottle crate back down so carefully that everyone stopped talking. He told you afterward he can lift its weight. The trouble is how the thin handle twists in his hand. Dad has made two sample grips you can try on the same bar. Ned said he'd look in on the way home, as long as you didn't make an occasion of it."
    "Help Ned test the two grips in a place he's comfortable with."
    {"test-on-the-step" #("two-lifts-in-private" "Ned lowers the board and puts his hands under it again straight away. “The flat side,” he says. “I can tell which way it's facing before I lift.” He stays to show Dad just where it rests in his palm.")
     "test-with-the-crate" #("a-grip-for-the-dairy" "Ned waits until the shop is quiet before he tries the crate. Lia starts to say which way she holds it, then stops. He has already turned it the right way round.")}
    #((Beat "sort-the-spacers" "ask-about-the-washers" enzo.id
        (+ "Dad comes out to the step holding a washer in each hand. “These look the same unless you stack them.” Inside, on the Brass Tray, "
           "he's used the " (scoop.attribute "base" period) " sorting scoop to separate the thick washers from the thin ones. "
           "You pick the two equal washers from his palm. The bar will have the same space on both ends.")
        "Enzo used the sorting scoop inside the shed to find two matching washers."
        :pattern "ask ?thing to compare the spacers")
      (Beat "fit-the-bar" "set-up-a-practice-board" enzo.id
        (+ "You stay out on the step while Dad sweeps the clamp bench with the " (brush.attribute "hue" period) " brush. "
           "He takes the bench key from its hook, frees the clamp, and leaves it wide enough for the little board. "
           "From the peg on the finished rack he takes the new grip bar. When it comes out on the board you check that both sides have the same space. "
           "Dad puts the key and brush back before he comes out to see.")
        "Enzo used the bench and staff tools, then brought the grip and board to the public step."
        :after #("sort-the-spacers") :reveal #(#(practice-board step.id) #(handle practice-board))
        :pattern "ask ?thing to set up the grip board")
      (Beat "try-the-floor" "steady-the-floor" enzo.id
        (+ "The board rocks on the top step when you lean in. Dad takes a square of " (mat.attribute "base" period) " down from the high shelf and lays it on the stone. "
           "You try again with your heels on it. The board still rocks, but your feet don't. "
           "“Write that first,” Dad says. You draw two little feet next to the grip and give yourself room for another line.")
        "Enzo laid the grip mat on the stone and Ciro began a drawing of the two holds."
        :after #("fit-the-bar") :reveal #(#(mat.id stone) #(guide "pack")) :pattern "ask ?thing for something steady to stand on")
      (Beat "hear-ned-out" "make-room" ned.id
        "“At the dairy I had someone on each side to take it off me,” Ned tells you. He moves his thumb across one rounded edge and then along the flat of the second one. “I might try the real crate if there's a quiet minute at the dairy. Better try here if there's a queue.” He pushes his sleeves up to the elbows."
        "Ned agreed to test at the empty shop or at the quieter step."
        :after #("try-the-floor") :pattern "ask ?thing where to try the grip")
      (Beat "test-on-the-step" "choose-a-quiet-lift" ned.id
        "You set the board down with the flat grip facing Ned. After the first lift, you slide it around and wait until he asks for the second. “That's the one I can feel turning,” he says. You add his words in pencil and prop the diagram where Dad can read it when he collects the board."
        "Ned tested on the quiet side of the public step. The diagram and grip stayed with the board."
        :after #("hear-ned-out") :group "where-to-lift" :carry #(guide)
        :reveal #(#(guide practice-board)) :pattern "offer ?thing a quiet lift on the step")
      (Beat "carry-a-loose-grip" "walk-to-the-crate" ned.id
        "You ask Ned if there is time to try the real crate. “If we don't talk about it the whole way,” he says, already walking. Dad loosens the bar from the board and gives it to you by the plain end. As you follow Ned, you can carry it flat in one hand."
        "Ned walked toward the dairy and Ciro carried the sample grip for the empty crate."
        :after #("hear-ned-out") :group "where-to-lift" :reveal #(#(handle "pack") #(ned.id dairy.id))
        :pattern "offer ?thing a try at the dairy")
      (Beat "clear-the-floor" "use-the-empty-crate" lia.id
        "Lia hangs up her apron. “That's the empty crate under the window. Wait until I've picked up this bottle cap.” She sweeps the cap into her palm and shows Ned where the tiles are clear. Then she steps back to the counter, leaving him room to put the crate down whichever way he needs."
        "Lia let the pair use the empty crate while the floor was clear."
        :after #("carry-a-loose-grip") :carry #(handle guide) :pattern "ask ?thing about the empty crate")
      (Beat "test-with-the-crate" "fit-the-sample-grip" crate.id
        "You slide the grip over the old bar. Ned lifts, sets down, and lifts again with the other side facing him. He chooses the flat side before you can ask. You scratch a small arrow on the drawing and wedge it against the top of the crate so Lia can see what he chose."
        "Ned tried the real crate and Ciro left the grip and diagram for Lia to see."
        :after #("clear-the-floor") :carry #(handle guide) :reveal #(#(handle crate.id) #(guide crate.id))
        :pattern "fit the sample grip to ?thing"))
    :rooms [shed.id step.id tray.id clamp.id rack.id walk.id row.id dairy.id crate.id]
    :cast {enzo.id step.id ned.id step.id lia.id dairy.id}
    :props {scoop.id None brush.id None peg.id None mat.id mat-shelf key.id None
            mat-shelf step.id stone step.id practice-board None handle rack.id guide None}
    :local {mat-shelf (Entity "feature" "the high shelf" #("shelf") "A dry place for the mat just outside the shed.")
            stone (Entity "feature" "the top stone" #("stone") "The stone tread is polished where people put their feet.")
            practice-board (Entity "feature" "the grip board" #("board") "A spare board for comparing two ways to hold the bar.")
            handle (Entity "item" "the sample grip" #("grip" "handle") "One side is round and the other is flat.")
            guide (Entity "item" "the grip diagram" #("drawing" "diagram") "A sketch of where to put your feet and hands.")}
    :aliases {enzo.id #("dad" "enzo") ned.id #("ned") lia.id #("lia") crate.id #("the bottle crate")}
    :details {step.id "You are outside 42 Market Walk. The Wait Step comes up to the workroom door. The stones on the public side are bare."
              dairy.id "You are at the public counter of 44 Milk Row. Lia is clearing the floor by the empty crate."
              crate.id "The dairy's empty bottle crate is under the window, out of the way of the main door."}
    :closed [shed.id tray.id clamp.id rack.id]
    :open-holders {mat-shelf "on" stone "on" practice-board "on"}
    :fixtures [scoop.id brush.id peg.id mat.id key.id handle guide]
    :answers {"where did ned test the new grip" trial-answer
              "where is the grip mat" (fn [world] (at-item world mat.id))
              "where is the grip diagram" (fn [world] (at-item world guide))
              "where is the bench key" (fn [world] (at-item world key.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check WaitStep
    {"test-on-the-step" [["Where did Ned test the new grip?" "on the little board at the Wait Step"]
                         ["Where is the grip mat?" "on the top stone"]
                         ["Where is the grip diagram?" "on the grip board"]
                         ["Where is the bench key?" "at Market Repair Shed"]]
     "test-with-the-crate" [["Where did Ned test the new grip?" "the dairy's empty bottle crate"]
                            ["Where is the grip mat?" "on the top stone"]
                            ["Where is the grip diagram?" "at Bottle Crate"]
                            ["Where is the bench key?" "at Market Repair Shed"]]}))
