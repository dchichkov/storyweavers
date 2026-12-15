"A sightline shifts between two blue dots on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "pio-kish-notebook")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock"))

(assert (= (notebook.one "owner") pio.id))
(assert (and (notebook.allowed? "shift" pio.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get pio.fields "pronouns") "he")
             (= (get aki.fields "pronouns") "they")
             (= (get huw.fields "pronouns") "he")))
(assert (and (in huw.id (pio.targets "neighbor"))
             (= (get huw.fields "role") "bookbinder")))
(assert (and (= (road.attribute "access") "open")
             (in "clock-lane" (road.targets "joins"))
             (= (get home.fields "access") "family")
             (= (notebook.one "kept-at") home.id)))

(setv entry-room road.id
      anchor-facts #("pio-kish-notebook" "pio-kish" "aki-kish" "huw-lang"
                     "hazelcross-25-long-paddock" "long-paddock" "clock-lane")
      table "pio-dots-table"
      near-rest "pio-dots-near-rest"
      shifted-rest "pio-dots-shifted-rest"
      far-rest "pio-dots-far-rest"
      first-mark "pio-dots-first-mark"
      side-mark "pio-dots-side-mark"
      near-card "pio-dots-near-card"
      far-card "pio-dots-far-card"
      bead "pio-dots-eye-bead"
      strip "pio-dots-note-strip")

(defn notebook-place [w] (at-item w notebook.id))
(defn near-place [w] (at-item w near-card))
(defn bead-place [w] (at-item w bead))
(defn prediction [w]
  (if (in "predict" w.story)
    "You predicted that the dots would still look like one dot from the side. Aki thought so too."
    "You haven't predicted what the dots will look like from the side yet."))
(defn sight [w]
  (cond
    (not (in "first-view" w.story))
      "The first view hasn't been set up yet."
    (not (in "side-view" w.story))
      "From the first mark, the near dot covers the far dot."
    (in "slide-card" w.story)
      "The near card has been shifted. From the side mark the two dots now look like one; the first view hasn't been checked again."
    (in "return-view" w.story)
      "The near card hasn't been shifted. From the first mark its dot covers the far dot, as it did earlier."
    True
      "From the side mark the two dots can be seen separately. They looked like one from the first mark."))
(defn plan [w]
  (cond
    (in "choose-slide" w.story)
      (if (in "slide-card" w.story)
        "Pio chose the side view, and Aki has shifted the near card."
        "Pio chose to make the dots line up from the side. The near card hasn't moved yet.")
    (in "choose-keep" w.story)
      (if (in "write-strip" w.story)
        "Pio chose to keep the first arrangement and record both views. The note strip is on the table."
        "Pio chose to keep the first arrangement and record both views. He hasn't written the strip yet.")
    (in "options" w.story)
      "Pio is thinking about whether to shift the near card or keep it where it is."
    True
      "Pio hasn't chosen an arrangement yet."))

(setv story-type
 (connected-story
  "Pio and the Two Blue Dots"
  road.id
  "Aki stops short on Long Paddock. ‘There's only one dot!’ they say. Huw steps to one side and sees two. On a small table outside 25 Long Paddock, two cards stand one behind the other. Pio wants a note of what people can actually see. Aki wants to find out which of them is right, and Huw is already looking for a way to show the difference."
  "Help the three test the dots from two places, then leave an arrangement Pio can use."
  {"slide-end" #("side-line" "The near card stays at the shifted rest, lined up from the side.")
   "keep-end" #("first-line" "The near card stays at its first rest, with a note of the two views.")}
  #((Beat "notice" "notice-trouble" pio.id
     "Pio holds up a hand before anyone touches the cards. ‘I was going to note the view, but now I'm not sure which view I mean.’ Aki peers along the table, while Huw bends to look from beside it. The blue dots are the same size. A little space between the cards is enough to make both people sure of what they saw."
     "Pio wants to record the view without confusing the two places."
     :pattern "notice the trouble with ?thing")
    (Beat "fetch-book" "fetch-book" pio.id
     "Pio goes to his home and comes back with his small tan notebook. He holds it closed in his left hand. ‘It's paper, and I use it to record things,’ he says. ‘I'll handle it. You can help me decide what to write.’ Aki watches the cards instead of the book. Huw waits by the table, turning his head to see both dots again."
     "Pio brought his own notebook outside and holds it."
     :after #("notice") :reveal #(#(notebook.id pio.id))
     :pattern "ask ?thing to bring his notebook")
    (Beat "place-book" "place-book" pio.id
     "Pio sets the notebook on the clear end of the table, away from the cards. Its plain tan cover catches the soft light; the gray trim is easy to see against the wood. ‘Now my hands are free,’ he says. He has not written anything about the dots. Aki points to a mark on the ground and asks you to stand there."
     "Pio placed his notebook on the table."
     :after #("fetch-book") :reveal #(#(notebook.id table))
     :pattern "ask ?thing to set out the notebook")
    (Beat "set-cards" "set-cards" aki.id
     "Aki sets the two blue dot cards upright at their rests, one near the front of the table and one farther back. ‘From here the first one hides the other,’ they say softly. Huw points out a second rest beside the near card. Aki leaves that rest empty. The cards stay still while you find the first mark on the ground."
     "Aki set the near and far cards at their first rests."
     :after #("place-book")
     :reveal #(#(near-card near-rest) #(far-card far-rest))
     :pattern "help ?thing set the cards")
    (Beat "first-view" "first-view" aki.id
     "You stand at the first mark and set the little eye bead on it, so everyone can see which place you used. The near blue dot covers the far one. Aki leans beside you and closes one eye. ‘One dot,’ they say, then smile. Huw doesn't move either card. He asks what you think will happen if you step sideways."
     "The first mark gives a view of one dot covering the other."
     :after #("set-cards") :reveal #(#(bead first-mark))
     :pattern "sight the dots beside ?thing")
    (Beat "predict" "predict-side" aki.id
     "You predict that the dots will still look like one from the side. ‘I think so too,’ Aki says. ‘They're one behind the other, aren't they?’ Huw gives a small smile but doesn't answer for you. Pio opens his notebook to a page and waits, his pencil above it. Nothing on the table has moved since you took the first view."
     "You and Aki predicted that the dots would still look like one from the side."
     :after #("first-view") :pattern "predict one dot with ?thing")
    (Beat "side-view" "side-view" aki.id
     "You step to the side mark and move the eye bead there. The cards remain at their rests. Aki follows, careful not to lean over the table, and Huw gives you room. A breeze lifts the edge of Pio's page; he holds it down. ‘Don't tell me yet,’ Aki says. ‘Let me find the near dot first.’"
     "The eye bead now marks the side view; the cards have not moved."
     :after #("predict") :reveal #(#(bead side-mark))
     :pattern "shift the sightline with ?thing")
    (Beat "check-side" "check-side" aki.id
     "‘Oh!’ Aki points without touching. From this side the far blue dot shows beside the near one. They look back toward the first mark, then at the two dots again. ‘I thought they'd stay together. I was wrong.’ Pio lowers his pencil. Huw says, ‘You were right about what you saw before. The place you looked from changed.’"
     "The side view showed two dots, against the prediction."
     :after #("side-view") :pattern "compare the dots with ?thing")
    (Beat "options" "weigh-options" huw.id
     "Huw puts a finger near the empty rest, without moving a card. ‘Shift the near one there and the dots should line up from this side. Or leave it and note both views.’ Pio wants a useful record; Aki likes the surprise of finding the second dot. You can help Pio choose. The near card is still at its first rest."
     "Huw suggested shifting the near card or keeping both original views."
     :after #("check-side") :pattern "weigh the two views with ?thing")
    (Beat "choose-slide" "choose-slide" pio.id
     "You suggest making the side view into one dot. Pio considers the empty rest and nods. ‘Let's try that. I want to know whether a small shift is enough.’ Aki puts a hand near the card but waits for the next step. Pio's choice hasn't moved it, and the eye bead remains at the side mark."
     "Pio chose to try lining up the dots from the side."
     :after #("options") :group "dots-plan"
     :pattern "choose the side line with ?thing")
    (Beat "slide-card" "slide-card" aki.id
     "At your signal, Aki lifts the near card and sets it at the empty rest beside its first one. The far card stays where it was. ‘That much?’ they ask, holding their hand clear so you can look. From the side mark the near blue dot now covers the far dot. The first rest is empty, and the eye bead hasn't moved."
     "Aki shifted the near card to the other rest."
     :after #("choose-slide") :reveal #(#(near-card shifted-rest))
     :pattern "shift the near card with ?thing")
    (Beat "check-slide" "check-slide" huw.id
     "You and Huw look from the side mark. He bends a little, then straightens. ‘One blue dot from here,’ he says. ‘The far card is still there, though.’ Aki looks along the table from beside you and laughs. Pio makes a small drawing in his notebook, showing the near card at its new rest and the bead at the side."
     "Huw checked the new side view and Pio drew the arrangement."
     :after #("slide-card") :pattern "check the side line with ?thing")
    (Beat "slide-end" "finish-slide" pio.id
     "Pio leaves the notebook open on the table beside the cards. ‘I'll keep this view for a little while,’ he says. Aki points to the empty first rest and tells Huw how little they had to move the card. Huw looks from the side once more, then steps back. The shifted near card stays at its new rest."
     "The shifted card remains in place for the side view."
     :after #("check-slide") :pattern "finish the side line with ?thing")
    (Beat "choose-keep" "choose-keep" pio.id
     "You suggest keeping the cards as they are and recording what each place shows. Pio taps the edge of his notebook. ‘That gives me two things to compare, not just one line.’ Aki likes that someone coming to the first mark can still find the second dot by stepping sideways. The choice itself leaves both cards and the bead where they were."
     "Pio chose to keep the cards at their original rests."
     :after #("options") :group "dots-plan"
     :pattern "choose both views with ?thing")
    (Beat "write-strip" "write-strip" pio.id
     "Pio writes in his notebook, then makes a short note strip: ‘First mark: one dot. Side mark: two.’ He places the strip on the table beside the book. ‘Now someone can try it without hearing us first,’ he says. Aki reads the words aloud. Neither card has moved, and the bead still marks the side view."
     "Pio recorded both views and placed a note strip on the table."
     :after #("choose-keep") :reveal #(#(strip table))
     :pattern "record the two views with ?thing")
    (Beat "return-view" "return-view" aki.id
     "You step back to the first mark with Aki and move the eye bead back there. The near dot again covers the far one. Aki leans sideways just enough to see the second dot appear. ‘There you are,’ they say, and return to the mark. Huw stays clear of the table. The near card remains at its first rest."
     "The bead returned to the first mark and the original view was checked."
     :after #("write-strip") :reveal #(#(bead first-mark))
     :pattern "return to the first view with ?thing")
    (Beat "keep-end" "finish-keep" pio.id
     "Pio leaves his open notebook and the note strip on the table. He asks Aki not to tell the next visitor where the second dot is until they've had a chance to look. ‘I'll try,’ Aki says, with a quick smile. The near card stays at its first rest; the bead at the first mark is ready to show where to begin."
     "The original card arrangement remains with a note of both views."
     :after #("return-view") :pattern "finish the two views with ?thing")
    (Beat "paper-talk" "talk-paper" pio.id
     "Pio turns a corner of a page between his fingers. ‘The book is small enough for my hand. I like having a place to write what I noticed, even when I have to change my mind later.’ The paper makes a soft sound. He doesn't offer the book to anyone; he is happy for you to tell him what you see."
     "Pio described why he uses his small paper notebook."
     :after #("place-book") :pattern "ask ?thing about the paper")
    (Beat "old-view" "recall-first" aki.id
     "Aki thinks back to the first mark. ‘The near dot covered the far dot. I couldn't see the second one from there, so I said there was only one.’ They lift their shoulders a little. ‘I should have said I could only see one.’ They remember Huw looking from beside the table before the test began."
     "Aki described what they saw from the first mark earlier."
     :after #("check-side") :pattern "ask ?thing about the first view")
    (Beat "card-talk" "talk-cards" huw.id
     "Huw holds his hands apart to show the space between the cards, without touching either one. ‘A small space can make a big difference to a view,’ he says. He works with books, where a page edge can hide another edge in much the same way. Aki tries his hand gesture and makes the gap much too wide; Huw smiles."
     "Huw compared the card edges with the edges of pages."
     :after #("set-cards") :pattern "ask ?thing about the card edges")
    (Beat "note-talk" "talk-record" pio.id
     "‘A drawing can show where I stood,’ Pio says, ‘but I want the words to say what I saw as well.’ He points to the first mark, then to the side mark. He explains that a note saying only ‘one dot’ would leave out which place he used. Aki says they would like someone else to try the view without being told the answer."
     "Pio explained why the place matters to his record."
     :after #("options") :pattern "ask ?thing about the record"))
  :rooms [road.id "clock-lane" home.id]
  :closed [home.id]
  :cast {pio.id road.id aki.id road.id huw.id road.id}
  :props {notebook.id home.id
          table road.id
          near-rest table shifted-rest table far-rest table
          first-mark road.id side-mark road.id
          near-card None far-card None bead None strip None}
  :local {table (Entity "feature" "the dot table" #("table")
                   "A small table with room for the cards and Pio's notebook.")
          near-rest (Entity "feature" "the first card rest" #("first rest")
                       "A rest near the front of the table.")
          shifted-rest (Entity "feature" "the side card rest" #("side rest")
                          "An empty rest beside the first card rest.")
          far-rest (Entity "feature" "the far card rest" #("far rest")
                      "A card rest farther back on the table.")
          first-mark (Entity "feature" "the first mark" #("first mark")
                        "A mark on the ground in front of the table.")
          side-mark (Entity "feature" "the side mark" #("side mark")
                       "A mark on the ground to one side of the first mark.")
          near-card (Entity "feature" "the near card" #("near card")
                       "An upright card with a blue dot.")
          far-card (Entity "feature" "the far card" #("far card")
                      "An upright card with a blue dot the same size as the near dot.")
          bead (Entity "feature" "the eye bead" #("bead")
                  "A little bead used to show the place a person looks from.")
          strip (Entity "feature" "the note strip" #("strip")
                   "Pio's note says the first mark shows one dot and the side mark shows two.")}
  :fixtures [notebook.id table near-rest shifted-rest far-rest first-mark side-mark
             near-card far-card bead strip]
  :open-holders {table "on" near-rest "on" shifted-rest "on" far-rest "on"
                 first-mark "on" side-mark "on"}
  :aliases {pio.id #("pio") aki.id #("aki") huw.id #("huw")
            notebook.id #("notebook")}
  :answers {"where is pios notebook" notebook-place
            "where is the near card" near-place
            "where is the eye bead" bead-place
            "what did aki predict" prediction
            "what can be seen" sight
            "what is pio planning" plan}
  :village v))

(setv common
 #("notice the trouble with pio"
   "ask pio to bring his notebook"
   "ask pio to set out the notebook"
   "help aki set the cards"
   "sight the dots beside aki"
   "predict one dot with aki"
   "shift the sightline with aki"
   "compare the dots with aki"
   "weigh the two views with huw"))

(setv walkthroughs
 {"slide-end"
  (+ common #("choose the side line with pio"
              "shift the near card with aki"
              "check the side line with huw"
              "finish the side line with pio"))
  "keep-end"
  (+ common #("choose both views with pio"
              "record the two views with pio"
              "return to the first view with aki"
              "finish the two views with pio"))})

(setv optional-walkthroughs
 {"keep-end"
  (+ common #("go to clock lane"
              "go to long paddock"
              "choose both views with pio"
              "record the two views with pio"
              "return to the first view with aki"
              "ask pio about the paper"
              "ask aki about the first view"
              "ask huw about the card edges"
              "ask pio about the record"
              "finish the two views with pio"))})
