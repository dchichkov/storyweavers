"Rosa lends her dibber to test two depths in a tray."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) tool (village.fact "rosa-dale-sowing-dibber") rosa (village.fact "rosa-dale")
      aki (village.fact "aki-kish") pio (village.fact "pio-kish") home (village.one rosa.id "home")
      street (village.one home.id "street") tray "rosa-depth-tray" stick "rosa-depth-stick" card "rosa-depth-card" mark "rosa-depth-mark" gone "rosa-hole-gone")
(assert (= (tool.one "owner") rosa.id))
(assert (= (get tool.fields "use") "plant"))
(assert (tool.allowed? "lend" rosa.id))
(assert (not (tool.allowed? "take" aki.id)))
(assert (= (get rosa.fields "role") "gardener"))
(assert (in pio.id (aki.targets "parent")))
(setv entry-room street.id anchor-facts #("rosa-dale-sowing-dibber" "rosa-dale" "aki-kish" "pio-kish" "hazelcross-31-clock-lane" "clock-lane"))
(defn outcome [w]
 (cond (in "shallow-finished" w.story) "Aki made a shallow hole in the practice tray and checked it with the marked stick. Rosa has her dibber back."
       (in "deep-finished" w.story) "Aki made a deeper hole in the practice tray and checked it with the marked stick. Rosa has her dibber back."
       True "Aki has not yet finished the chosen hole test in the small tray of loose soil today."))
(defn starting [w] (if (in "first-test" w.story) "The group marked a stick at two depths before using the soil tray." "The two depths have not yet been marked."))
(setv story-type
 (connected-story "The Mark on the Stick" street.id
  "Rosa has brought a tray of loose soil outside on Clock Lane. Aki wants to learn how a hole changes when the dibber goes farther in. Pio offers a paper stick for marks. Rosa can lend her own dibber for one test; the group has time to make either a shallow or a deeper practice hole before she puts the tray away. No seeds are ready today."
  "Mark two depths, let Aki choose one test, and check the hole before returning Rosa's tool."
  {"shallow-finished" #("shallow-hole" "Aki made and checked a shallow practice hole.") "deep-finished" #("deeper-hole" "Aki made and checked a deeper practice hole.")}
  #((Beat "heard" "ask-tool" rosa.id
      "Rosa shows Aki her dibber. ‘It is mine. I can lend it for one practice in this tray and then I want it back.’ Aki asks how to tell how far it went into the soil. Pio offers a paper stick with two marks. Rosa says the tray has no seeds, so the group can look at the shape without planting anything."
      "Rosa offered a limited loan for one practice hole with no seeds." :pattern "ask ?thing about the dibber")
    (Beat "first-test" "mark-stick" pio.id
      "Pio marks a near line and a farther line on a paper stick. Aki puts the stick beside the tray and points to the near mark, then the farther one. ‘The second mark would go farther into the soil,’ they say. Rosa checks that the two marks are clear and leaves the dibber in her hand until Aki chooses a test."
      "The stick has two clear marks for different depths." :after #("heard") :pattern "mark the stick with ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" rosa.id
      "Rosa says the dibber is hers and stays at home when she is not using it. She can lend it for this tray test and asks for it back afterward. Aki agrees not to take it without that loan. Pio says the group can still compare the paper marks before the tool changes hands."
      "Rosa owns the dibber and offers a limited loan." :after #("first-test") :pattern "ask ?thing who owns the dibber")
    (Beat "ask-soil-detail" "ask-soil-detail" rosa.id
      "Rosa brought loose soil in a tray, not a planted pot. She will smooth it after the group has looked at the hole. Aki asks if smoothing loses the result. Pio offers to write what was tested on a card first. There are no seeds to put in or take out."
      "The tray contains no seeds and can be smoothed after the test." :after #("first-test") :pattern "ask ?thing about the soil")
    (Beat "ask-near-detail" "ask-near-detail" pio.id
      "Pio points to the near line on the paper stick. Aki puts a finger beside it and sees that less of the stick would enter the soil at that line. Rosa asks them to stop if the soil resists. A near mark describes this test; it does not tell a gardener what every seed needs."
      "The near line gives the shallower practice depth." :after #("first-test") :pattern "ask ?thing about the near mark")
    (Beat "ask-far-detail" "ask-far-detail" pio.id
      "Pio points to the farther line. Aki sees that more of the stick would be below the surface. Rosa says a deeper hole moves more loose soil in this tray, but neither mark is a rule for every planting. Pio leaves the stick beside the tray for Aki to choose."
      "The farther line gives the deeper practice depth." :after #("first-test") :pattern "ask ?thing about the farther mark")
    (Beat "ask-seeds-detail" "ask-seeds-detail" rosa.id
      "Aki asks whether a seed should go into the practice hole. Rosa says none are ready for this lesson and none belong in the tray. The group is looking at a movement and a depth, not starting a row. If they plant later, they will choose a depth for the actual seed and soil."
      "No seeds will be used in the practice tray." :after #("first-test") :pattern "ask ?thing about seeds")
    (Beat "ask-stop-detail" "ask-stop-detail" aki.id
      "Aki wants to stop if the tool meets hard soil. Rosa agrees: the test is not about pushing as hard as possible. Pio can steady the tray from the side without putting a hand under the dibber. Aki will look at the mark before lifting the tool out."
      "Aki can stop if the soil resists." :after #("first-test") :pattern "ask ?thing when to stop")
    (Beat "ask-stick-detail" "ask-stick-detail" pio.id
      "Pio shows the two marks on the paper stick and asks Aki to name the near one. Aki points correctly, then turns the stick end for end. The labels no longer face the same way, so Pio turns it back before the test. They agree to measure from the same end each time."
      "The group will use the same end of the marked stick." :after #("first-test") :pattern "ask ?thing about the stick")
    (Beat "ask-tray-detail" "ask-tray-detail" pio.id
      "Pio offers to hold the tray at its edge. Aki checks that his hand is away from the place where the dibber will go. Rosa says the tray can sit on the table without covering the public path on Clock Lane. They make room before asking for the loan."
      "Pio will steady the tray from a clear side." :after #("first-test") :pattern "ask ?thing about holding the tray")
    (Beat "ask-write-detail" "ask-write-detail" aki.id
      "Aki wants the card to say which mark was used and that no seeds were sown. Pio leaves the result blank until the hole has been made. Rosa says a card that says “both tested” would be wrong if the group makes only one. Aki agrees to name the chosen test."
      "The card will name one actual test and no seeds." :after #("first-test") :pattern "ask ?thing what to write")
    (Beat "ask-smooth-detail" "ask-smooth-detail" rosa.id
      "Rosa shows how she will level the loose soil after Aki has looked. The hole will no longer be visible, but Pio’s card can keep the observation. Aki asks to check the mark before the soil is moved. Rosa agrees to wait for Aki’s word."
      "Rosa will wait for Aki to finish looking before smoothing." :after #("first-test") :pattern "ask ?thing about smoothing")
    (Beat "ask-depth-detail" "ask-depth-detail" aki.id
      "Aki asks if the deeper mark is always better. Rosa says the tray does not answer that: different seeds and soil need their own plan. The two holes are ways to feel and see different depths. Pio writes “practice” on the card so it cannot be mistaken for a planting rule."
      "Neither practice depth is a rule for every seed." :after #("first-test") :pattern "ask ?thing whether deeper is better")
    (Beat "ask-time-detail" "ask-time-detail" pio.id
      "Pio says there is time for one complete hole, a look, and a return of the tool before the tray goes away. Aki asks if they can try the other mark another day. Rosa says to ask her then. Today the card will leave the other depth untested."
      "The group has time for one complete test today." :after #("first-test") :pattern "ask ?thing about the time")
    (Beat "ask-return-detail" "ask-return-detail" rosa.id
      "Rosa asks Aki to hand the dibber directly back after the test rather than leave it in soil. Aki agrees. Pio will keep the card, and Rosa will smooth the tray. Naming both jobs makes the end of the loan clear without giving anyone else permission to take the tool home."
      "Aki will return the dibber directly to Rosa." :after #("first-test") :pattern "ask ?thing about returning it")
    (Beat "ask-place-detail" "ask-place-detail" pio.id
      "Pio walks past the table on Clock Lane. There is room for a neighbor to pass when the tray is kept away from the edge. Aki moves their bag under the table. Rosa leaves the dibber in her hand until the choice is made, so no tool lies in the path."
      "The group kept the public path clear." :after #("first-test") :pattern "ask ?thing about the path")
    (Beat "ask-choice-detail" "ask-choice-detail" aki.id
      "Aki points to the two marks. The shallow test will move less soil; the deeper one will reach farther and move more. Either hole will be smoothed after the observation. Rosa asks which feeling Aki wants to try today, and Pio waits with the blank card."
      "Aki chooses which depth to feel in the soil." :after #("first-test") :pattern "ask ?thing what changes")
    (Beat "choice" "ask-choice" aki.id
      "Aki can choose the near mark for a shallow hole or the farther mark for a deeper one. The deeper test moves more loose soil; the shallow test moves less soil in the tray. Pio says neither depth is a rule for every seed. Rosa asks Aki to choose one and return the dibber afterward."
      "Aki can choose one of two practice depths, not a rule for planting." :after #("first-test") :pattern "ask ?thing which hole to try")
    (Beat "shallow-choice" "choose-shallow" aki.id
      "Aki chooses the near mark. Rosa lends the dibber for this single tray test and shows where to hold it. Pio steadies the tray from the side, away from Aki's hand. Aki agrees to stop if the soil resists and to give the tool directly back to Rosa."
      "Rosa lent the dibber for a shallow tray test." :after #("choice") :group "depth" :reveal #(#(tool.id tray)) :pattern "choose the shallow hole with ?thing")
    (Beat "shallow-test" "make-shallow" aki.id
      "Aki presses the dibber gently to the near mark and lifts it out. The hole is shallow and some loose soil rises around it. Pio puts the marked stick beside the hole so Aki can check the near mark. Rosa asks them not to add a seed: this is a practice tray only."
      "Aki made a shallow hole and checked the near mark." :after #("shallow-choice") :reveal #(#(mark tray)) :pattern "make the shallow hole with ?thing")
    (Beat "shallow-finished" "finish-shallow" rosa.id
      "Aki returns the dibber directly to Rosa. Pio writes ‘near mark: shallow hole, no seeds’ on the card. Rosa smooths the tray after Aki has looked, so the hole is gone but the note remains. Aki felt the shallow test; the deeper mark has not been tried today."
      "Aki returned the tool and Pio kept a note of the shallow test." :after #("shallow-test") :reveal #(#(tool.id rosa.id) #(card pio.id) #(mark gone)) :pattern "finish the shallow test with ?thing")
    (Beat "deep-choice" "choose-deep" aki.id
      "Aki chooses the farther mark. Rosa lends the dibber for one tray test and asks Aki to press gently, stopping if the soil resists. Pio steadies the tray from the side. The group knows more soil will move, and no seeds will be placed in this practice hole."
      "Rosa lent the dibber for a deeper tray test." :after #("choice") :group "depth" :reveal #(#(tool.id tray)) :pattern "choose the deeper hole with ?thing")
    (Beat "deep-test" "make-deep" aki.id
      "Aki presses the dibber gently to the farther mark and lifts it. The hole reaches farther into the loose soil and more soil sits around its edge. Pio places the marked stick beside it. Aki checks the farther line and does not add a seed. Rosa asks them to look before the tray is smoothed."
      "Aki made a deeper practice hole and checked the farther mark." :after #("deep-choice") :reveal #(#(mark tray)) :pattern "make the deeper hole with ?thing")
    (Beat "deep-finished" "finish-deep" rosa.id
      "Aki returns the dibber directly to Rosa. Pio writes ‘farther mark: deeper hole, no seeds’ on the card. Rosa smooths the tray, so the hole no longer remains. Aki felt the deeper test; the shallow mark has not been tried in soil today."
      "Aki returned the tool and Pio kept a note of the deeper test." :after #("deep-test") :reveal #(#(tool.id rosa.id) #(card pio.id) #(mark gone)) :pattern "finish the deeper test with ?thing"))
  :rooms [street.id] :cast {rosa.id street.id aki.id street.id pio.id street.id}
  :props {tool.id rosa.id tray street.id stick street.id card street.id mark None gone None}
  :local {tray (Entity "feature" "the soil tray" #("tray") "A shallow tray of loose soil without seeds.") stick (Entity "item" "the marked stick" #("stick") "A paper stick with a near and a farther mark.") card (Entity "item" "the depth card" #("card") "A card for the test that was actually done.") gone (Entity "feature" "the smoothed soil" #("smoothed soil") "The practice hole is no longer present.") mark (Entity "feature" "the practice hole" #("hole") "A temporary hole in the loose soil.")}
  :fixtures [tool.id tray stick card mark gone] :open-holders {tray "in"} :aliases {rosa.id #("rosa") aki.id #("aki") pio.id #("pio") tool.id #("dibber")}
  :answers {"which hole was tested" outcome "what was marked first" starting "where is rosa's dibber" (fn [w] (at-item w tool.id)) "where is the depth card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"shallow-finished" #("ask rosa about the dibber" "mark the stick with pio" "ask aki which hole to try" "choose the shallow hole with aki" "make the shallow hole with aki" "finish the shallow test with rosa")
 "deep-finished" #("ask rosa about the dibber" "mark the stick with pio" "ask aki which hole to try" "choose the deeper hole with aki" "make the deeper hole with aki" "finish the deeper test with rosa")})
(setv optional-walkthroughs {"deep-finished" #("ask rosa about the dibber" "mark the stick with pio" "ask rosa who owns the dibber" "ask rosa about the soil" "ask pio about the near mark" "ask pio about the farther mark" "ask rosa about seeds" "ask aki when to stop" "ask pio about the stick" "ask pio about holding the tray" "ask aki what to write" "ask rosa about smoothing" "ask aki whether deeper is better" "ask pio about the time" "ask rosa about returning it" "ask pio about the path" "ask aki what changes" "ask aki which hole to try" "choose the deeper hole with aki" "make the deeper hole with aki" "finish the deeper test with rosa")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
