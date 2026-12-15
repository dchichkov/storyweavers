"Sam checks two different library returns before using the return stamp."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) stamp (v.fact "cress-steps-library-kit-return-stamp") library (v.one stamp.id "owner") street (v.one library.id "street") sam (v.fact "sam-flint") hal (v.fact "hal-amin") lena (v.fact "lena-amin") ivy (v.fact "ivy-amin") slot (v.fact "cress-steps-library-return-slot") counter "stamp-return-counter" hook "stamp-return-hook" first "stamp-lena-book" second "stamp-ivy-book" card "stamp-ivy-card" first-slip "stamp-lena-slip" second-slip "stamp-ivy-slip" tray "stamp-return-tray" waiting "stamp-waiting-place" record "stamp-return-record" mark1 "stamp-first-mark" mark2 "stamp-second-mark")
(assert (= (get library.fields "access") "public"))
(assert (library.allowed? "manage" sam.id))
(assert (stamp.allowed? "shift" sam.id))
(assert (= (stamp.one "kept-at") library.id))
(assert (in hal.id (library.targets "workers")))
(assert (in ivy.id (lena.targets "sibling")))
(setv entry-room street.id anchor-facts #("cress-steps-library-kit-return-stamp" "cress-steps-library" "cress-lane" "sam-flint" "hal-amin" "lena-amin" "ivy-amin" "cress-steps-library-return-slot"))
(defn first-status [w] (cond (in "stamp-first" w.story) "Sam checked Lena's book and stamped her return slip." (in "check-first" w.story) "Sam checked Lena's book; the return slip is not yet stamped." True "Sam has not checked Lena's book yet."))
(defn second-status [w] (cond (in "stamp-second" w.story) "Sam checked Ivy's book and its loose card together and stamped Ivy's return slip." (in "check-pair" w.story) "Sam checked Ivy's book and card together; Ivy's slip is not yet stamped." (in "card-joined" w.story) "Ivy put the loose card with her book; Sam has not yet checked the pair." (in "wait-end" w.story) "Ivy kept her book and card to bring back together later; Sam did not stamp her slip." (in "choose-wait" w.story) "Ivy chose to bring her book and card back together later; Sam has not stamped her slip." (in "check-second" w.story) "Sam checked Ivy's book and found the card was separate; the return is not yet complete." True "Sam has not checked Ivy's book yet."))
(defn stamp-place [w] (at-item w stamp.id))
(defn agreement [w] (cond (in "choose-now" w.story) "Ivy chose to put her card with her book for Sam to check the two together." (in "choose-wait" w.story) "Ivy chose to keep her book and card and bring them back together later." (in "discuss" w.story) "Sam offered Ivy a choice: join the card to the book now for a check, or keep both and return later." True "Sam has not yet offered Ivy the two plans."))
(setv story-type (connected-story "Two Returns at Cress Steps" street.id
 "At the public library, Lena and Ivy bring back different things. Lena's book is ready to be checked; Ivy's book has a separate card that still needs to be put with it. Sam can use the library return stamp after checking a return, while Hal helps at the counter. Ivy may join her card to the book now, or keep both and return later."
 "Help Sam check each return and let Ivy choose what to do with her separate card."
 {"both-end" #("both-returns-checked" "Sam checked and stamped both returns.") "wait-end" #("one-return-waits" "Lena's return is stamped; Ivy keeps her book and card for later.")}
 #((Beat "ask-sam" "ask-sam" sam.id
 "Sam meets you on Cress Lane outside Cress Steps Library. 'Lena and Ivy each have a book for the library,' they say. 'I will check what each brings before I use our return stamp. A mark on a slip should mean I have actually checked that return.' Hal is working inside and can keep the counter clear. Sam manages the library and may shift its stamp; the stamp is not offered for visitors to take."
 "Sam will check each return before using the library stamp." :pattern "ask ?thing about the returns")
 (Beat "ask-lena" "ask-lena" lena.id
 "Lena holds her book and a small return slip. 'I have finished with mine,' she says. 'I would like a mark on my slip so I can see it was checked.' She does not say that Ivy's return is ready too. Ivy waits beside her with her own book and slip."
 "Lena wants her own completed return checked." :after #("ask-sam") :pattern "ask ?thing about her book")
 (Beat "ask-ivy" "ask-ivy" ivy.id
 "Ivy shows a book and a separate card. 'This card belongs with my book,' she says. 'I took it out to look at it and have not put it back.' She could join them now, or keep them together until another visit. Lena says her own book is ready, but Ivy should not hurry simply to match her."
 "Ivy says her card is separate from her book." :after #("ask-lena") :pattern "ask ?thing about her card")
 (Beat "enter" "enter" sam.id
 "Sam opens the public library and invites the group to the counter. Hal is there, leaving a clear place for each book and slip. Sam says they will handle the library stamp. Ivy keeps her loose card until she decides what to do; Lena keeps her book until the check."
 "Sam brought the group to the public library." :after #("ask-ivy") :reveal #(#(sam.id library.id) #(hal.id library.id) #(lena.id library.id) #(ivy.id library.id)) :pattern "visit the library with ?thing")
 (Beat "set-out" "set-out" hal.id
 "Hal shows two separate spaces on the counter and puts a return tray beside them. Lena puts her book and slip in one space; Ivy puts her book and slip in the other, keeping her card in her hand. Sam moves the return stamp from its library hook to the counter. No slip has been stamped yet."
 "The two books and slips are separate; Sam has set out the stamp." :after #("enter") :reveal #(#(counter library.id) #(hook library.id) #(tray counter) #(waiting counter) #(first counter) #(second counter) #(first-slip counter) #(second-slip counter) #(card ivy.id) #(stamp.id counter)) :pattern "set out the returns with ?thing")
 (Beat "check-first" "check-first" sam.id
 "Sam opens Lena's book and checks it against Lena's return slip. Lena points to the book she brought, and Sam confirms this is the one she wants to return. Sam puts it on the return tray. The slip is still on the counter, without a return mark; checking and using the stamp on are separate steps."
 "Sam checked Lena's book and put it on the return tray." :after #("set-out") :reveal #(#(first tray)) :pattern "check lenas return with ?thing")
 (Beat "stamp-first" "stamp-first" sam.id
 "Sam presses the library return stamp onto Lena's slip. The new mark is visible on that slip; Ivy's slip is still plain. Sam gives Lena her marked slip, and Lena says she can now see that her own return was checked. Her book stays on the return tray for Hal."
 "Sam stamped Lena's checked return slip and gave it to her." :after #("check-first") :reveal #(#(first-slip lena.id) #(mark1 first-slip)) :pattern "stamp lenas return with ?thing")
 (Beat "check-second" "check-second" sam.id
 "Sam checks Ivy's book against her slip. Ivy shows the separate card in her hand. 'The card belongs with this book,' she says, 'but I have not put it back.' Sam agrees they should check the book and card together before giving Ivy a return mark. Her slip remains plain on the counter, and the book is still in its own space."
 "Sam found Ivy's card separate and has not stamped her slip." :after #("stamp-first") :pattern "check ivys return with ?thing")
 (Beat "discuss" "discuss" hal.id
 "Hal asks Ivy whether she wants to put the card with the book now. 'You can also keep both and bring them back together later,' he says. Sam agrees to check the pair if Ivy joins them now, and not to mark a return that has not been completed. Ivy says she would like to choose after looking at both things. Lena's checked book and marked slip do not decide Ivy's choice."
 "Sam and Hal offered Ivy a present check or a later return." :after #("check-second") :pattern "discuss ivys choices with ?thing")
 (Beat "choose-now" "choose-now" ivy.id
 "Ivy decides to join the card and book now. 'I have time to do it here,' she says. Sam asks her to put the card with the book herself, then wait for the check before expecting a mark. The book and card are still separate until she moves them."
 "Ivy chose to join her card to her book now." :after #("discuss") :group "choice" :pattern "choose to join the card with ?thing")
 (Beat "card-joined" "card-joined" ivy.id
 "Ivy places her loose card inside her book and leaves the book on the counter. She opens it again to show Sam where the card is. The card is visible there, but Sam has not yet checked it against the slip or stamped anything for Ivy."
 "Ivy put the card with her book for Sam to check." :after #("choose-now") :reveal #(#(card second)) :pattern "put the card with the book with ?thing")
 (Beat "check-pair" "check-pair" sam.id
 "Sam looks at the card inside Ivy's open book and compares the pair with her slip. Ivy confirms these are the things she brought. Sam puts the book with its card on the return tray beside Lena's book. The slip remains plain until the stamp is used."
 "Sam checked Ivy's book and card together." :after #("card-joined") :reveal #(#(second tray)) :pattern "check ivys book and card with ?thing")
 (Beat "stamp-second" "stamp-second" sam.id
 "Sam presses the return stamp onto Ivy's own slip and gives it to her. Ivy can see her mark, and the checked book and card remain together on the return tray. Sam says the mark belongs to this completed check, not to a promise about a different book."
 "Sam stamped Ivy's checked return slip." :after #("check-pair") :reveal #(#(second-slip ivy.id) #(mark2 second-slip)) :pattern "stamp ivys return with ?thing")
 (Beat "both-end" "both-end" hal.id
 "Hal checks that each child has the slip for her own return. Both books are on the tray, with Ivy's card inside hers. Sam returns the library stamp to its hook. Lena and Ivy can leave together, each with a mark for a return Sam actually checked."
 "Both checked returns are on the tray and the stamp is on its hook." :after #("stamp-second") :reveal #(#(stamp.id hook) #(record counter)) :pattern "finish the two returns with ?thing")
 (Beat "choose-wait" "choose-wait" ivy.id
 "Ivy decides she would rather take a little more time with her card and bring it back with the book later. Sam agrees to leave her slip unmarked today. Hal puts a clear place beside the counter for Ivy to gather her things without mixing them with Lena's checked return."
 "Ivy chose to bring her book and card back later." :after #("discuss") :group "choice" :pattern "choose to return later with ?thing")
 (Beat "gather" "gather" ivy.id
 "Ivy picks up her book, loose card and plain slip from the separate counter space. She holds all three herself. Sam leaves Lena's checked book on the return tray and does not put a mark on Ivy's slip. Ivy says she will bring the card with the book when she is ready."
 "Ivy gathered her book, card and unmarked slip." :after #("choose-wait") :reveal #(#(second ivy.id) #(card ivy.id) #(second-slip ivy.id)) :pattern "gather ivys things with ?thing")
 (Beat "wait-end" "wait-end" hal.id
 "Hal checks the separate spaces. Lena has her marked slip, and her checked book is on the return tray. Ivy has her own book, card and plain slip to bring back later. Sam returns the library stamp to its hook. Ivy thanks Lena for waiting while she made her own decision."
 "One return is checked; Ivy keeps her things for later." :after #("gather") :reveal #(#(stamp.id hook) #(record counter)) :pattern "finish with ivys return waiting with ?thing")
 (Beat "detail-stamp" "detail-stamp" sam.id
 "Sam says the return stamp belongs to the library and is kept on its hook. Sam may shift it and uses it after checking a return. A slip with a mark belongs to the person whose return was checked; an unmarked slip does not say the return is complete."
 "Sam explained the return stamp." :after #("set-out") :pattern "ask ?thing about the return stamp")
 (Beat "detail-lena" "detail-lena" lena.id
 "Lena says she wants a mark for her own book so she can see that Sam checked it. She does not need Ivy to make the same choice. Each slip belongs with its own return."
 "Lena explained why she wants her slip." :after #("set-out") :pattern "ask ?thing about her slip")
 (Beat "detail-ivy" "detail-ivy" ivy.id
 "Ivy says the card belongs with her book. She took it out to look at it and wants to choose when to put it back. Sam has not asked Lena to decide for her."
 "Ivy explained her separate card." :after #("set-out") :pattern "ask ?thing why the card is separate")
 (Beat "detail-hal" "detail-hal" hal.id
 "Hal says separate counter spaces keep the two returns from being mixed. Sam checks each one before using the stamp on its slip. Hal can receive the checked books on the tray, while a visitor may keep a book that is not yet being returned."
 "Hal explained the separate spaces." :after #("set-out") :pattern "ask ?thing about the counter spaces")
 (Beat "detail-slot" "detail-slot" hal.id
 "Hal points out the library return slot. 'Today Sam is checking these at the counter, so we can see the separate card before either slip is marked,' he says. The slot stays where it is; nobody has put either book through it during this visit."
 "Hal explained why these returns are checked at the counter." :after #("set-out") :pattern "ask ?thing about the return slot")
 (Beat "detail-choice" "detail-choice" ivy.id
 "Ivy says joining the card now would let Sam check it with her book today. Keeping both means she can take more time, but her slip would stay plain until a later check. She does not want a mark for a check that has not happened."
 "Ivy compared the two plans." :after #("discuss") :pattern "ask ?thing what the choice changes")
 ) :rooms [street.id library.id] :cast {sam.id street.id hal.id library.id lena.id street.id ivy.id street.id} :props {stamp.id library.id slot.id library.id counter None hook None first None second None card None first-slip None second-slip None tray None waiting None record None mark1 None mark2 None}
 :local {counter (Entity "feature" "the return counter" #("counter") "The counter has separate places for each return.") hook (Entity "feature" "the return stamp hook" #("stamp hook" "hook") "The library hook for its return stamp.") tray (Entity "feature" "the checked return tray" #("tray") "Hal's tray for checked returns.") waiting (Entity "feature" "the gathering place" #("gathering place") "A separate place for Ivy to gather her own things.") first (Entity "feature" "Lena's book" #("lenas book") "Lena's book for return.") second (Entity "feature" "Ivy's book" #("ivys book") "Ivy's book for return.") card (Entity "feature" "Ivy's card" #("ivys card" "card") "The card Ivy says belongs with her book.") first-slip (Entity "feature" "Lena's return slip" #("lenas slip") "Lena's slip for her own return.") second-slip (Entity "feature" "Ivy's return slip" #("ivys slip") "Ivy's slip for her own return.") record (Entity "feature" "the return record" #("return record") "A record of the checked returns.") mark1 (Entity "feature" "Lena's return mark" #("lenas mark") "The mark made on Lena's checked return slip.") mark2 (Entity "feature" "Ivy's return mark" #("ivys mark") "The mark made on Ivy's checked return slip.")}
 :fixtures [stamp.id slot.id counter hook first second card first-slip second-slip tray waiting record mark1 mark2] :open-holders {counter "on" hook "on" tray "on" first "in" second "in" first-slip "on" second-slip "on"} :aliases {sam.id #("sam") hal.id #("hal") lena.id #("lena") ivy.id #("ivy") stamp.id #("return stamp" "stamp")}
 :answers {"what happened to lenas return" first-status "what happened to ivys return" second-status "what did ivy choose" agreement "where is the return stamp" stamp-place "where is lenas book" (fn [w] (at-item w first)) "where is ivys book" (fn [w] (at-item w second)) "where is ivys card" (fn [w] (at-item w card)) "where is lenas slip" (fn [w] (at-item w first-slip)) "where is ivys slip" (fn [w] (at-item w second-slip))} :village v))
(defclass StampTwoReturns [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-slot") (.play-beat (super) (beat._replace :reply (+ "Hal says Sam checks these returns at the counter. Neither book went through the return slot during this visit. " (first-status self) " " (second-status self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ "Ivy says she wants her slip to show only a check that has happened. " (agreement self) " " (second-status self))))
   (= beat.id "detail-ivy") (.play-beat (super) (beat._replace :reply (+ "Ivy says the card belongs with her book. " (second-status self) " " (at-item self card))))
   (= beat.id "detail-lena") (.play-beat (super) (beat._replace :reply (+ "Lena wanted a mark for her own book, and did not need Ivy to make the same choice. " (first-status self))))
   True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item first-slip) (if (in "stamp-first" self.story) "Lena's return slip bears Sam's mark for her checked book." "Lena's return slip has no return mark yet.") (= item second-slip) (if (in "stamp-second" self.story) "Ivy's return slip bears Sam's mark for her checked book and card." "Ivy's return slip has no return mark yet.") (= item stamp.id) (+ "The library's return stamp is for Sam to use after a check. " (stamp-place self)) (= item second) (+ "Ivy's book for return. " (second-status self)) True (.description (super) item))))
(setv story-type StampTwoReturns)
(setv walkthroughs {"both-end" #("ask sam about the returns" "ask lena about her book" "ask ivy about her card" "visit the library with sam" "go to cress steps library" "set out the returns with hal" "check lenas return with sam" "stamp lenas return with sam" "check ivys return with sam" "discuss ivys choices with hal" "choose to join the card with ivy" "put the card with the book with ivy" "check ivys book and card with sam" "stamp ivys return with sam" "finish the two returns with hal") "wait-end" #("ask sam about the returns" "ask lena about her book" "ask ivy about her card" "visit the library with sam" "go to cress steps library" "set out the returns with hal" "check lenas return with sam" "stamp lenas return with sam" "check ivys return with sam" "discuss ivys choices with hal" "choose to return later with ivy" "gather ivys things with ivy" "finish with ivys return waiting with hal")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
