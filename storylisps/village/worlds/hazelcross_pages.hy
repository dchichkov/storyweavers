"Six Squares for a Fox"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      bindery (village.fact "clock-lane-bookbindery") slip (village.fact "clock-lane-bookbindery-press-shelf-stock-slip")
      shelf (village.fact "clock-lane-bookbindery-press-shelf") brush (village.fact "clock-lane-bookbindery-delivery-bench-bench-brush")
      bench (village.fact "clock-lane-bookbindery-delivery-bench") lena (village.one bindery.id "stewards")
      huw (village.one bindery.id "workers") ruth (village.fact "ruth-lang") santi (village.fact "santi-vega")
      hazel (village.one bindery.id "street") lane (village.fact "clock-lane")
      first-squares "fox-four-squares" last-squares "fox-two-squares"
      offcut "fox-cloth-offcut" book "fox-story-book" return-pocket "borrowed-sam-pocket")
(assert (= "staff" (get bindery.fields "access")))
(assert (= bindery.id (huw.one "works-at") (slip.one "owner") (brush.one "owner")))
(assert (= bindery.id (shelf.one "building") (bench.one "building")))
(assert (= (get (village.initial-placement slip.id) 0) shelf.id))
(assert (= (get (village.initial-placement brush.id) 0) bench.id))
(assert (= 9 (get slip.fields "count")))
(assert (bindery.allowed? "manage" lena.id))
(assert (slip.allowed? "shift" lena.id))
(assert (= huw.id (ruth.one "parent")))
(assert (= lena.id (santi.one "parent")))
(assert (in hazel.id (lane.targets "joins")))
(defn paper-answer [w]
  (cond (= (.get w.positions last-squares) book) "All six squares became pages. No clean squares remain."
        (= (.get w.positions first-squares) book) "Four squares became pages and Santi used the two remaining squares for endings."
        (in "heard-choice" w.story) "Six squares can make a six-page book or a four-page book with two squares left."
        True "Ruth has six clean squares and has not chosen their use."))
(defn cloth-answer [w]
  (cond (in "six-pages" w.story) "The offered offcut became the hinge of the six-page book." (in "four-pages" w.story) "The offered offcut became the hinge of the four-page book." (in "heard-lena" w.story) "Lena offered one offcut, separate from the nine pieces on the stock slip." True "Lena has not offered the offcut yet."))
(defn story-answer [w]
  (cond (in "six-pages" w.story) "The fox moves through six stages, including a full page to pause and listen." (in "four-pages" w.story) "The fox reaches the gate in four pages; Santi drew two possible endings." (in "tried-pages" w.story) "Both orders tell the story; the longer one gives the fox more steps." True "The children have not tried the page orders yet."))
(defn gate-answer [w]
  (cond (in "ask-gate" w.story) "Santi wants the fox to have a way home as well as a way in." True "Santi has not explained his gate idea."))

(setv story-type
 (connected-story "Six Squares for a Fox" lane.id
 "On Clock Lane, Ruth and Santi have six clean paper squares and one unfinished story about a fox. Ruth wants the pictures to move in small steps. Santi wants a way to make up what happens at the gate. Huw has offered to meet them outside his workplace on Hazel Crescent. Neither child has marked the paper yet."
 "Try both page orders and agree how to use the six squares."
 {"six-pages" #("six-pages" "The long shared book uses all six squares and leaves the ending to be spoken.") "four-pages" #("four-pages" "The shorter book leaves two squares for Santi’s drawn endings.")}
 #(
  (Beat "heard-ruth" "heard-ruth" ruth.id
   "Ruth has a small story about a fox crossing a garden. ‘I want Santi to see the fox move,’ she says, turning her hands like pages. ‘I have six clean squares left. I was going to make a little book with all six, but then there would be no spare squares for him to draw his own ending.’ You ask whether she would rather make a book or leave him a choice. ‘I don't know yet. Let's find out what each would need.’"
   "Ruth has six clean squares and wants both a moving fox and room for Santi to contribute." :pattern "ask ?thing about the story")
  (Beat "heard-santi" "heard-santi" santi.id
   "Santi points to the place where Ruth's fox reaches the gate. ‘Does it go in?’ he asks. Ruth says she has not decided. You ask whether he would rather see the fox move or draw the gate himself. He puts one hand on each of the two piles Ruth has marked. ‘Can I try both before I choose?’ Ruth nods. She asks you to find Huw outside the bindery, where he promised to show them how to join pages."
   "Santi wants to try both a moving picture and drawing an ending before choosing." :pattern "ask ?thing about the fox" :after #("heard-ruth"))
  (Beat "heard-huw" "heard-huw" huw.id
   "Huw meets you on Hazel Crescent outside the bookbindery. ‘The workshop is for staff,’ he says. ‘Show me the squares here and I'll bring out anything I can offer.’ He lays one square beside another without folding either. ‘A six-page book would use every square. A four-page book could tell the same story in fewer pictures and leave two for Santi. We can try the order with our fingers before we mark the clean paper.’"
   "Huw offered to plan outside: six pages use all six squares; four pages leave two." :pattern "ask ?thing about joining pages" :after #("heard-santi"))
  (Beat "heard-lena" "heard-lena" lena.id
   "Lena comes out when Huw calls. As steward she can use the bindery's things; she asks you to wait outside while she checks. She returns with a small offcut she has agreed the children may use as a hinge. ‘The stock slip inside says nine pieces are accounted for; this spare is separate and I have set it aside for you,’ she says. ‘Don't go in for tools. Huw can bring the finished work out.’ She puts the offcut beside the six squares and closes the staff door."
   "Lena checked the stock and offered one separate cloth offcut for the children’s book." :pattern "ask ?thing about the spare cloth" :after #("heard-huw") :reveal #(#(offcut hazel.id)))
  (Beat "tried-pages" "tried-pages" huw.id
   "Huw points to the six squares in order: fox, path, gate, pause, opening, garden. Ruth moves her finger along them and makes the fox take a little step at each page. ‘Six pictures give the movement time,’ Santi says. Huw then asks them to cover the path and pause squares. The remaining four still tell a complete story, but the fox reaches the gate sooner. Ruth tries both sequences again without drawing on any of the clean paper."
   "The six-page version gives the fox six stages; the four-page version still tells the story." :pattern "try the page order with ?thing" :after #("heard-lena"))
  (Beat "heard-choice" "heard-choice" santi.id
   "Santi points to the four-page order. ‘With two left I can draw a gate that opens both ways,’ he says. Ruth traces the six-page order. ‘With all six we can show the fox stopping to listen first.’ Huw says the single cloth offcut can bind either version; it is not enough to make two separate books. Santi agrees to a shared book if the six-page version is chosen. Ruth agrees that his two loose squares can carry his own ending if they choose four."
   "Ruth and Santi accept either a six-page shared book or a four-page book and two drawing squares." :pattern "discuss the choices with ?thing" :after #("tried-pages"))
  (Beat "check-cover" "check-cover" ruth.id
   "You ask whether the first square must be a cover instead of a picture. Ruth turns it over. On one side she can write the title; on the other she can draw the fox. Huw says a cover can serve as the first page if they are careful to leave room for the hinge. Santi points to the blank corner where the cloth will go. Ruth keeps the fox away from that edge. This lets the children count all six squares as pages without needing to invent a seventh."
   "Ruth planned a title on the outside of the first page and left room for the hinge." :pattern "check the cover with ?thing" :after #("tried-pages"))
  (Beat "six-pages" "six-pages" huw.id
   "Ruth chooses the six-page book after Santi agrees. Huw takes the six marked squares and the offered cloth offcut inside, joins them, and brings the book back out. They turn the pages together: fox, path, gate, pause, opening, garden. Santi makes the fox stop and listen at the fourth page. There are no clean squares left for a separate ending today, so Ruth leaves a space in the last picture where they can talk about what happens next."
   "The six-page book used six squares and one cloth offcut; no clean squares remain." :pattern "make the six page book with ?thing" :after #("heard-choice") :group "paper"
   :reveal #(#(book hazel.id) #(first-squares book) #(last-squares book) #(offcut book) #(ruth.id hazel.id) #(santi.id hazel.id)))
  (Beat "four-pages" "four-pages" huw.id
   "Ruth chooses the four-page book and gives Santi the other two squares. Huw joins the four marked pages with the offered offcut and brings the book outside. Santi draws a gate on the first square and a path back out on the second. He sets both pictures beside the book. The children read the short book twice, once with each ending."
   "The four-page book used four squares and one cloth offcut; Santi used two squares for endings." :pattern "make the four page book with ?thing" :after #("heard-choice") :group "paper"
   :reveal #(#(book hazel.id) #(first-squares book) #(last-squares hazel.id) #(offcut book) #(ruth.id hazel.id) #(santi.id hazel.id)))
  (Beat "ask-gate" "ask-gate" santi.id
   "You ask Santi why the gate needs to open both ways. ‘The fox might want to come home,’ he says. Ruth had drawn only the way into the garden. She turns her page around and sees that she has not shown the path on the other side. ‘I could leave the last page open to either idea,’ she says. Santi agrees that even if they use all six squares, he can tell her which way he wants the fox to go."
   "Santi wants the fox to have a way home as well as a way into the garden." :pattern "ask ?thing about the gate" :after #("heard-santi"))
  (Beat "ask-pause" "ask-pause" ruth.id
   "Ruth acts out the pause at the gate. She holds her finger still, then cups her hand behind her ear. ‘The fox hears something. I don't have to say what it is straight away.’ You try skipping the pause. The fox is already in the garden before Santi can guess. Santi says he likes the surprise, but he also likes making up what the fox heard. Ruth says either version can include a question even if only the longer book gives the pause its own page."
   "Ruth explained why a separate pause page gives Santi time to guess." :pattern "ask ?thing about the pause" :after #("heard-ruth"))
  (Beat "check-stock" "check-stock" lena.id
   "Lena describes the stock slip she checked inside. ‘Nine pieces are listed for the bindery's own work. The offcut I offered is separate; I won't count it twice or ask you to take something from the shelf.’ You ask if one offcut can make two hinges. She holds its two ends together. ‘Not strong ones. It will bind either one book of four pages or one of six, but not two books that can be handled on their own.’ You leave the choice on the outside table."
   "The bindery has nine recorded pieces; the separate offered offcut makes one book hinge." :pattern "ask ?thing to explain the stock" :after #("heard-lena"))
  (Beat "try-fold" "try-fold" huw.id
   "Huw gives you a used piece of paper to practice a fold, keeping the six clean squares aside. You fold it sharply and the edge turns uneven. He opens it and suggests matching the corners before pressing. Ruth does this and Santi holds the far side. ‘Now I can turn it without tearing the corner,’ Santi says. Huw explains that he will do the final join inside, but the practice lets the children decide how the book should open."
   "The children practiced matching corners on used paper before committing the clean squares." :pattern "practice a fold with ?thing" :after #("heard-huw"))
  (Beat "test-four" "test-four" ruth.id
   "Ruth tells the story using only the four positions. She has to put the path and gate in one picture. Santi stops her. ‘Where does the fox listen?’ Ruth points to the edge of the gate. They agree that the fox can pause there, even without a separate page. The story is quicker and the pause is smaller, but it still gives Santi a chance to answer. You count the two untouched squares beside it and leave them clean."
   "The four-page version can include a smaller pause at the gate and leaves two squares." :pattern "try the short story with ?thing" :after #("tried-pages"))
  (Beat "test-six" "test-six" santi.id
   "Santi turns six imaginary pages while Ruth names each scene. At the pause he holds his hand still for a count of three. ‘I thought it heard me,’ he says, then moves to the opening. You ask whether he wants to draw too. He says he can tell the ending aloud if the paper is all in the book. Ruth repeats that to make sure she has heard him: no spare squares, but both of them can still choose what to say on the last page."
   "Santi tried the full six-stage movement and offered to tell an ending aloud." :pattern "try the long story with ?thing" :after #("tried-pages"))
  (Beat "ask-return" "ask-return" lena.id
   "You ask what happens to the cloth if the children wait until tomorrow. Lena says she can keep the offcut with their names, but the clean squares belong to Ruth and should go home with her. ‘No one has to choose while they are tired,’ she adds. Ruth looks at Santi, who is still turning imaginary pages. They decide they are ready to choose today, knowing that waiting would also have been possible."
   "Lena offered to keep the offcut if the children needed to choose another day." :pattern "ask ?thing about waiting" :after #("heard-choice")))
 :rooms [lane.id hazel.id]
 :cast {ruth.id lane.id santi.id lane.id huw.id hazel.id lena.id hazel.id}
 :props {first-squares lane.id last-squares lane.id offcut None book None}
 :local {first-squares (Entity "feature" "the first four squares" #("four squares") "Four squares of paper for the story about the fox.")
         last-squares (Entity "feature" "the last two squares" #("two squares") "Two squares of paper for the story about the fox.")
         offcut (Entity "feature" "the cloth offcut" #("offcut") "Lena offered this cloth for the book's hinge.")
         book (Entity "feature" "the fox book" #("book") "Ruth's fox story has a cloth hinge.")}
 :open-holders {book "in"}
 :aliases {ruth.id #("ruth") santi.id #("santi") huw.id #("huw") lena.id #("lena")}
 :answers {"paper" paper-answer "cloth" cloth-answer "story" story-answer "gate" gate-answer}
 :village village))
(defclass FoxBook [story-type]
  (setv import-views {#("fernwick-return-drawing" "sam-spare-flat-pocket")
                      (ItemView return-pocket (Entity "item" "Sam's spare flat pocket" #("flat pocket" "spare pocket")
                        "A flat pocket with a flap that Sam tested with a blank sheet at the library."))}
        open-holders (| story-type.open-holders {return-pocket "in"})
        answers (| story-type.answers {"where are santi's endings" (fn [w]
          (cond (= (.get w.positions last-squares) return-pocket)
                "Both of Santi's ending squares are flat in Sam's pocket beside the four-page book. He can take out the ending he chooses."
                (in "four-pages" w.story) "Santi's two loose ending squares are beside the four-page book."
                (in "six-pages" w.story) "All six squares are in the book. Santi can tell an ending aloud."
                True "Santi has not made the separate endings yet."))})
        beats (+ story-type.beats
                #((Beat "fit-return-pocket" "fit-fox-pocket" huw.id
                   "Huw opens Sam's pocket on the outside work place. He cuts two practice pieces to the size the children gave him and slides them into the pocket. They lie flat with room under the flap. He takes them out and hands you the empty pocket. ‘Let Santi check the fit with the actual squares on Clock Lane,’ he says. ‘The book is still his and Ruth's choice.’"
                   "Huw checked two practice pieces in Sam's pocket and asked Santi to try the actual squares."
                   :pattern "fit the spare pocket with ?thing" :after #("heard-choice") :carry #(return-pocket))
                  (Beat "offer-fox-pocket" "offer-fox-pocket" santi.id
                   "On Clock Lane, Santi slides his two clean squares into the tested pocket and shuts the flap. They fit without folding. He takes them back out before taking the empty pocket from you. ‘If there are two endings, I can keep them together and take one out when it's time,’ he says. If they use all six squares in the book, he will leave the pocket empty."
                   "Santi checked the fit with the two actual squares and took the empty pocket."
                   :pattern "offer the spare pocket to ?thing" :after #("fit-return-pocket") :carry #(return-pocket)
                   :reveal #(#(return-pocket santi.id))))))

  (defn play-beat [self beat]
    (when (and (= beat.id "four-pages") (= (.get self.positions return-pocket) santi.id))
      (setv beat (beat._replace
        :reply "Ruth chooses four pages and gives Santi the two remaining squares. Huw brings out the joined book. Santi draws a gate on one square and a path back out on the other, then slips both into Sam's tested pocket. He sets it beside the book. Ruth reads the short story once, and Santi takes out just the gate to show. For the next reading he puts it back and chooses the path. Both loose endings finish in the pocket beside the book."
        :reason "The four-page book keeps its cloth hinge and Sam's pocket holds Santi's two loose endings flat."
        :reveal (+ (tuple (gfor [item place] beat.reveal :if (!= item last-squares) #(item place)))
                   #(#(last-squares return-pocket) #(return-pocket hazel.id))))))
    (.play-beat (super) beat))

  (defn description [self item]
    (cond
      (and (= item book) self.ending)
        (cond (= (.get self.positions last-squares) book) "All six pictures are in the book, with a page for the fox to stop and listen."
              (= (.get self.positions last-squares) return-pocket) "The book has four pictures. Sam's pocket beside it holds Santi's two loose endings."
              True "The book has four pictures. Two more sit beside it so you can choose the ending.")
      (and (= item last-squares) (= self.ending "four-pages"))
        "Santi drew a gate on one square and a path back out on the other."
      True (.description (super) item))))
(setv story-type FoxBook)
(setv entry-room lane.id anchor-facts #("clock-lane-bookbindery-press-shelf-stock-slip" "clock-lane-bookbindery" "clock-lane-bookbindery-press-shelf" "clock-lane-bookbindery-delivery-bench-bench-brush" "lena-vega" "huw-lang" "ruth-lang" "santi-vega" "clock-lane" "hazel-crescent")
 walkthroughs {"six-pages" #("ask ruth about the story" "ask santi about the fox" "go to hazel crescent" "ask huw about joining pages" "ask lena about the spare cloth" "try the page order with huw" "go to clock lane" "discuss the choices with santi" "go to hazel crescent" "make the six page book with huw") "four-pages" #("ask ruth about the story" "ask santi about the fox" "go to hazel crescent" "ask huw about joining pages" "ask lena about the spare cloth" "try the page order with huw" "go to clock lane" "discuss the choices with santi" "go to hazel crescent" "make the four page book with huw")})
(setv optional-walkthroughs {"four-pages" #("ask ruth about the story" "ask ruth about the pause" "ask santi about the fox" "ask santi about the gate" "go to hazel crescent" "ask huw about joining pages" "practice a fold with huw" "ask lena about the spare cloth" "ask lena to explain the stock" "try the page order with huw" "go to clock lane" "try the short story with ruth" "check the cover with ruth" "try the long story with santi" "discuss the choices with santi" "go to hazel crescent" "ask lena about waiting" "make the four page book with huw")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
