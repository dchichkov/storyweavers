"Where Does Here Mean?"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) niall (v.fact "niall-price") home (v.one niall.id "home") road (v.one home.id "street") sue (v.fact "sue-hale") zora (v.fact "zora-fay") blue "niall-here-blue-tray" red "niall-here-red-tray" middle "niall-here-middle-place" table "niall-here-table" card "niall-here-direction" book "niall-here-practice-book" sue-mark "niall-here-sue-mark" zora-mark "niall-here-zora-mark" note "niall-here-note")
(assert (= "librarian" (get niall.fields "role")))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in zora.id (niall.targets "neighbor")))
(defn reading-answer [w] (cond (in "compare-answers" w.story) "Sue pointed to the blue tray and Zora pointed to the red tray for the original middle card. Both were responding to the same words, and the word here did not distinguish the trays." (in "ask-zora" w.story) "Sue pointed to the blue tray and Zora pointed to the red tray; their answers have not yet been compared." (in "ask-sue" w.story) "Sue pointed to the blue tray; Zora has not yet answered." True "Neither reader has yet pointed to a tray."))
(defn direction-answer [w] (cond (in "write-blue" w.story) "The middle card now says to put the returned book in the blue tray." (in "move-card" w.story) "The original card still says put the returned book here, and now sits on the blue tray itself." (in "prepare" w.story) "The original card says put the returned book here and sits between the two trays." True "The direction card has not yet been set out."))
(defn book-answer [w] (cond (in "test-revised" w.story) "After reading the revised middle card, Sue put the practice book in the blue tray." (in "test-moved" w.story) "After seeing the original card on the blue tray, Zora put the practice book in that tray." True "The practice book has not yet been put into either tray.") )
(setv story-type (connected-story "Where Does Here Mean?" road.id
 "On public Kingfisher Way, librarian Niall has made a small practice return station with two trays. His card says ‘put the returned book here’ but stands between them. Sue points to one tray and Zora to the other. Niall wants to make the direction usable without pretending either reader saw the word here as a name for a particular tray."
 "Ask both readers, test the ambiguous direction, then change the words or the card's actual position."
 {"finish-words" #("finish-words" "The middle card names the blue tray and Sue returns the practice book there.") "finish-place" #("finish-place" "The original card moves onto the blue tray and Zora returns the practice book there.")}
 #((Beat "ask-niall" "ask-niall" niall.id
  "Niall, a librarian, has brought a separate practice book and two trays outside his family home on Kingfisher Way. ‘I wrote a direction for a returned book,’ he says. ‘I thought here was clear, but I placed the card between the trays. I want to hear how a reader actually understands it before I change anything.’"
  "Niall offered a public practice station with a direction between two trays." :pattern "ask ?thing about the direction")
 (Beat "ask-sue-needs" "ask-sue-needs" sue.id
  "Sue says she would like to put a returned book where Niall can find it, without having to guess which tray he meant. She is willing to say her first answer and change it if the direction becomes clearer. She asks him not to treat a guess at an unclear card as a mistake on her part."
  "Sue wants the intended return tray clear without being held responsible for guessing." :pattern "ask ?thing about returning a book" :after #("ask-niall"))
 (Beat "ask-zora-needs" "ask-zora-needs" zora.id
  "Zora says she can give her own answer without being told Sue is right. She expects the card to refer to a place, but will not assume the two trays are already labelled. Niall says they can mark each answer with a separate small token and compare them afterward."
  "Zora agreed to give a separate first reading." :pattern "ask ?thing about reading it" :after #("ask-sue-needs"))
 (Beat "prepare" "prepare" niall.id
  "Niall sets the blue and red trays on a clear public-side table, with his direction card at the marked middle place between them. The card reads ‘put the returned book here’. A separate practice book waits on the table until the group has a usable direction. Sue's and Zora's small answer markers and a note lie beside it."
  "Niall prepared two trays and the original card between them." :pattern "prepare the return station with ?thing" :after #("ask-zora-needs") :reveal #(#(table road.id) #(blue table) #(red table) #(middle table) #(card middle) #(book table) #(sue-mark table) #(zora-mark table) #(note table)))
 (Beat "read-card" "read-card" sue.id
  "Sue reads the original card aloud: ‘Put the returned book here.’ Niall asks her not to move the book yet. She can see a blue tray on one side and a red tray on the other; the card itself is between them. Zora waits to give her own answer."
  "Sue read the original direction between the two trays." :pattern "read the direction with ?thing" :after #("prepare"))
 (Beat "ask-sue" "ask-sue" sue.id
  "Sue points to the blue tray as her first reading of ‘here’. She puts her own small answer marker at that tray. Niall thanks her without saying the answer was right or wrong. The practice book stays where it is while Zora makes her own choice."
  "Sue marked the blue tray as her first reading." :pattern "mark sues first answer with ?thing" :after #("read-card") :reveal #(#(sue-mark blue)))
 (Beat "ask-zora" "ask-zora" zora.id
  "Without using Sue's answer as a correction, Zora points to the red tray. She puts her separate marker there. She says the middle card seemed close to that tray from where she stood. Niall now has two actual answers to compare, and neither person has moved the practice book."
  "Zora marked the red tray as her first reading." :pattern "mark zoras first answer with ?thing" :after #("ask-sue") :reveal #(#(zora-mark red)))
 (Beat "compare-answers" "compare-answers" niall.id
  "Niall looks at Sue's marker on blue and Zora's on red. The card's word ‘here’ does not name either tray, so the two answers show that this setup can be understood in different ways. He intended the blue tray. He thanks both readers and says the solution must make that plan available to a new reader."
  "Niall compared the two different readings and named blue as his plan." :pattern "compare the first answers with ?thing" :after #("ask-zora"))
 (Beat "check-trays" "check-trays" zora.id
  "Zora checks that the blue and red trays are separate and both remain accessible from the public side. Niall points to the blue tray as the intended return place. The practice book still waits outside both trays; neither reader's first marker has become a book return."
  "Zora checked the two actual trays and Niall's intended blue place." :pattern "check the two trays with ?thing" :after #("compare-answers"))
 (Beat "compare-plans" "compare-plans" sue.id
  "Sue compares two changes. Niall can keep the card in the middle but change it to name the blue tray, or keep the original words and place the card on the blue tray itself. Either plan needs another reading with the actual book. Zora agrees the two original answers can remain on their markers as evidence of the first setup."
  "Sue compared naming blue in words with moving the original card onto blue." :pattern "compare the direction changes with ?thing" :after #("check-trays"))
 (Beat "choose-words" "choose-words" niall.id
  "Niall chooses to keep the card at the middle place and change its words. Sue agrees to try the revised direction using the actual practice book. The original card has not yet been changed, and the book has not yet moved."
  "Niall chose to name the blue tray in the middle card's words." :pattern "choose to change the words with ?thing" :after #("compare-plans") :group "choice")
 (Beat "write-blue" "write-blue" niall.id
  "Niall changes his own middle card: ‘Put the returned book in the blue tray.’ It stays between the trays. Sue reads the colour name and points to the blue tray. The practice book remains outside both trays until she tests the revised direction."
  "Niall changed the middle card to name the blue tray." :pattern "write the blue direction with ?thing" :after #("choose-words"))
 (Beat "test-revised" "test-revised" sue.id
  "Sue reads the revised card and puts Niall's practice book into the blue tray. She points out the colour word she used. The red tray remains empty of the book. Niall records that the word change worked for this reader and this setup, without promising that every direction is now clear."
  "Sue followed the revised words and put the practice book in blue." :pattern "return the book by the words with ?thing" :after #("write-blue") :reveal #(#(book blue)))
 (Beat "finish-words" "finish-words" niall.id
  "Niall checks the practice book in the blue tray and his revised card at the middle place. Sue and Zora's first-answer markers remain in different trays, showing why the original direction needed a change. The note says Sue followed the new colour words; no real library loan is claimed."
  "The middle card names blue and Sue placed the practice book there." :pattern "finish the word change with ?thing" :after #("test-revised") :group "ending")
 (Beat "choose-place" "choose-place" niall.id
  "Niall chooses to keep the original words and move his card onto the blue tray itself. Zora agrees to try the moved direction using the actual practice book. The card is still between the trays until Niall moves it, and the book has not yet moved."
  "Niall chose to move the original card onto the intended blue tray." :pattern "choose to move the card with ?thing" :after #("compare-plans") :group "choice")
 (Beat "move-card" "move-card" niall.id
  "Niall puts the original ‘put the returned book here’ card directly on the blue tray. He does not change its words. Zora points to the card on the tray rather than to its earlier middle place. The practice book remains outside both trays until she tests the moved direction."
  "Niall moved the original card onto the blue tray without changing its words." :pattern "move the card onto blue with ?thing" :after #("choose-place") :reveal #(#(card blue)))
 (Beat "test-moved" "test-moved" zora.id
  "Zora sees the unchanged card directly on the blue tray and puts Niall's practice book into that tray. She points to the card's new position. The red tray remains empty of the book. Niall records that the placement change worked for this reader and this setup, without promising that every use of here is clear."
  "Zora followed the moved card and put the practice book in blue." :pattern "return the book by the place with ?thing" :after #("move-card") :reveal #(#(book blue)))
 (Beat "finish-place" "finish-place" niall.id
  "Niall checks the practice book and the original card together on the blue tray. Sue and Zora's first-answer markers remain in different trays, showing why the original middle position needed a change. The note says Zora followed the card's new place; no real library loan is claimed."
  "The unchanged card and practice book are together on the blue tray." :pattern "finish the place change with ?thing" :after #("test-moved") :group "ending")
 (Beat "ask-original" "ask-original" niall.id
  "Niall says he intended the blue tray when he wrote ‘here’, but the middle card did not tell a reader that plan. He can take responsibility for making the direction clearer without calling Sue or Zora wrong. The original wording and position are separate things he can change."
  "Niall distinguished his intended tray from the original unclear direction." :pattern "ask ?thing about the first plan" :after #("compare-answers"))
 (Beat "ask-markers" "ask-markers" sue.id
  "Sue points to her marker on blue and Zora's separate marker on red. The markers record their first readings; they are not actual returned books. Moving the practice book later will be a separate action and will not remove what the first test showed."
  "Sue distinguished the first-answer markers from the actual book." :pattern "ask ?thing about the answer markers" :after #("ask-zora"))
 (Beat "ask-book" "ask-book" niall.id
  "Niall says the practice book is his separate example for this public exercise. It is not a private library record or a claim that someone has borrowed a particular book. He will offer it for one real test of whichever direction is chosen."
  "Niall identified the practice book as an example for one test." :pattern "ask ?thing about the practice book" :after #("prepare"))
 (Beat "ask-here" "ask-here" zora.id
  "Zora says the word ‘here’ can be useful when its place is clear. On the middle card, it left her with two plausible trays. On a card placed directly on one tray, the physical position may supply the missing reference; a fresh reader test is still needed."
  "Zora explained why a place word depends on where the card sits." :pattern "ask ?thing about the word here" :after #("compare-answers"))
 (Beat "ask-note" "ask-note" sue.id
  "Sue says the separate note should identify which change was made and which reader put the book in blue. It should not say the first card named blue, because it did not. She will check the result after the actual test, not just after Niall chooses a plan."
  "Sue asked the note to record the actual direction change and book test." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [road.id home.id] :closed [home.id] :cast {niall.id road.id sue.id road.id zora.id road.id}
 :props {blue None red None middle None table None card None book None sue-mark None zora-mark None note None}
 :local {blue (Entity "feature" "the blue return tray" #("blue tray") "The blue tray Niall intends for the practice return.") red (Entity "feature" "the red tray" #("red tray") "The other tray at the practice station.") table (Entity "feature" "the public practice table" #("practice table" "table") "The table holding the two trays and middle card place.") middle (Entity "feature" "the middle card place" #("middle place") "A marked place between the two trays.") card (Entity "feature" "Niall's direction card" #("direction card" "card") "Niall's card for the practice book return.") book (Entity "feature" "Niall's practice book" #("practice book" "book") "A separate book for testing the return direction.") sue-mark (Entity "feature" "Sue's first-answer marker" #("sue marker") "A small marker for Sue's first reading.") zora-mark (Entity "feature" "Zora's first-answer marker" #("zora marker") "A small marker for Zora's first reading.") note (Entity "feature" "Niall's direction-test note" #("note") "A note for the actual change and reader test.")}
 :fixtures [blue red middle table card book sue-mark zora-mark note] :open-holders {table "on" blue "in" red "in" middle "on"} :aliases {niall.id #("niall") sue.id #("sue") zora.id #("zora")}
 :answers {"what did the readers choose" reading-answer "what does the direction say" direction-answer "where is the practice book" book-answer} :village v))
(defclass NiallHere [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "test-revised") (not (in "write-blue" self.story))) "First let Niall write the blue-tray direction before Sue tests it.")
      (when (and (= beat.id "test-moved") (not (in "move-card" self.story))) "First let Niall put the original card on the blue tray before Zora tests it.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-book") (in "test-revised" self.story)) (.play-beat (super) (beat._replace :reply "Niall says Sue has now used his separate practice book for the revised-word test; it is in the blue tray, not a real library loan." :reason "Niall described the completed practice-book test."))
        (and (= beat.id "ask-book") (in "test-moved" self.story)) (.play-beat (super) (beat._replace :reply "Niall says Zora has now used his separate practice book for the moved-card test; it is in the blue tray, not a real library loan." :reason "Niall described the completed practice-book test."))
        (and (= beat.id "ask-here") (in "test-moved" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the original word here was unclear between two trays. Once Niall put the card on blue, she used that physical position to place the book there." :reason "Zora described the completed moved-card test."))
        (and (= beat.id "ask-here") (in "test-revised" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the original word here was unclear between two trays. Niall replaced it with the name blue, and Sue used that wording to place the book there." :reason "Zora described the completed word-change test."))
        (and (= beat.id "ask-original") (in "write-blue" self.story)) (.play-beat (super) (beat._replace :reply "Niall says the original middle card did not name his intended blue tray. The revised middle card now names it explicitly." :reason "Niall distinguished the original unclear wording from the revised wording."))
        (and (= beat.id "ask-original") (in "move-card" self.story)) (.play-beat (super) (beat._replace :reply "Niall says the original words did not name his intended blue tray. The unchanged card now sits directly on that tray instead of between two choices." :reason "Niall distinguished the original middle position from the moved card."))
        (and (= beat.id "ask-note") (in "test-revised" self.story)) (.play-beat (super) (beat._replace :reply "Sue says Niall's note now records the colour-word change and her actual placement of the practice book in blue." :reason "Sue described the completed revised-word test."))
        (and (= beat.id "ask-note") (in "test-moved" self.story)) (.play-beat (super) (beat._replace :reply "Sue says Niall's note now records the moved card and Zora's actual placement of the practice book in blue." :reason "Sue described the completed moved-card test."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item middle) (if (= (.get self.positions card) middle) "The middle place holds Niall's direction card between the two trays." "The middle place is empty; Niall moved the direction card to the blue tray.")
        (= item card) (cond (in "write-blue" self.story) "The card at the middle place says: put the returned book in the blue tray." (in "move-card" self.story) "The original card on the blue tray says: put the returned book here." True "The card between the trays says: put the returned book here.")
        (= item book) (if (or (in "test-revised" self.story) (in "test-moved" self.story)) "Niall's practice book is in the blue tray after the reader test." "Niall's practice book waits outside both trays.")
        (= item blue) (cond (in "test-moved" self.story) "The blue tray holds the original direction card, the practice book and Sue's first-answer marker." (in "test-revised" self.story) "The blue tray holds the practice book and Sue's first-answer marker; the revised card remains in the middle." (in "move-card" self.story) "The blue tray holds the original direction card and Sue's first-answer marker. The practice book still waits on the table." (in "ask-sue" self.story) "The blue tray holds Sue's first-answer marker." True "The blue tray is empty of the practice book.")
        (= item note) (cond (in "test-revised" self.story) "The note records that Sue followed the revised colour words and put the practice book in blue." (in "test-moved" self.story) "The note records that Zora followed the card on blue and put the practice book there." True "The note is ready for the actual direction change and reader test.")
        True (.description (super) item))))
(setv story-type NiallHere entry-room road.id anchor-facts #("niall-price" "kingfisher-29-kingfisher-way" "kingfisher-way" "sue-hale" "zora-fay")
 walkthroughs {"finish-words" #("ask niall about the direction" "ask sue about returning a book" "ask zora about reading it" "prepare the return station with niall" "read the direction with sue" "mark sues first answer with sue" "mark zoras first answer with zora" "compare the first answers with niall" "check the two trays with zora" "compare the direction changes with sue" "choose to change the words with niall" "write the blue direction with niall" "return the book by the words with sue" "finish the word change with niall")
 "finish-place" #("ask niall about the direction" "ask sue about returning a book" "ask zora about reading it" "prepare the return station with niall" "read the direction with sue" "mark sues first answer with sue" "mark zoras first answer with zora" "compare the first answers with niall" "check the two trays with zora" "compare the direction changes with sue" "choose to move the card with niall" "move the card onto blue with niall" "return the book by the place with zora" "finish the place change with niall")})
(setv optional-walkthroughs {"finish-words" #("ask niall about the direction" "ask sue about returning a book" "ask zora about reading it" "prepare the return station with niall" "ask niall about the practice book" "read the direction with sue" "mark sues first answer with sue" "mark zoras first answer with zora" "ask sue about the answer markers" "compare the first answers with niall" "ask niall about the first plan" "ask zora about the word here" "check the two trays with zora" "compare the direction changes with sue" "ask sue about the note" "choose to change the words with niall" "write the blue direction with niall" "return the book by the words with sue" "finish the word change with niall")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
