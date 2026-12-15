"A shelter gives people and papers somewhere to wait."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) shelter (v.fact "elm-turn-shelter") bench (v.fact "elm-turn-shelter-corner-bench") lise (v.fact "lise-clay") rin (v.fact "rin-dan") tao (v.fact "tao-park") moss (v.fact "moss-dan") street (v.one shelter.id "street") box "rain-story-box" papers "rain-story-pages" seat "rain-seat-card" mark "rain-wait-mark" cover "rain-cover" note "rain-plan-note" check-card "rain-check-card")
(assert (= (get shelter.fields "access") "public"))
(assert (= (get bench.fields "access") "public"))
(assert (shelter.allowed? "manage" lise.id))
(assert (in moss.id (rin.targets "parent")))
(setv spare-sleeve "lise-rain-sleeve")
(setv entry-room street.id anchor-facts #("elm-turn-shelter" "elm-turn-shelter-corner-bench" "lise-clay" "rin-dan" "tao-park" "moss-dan"))
(defn result [w] (cond (in "seat-end" w.story) "Rin sat at the sheltered bench. Tao kept the pages in the covered box, and their reading will begin after the rain." (in "read-end" w.story) "Tao put the pages on the sheltered bench and read while Rin stood at the waiting mark with Moss." True "The group has not yet decided how to use the sheltered bench."))
(defn plan [w] (cond (in "seat-choice" w.story) "Rin has the bench; Tao must put the pages in the box and wait to read." (in "read-choice" w.story) "Tao has the bench for the pages; Rin will stand with Moss for one short reading." (in "heard-rin" w.story) "Rin wants a place to rest, while Tao wants to read before going home." True "The group has not yet heard what Rin needs."))
(setv story-type (connected-story "A Place Until the Rain Stops" street.id
 "At Elm Turn Shelter, a short rain makes one dry bench useful to more than one person. Rin wants to sit with Moss; Tao has pages for a reading and wants to begin before going home. Lise manages the shelter and asks them to agree on a use for the bench. The pages have a box, and there is room to stand with Moss, but neither answer gives everyone the first thing they wanted."
 "Hear Rin and Tao, choose a use for the dry bench, and help carry out the plan."
 {"seat-end" #("rest-first" "Rin rested and the reading waited.") "read-end" #("read-first" "Tao read while Rin stood with Moss.")}
 #((Beat "heard" "ask-rain" lise.id
 "Rain reaches Elm Turn as Lise opens the public shelter. Tao holds a few story pages under a coat. Rin stands beside Moss and looks at the dry corner bench. Lise says everyone may come in and asks them to talk before setting anything on the bench."
 "Lise opened the public shelter." :reveal #(#(lise.id shelter.id) #(rin.id shelter.id) #(moss.id shelter.id) #(tao.id shelter.id) #(box shelter.id) #(papers tao.id) #(cover shelter.id)) :pattern "ask ?thing about the rain")
 (Beat "heard-rin" "ask-rin" rin.id
 "Inside, Rin says, 'I want to sit down with Moss. My feet are tired.' Moss says there is room for them both if the pages are kept off the bench. Tao says he wants the pages dry and would like to read now. Lise listens to both before offering a plan."
 "Rin asked for a place to rest." :after #("heard") :pattern "ask ?thing what she needs")
 (Beat "heard-tao" "ask-tao" tao.id
 "Tao says he has to leave after the rain and had hoped to read his short story here. He can put the pages in a covered box and wait, or spread them on the dry bench for one reading. Rin can stand with Moss for that short time if she agrees. Lise asks Rin, and Rin says either plan is possible, but sitting would feel better."
 "Tao explained why the pages and the bench matter." :after #("heard-rin") :pattern "ask ?thing about the pages")
 (Beat "seat-choice" "choose-seat" rin.id
 "Rin chooses the seat. Moss sits beside her, and Lise puts a small seat card on the bench so Tao knows it is in use. Tao says, 'I am disappointed to wait, but I can keep the pages in the box.' He does not put them on the bench."
 "Rin chose to sit with Moss." :after #("heard-tao") :group "bench-plan" :reveal #(#(rin.id bench.id) #(moss.id bench.id) #(seat bench.id)) :pattern "offer the bench to ?thing")
 (Beat "box-pages" "box-pages" tao.id
 "Tao puts the pages in the box and closes the cover over them. Lise sets the box on a dry place beside the shelter wall. 'They can wait here with us,' she says. Tao checks that no page is caught under the cover; the reading is still to come."
 "Tao put the pages away dry." :after #("seat-choice") :reveal #(#(papers box) #(cover box)) :pattern "put the pages away with ?thing")
 (Beat "check-box" "check-box" tao.id
 "Tao opens the cover just enough to check the pages, then closes it again. 'The last page is inside too,' he tells Rin. Rin asks if the story will still be there another day. Tao says yes, and Lise puts a small card on the box to show that its pages belong together. The card stays separate from Rin's seat card."
 "Tao checked his pages and marked the closed box." :after #("box-pages") :reveal #(#(check-card box)) :pattern "check the closed box with ?thing")
 (Beat "lend-sleeve" "pass-spare-rain-sleeve" lise.id
 "Lise checks that the pages are flat and dry inside Tao's box. Then she takes a separate folded sleeve from beside the box. Its flap lies over the opening so drops can run off the outside. ‘The box stays here. You can take this spare sleeve along Northmere Lane if someone has a loose paper to carry,’ she says. ‘Try it on a scrap first. It does little good if the paper does not fit.’ She hands you the sleeve and leaves Tao's cover closed."
 "Lise gave you a separate folded rain sleeve after Tao checked his dry pages."
 :after #("check-box") :reveal #(#(spare-sleeve "pack")) :pattern "ask ?thing for the spare sleeve")
 (Beat "seat-end" "finish-seat" lise.id
 "Rin rests beside Moss. Tao keeps his pages dry in the covered box and agrees to read another time if the rain lasts until he must leave. Lise writes that plan on a note beside the box. The bench is occupied, and no one says Tao has already read."
 "Rin rested while the pages waited in their box." :after #("box-pages") :reveal #(#(note box)) :pattern "finish the waiting plan with ?thing")
 (Beat "read-choice" "choose-seat" tao.id
 "Rin tells Tao she can stand for one short reading if Moss stays beside her. Tao thanks her and sets the pages on the dry bench; Rin and Moss move to a clear mark in the shelter. Lise says they can stop if Rin needs the seat."
 "Tao has the bench for one reading; Rin stands with Moss." :after #("heard-tao") :group "bench-plan" :reveal #(#(papers bench.id) #(mark shelter.id) #(rin.id mark) #(moss.id mark)) :pattern "offer the bench to ?thing")
 (Beat "read-pages" "read-pages" tao.id
 "Tao reads one short story from the pages on the bench. He watches Rin and leaves a pause between pages. Rin points to a part she likes and says she can stay for the end. Moss stays beside her. The group does not add a second story to her offer."
 "Tao read the one story Rin agreed to wait for." :after #("read-choice") :pattern "read the short story with ?thing")
 (Beat "check-rin" "check-rin" moss.id
 "Moss asks Rin whether she still wants to stand for this one story. Rin says yes and points to the last page. Tao puts a small card beside it so they can all see where the reading will stop. 'After this page, the bench is yours,' Tao says. Rin nods; the card does not ask her to wait for another story."
 "Rin agreed to the last page and Tao marked it." :after #("read-choice") :reveal #(#(check-card bench.id)) :pattern "check the last page with ?thing")
 (Beat "read-end" "finish-read" lise.id
 "The story is finished. Tao gathers the pages, and Rin takes the now clear bench with Moss. Lise writes that one short reading was agreed, then Rin could sit. Tao thanks Rin for waiting; Rin says she liked the story but is glad to rest now."
 "Tao read once and Rin then sat with Moss." :after #("read-pages") :reveal #(#(papers tao.id) #(rin.id bench.id) #(moss.id bench.id) #(note bench.id)) :pattern "finish the reading plan with ?thing")
 (Beat "detail-bench" "detail-bench" lise.id
  "Lise says the corner bench is part of the public shelter. People can sit there, and a page can be placed there, but in this little corner there is not enough dry space for both uses together. She will not decide for Rin or Tao. She asks them to say what would help before anyone puts the pages down."
  "The group discussed bench." :after #("heard-tao") :pattern "ask ?thing about the bench")
 (Beat "detail-box" "detail-box" tao.id
  "Tao shows a box with room for his story pages. The cover keeps the pages together while the rain passes. He cannot read the pages while they are closed inside. 'I could wait,' he says, 'though I was looking forward to reading now.' Lise puts the box where he can reach it."
  "The group discussed box." :after #("heard-tao") :pattern "ask ?thing about the box")
 (Beat "detail-rest" "detail-rest" rin.id
  "Rin says she has been walking with Moss and wants to sit. She can stand for one short reading if Moss stays with her, but she does not want to agree to a long wait. Moss says Rin can tell them if she needs the bench sooner. Tao hears her and offers to read only one story."
  "The group discussed rest." :after #("heard-tao") :pattern "ask ?thing about resting")
 (Beat "detail-story" "detail-story" tao.id
  "Tao opens the first page while holding the others close. He says the story has a beginning, a turn in the middle, and an end; he brought it because he wanted to share it with Rin. He does not want the pages wet, and he does not want Rin to stand longer than she offered."
  "The group discussed story." :after #("heard-tao") :pattern "ask ?thing about the story")
 (Beat "detail-rain" "detail-rain" lise.id
  "Lise looks out at the rain. She cannot say exactly when it will stop. The shelter is open to the group, and the place under its roof is dry. She asks them to make a plan that works even if the rain lasts longer than they hope, with room to change it if someone needs to."
  "The group discussed rain." :after #("heard-tao") :pattern "ask ?thing about waiting here")
 (Beat "detail-moss" "detail-moss" moss.id
  "Moss says, 'I can stand with Rin for the short reading if she wants to do that. If she chooses the bench instead, I can sit beside her.' Moss does not answer for Rin. Rin says she wants to hear both plans before choosing, and Tao agrees to wait for her answer."
  "The group discussed moss." :after #("heard-tao") :pattern "ask ?thing about standing")
 (Beat "detail-first" "detail-first" rin.id
  "Rin says she likes hearing Tao read and does not want him to feel he did wrong by asking. But the bench is a real need, not a way to stop the story. Tao says waiting is not his first choice either. They both look at Lise for help making the two plans clear."
  "The group discussed first." :after #("heard-tao") :pattern "ask ?thing about going first")
 (Beat "detail-leave" "detail-leave" tao.id
  "Tao says he must go home after the rain, so waiting may mean reading the story on another day. He can carry the closed box with him if that happens. Rin says she does want to hear it, even if it has to be later. Tao thanks her and keeps the pages together."
  "The group discussed leave." :after #("heard-tao") :pattern "ask ?thing about leaving")
 (Beat "detail-change" "detail-change" lise.id
  "Lise says an agreement to one short reading is not an agreement to stand for as long as anyone likes. Rin can ask to stop and sit. Tao can close the pages and continue another time. If Rin takes the bench first, the group can ask again after she has rested."
  "The group discussed change." :after #("heard-tao") :pattern "ask ?thing about changing the plan")
 (Beat "detail-dry" "detail-dry" tao.id
  "Tao shows how the pages fit flat inside the box and how the cover lies over the opening. Lise points to a dry place beside the wall, away from the edge of the shelter. Tao says he will check for a page caught under the cover before letting the box wait there."
  "The group discussed dry." :after #("heard-tao") :pattern "ask ?thing how to keep the pages dry")
 (Beat "detail-mark" "detail-mark" moss.id
  "Moss points to a clear place where two people can stand under the shelter roof. It leaves a way in and out beside the bench. Rin walks over to look, then returns to hear the rest of the plan. Moss says the mark is only a place to wait, not a promise that Rin must stand there."
  "The group discussed mark." :after #("heard-tao") :pattern "ask ?thing about the waiting place")
 (Beat "detail-later" "detail-later" rin.id
  "Rin says a later reading would still count as hearing Tao's story. Tao says he would miss reading it today, but he can keep it in the box. Lise suggests writing down whichever plan they choose so the group can remember what was agreed instead of guessing later."
  "The group discussed later." :after #("heard-tao") :pattern "ask ?thing about another day")
 ) :rooms [street.id shelter.id] :cast {lise.id street.id rin.id street.id tao.id street.id moss.id street.id}
 :props {bench.id shelter.id box None papers None cover None seat None mark None note None check-card None spare-sleeve None}
 :local {spare-sleeve (Entity "item" "Lise's rain sleeve" #("rain sleeve" "spare sleeve") "A flat sleeve with a flap that folds over its opening. Lise offered it for another paper on Northmere Lane.")
         check-card (Entity "item" "the small check card" #("check card") "A separate card used to mark the checked pages or the last page.") bench.id (Entity "feature" "the corner bench" #("bench") "The public shelter bench has room for Rin and Moss or Tao’s pages.") box (Entity "feature" "the covered page box" #("box") "A box for Tao's story pages.") papers (Entity "item" "Tao's story pages" #("story pages" "pages") "Pages Tao brought for one short reading.") cover (Entity "item" "the box cover" #("cover") "A cover for the story page box.") seat (Entity "item" "the seat card" #("seat card") "A card showing that Rin and Moss are using the bench.") mark (Entity "feature" "the clear waiting mark" #("waiting mark") "A clear place under the shelter roof.") note (Entity "item" "the shelter plan note" #("plan note") "Lise wrote the agreed plan on this note.")}
 :fixtures [bench.id box papers cover seat mark note check-card] :open-holders {bench.id "on" box "in" mark "on"} :aliases {lise.id #("lise") rin.id #("rin") tao.id #("tao") moss.id #("moss")}
 :answers {"what happened in the shelter" result "what are the choices" plan "where are the story pages" (fn [w] (at-item w papers)) "where is rin" (fn [w] (at-item w rin.id)) "where is the shelter plan note" (fn [w] (at-item w note))} :village v))
(defclass ShelterRain [story-type] (defn description [self item] (cond (and (= item note) (in "seat-end" self.story)) "The note says Rin rested while Tao's covered pages waited for another reading." (and (= item note) (in "read-end" self.story)) "The note says Tao read one short story, then Rin sat with Moss." True (.description (super) item))))
(setv story-type ShelterRain)
(setv walkthroughs {"seat-end" #("ask lise about the rain" "go to elm turn shelter" "ask rin what she needs" "ask tao about the pages" "offer the bench to rin" "put the pages away with tao" "finish the waiting plan with lise") "read-end" #("ask lise about the rain" "go to elm turn shelter" "ask rin what she needs" "ask tao about the pages" "offer the bench to tao" "read the short story with tao" "finish the reading plan with lise")})
(setv optional-walkthroughs {"seat-end" #("ask lise about the rain" "go to elm turn shelter" "ask rin what she needs" "ask tao about the pages" "ask lise about the bench" "ask tao about the box" "ask rin about resting" "ask tao about the story" "ask lise about waiting here" "ask moss about standing" "ask rin about going first" "ask tao about leaving" "ask lise about changing the plan" "ask tao how to keep the pages dry" "ask moss about the waiting place" "ask rin about another day" "offer the bench to rin" "put the pages away with tao" "check the closed box with tao" "finish the waiting plan with lise") "read-end" #("ask lise about the rain" "go to elm turn shelter" "ask rin what she needs" "ask tao about the pages" "offer the bench to tao" "check the last page with moss" "read the short story with tao" "finish the reading plan with lise")})
(setv resting-route (get optional-walkthroughs "seat-end")
      (get optional-walkthroughs "seat-end")
        (+ (cut resting-route None -1) #("ask lise for the spare sleeve") (cut resting-route -1 None)))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
