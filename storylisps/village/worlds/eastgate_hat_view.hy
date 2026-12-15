"Bina's Hat and the Sign"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "gravel-cross") home (village.fact "eastgate-27-gravel-cross") bina (village.fact "bina-gray") nia (village.fact "nia-gray") meg (village.fact "meg-gray") hat (village.fact "bina-gray-rain-hat") board "hat-view-board" sign "hat-view-sign" low "hat-low-brim" raised "hat-raised-brim" step "hat-side-place" raised-note "hat-raised-note" side-note "hat-side-note")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= bina.id (hat.one "owner")))
(assert (= home.id (hat.one "kept-at")))
(assert (hat.allowed? "shift" bina.id))
(assert (in bina.id (nia.targets "parent")))
(assert (in meg.id (nia.targets "parent")))
(defn view-answer [w] (cond (in "finish-raised" w.story) "Bina raised the brim and read the sign from the first place; the card records that choice." (in "finish-side" w.story) "Bina kept the brim low, stepped to the side, and read the sign; the card records that choice." (in "try-side" w.story) "From the side Bina could see the sign while keeping the brim low." (in "try-raised" w.story) "Raising the brim let Bina see the sign from the first place." True "The two ways to see the sign have not yet been tried."))
(defn hat-answer [w] "The rain hat belongs to Bina. She chooses how to wear and adjust it; Nia asks before touching it.")
(defn plan-answer [w] (cond (in "choose-raised" w.story) "Bina chose to raise her brim at the first place." (in "choose-side" w.story) "Bina chose to keep the brim low and use the side place." True "Bina has not chosen which way to read the sign."))
(setv story-type (connected-story "Bina's Hat and the Sign" road.id
 "Outside their home on Gravel Cross, Bina is wearing her rain hat while she and Nia copy a small sign onto a practice card. From the first place Bina's low brim covers part of the sign. Meg suggests trying a brim adjustment and a side place before choosing how to read it."
 "Try both views and let Bina choose how to read the sign."
 {"finish-raised" #("finish-raised" "Bina reads from the first place with the brim raised.") "finish-side" #("finish-side" "Bina reads from the side with the brim low.")}
 #(
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina puts on her own rain hat and points to the small practice sign above the outside board. ‘I can see the lower line, but my brim covers part of the upper one from here,’ she says. Nia wants to copy both lines. Meg suggests Bina could raise the brim briefly or step to the side while keeping it low. Bina says she will adjust her own hat and choose which view feels useful."
 "Bina's low brim covers part of the sign from the first place." :pattern "ask ?thing about the hat" :reveal #(#(hat.id bina.id) #(low hat.id)))
 (Beat "ask-nia" "ask-nia" nia.id
 "Nia can see the whole practice sign from their place. They offer to read it aloud, but Bina wants to see how the two views work before deciding. ‘I can keep the card ready,’ Nia says. Meg asks everyone to stay clear of the public path while they try. Nia agrees to let Bina move her own hat and to write only after Bina has checked what she can see."
 "Nia offers to read, while Bina wants to test two views first." :pattern "ask ?thing about the sign" :after #("ask-bina"))
 (Beat "try-raised" "try-raised" bina.id
 "Bina raises the front of her brim and looks from the first place. She can now see both lines of the practice sign. Nia asks if the hat still feels comfortable; Bina says yes for the short look, but she may prefer the brim lower afterward. She lowers it again before the side test. Meg notes that this trial changed the brim, not the sign."
 "Raising the brim let Bina see both lines from the first place." :pattern "try the raised brim with ?thing" :after #("ask-nia") :reveal #(#(low board) #(raised hat.id)))
 (Beat "try-side" "try-side" bina.id
 "Bina keeps the brim low and steps to the marked side place. From there she can see both lines of the sign without raising it. Nia asks if the side place blocks anyone. Meg checks the space and says the path remains clear. Bina returns to the first place so she can choose between the two tested views. The brim and the sign are as they were before the trials."
 "From the side place Bina saw both lines with the brim low." :pattern "try the side place with ?thing" :after #("try-raised") :reveal #(#(raised board) #(low hat.id)))
 (Beat "ask-choice" "ask-choice" meg.id
 "Meg names the two observations. Raising the brim made the sign visible from the first place. Stepping to the side made it visible with the brim low. Nia asks Bina which she prefers for reading and copying. Bina says she can use either and will decide; the others need not move her hat or the sign for her. Meg offers a small card to record the chosen view."
 "Bina can choose the raised brim or the side place after testing both." :pattern "ask ?thing about the views" :after #("try-side"))
 (Beat "choose-raised" "choose-raised" bina.id
 "Bina chooses the raised brim and adjusts her hat herself. From the first place she reads the two lines aloud while Nia copies them onto the practice card. Meg checks Nia's card against what Bina read, without changing the sign. Bina says she can lower the brim after the short task. Nia places a note on the board saying which view they used."
 "Bina raises the brim and reads both lines for Nia to copy." :pattern "choose the raised brim with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(low board) #(raised hat.id) #(raised-note board)))
 (Beat "choose-side" "choose-side" bina.id
 "Bina chooses the side place and keeps the brim low. She reads the two lines aloud while Nia copies them onto the practice card. Meg checks Nia's card against what Bina read, without changing the sign. Bina says she can return to the first place after the short task. Nia places a note on the board saying which view they used."
 "Bina uses the side place with the brim low and reads both lines for Nia." :pattern "choose the side place with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(bina.id step) #(side-note board)))
 (Beat "finish-raised" "finish-raised" nia.id
 "Nia reads back the copied lines. Bina confirms them from the first place, then lowers her brim as she said she would. The board note records that they used the raised brim for the check. Meg thanks Bina for saying what she could see instead of asking Nia to guess. The sign and Nia's card remain together for another look."
 "The sign was read from the first place with the brim raised, then Bina lowered it." :pattern "finish the raised view with ?thing" :after #("choose-raised") :group "ending" :reveal #(#(raised board) #(low hat.id)))
 (Beat "finish-side" "finish-side" nia.id
 "Nia reads back the copied lines. Bina confirms them from the side place, then returns to the first place as she said she would. The board note records that they used the side view with the brim low. Meg thanks Bina for saying what she could see instead of asking Nia to guess. The sign and Nia's card remain together for another look."
 "The sign was read from the side with the brim low, then Bina returned." :pattern "finish the side view with ?thing" :after #("choose-side") :group "ending" :reveal #(#(bina.id road.id)))
 (Beat "ask-home" "ask-home" meg.id
 "You ask whether there is another hat inside. Meg says the family home is private and the group can solve this with the hat Bina brought outside. Bina owns it and will decide if she wants to move the brim. Nia can help with the practice card without going inside or touching the hat. The two offered views leave the sign where it is."
 "The home stays private and Bina handles her own hat." :pattern "ask ?thing about the home" :after #("ask-bina"))
 (Beat "ask-brim" "ask-brim" bina.id
 "Bina touches the front of her hat and shows where the brim crosses her view of the upper line. Nia asks to lift it for her. ‘Please let me do it,’ Bina says. Nia agrees and points toward the side place instead. Bina thanks them; she wants to compare the two ways before deciding whether to adjust the brim."
 "Bina asks to adjust her own brim and will compare both ways." :pattern "ask ?thing about the brim" :after #("ask-nia"))
 (Beat "ask-side" "ask-side" meg.id
 "Meg points out the marked side place and checks that it is clear of the public walking path. From there the angle to the practice sign changes, while the sign and Bina's hat stay as they are. Nia asks whether the place belongs to the family. Meg says it is simply a clear place for this short test, and they will leave room for others to pass."
 "The side place changes the view while leaving the public path clear." :pattern "ask ?thing about the side place" :after #("ask-nia"))
 (Beat "ask-lines" "ask-lines" nia.id
 "Nia points to the lower line, which Bina can already see, then to the upper line under the edge of the brim. ‘I do not need to copy until you can see both,’ they say. Bina thanks them and asks Meg to keep the sign in its place for the trials. Meg agrees: if the sign moved as well as Bina's view, it would be harder to tell what made the difference."
 "Nia will wait to copy until Bina can see both lines." :pattern "ask ?thing about the lines" :after #("ask-nia"))
 (Beat "ask-first" "ask-first" meg.id
 "Meg points to the first place where Bina is standing. The lower line of the sign is visible from there, while the low brim covers part of the upper line. Nia asks whether Bina should take the hat off. Bina says she wants to keep it on and try the two offered views. Meg agrees that the task is to find a comfortable way for Bina to read, not to decide what she must wear."
 "Bina keeps her hat on while the group tests two ways to read." :pattern "ask ?thing about the first place" :after #("ask-nia"))
 (Beat "ask-comfort" "ask-comfort" bina.id
 "Nia asks whether raising the brim changes how the hat feels. Bina says it is comfortable for a short look but she does not want the others to assume she will keep it that way all day. She lowers the brim for the next trial. Meg says a useful test includes what Bina notices about wearing the hat, not only whether someone else can see the sign."
 "Bina found the raised brim comfortable for a short look and lowers it for the next test." :pattern "ask ?thing about comfort" :after #("try-raised"))
 (Beat "ask-sign" "ask-sign" meg.id
 "Meg points out that the practice sign has not moved between trials. Bina changed one thing at a time: first the brim, then her position after returning the brim to low. Nia asks if that means the side place will work for every sign. ‘Only this view was checked,’ Meg says. ‘Another sign may be higher or farther away, so Bina can decide again.’"
 "Both trials used the same sign; another sign would need its own check." :pattern "ask ?thing about the same sign" :after #("try-side"))
 (Beat "ask-card" "ask-card" nia.id
 "Nia puts a blank card beside the sign. They will copy the two lines only after Bina chooses a view and reads them. Meg asks how another person will know which view they used. Nia offers a second small note saying raised brim or side place. Bina says that note should describe the short task, not claim she must keep her hat in that position afterward."
 "Nia will copy the sign and note the selected view for this short task." :pattern "ask ?thing about the card" :after #("ask-choice"))
 (Beat "ask-return" "ask-return" bina.id
 "Bina says that after reading she can lower the brim again or return from the side place, depending on the plan she chooses. Nia asks if she needs help moving the hat. ‘I can do that,’ Bina says. Meg agrees to keep the path clear while Bina moves back. The group now knows how each plan ends as well as how the sign will be read."
 "Bina will restore her preferred brim or place after the short reading." :pattern "ask ?thing about afterward" :after #("ask-choice"))
 (Beat "ask-deciding" "ask-deciding" nia.id
 "Nia points first to the raised-brim trial, then to the side-place trial. They ask Bina which she would like rather than choosing for her. Bina says both made the lines visible and she wants a moment to decide. Meg waits without moving the hat or the sign. Nia keeps the pencil ready, and Bina can name a choice when she is ready."
 "Nia leaves the choice of tested view to Bina." :pattern "ask ?thing about choosing" :after #("ask-choice"))
 (Beat "ask-difference" "ask-difference" nia.id
 "Nia compares the two trials. In the first Bina changed the brim and stayed in place; in the second she kept the brim low and changed position. Both let her see the sign. Meg asks whether either trial changed the words. Nia shakes their head and points to the same two lines. The group can now choose based on Bina's preference, not on a claim that one sign is different."
 "Both views showed the same sign; the trials changed brim position or viewing place." :pattern "ask ?thing about the difference" :after #("try-side")))
 :rooms [road.id] :cast {bina.id road.id nia.id road.id meg.id road.id} :props {hat.id bina.id board road.id sign board low None raised None step road.id raised-note None side-note None}
 :local {board (Entity "feature" "practice board" #("board") "A board for Nia's card and the view note.") sign (Entity "feature" "practice sign" #("sign") "A small sign with two lines for Bina and Nia to copy.") low (Entity "item" "low brim" #("low brim") "The hat's brim is low.") raised (Entity "item" "raised brim" #("raised brim") "The front of the hat's brim is raised.") step (Entity "feature" "side place" #("side place") "A clear place from which Bina can see the sign with her brim low.") raised-note (Entity "item" "raised view note" #("note") "Bina read from the first place with her brim raised.") side-note (Entity "item" "side view note" #("note") "Bina read from the side place with her brim low.")}
 :fixtures [hat.id board sign low raised step raised-note side-note] :open-holders {board "on" hat.id "on" step "on"} :aliases {bina.id #("bina") nia.id #("nia") meg.id #("meg") hat.id #("hat")}
 :answers {"view" view-answer "hat" hat-answer "plan" plan-answer} :village village))
(setv entry-room road.id anchor-facts #("gravel-cross" "eastgate-27-gravel-cross" "bina-gray" "nia-gray" "meg-gray" "bina-gray-rain-hat") walkthroughs {"finish-raised" #("ask bina about the hat" "ask nia about the sign" "try the raised brim with bina" "try the side place with bina" "ask meg about the views" "choose the raised brim with bina" "finish the raised view with nia") "finish-side" #("ask bina about the hat" "ask nia about the sign" "try the raised brim with bina" "try the side place with bina" "ask meg about the views" "ask nia about the card" "ask bina about afterward" "ask nia about choosing" "choose the side place with bina" "finish the side view with nia")})
(setv optional-walkthroughs {"finish-side" #("ask bina about the hat" "ask meg about the home" "ask nia about the sign" "ask bina about the brim" "ask nia about the lines" "ask meg about the first place" "ask meg about the side place" "try the raised brim with bina" "ask bina about comfort" "try the side place with bina" "ask meg about the same sign" "ask nia about the difference" "ask meg about the views" "ask nia about the card" "ask bina about afterward" "ask nia about choosing" "choose the side place with bina" "finish the side view with nia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
