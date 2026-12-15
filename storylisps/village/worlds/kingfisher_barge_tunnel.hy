"Barge's Open Way"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "kingfisher-way") home (village.fact "kingfisher-21-kingfisher-way") barge (village.fact "kingfisher-barge") basket (village.fact "kingfisher-barge-hay-basket") beni (village.fact "beni-saab") fia (village.fact "fia-saab") rami (village.fact "rami-saab") hutch "barge-open-hutch" tunnel "barge-open-tunnel" mat "barge-open-mat" panel "barge-open-panel" board "barge-open-board" card-open "barge-open-card" card-pause "barge-pause-card" sign-place "barge-panel-place")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= "rabbit" (get barge.fields "species")))
(assert (= beni.id (barge.one "owner")))
(assert (= home.id (barge.one "home")))
(assert (= beni.id (basket.one "owner")))
(assert (= barge.id (basket.one "used-with")))
(assert (basket.allowed? "shift" beni.id))
(assert (in fia.id (beni.targets "child")))
(assert (in rami.id (beni.targets "child")))
(assert (= "dash" (barge.attribute "play" "baseline")))
(defn plan-answer [w] (cond (in "finish-open" w.story) "Beni left the tunnel open; Barge crossed to the mat and returned to the hutch." (in "finish-pause" w.story) "Beni paused the tunnel game with the panel beside the tunnel; Barge stayed in the hutch." True "The family has not chosen whether to open the tunnel game."))
(defn space-answer [w] (cond (in "check-space" w.story) "The tunnel has a clear way to the mat and a clear return to the hutch; the hay basket stays out of that way." True "The tunnel and return space have not yet been checked."))
(defn owner-answer [w] "Barge is Beni's rabbit. Beni handles the hay basket and does not ask visitors to enter the family home.")
(setv story-type (connected-story "Barge's Open Way" road.id
 "At the open doorway on Kingfisher Way, Beni and the children are setting up a short tunnel game for Barge. The rabbit likes to dash, and Fia wants to make sure the way back to the hutch is clear before Rami invites Barge to play."
 "Check the way through and back, then choose to open the game or pause it."
 {"finish-open" #("finish-open" "Barge uses the open tunnel and returns to the hutch.") "finish-pause" #("finish-pause" "The family pauses the tunnel game while Barge stays in the hutch.")}
 #(
 (Beat "ask-beni" "ask-beni" beni.id
 "Beni welcomes you to the open doorway, where Barge's hutch is visible. ‘Barge likes a dash through the tunnel,’ he says. ‘I want to check that there is room to go through and return, not just room to start.’ Fia points to a mat beside the tunnel. Rami wants to invite Barge to play, but agrees to wait until the family has checked the space. Beni handles Barge's hay basket himself."
 "Beni will check both the tunnel and the return way before inviting Barge." :pattern "ask ?thing about barge")
 (Beat "ask-fia" "ask-fia" fia.id
 "Fia points to the tunnel opening near the hutch and then to the mat at its other end. ‘Barge needs somewhere clear to arrive,’ she says. ‘And if the rabbit wants to go back, the way must still be open.’ Beni agrees that nobody should stand across the exit or reach into the tunnel. Rami says he can watch from beside Fia rather than wait at the far opening."
 "Fia wants a clear arrival place and an open way back to the hutch." :pattern "ask ?thing about the tunnel" :after #("ask-beni"))
 (Beat "check-space" "check-space" beni.id
 "Beni checks the tunnel, the mat, and the way back to the hutch. He moves the hay basket away from the return path and leaves it within his reach. Fia stands to one side and Rami joins her; neither blocks an opening. Barge remains in the hutch during the check. Beni points out that a clear path offers the rabbit a choice, but does not promise which way Barge will move."
 "The tunnel and return are clear; Beni moves the hay basket away from the way." :pattern "check the way with ?thing" :after #("ask-fia") :reveal #(#(basket.id beni.id)))
 (Beat "ask-rami" "ask-rami" rami.id
 "Rami says he would like to see Barge dash, but he can also wait. Beni offers a choice: open the tunnel for a short game and watch whether Barge uses it, or set the panel beside it as a sign that the game is paused while Barge rests. ‘We will not close Barge into the tunnel,’ Beni says. Fia asks him to describe what Barge actually does rather than announce the result in advance."
 "Rami can invite a short game or agree to pause while Barge rests." :pattern "ask ?thing about playing" :after #("check-space"))
 (Beat "choose-open" "choose-open" beni.id
 "The family chooses a short open game. Beni leaves both tunnel openings clear and places the panel away from the path. Barge comes out of the hutch, makes a dash through the tunnel, and pauses on the mat. Fia stays to one side and watches the return opening. Rami says he will not call again while Barge decides what to do next. The rabbit is on the mat, with a clear way back."
 "Barge crosses the open tunnel to the mat; the return remains clear." :pattern "open the tunnel game with ?thing" :after #("ask-rami") :group "choice" :reveal #(#(panel board) #(barge.id mat) #(card-open board)))
 (Beat "choose-pause" "choose-pause" beni.id
 "The family chooses to pause the game. Beni sets the panel beside the tunnel as a sign for the people, not across either opening. Barge stays in the hutch. Rami puts his hands down and says he can try another time. Fia checks that the mat and return remain clear even though nobody is inviting a dash. Beni leaves a note on the board saying the game is paused."
 "The panel marks a pause beside the open tunnel; Barge stays in the hutch." :pattern "pause the tunnel game with ?thing" :after #("ask-rami") :group "choice" :reveal #(#(panel sign-place) #(card-pause board)))
 (Beat "finish-open" "finish-open" fia.id
 "Fia watches as Barge turns on the mat, goes back through the tunnel, and settles in the hutch. Beni returns the hay basket to its place away from the opening. Rami says he saw both the dash and the return because nobody stood across the way. The note records that Barge used the tunnel today; it does not promise that the rabbit will choose the same path next time."
 "Barge returned to the hutch after the open tunnel game." :pattern "finish the open game with ?thing" :after #("choose-open") :group "ending" :reveal #(#(barge.id hutch) #(basket.id hutch)))
 (Beat "finish-pause" "finish-pause" fia.id
 "Fia sees Barge remain in the hutch while the family leaves the tunnel game paused. Beni returns the hay basket to its place away from the opening. Rami reads the note and says the panel is a message to the people, not a door shut on Barge. The mat remains clear, and the family can decide together another time whether to invite a dash."
 "Barge stayed in the hutch while the family paused the tunnel game." :pattern "finish the paused game with ?thing" :after #("choose-pause") :group "ending" :reveal #(#(basket.id hutch)))
 (Beat "ask-home" "ask-home" beni.id
 "You ask whether you should go inside to move the basket. Beni says this is the family home and invites you only to the doorway view. He owns Barge and the hay basket and will move it himself. Fia can point out the clear space from here, and Rami can stand beside her. The visitor does not need to enter or handle the basket to take part in the decision."
 "Beni handles Barge's basket while keeping the family home private." :pattern "ask ?thing about the doorway" :after #("ask-beni"))
 (Beat "ask-exit" "ask-exit" fia.id
 "Fia points to the far end of the tunnel and asks Rami where he will stand. He chooses a place beside her, not directly in front of the opening. Beni checks that the mat has room for Barge to stop or turn. Fia says the same way should remain clear even if the rabbit runs through faster than expected. Rami agrees to keep his hands away from the opening."
 "Fia and Rami stand to the side, leaving the tunnel exit and mat clear." :pattern "ask ?thing about the exit" :after #("ask-fia"))
 (Beat "ask-basket" "ask-basket" beni.id
 "Beni points to Barge's hay basket. It belongs to him and is normally kept at the family home for Barge. He can move it out of the return way and put it back afterward. Fia asks whether she should carry it. Beni says he will do that part himself. The basket's place matters to the space check, but the family is not guessing how much hay Barge will need later."
 "Beni moves his own hay basket away from the return way and will put it back." :pattern "ask ?thing about the basket" :after #("ask-fia"))
 (Beat "ask-rabbit" "ask-rabbit" beni.id
 "Beni says Barge is his rabbit and likes to dash through a tunnel. The rabbit is resting in the hutch now. Fia asks whether Barge has to play a game it likes whenever it is offered. ‘No,’ Beni says. ‘We can make the space ready and watch, but Barge decides whether to come out.’ Rami agrees that waiting is part of the game, not a failure to make the rabbit move."
 "Beni prepares a choice for Barge without requiring the rabbit to play." :pattern "ask ?thing about the rabbit" :after #("ask-beni"))
 (Beat "ask-arrival" "ask-arrival" fia.id
 "Fia traces the way from the hutch through the tunnel to the mat. She asks Beni to leave enough room beyond the opening for Barge to stop without meeting a person's hands or feet. Beni checks the mat and asks Rami to stand beside Fia. Rami moves to that place and says he can still see the tunnel. The family will also check the return before offering the game."
 "The mat gives Barge room to arrive while the people stand aside." :pattern "ask ?thing about the mat" :after #("ask-fia"))
 (Beat "ask-return-way" "ask-return-way" beni.id
 "Beni shows the path back from the mat through the tunnel to the hutch. The hay basket is near that way, so he plans to move it before the game. Fia asks whether they will put it back afterward. Beni says yes, away from the opening. A clear return gives Barge a way to leave the game without waiting for someone to carry or call the rabbit."
 "Beni will clear the return and later replace the basket away from the opening." :pattern "ask ?thing about the return way" :after #("ask-fia"))
 (Beat "ask-wait" "ask-wait" rami.id
 "Rami asks how long he must wait if Barge does not come out. Beni says there is no count that makes the rabbit ready. They can pause the game, leave the way clear, and try another time. Fia says she can watch without calling into the tunnel. Rami agrees that a short open game is an invitation and that the family can stop if Barge stays in the hutch."
 "The family can pause without requiring Barge to leave the hutch." :pattern "ask ?thing about waiting" :after #("check-space"))
 (Beat "ask-mat" "ask-mat" beni.id
 "Beni checks the mat with Fia. It is beside the tunnel and has room for Barge to pause or turn. Rami asks if he should pick the rabbit up from there. Beni says no; the return path lets Barge go back by itself. The family will watch without reaching across the opening. They can still decide not to invite a dash today."
 "The mat offers a place to pause and a clear return without being picked up." :pattern "ask ?thing about the arrival place" :after #("check-space"))
 (Beat "ask-note" "ask-note" fia.id
 "Fia asks what the note will say after the choice. Beni says an open-game note can report whether Barge used the tunnel today; a pause note can say the panel is beside the tunnel and the game has stopped. Neither note will promise what Barge will choose tomorrow. Rami asks to read it before leaving. Fia agrees to keep it on the board, where the family can check it."
 "The note will report today's choice and observation without predicting another day." :pattern "ask ?thing about the note" :after #("ask-rami"))
 (Beat "ask-choice" "ask-choice" rami.id
 "Rami compares the plans aloud. An open game lets Barge decide whether to come through; the people stay aside and watch the return. A pause leaves Barge resting while the panel tells the family not to invite the dash yet. Fia says both plans keep the openings clear. Beni agrees and asks Rami to leave the decision open until everyone has heard both."
 "Both plans keep the tunnel openings and return way clear." :pattern "ask ?thing about the plans" :after #("ask-rami"))
 (Beat "ask-panel" "ask-panel" rami.id
 "Rami holds the small panel beside the board and asks whether it should cover the tunnel. Beni says no: the panel is a message to the people that the game is paused, not a way to shut Barge in. Rami places it beside the tunnel to practice and then returns it to the board. Fia checks both openings remain clear. The family has not yet chosen whether to use the pause."
 "The pause panel sits beside the tunnel and does not close an opening." :pattern "ask ?thing about the panel" :after #("check-space")))
 :rooms [road.id] :cast {beni.id road.id fia.id road.id rami.id road.id barge.id hutch} :props {basket.id hutch hutch road.id tunnel hutch mat hutch panel board board road.id card-open None card-pause None sign-place hutch}
 :local {sign-place (Entity "feature" "panel place" #("panel place") "A place beside the tunnel for the pause panel, away from both openings.") hutch (Entity "feature" "Barge's hutch" #("hutch") "The hutch visible from the offered doorway view.") tunnel (Entity "feature" "Barge's tunnel" #("tunnel") "An open tunnel between the hutch and the mat.") mat (Entity "feature" "tunnel mat" #("mat") "A clear place where Barge can pause or turn after the tunnel.") panel (Entity "item" "pause panel" #("panel") "A sign for the people; it does not close the tunnel.") board (Entity "feature" "game board" #("board") "A board for the panel and the chosen game note.") card-open (Entity "item" "open game note" #("note") "Barge used the open tunnel today; the return way stayed clear.") card-pause (Entity "item" "paused game note" #("note") "The family paused the game; the panel stays beside the tunnel, not across it.")}
 :fixtures [basket.id hutch tunnel mat panel board card-open card-pause sign-place] :open-holders {hutch "in" tunnel "in" mat "on" board "on" sign-place "on"} :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami") barge.id #("barge")}
 :answers {"plan" plan-answer "space" space-answer "owner" owner-answer} :village village))
(setv entry-room road.id anchor-facts #("kingfisher-way" "kingfisher-21-kingfisher-way" "kingfisher-barge" "kingfisher-barge-hay-basket" "beni-saab" "fia-saab" "rami-saab") walkthroughs {"finish-open" #("ask beni about barge" "ask fia about the tunnel" "check the way with beni" "ask rami about playing" "open the tunnel game with beni" "finish the open game with fia") "finish-pause" #("ask beni about barge" "ask fia about the tunnel" "check the way with beni" "ask rami about playing" "ask fia about the note" "ask rami about the plans" "pause the tunnel game with beni" "finish the paused game with fia")})
(setv optional-walkthroughs {"finish-pause" #("ask beni about barge" "ask beni about the doorway" "ask beni about the rabbit" "ask fia about the tunnel" "ask fia about the exit" "ask fia about the mat" "ask beni about the return way" "ask beni about the basket" "check the way with beni" "ask rami about the panel" "ask rami about waiting" "ask beni about the arrival place" "ask rami about playing" "ask fia about the note" "ask rami about the plans" "pause the tunnel game with beni" "finish the paused game with fia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
