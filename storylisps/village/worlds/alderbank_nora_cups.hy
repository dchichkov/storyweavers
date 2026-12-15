"Four Here Three Ready"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      nora (village.fact "nora-vale") kit (village.fact "kit-vale") ida (village.fact "ida-vale")
      book (village.fact "kit-vale-notebook") home (village.one kit.id "home") lane (village.one home.id "street")
      board (village.fact "alderbank-notice-board") hall (village.one board.id "building")
      total-card "cup-total-note" ready-card "cup-ready-note")
(assert (= "bookkeeper" (get nora.fields "work")))
(assert (= nora.id (kit.one "parent")))
(assert (= ida.id (nora.one "parent")))
(assert (= kit.id (book.one "owner")))
(assert (= (village.initial-placement book.id) #(home.id "desk")))
(assert (book.allowed? "shift" kit.id))
(assert (not (book.allowed? "take" nora.id)))
(assert (= "public" (get board.fields "access")))
(assert (= lane.id (hall.one "street")))
(defn note-answer [w]
  (cond (in "finish-total" w.story) "Kit kept four total circles, with one marked waiting to wash." (in "finish-ready" w.story) "Kit kept THREE READY and ONE WAITING TO WASH." (in "choose-total" w.story) "Kit chose a total note with one marked circle." (in "choose-ready" w.story) "Kit chose a ready count with a waiting line." True "Kit has not chosen a note."))
(defn cups-answer [w]
  (cond (in "count-cups" w.story) "Four cups are present: three ready and one used cup waiting to wash." True "The cups have not yet been counted together."))
(defn notebook-answer [w]
  (cond (in "ask-notebook" w.story) "Kit owns and holds his notebook; Nora may write a heading only with his permission." True "Kit has his own notebook."))
(defn change-answer [w]
  (cond (in "ask-wash" w.story) "Kit will change the note after Nora has washed the used cup and it is ready." True "The group has not discussed when to change the note."))

(setv story-type
 (connected-story "Four Here Three Ready" lane.id
 "On Wren Lane, Nora and Kit are preparing cups for tea. Three are clean and ready; one was used in practice and needs washing. Ida will need a note that distinguishes the number present from the number ready. Kit owns the notebook and will choose what goes on its page."
 "Count the cups and help Kit choose a note Ida can use."
 {"finish-total" #("finish-total" "Kit records all four cups and marks one waiting to wash.") "finish-ready" #("finish-ready" "Kit records three ready and one waiting to wash.")}
 #(
  (Beat "ask-nora" "ask-nora" nora.id
   "Nora has four cups on a small table outside on Wren Lane. ‘We are getting ready for tea,’ she tells Kit. ‘Three are clean and ready. The fourth was used to practice pouring, so it needs washing before it joins them.’ Kit wants a note that Ida can understand when she returns. Nora offers two notes: count all four cups, with the one waiting to be washed marked separately, or count only the three ready now."
   "Nora has four cups: three ready and one used in practice." :pattern "ask ?thing about the cups")
  (Beat "ask-kit" "ask-kit" kit.id
   "Kit points to the three clean cups, then to the one used for practice. ‘If I write four, Ida might think all four are ready. If I write three, she might think the fourth cup is lost,’ he says. Nora asks whether he can say which question the number answers. Kit writes TOTAL and READY on a spare scrap, leaving both spaces blank. He will choose one note for Ida after checking the cups."
   "Kit wants the note to distinguish the total number from the number ready." :pattern "ask ?thing about the note" :after #("ask-nora"))
  (Beat "count-cups" "count-cups" ida.id
   "Ida joins the group on the public path. She counts each cup once: three clean at one side and one used at the other. ‘Four altogether, three ready,’ she says. Kit asks if the used cup is missing. Ida points to it and says it is present but not ready. Nora keeps the used cup apart while they plan; nobody puts it with the clean ones just to make the row look complete."
   "Ida counted four cups in total and three ready for tea." :pattern "count the cups with ?thing" :after #("ask-kit"))
  (Beat "test-note" "test-note" nora.id
   "Nora reads Kit's two headings. ‘If you use TOTAL, give me a way to see which cup is not ready. If you use READY, tell me that the fourth is still here,’ she says. Kit places a paper ring around the used cup on the practice scrap. Then he tries a separate line saying ONE WAITING TO WASH. Both make the missing detail visible. Ida asks him to choose the note he wants her to use first."
   "Nora tested a marked total and a ready count with a separate waiting note." :pattern "test the two notes with ?thing" :after #("count-cups"))
  (Beat "ask-present" "ask-present" ida.id
   "Ida points to the used cup and asks Kit if it still belongs to the group of four. He says yes, then puts a finger beside the waiting mark on the practice note. ‘We know where it is and what still needs doing,’ he says. Nora asks whether they should add a fifth circle for the mark. Ida says no: the mark describes one of the four cups, not another cup. Kit keeps the circle and its mark together."
   "Ida and Kit checked that a waiting mark describes one cup rather than adding another." :pattern "ask ?thing about the waiting cup" :after #("test-note"))
  (Beat "ask-read" "ask-read" nora.id
   "Nora asks Kit to read each practice note without explaining it first. Ida can follow the total only after seeing WASH by the marked circle. She can follow the ready count only after reading the waiting line. ‘Both can work if we keep the part that explains the fourth cup,’ she says. Kit asks whether he may choose the one he prefers to make. Nora says yes; both notes have passed the same reader's check."
   "Nora checked that Ida can use either note when its extra detail is present." :pattern "ask ?thing to check both notes" :after #("test-note"))
  (Beat "ask-group" "ask-group" kit.id
   "Kit moves the used cup's paper mark away from the three clean cup marks. You ask if the groups still make four. He touches each mark once: one, two, three, four. Then he points to the three and says they are ready. Ida asks him to keep the real cups in their separate places too. He agrees. The practice shows that separating the groups does not remove a cup from the total."
   "Kit kept all four cup marks while separating the three ready from one waiting." :pattern "ask ?thing to show both groups" :after #("test-note"))
  (Beat "choose-total" "choose-total" kit.id
   "Kit chooses the total note. With his permission Nora draws four small circles in his notebook; Kit marks one as waiting to wash. Ida will see all four places and can check that the used cup is still present. This choice makes the full set visible, but Ida must read the mark to know that one is not ready. Kit keeps his own notebook and decides whether to change the mark after washing."
   "Kit chose four total circles with one marked as waiting to wash." :pattern "choose the total note with ?thing" :after #("test-note") :group "note" :reveal #(#(total-card book.id)))
  (Beat "choose-ready" "choose-ready" kit.id
   "Kit chooses the ready note. With his permission Nora writes THREE READY in his notebook, and Kit adds ONE WAITING TO WASH underneath. Ida can see the number ready without reading four circles, but must read the second line to know where the fourth cup went. Kit keeps his own notebook and decides when to change the note after washing."
   "Kit chose three ready with one separate waiting-to-wash line." :pattern "choose the ready note with ?thing" :after #("test-note") :group "note" :reveal #(#(ready-card book.id)))
  (Beat "try-total" "try-total" ida.id
   "Ida reads the four circles and points to the marked one. ‘Four cups here; this one waits for washing,’ she says. Kit asks whether she can set all four out for tea. Ida says no and points to the three clean cups. Nora thanks him for making the marked circle different from a missing cup. The note is clear only if the mark travels with the total."
   "Ida read four total and correctly left the marked cup out of the ready set." :pattern "read the total note with ?thing" :after #("choose-total"))
  (Beat "try-ready" "try-ready" ida.id
   "Ida reads THREE READY and reaches for the three clean cups. Kit asks where the fourth is. She reads the next line and points to the used cup at the side. ‘Present, waiting to wash,’ she says. Nora thanks him for adding that line. The ready count is quick to use, while the second line keeps the fourth cup from becoming an unexplained absence."
   "Ida read three ready and found the fourth cup from the waiting line." :pattern "read the ready note with ?thing" :after #("choose-ready"))
  (Beat "finish-total" "finish-total" kit.id
   "Kit keeps the notebook open with four circles and the one waiting mark. Ida can take the three ready cups for tea; Nora will wash the used one before Kit changes its mark. The note preserves the whole set, but it needs that mark to stop a reader from treating all four as ready. Kit closes his notebook after Ida has read it and keeps it with his own things."
   "Kit kept the total note: four present, one waiting to wash." :pattern "finish the total note with ?thing" :after #("try-total") :group "ending")
  (Beat "finish-ready" "finish-ready" kit.id
   "Kit keeps the notebook open with THREE READY and ONE WAITING TO WASH. Ida can take the three clean cups for tea; Nora will wash the used one before Kit changes the count. The note leads with the usable number, and the second line accounts for the fourth. Kit closes his notebook after Ida has read it and keeps it with his own things."
   "Kit kept the ready note: three ready, one waiting to wash." :pattern "finish the ready note with ?thing" :after #("try-ready") :group "ending")
  (Beat "ask-notebook" "ask-notebook" kit.id
   "You ask to write in Kit's notebook. He says it belongs to him and he will decide what goes on the page. He may ask Nora to write a heading if he chooses that note; he does not offer the whole notebook to visitors. Nora waits until he gives that permission. Kit shows you the blank page from his own hand, then closes it while the group checks the cups."
   "Kit kept control of his notebook and may invite Nora to write a heading." :pattern "ask ?thing about the notebook" :after #("ask-kit"))
  (Beat "ask-ready" "ask-ready" ida.id
   "You ask Ida whether ready means the cup is physically present. ‘It means I can put it out for tea now,’ she says. The used cup is present too, but she will wait until Nora has washed it. Kit points to each clean cup and says ready three times, then points to the used cup and says waiting. Ida agrees that the words name the cup's state, not whether it belongs to the set."
   "Ida distinguished a cup being present from being ready for tea." :pattern "ask ?thing what ready means" :after #("count-cups"))
  (Beat "ask-total" "ask-total" nora.id
   "Nora puts the used cup beside the three clean ones without mixing their places. ‘If I count everything I can see, I get four. That doesn't tell me whether each can be used,’ she says. Kit asks if a number can be right and still leave a question. Nora says yes, and asks him what label would tell Ida which question it answers. He points to TOTAL on his scrap."
   "Nora showed that a correct total of four does not alone say how many cups are ready." :pattern "ask ?thing what total means" :after #("count-cups"))
  (Beat "ask-ring" "ask-ring" kit.id
   "Kit draws four circles on a scrap and puts a ring around one. You ask if the ring means that cup is gone. ‘No, it means waiting,’ he says. Ida asks him to write WASH beside the ring so someone who did not hear the game can understand it. Kit adds the word on the practice scrap. The real notebook remains his, and he has not yet chosen the total note."
   "Kit practiced marking a present cup as waiting to wash." :pattern "ask ?thing about the marked circle" :after #("test-note"))
  (Beat "ask-line" "ask-line" nora.id
   "Nora writes THREE READY on a scrap and asks you where the fourth cup is. You cannot tell from that line alone. Kit adds ONE WAITING TO WASH, and Ida points to the used cup. ‘Now the two lines answer different parts of the question,’ Nora says. She leaves the scrap beside the total example so Kit can compare them before choosing."
   "The ready note needs a second line to account for the fourth cup." :pattern "ask ?thing about the second line" :after #("test-note"))
  (Beat "ask-wash" "ask-wash" ida.id
   "Ida asks when Kit should change the note. Nora says after she has washed the cup and it is ready to use, not when she merely plans to wash it. Kit practices pointing to the waiting line and saying what would change. Ida agrees to use the three clean cups in the meantime. The note describes the present state; a future task is not counted as already done."
   "The note will change only after the used cup is washed and ready." :pattern "ask ?thing when the note changes" :after #("test-note"))
  (Beat "ask-reader" "ask-reader" kit.id
   "You ask Kit what Ida should do if she finds a number without a heading. ‘Ask me which count it is,’ he says. ‘Four could be all the cups; three could be the ones ready.’ Nora offers to read the chosen note back before Kit closes the book. Kit agrees, but keeps the book in his own hands. A reader can check a label rather than guess what Kit meant."
   "Kit wants a reader to ask which count a number means if its heading is missing." :pattern "ask ?thing about a reader" :after #("test-note"))
  (Beat "ask-space" "ask-space" nora.id
   "Nora moves the table closer to the wall so someone can pass along Wren Lane. The three clean cups stay together and the used cup stays apart. Ida walks past without reaching across either group. Kit can still see all four from his place. Nora says a clear path and a clear count are separate checks; they need both before tea begins."
   "Nora kept the walking path clear while keeping the cup groups distinct." :pattern "ask ?thing about the table space" :after #("test-note")))
 :rooms [lane.id board.id]
 :cast {nora.id lane.id kit.id lane.id ida.id lane.id}
 :props {book.id kit.id total-card None ready-card None}
 :local {total-card (Entity "feature" "the total note" #("total note") "Four circles with one marked for washing.") ready-card (Entity "feature" "the ready note" #("ready note") "Three ready and one waiting to wash.")}
 :fixtures [book.id total-card ready-card]
 :aliases {nora.id #("nora") kit.id #("kit") ida.id #("ida")}
 :answers {"note" note-answer "cups" cups-answer "notebook" notebook-answer "change" change-answer}
 :village village))
(setv entry-room lane.id anchor-facts #("nora-vale" "kit-vale" "ida-vale" "kit-vale-notebook" "four-wren-lane" "wren-lane" "alderbank-notice-board" "alderbank-hall")
 walkthroughs {"finish-total" #("ask nora about the cups" "ask kit about the note" "count the cups with ida" "test the two notes with nora" "choose the total note with kit" "read the total note with ida" "finish the total note with kit") "finish-ready" #("ask nora about the cups" "ask kit about the note" "count the cups with ida" "test the two notes with nora" "choose the ready note with kit" "read the ready note with ida" "finish the ready note with kit")})
(setv optional-walkthroughs {"finish-ready" #("ask nora about the cups" "ask kit about the note" "ask kit about the notebook" "count the cups with ida" "ask ida what ready means" "ask nora what total means" "test the two notes with nora" "ask kit about the marked circle" "ask nora about the second line" "ask ida when the note changes" "ask kit about a reader" "ask nora about the table space" "ask ida about the waiting cup" "ask nora to check both notes" "ask kit to show both groups" "choose the ready note with kit" "read the ready note with ida" "finish the ready note with kit")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
