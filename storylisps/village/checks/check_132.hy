"The Button That Fits. Sid finds out who has to reach the fastening."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      sid (village.fact "sid-clay")
      park (village.fact "maplefold-27-elm-turn")
      sami (village.fact "sami-park")
      tao (village.fact "tao-park")
      muir (village.fact "maplefold-29-maple-drive")
      erin (village.fact "erin-muir")
      ford (village.fact "maplefold-31-red-sill")
      ron (village.fact "ron-ford")
      shop (village.fact "maplefold-menswear")
      drawer (village.fact "maplefold-menswear-button-drawer")
      tom (village.one shop.id "stewards")
      sid-home (village.one sid.id "home")
      acorn (village.one sid-home.id "street")
      elm (village.one park.id "street")
      maple (village.one muir.id "street")
      red (village.one ford.id "street")
      park-table "park-practice-table"
      fit-edge "menswear-drawer-fitting-edge"
      coat "ron-brown-waistcoat"
      books "taos-scene-books"
      measure "erin-changing-note"
      original-hole "waistcoat-front-hole"
      matching "round-front-button"
      wide-button "wide-side-button"
      loop-tab "removable-waistcoat-tab")

(assert (= (sami.one "home") (tao.one "home") park.id))
(assert (= (tao.one "parent") sami.id))
(assert (= (erin.one "home") muir.id))
(assert (= (ron.one "home") ford.id))
(assert (= (get sid.fields "age") 15))
(assert (= (get tao.fields "age") 13))
(assert (= (get erin.fields "role") "teacher"))
(assert (= (get tom.fields "role") "tailor"))
(assert (= (tom.one "works-at") shop.id))
(assert (in ron.id (tom.targets "neighbor")))
(assert (in erin.id (sami.targets "neighbor")))
(assert (in ron.id (erin.targets "neighbor")))
(assert (= (shop.one "street") maple.id))
(assert (= (drawer.one "building") shop.id))
(assert (= (get shop.fields "access") (get drawer.fields "access") "public"))
(for [[left right] [[acorn elm] [elm maple] [maple red]]]
  (assert (in right.id (left.targets "joins")))
  (assert (in left.id (right.targets "joins"))))

(defn fitting-answer [world]
  (cond
    (and (= (.get world.positions coat) ron.id)
         (= (.get world.positions matching) original-hole))
      "Ron is wearing his waistcoat with the matching front button. He tried it and can fasten it himself."
    (and (= (.get world.positions coat) tao.id)
         (= (.get world.positions loop-tab) coat)
         (= (.get world.positions wide-button) loop-tab)
         (= (.get world.positions books) tao.id))
      "Tao is wearing the waistcoat. Sid closed the removable side tab while Tao kept hold of both books."
    True "Tom hasn't fitted a fastening for the agreed wearer yet."))

(defn note-answer [world]
  (if (in "check-the-change-with-erin" world.story)
    "Erin said Tao enters with both books in his hands. If he wears the waistcoat, the helper needs a fastening at the side."
    "Sid hasn't checked what Tao needs to do while getting dressed yet."))

(setv ButtonThatFits
  (connected-story
    "The Button That Fits" sid-home.id
    "You're Sid Clay. Tao asked you to help with the reading at school. He wants to wear the brown waistcoat from one of Erin's old photographs, but he has to walk in holding two books, one on top of the other. The waistcoat belongs to Ron. It has one empty buttonhole by the pocket. You said you'd find out what button goes there."
    "Find a fastening that suits the person who will actually wear the waistcoat."
    {"fit-rons-front-button" #("ron-does-up-the-front" "Ron opens and closes the button again while he tells you where the photo was taken. He keeps speaking this time. You can tell he no longer has to watch his fingers.")
     "close-taos-side-tab" #("two-books-and-a-side-tab" "Tao holds the books as far out as he'll have to on stage. You close the tab from his side. He keeps looking where Erin says the audience will be, and your hands are already gone when he turns.")}
    #((Beat "try-the-books-first" "check-taos-hands" tao.id
        "At number 27, Tao picks up both exercise books from the table. Sami holds his sleeve to stop it creeping across the top book. “See what he can do without putting one down,” he says. Tao pushes his elbow against his side and nearly loses the bottom book. “I can do the lines. I can't do a button at the same time.”"
        "Tao and Sami showed why holding both books leaves no steady hand for the front of a garment."
        :reveal #(#(books tao.id) #(tao.id muir.id) #(sami.id muir.id))
        :pattern "try the change with ?thing")
      (Beat "check-the-change-with-erin" "ask-what-the-helper-does" erin.id
        "Erin clears the end of the table at 29 Maple Drive. She has Tao stand with his books the way he will at the reading. Sami passes behind without touching either book. “There is room at his side,” Erin says. She draws a short line from there to where you would stand and hands you the note. “Ask Ron first, though. It has to suit him after the reading too.”"
        "Erin checked where a helper can reach and recorded Tao's book position."
        :after #("try-the-books-first")
        :reveal #(#(measure "pack") #(tao.id drawer.id) #(erin.id drawer.id))
        :pattern "ask ?thing where the helper can stand")
      (Beat "ask-ron-about-the-waistcoat" "agree-the-loan" ron.id
        "At 31 Red Sill, Ron brings the waistcoat from behind the door. “If it was for me, I'd keep the button on the front where I know to look.” He shows you the empty hole. “Tao can wear it if Tom can make something that comes off again. I don't want this slit made bigger.” He folds the coat over your arm and says he'll try it at the shop with you."
        "Ron authorized bringing his waistcoat for a front repair or a temporary stage fitting."
        :after #("check-the-change-with-erin") :carry #(measure)
        :reveal #(#(coat "pack") #(ron.id drawer.id)) :pattern "ask ?thing whether the coat can change")
      (Beat "test-the-drawer-buttons" "compare-both-fasteners" tom.id
        "At Maplefold Menswear, Tom opens the Button Drawer and chooses two samples. He tips the round one through Ron's old hole. It comes back without a tug. The wider one won't pass flat. “I can fit the round one at the front. For the reading we can use a removable tab at the side with a loop that fits the wide one.” He lays the tab by the waistcoat so Tao can see where it would go."
        "Tom used his Button Drawer to find a front match and a separate wide-loop fitting."
        :after #("ask-ron-about-the-waistcoat") :carry #(coat)
        :reveal #(#(coat fit-edge) #(matching fit-edge) #(wide-button fit-edge) #(loop-tab fit-edge))
        :pattern "ask ?thing which button fits the hole")
      (Beat "fit-rons-front-button" "use-the-original-hole" tom.id
        "Ron puts the waistcoat on and reaches down without looking. “This is where my hand goes.” You ask Tom to stitch in the round button there. Ron tries it once and undoes it. Tao sets his books down and says he can do the reading in his own shirt. He asks you to help him find a way to carry both books without rubbing their corners."
        "Tom fitted the round button to Ron's original hole and Ron checked that he could fasten it alone."
        :after #("test-the-drawer-buttons") :group "wearer-choice"
        :reveal #(#(matching original-hole) #(coat ron.id) #(books fit-edge))
        :pattern "ask ?thing to fit the front button")
      (Beat "fit-the-tab-for-tao" "use-the-side-tab" tom.id
        "“Could we keep the old hole just as it is?” Tom slips the temporary tab under the side edge so the original cloth won't need cutting. He sets the wide button into its own loop where you can reach it beside Tao. Ron holds the waistcoat while Tao slides his arms in. Erin puts both books back in Tao's hands."
        "Tom added a removable side closure and Tao put on the borrowed waistcoat."
        :after #("test-the-drawer-buttons") :group "wearer-choice"
        :reveal #(#(wide-button loop-tab) #(loop-tab coat) #(coat tao.id) #(books tao.id))
        :pattern "ask ?thing to fit a removable side tab")
      (Beat "close-taos-side-tab" "fasten-while-tao-holds-the-books" tao.id
        "You step to the place in Erin's drawing. Tao holds the books still while you slip the loop over the button. You try it once more without him moving his elbow. Ron runs a thumb over the old hole. When the stage is over, Tom can take the side tab off and leave that edge just as it was."
        "Sid enacted the stage fastening while Tao's hands stayed occupied."
        :after #("fit-the-tab-for-tao") :carry #(measure)
        :pattern "fasten the tab for ?thing"))
    :rooms [sid-home.id acorn.id elm.id park.id maple.id muir.id red.id ford.id shop.id drawer.id]
    :cast {sami.id park.id tao.id park.id erin.id muir.id ron.id ford.id tom.id drawer.id}
    :props {park-table park.id fit-edge drawer.id coat ford.id books park-table measure None
            original-hole coat matching None wide-button None loop-tab None}
    :local {park-table (Entity "feature" "the Park hall table" #("table") "Tao can lay both books here.")
            fit-edge (Entity "feature" "the fitting edge beside the drawer" #("edge") "Tom can lay the coat and buttons flat.")
            coat (Entity "item" "Ron's brown waistcoat" #("coat") "One front button is missing beside the pocket.")
            books (Entity "item" "the two exercise books" #("books") "Tao needs both in his hands for his entrance.")
            measure (Entity "item" "Erin's change note" #("note") "One line shows where a helper can stand.")
            original-hole (Entity "feature" "the original front opening" #("hole") "The round button fits through this old opening.")
            matching (Entity "item" "the matching round button" #("round button") "It goes through the old hole without a tug.")
            wide-button (Entity "item" "the wide side button" #("wide button") "It has a broad loop on the removable tab.")
            loop-tab (Entity "item" "the removable side tab" #("tab") "It comes off without cutting Ron's cloth.")}
    :open-holders {park-table "on" fit-edge "on" coat "on" original-hole "in" loop-tab "on"}
    :fixtures [coat books measure matching wide-button loop-tab]
    :details {park.id "Sami and Tao have asked you to help with the two books at 27 Elm Turn."
              muir.id "Erin has a place for a rehearsal at 29 Maple Drive."
              ford.id "Ron has invited you in to see his waistcoat at 31 Red Sill."
              shop.id "Maplefold Menswear is open at 40 Maple Drive."
              drawer.id "Tom can set sample buttons beside the garment for you to try."}
    :answers {"who can fasten the waistcoat" fitting-answer
              "why does tao need a helper" note-answer
              "where is the waistcoat" (fn [world] (at-item world coat))
              "where are the books" (fn [world] (at-item world books :plural True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ButtonThatFits
    {"fit-rons-front-button" [["Who can fasten the waistcoat?" "He tried it and can fasten it himself"]
                              ["Why does Tao need a helper?" "both books in his hands"]
                              ["Where is the waistcoat?" "Ron Ford has Ron's brown waistcoat"]
                              ["Where are the books?" "on the fitting edge beside the drawer"]]
     "close-taos-side-tab" [["Who can fasten the waistcoat?" "Sid closed the removable side tab"]
                           ["Why does Tao need a helper?" "a fastening at the side"]
                           ["Where is the waistcoat?" "Tao Park has Ron's brown waistcoat"]
                           ["Where are the books?" "Tao Park has the two exercise books"]]}))
