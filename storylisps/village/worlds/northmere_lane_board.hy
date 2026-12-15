"A Board Beside the Lane"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) lane (village.fact "northmere-lane") mirror (village.fact "mirror-turn") basin (village.fact "basin-edge") elm (village.fact "elm-turn") kim (village.fact "kim-ross") gita (village.fact "gita-sen") celia (village.fact "celia-cruz") board "lane-neighbor-board" sign "lane-neighbor-sign" paved "lane-paved-place" verge "lane-grass-place" base "lane-board-base" block "lane-test-block" paved-note "lane-paved-note" grass-note "lane-grass-note")
(assert (= "paved" (get lane.fields "surface")))
(assert (= "flat" (lane.attribute "slope" "baseline")))
(assert (= "grass" (lane.attribute "verge" "baseline")))
(assert (in mirror.id (lane.targets "joins")))
(assert (in basin.id (lane.targets "joins")))
(assert (in elm.id (lane.targets "joins")))
(assert (in gita.id (kim.targets "neighbor")))
(defn place-answer [w] (cond (= (.get w.positions board) paved) "The invitation board is at the paved side place, with a clear route beside it." (= (.get w.positions board) base) "The invitation board is on the flat base at the grass verge." True "The neighbors have not yet placed the invitation board for the visit."))
(defn test-answer [w] (cond (in "test-grass" w.story) "The test block stood on the paved place; on this grass patch it moved until Kim added the flat base." (in "test-paved" w.story) "The test block stood on the flat paved place; the grass patch has not yet been checked." True "Neither place has been tested with the block."))
(defn meeting-answer [w] (cond (in "finish-paved" w.story) "Kim and Gita chose the paved side place; Celia read the invitation while the path stayed clear." (in "finish-grass" w.story) "Kim and Gita chose the grass verge with the flat base; Celia read the invitation from the path." True "The neighbors have not finished choosing a place for the invitation."))
(setv story-type (connected-story "A Board Beside the Lane" lane.id
 "On Northmere Lane, Kim and Gita want neighbors to see an invitation on a small movable board. The lane is flat and paved with a grass verge. Celia offers to check whether she can read the board while Kim and Gita compare a paved side place with a supported place on the grass."
 "Test both places, choose one the neighbors agree on, and let Celia read the invitation there."
 {"finish-paved" #("finish-paved" "The board stands at the paved side place with the path clear.") "finish-grass" #("finish-grass" "The board stands on a flat base at the grass verge.")}
 #(
 (Beat "ask-kim" "ask-kim" kim.id
 "Kim holds a small board with an invitation for a neighbor visit. ‘Gita and I want it visible for a short time,’ they say. ‘Northmere Lane has a flat paved walk and a grass verge. We can put the board to one side on the paving, or use a flat base on the grass if that makes a better place.’ Gita asks Celia to read it from the path after they choose."
 "Kim offers a paved side place or a supported grass place for the invitation." :pattern "ask ?thing about the board")
 (Beat "ask-gita" "ask-gita" gita.id
 "Gita says she wants the invitation visible without making a person step around it in the middle of the walk. ‘I can help carry the board, but let us check the space before setting it down,’ she says. Kim offers a small block for a test of the ground and a flat base for the grass. Celia agrees to read from the path and say what she can actually see, rather than assume the board is readable from anywhere."
 "Gita wants a visible invitation and a clear path; Celia will check a reader's view." :pattern "ask ?thing about the place" :after #("ask-kim"))
 (Beat "check-path" "check-path" celia.id
 "Celia walks along the paved lane while Kim and Gita hold the board to one side. There is room for her to pass the proposed paved place without moving into the middle of the lane. The grass verge is beside the walk, so the board can instead stand there if it is supported. Kim leaves both places empty until the tests of how each place holds the block are complete."
 "The proposed paved side place leaves a route clear; the grass verge is beside the walk." :pattern "check the path with ?thing" :after #("ask-gita"))
 (Beat "test-paved" "test-paved" kim.id
 "Kim sets the small test block on the proposed paved side place. It stands flat on this part of the level walk. Gita checks the space beside it again and asks Kim not to leave the block in the way. Kim leaves it there for the group to inspect before the grass test. The block is a light example; Celia will still check the actual board after the choice."
 "The block stood on the flat paved side place during this test." :pattern "test the paved place with ?thing" :after #("check-path") :reveal #(#(block paved)))
 (Beat "test-grass" "test-grass" kim.id
 "Kim sets the same block on this patch of grass at the verge. It rocks on the uneven surface. Gita offers the flat base, and Kim puts it beneath the block; now the block stands on the base. Celia asks whether every patch of grass would behave the same way. Kim says they have tested only this patch. The base remains at the grass place for the possible board test."
 "The block moved on this grass patch and stood when Kim used the flat base." :pattern "test the grass place with ?thing" :after #("test-paved") :reveal #(#(base verge) #(block base)))
 (Beat "ask-choice" "ask-choice" gita.id
 "Gita compares the options. The paved place is flat without the base, but the group must keep the walking route beside it clear. The grass place uses the base to support the board and leaves the paved walk open. Kim says both worked with the block; the actual board still needs checking. Celia will read it from the walk after they choose."
 "The paved place needs a clear route; the grass place needs the flat base." :pattern "ask ?thing about the two places" :after #("test-grass"))
 (Beat "choose-paved" "choose-paved" kim.id
 "Kim and Gita choose the paved side place. Together they set the invitation board there, leaving the walking route beside it clear. Kim removes the test block and leaves the grass base unused. Gita checks the board stands flat, and Celia walks past without moving it. The note says the board is on the paved side and should stay out of the route."
 "The neighbors set the board on the paved side and leave a clear route." :pattern "choose the paved place with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(board paved) #(block lane.id) #(paved-note lane.id)))
 (Beat "choose-grass" "choose-grass" kim.id
 "Kim and Gita choose the grass verge. Kim removes the test block, and together they set the invitation board on the flat base at the tested patch. Gita checks it stands without rocking. Celia walks on the paving beside it, which remains open. The note says the board uses the base on this grass patch and should be checked if moved."
 "The neighbors set the board on the flat base at the grass verge." :pattern "choose the grass place with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(board base) #(block lane.id) #(grass-note lane.id)))
 (Beat "finish-paved" "finish-paved" celia.id
 "Celia reads the invitation from the paved side place and walks past on the clear route. She tells Kim and Gita the board is readable from where she stood; she does not claim it can be read from every direction. Kim checks the board is still flat, and Gita leaves the note beside it. The neighbors know both the chosen place and what needs to remain clear during the visit."
 "Celia read the invitation at the paved side place and the route remained clear." :pattern "finish the paved board with ?thing" :after #("choose-paved") :group "ending")
 (Beat "finish-grass" "finish-grass" celia.id
 "Celia reads the invitation from the walk beside the grass verge. She tells Kim and Gita the board is readable from where she stood; she does not claim it can be read from every direction. Kim checks the board remains on the flat base, and Gita leaves the note beside it. The neighbors know the base matters at this patch and will check again if the board moves."
 "Celia read the invitation at the supported grass place while the paved walk stayed open." :pattern "finish the grass board with ?thing" :after #("choose-grass") :group "ending")
 (Beat "ask-joins" "ask-joins" kim.id
 "Kim names the three roads that join Northmere Lane: Mirror Turn, Basin Edge, and Elm Turn. Gita says the invitation is for a gathering on this lane, not a direction to a house on any of those roads. Celia agrees to read the place and time on the sign rather than infer them from the nearest junction. The group stays beside the lane while discussing the board."
 "Northmere Lane joins three named roads; the invitation gives its own place and time." :pattern "ask ?thing about the nearby roads" :after #("ask-kim"))
 (Beat "ask-invitation" "ask-invitation" gita.id
 "Gita shows Celia the invitation: a neighbor visit on Northmere Lane later today. She asks Celia to read the words after the board is placed, not just say she sees a board. Celia agrees to report where she stood. Kim says the sign can be moved if the first chosen place is not readable or blocks a route; nobody needs to claim a good view before the test."
 "Celia will read the actual invitation after the board is placed." :pattern "ask ?thing about the invitation" :after #("ask-gita"))
 (Beat "ask-block" "ask-block" kim.id
 "Kim shows the small flat block. It lets them compare how the two surfaces support one object without dropping the invitation board. Gita asks whether the block standing proves the board will stand too. Kim says no; the board is a different shape and must be checked after it is placed. Celia agrees to look at both the board and the route beside it."
 "The block is a first comparison; the actual board needs its own check." :pattern "ask ?thing about the block" :after #("check-path"))
 (Beat "ask-sign" "ask-sign" celia.id
 "Celia reads the invitation while Kim holds the board. It names a neighbor visit on Northmere Lane later today. Gita asks whether Celia can still read it after the board is put in either place. Celia says she will read it again from the walk after the group chooses. The first reading tells them what the card says; it does not prove that a later position will be visible."
 "Celia reads the invitation now and will read it again after placement." :pattern "ask ?thing about reading the sign" :after #("check-path"))
 (Beat "ask-flat" "ask-flat" kim.id
 "Kim points to the paved walk and says this part of Northmere Lane is flat. The group can put the board to one side without making the grass do the same job. Gita checks that a person can still pass on the walk. Celia offers to repeat the pass with the actual board in place if the group chooses that option. Kim agrees that the block alone is not the final test."
 "The paved place uses the flat lane surface and still needs a route check with the board." :pattern "ask ?thing about the paving" :after #("test-paved"))
 (Beat "ask-grass" "ask-grass" gita.id
 "Gita points to this patch of grass beside the walk. The block moved when Kim set it directly on the patch, then stood on the separate flat base. ‘We do not know how another patch would hold it,’ she says. Kim agrees to check the actual board on the base if they choose this place, and to repeat the check if they move it later."
 "Only this grass patch was tested; the actual board needs a check on the base." :pattern "ask ?thing about the grass" :after #("test-grass"))
 (Beat "ask-reader" "ask-reader" celia.id
 "Celia explains where she will read: from the paved walk beside the chosen board, without moving the board to face herself. Kim asks her to say if the writing is hidden or too far away. Celia agrees to report only the view she actually tries. Gita says the neighbors can change the arrangement if that check fails instead of leaving an invitation no one can read."
 "Celia will check the actual invitation from the walk after placement." :pattern "ask ?thing about the reader" :after #("ask-choice"))
 (Beat "ask-base" "ask-base" gita.id
 "Gita lifts the flat base after Kim's grass test and shows how it supports the block on this patch. It is a separate item, not part of the lane. Kim asks her to put it back in the same place if they choose the grass. Celia says a later move to another patch would need another check. The base is not needed for the paved-place plan."
 "The separate base steadied the block on this tested grass patch." :pattern "ask ?thing about the base" :after #("test-grass")))
 :rooms [lane.id] :cast {kim.id lane.id gita.id lane.id celia.id lane.id} :props {board kim.id sign board paved lane.id verge lane.id base lane.id block kim.id paved-note None grass-note None}
 :local {board (Entity "feature" "invitation board" #("board") "A movable board for the neighbor visit invitation.") sign (Entity "item" "neighbor invitation" #("invitation") "An invitation to a neighbor visit on Northmere Lane later today.") paved (Entity "feature" "paved side place" #("paved place") "A flat place to one side of the paved walk, with a clear route beside it.") verge (Entity "feature" "grass verge place" #("grass place") "The tested grass patch beside Northmere Lane.") base (Entity "feature" "flat board base" #("base") "A separate flat base that steadied the test block on this grass patch.") block (Entity "item" "test block" #("block") "A small flat block used to compare the two places.") paved-note (Entity "item" "paved place note" #("note") "The board is on the paved side; keep the walking route beside it clear.") grass-note (Entity "item" "grass place note" #("note") "The board uses the flat base at this grass patch; check again if it moves.")}
 :fixtures [board sign paved verge base block paved-note grass-note] :open-holders {board "on" paved "on" verge "on" base "on"} :aliases {kim.id #("kim") gita.id #("gita") celia.id #("celia")}
 :answers {"place" place-answer "test" test-answer "meeting" meeting-answer} :village village))
(setv entry-room lane.id anchor-facts #("northmere-lane" "mirror-turn" "basin-edge" "elm-turn" "kim-ross" "gita-sen" "celia-cruz") walkthroughs {"finish-paved" #("ask kim about the board" "ask gita about the place" "check the path with celia" "test the paved place with kim" "test the grass place with kim" "ask gita about the two places" "choose the paved place with kim" "finish the paved board with celia") "finish-grass" #("ask kim about the board" "ask gita about the place" "check the path with celia" "test the paved place with kim" "test the grass place with kim" "ask gita about the two places" "ask celia about the reader" "choose the grass place with kim" "finish the grass board with celia")})
(setv optional-walkthroughs {"finish-grass" #("ask kim about the board" "ask kim about the nearby roads" "ask gita about the place" "ask gita about the invitation" "check the path with celia" "ask kim about the block" "ask celia about reading the sign" "test the paved place with kim" "ask kim about the paving" "test the grass place with kim" "ask gita about the grass" "ask gita about the base" "ask gita about the two places" "ask celia about the reader" "choose the grass place with kim" "finish the grass board with celia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
