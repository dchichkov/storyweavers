"The Arrow and the Room"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      book (village.fact "ivo-daw-puzzle-book") ivo (village.one book.id "owner") home (village.one book.id "kept-at")
      em (village.fact "em-daw") spinney (village.one home.id "street") dove (village.fact "dove-street"))
(assert (= "solve" (get book.fields "use")))
(assert (= (village.initial-placement book.id) #(home.id "desk")))
(assert (book.allowed? "lend" ivo.id))
(assert (not (book.allowed? "take" em.id)))
(assert (= em.id (ivo.one "parent")))
(assert (in dove.id (spinney.targets "joins")))
(defn method-answer [w]
  (cond (in "finish-book" w.story) "Ivo recovered his book; the next reader may ask to try the original page." (in "finish-copy" w.story) "Em kept a labeled copy; Ivo kept his book." (in "choose-book" w.story) "Ivo lent the book for a single demonstration." (in "choose-copy" w.story) "Ivo kept the book while the group made a loose copy." True "Ivo has not chosen a demonstration."))
(defn arrow-answer [w]
  (cond (in "test-turn" w.story) "Turning the page changed its direction in the room, but the arrow still pointed to water on the page." True "The turning page has not been tested."))
(defn loan-answer [w]
  (cond (in "ask-loan" w.story) "Ivo will lend the book only for an agreed demonstration and expects it back." True "Ivo has his puzzle book."))
(defn hint-answer [w]
  (cond (in "ask-hint" w.story) "Em will ask whether the direction changed in the room or on the page." True "Em has not prepared a hint."))

(setv story-type
 (connected-story "The Arrow and the Room" spinney.id
 "On Church Spinney, Ivo has brought his puzzle book outside. He keeps turning a page and wondering whether its arrow has changed its answer. Em is ready to help him prepare a demonstration for the next reader, but Ivo will decide whether the real book is lent or the page is copied."
 "Compare the page and the room, then choose a way to show the next reader."
 {"finish-book" #("finish-book" "Ivo lends his book and takes it back for a demonstration.") "finish-copy" #("finish-copy" "Em keeps a labeled loose copy while Ivo keeps his book.")}
 #(
  (Beat "ask-ivo" "ask-ivo" ivo.id
   "Ivo has brought his puzzle book to Church Spinney. ‘There are two arrows on this page, and I keep turning the book instead of deciding which way to go,’ he says. ‘I can lend it for a careful look, or I can keep it and explain the page while you make a copy.’ Em is with him and asks that Ivo choose who handles his book. The page shows a small path from a tree to water with one turn marked by an arrow."
   "Ivo offers either a careful look at his book or an explanation for a separate copy." :pattern "ask ?thing about the puzzle")
  (Beat "ask-em" "ask-em" em.id
   "Em listens as Ivo describes the problem. ‘If you turn a page, the arrow turns with it. It may still point to the same place on the drawing even when it points a different way in the room,’ they say. Ivo asks whether a copied arrow would do the same. ‘Only if the copy keeps the tree and water in the same places,’ Em replies. They offer to check one approach once Ivo has chosen how his book will be handled."
   "Em distinguishes the arrow’s direction on the page from its direction in the room." :pattern "ask ?thing about turning the page" :after #("ask-ivo"))
  (Beat "test-turn" "test-turn" ivo.id
   "Ivo turns his closed book on the table, then opens it to the same page without passing it over. The arrow that pointed toward the street now points toward the bench, but its tip still points to the water on the page. ‘The room changed around it,’ he says. You ask what a reader who cannot turn the book could do. Ivo suggests copying the tree, turn and water onto a loose sheet that can be moved. Neither method has been chosen yet."
   "Turning the book changed its direction in the room but not the arrow’s target on the page." :pattern "test the turning page with ?thing" :after #("ask-em"))
  (Beat "ask-result" "ask-result" em.id
   "Em asks Ivo what he wants to give the next reader. ‘I could keep the puzzle open and show them how to turn the whole book,’ he says. ‘Or I could give them a loose copy to turn while the book stays with me.’ Em asks which thing must remain fixed in either case. Ivo points to the tree, arrow and water: their order on the page. The group agrees not to mark the book itself."
   "The next reader can try a book demonstration or a loose copy, with the book unmarked." :pattern "ask ?thing about the next reader" :after #("test-turn"))
  (Beat "ask-same" "ask-same" ivo.id
   "You ask Ivo to point to the water before and after a turn. He puts a finger beside it, lifts the finger while the book moves, and puts it down by the same drawing again. ‘My hand has moved across the table, but the water is still next to the arrow tip,’ he says. Em asks whether the tree moved too. Ivo points to its place on the page and says both drawings moved together with the paper. That is what makes the two positions agree."
   "Ivo checked the water and tree as parts of the same turning page." :pattern "ask ?thing what stays together" :after #("test-turn"))
  (Beat "ask-reader" "ask-reader" em.id
   "Em asks you to explain the puzzle without using the words left or right. You say to start at the tree, follow the path to the arrow and see which drawing its tip reaches. Ivo turns the book while you keep looking. Your words still work. ‘That is a direction a reader can use even if the book is turned,’ Em says. Ivo asks that a future reader have time to try before anyone gives the explanation."
   "Em practiced directions based on the page’s landmarks rather than room directions." :pattern "ask ?thing to practice the directions" :after #("ask-result"))
  (Beat "choose-book" "choose-book" ivo.id
   "Ivo chooses to lend you the book for one demonstration. He places it in your hands and asks you to keep the page open at the tree. Em will watch the arrow while you turn the whole book. The early choice gives you the real page but leaves Ivo's book in your care until you return it. The loose sheet stays blank, so no copy is made in this turn."
   "Ivo lent the book for one demonstration; the loose sheet remains blank." :pattern "choose the book demonstration with ?thing" :after #("ask-result") :group "method" :reveal #(#(book.id "pack")))
  (Beat "choose-copy" "choose-copy" ivo.id
   "Ivo chooses to keep his book and explain the drawing for a copy. He names the tree, the turn and the water in order while you draw each on a loose sheet. Em watches that the arrow tip reaches the water on the copy. The early choice leaves the original in Ivo's hands and gives the next reader a separate sheet to turn. Ivo asks you not to add a mark to his book."
   "Ivo kept the book and helped make a separate copy to turn." :pattern "choose the loose copy with ?thing" :after #("ask-result") :group "method")
  (Beat "try-book" "try-book" em.id
   "You turn the borrowed book once while Em points to the tip of the arrow. From the room it changes direction, but on the page it still points to the water. Ivo asks you to turn it back and find the tree again. You do, then offer the book to him with the page protected. The real page made the demonstration direct, but it required a careful loan and return before someone else could try."
   "The borrowed book showed the fixed target through a turn and was offered back to Ivo." :pattern "try the book turn with ?thing" :after #("choose-book") :reveal #(#(book.id ivo.id)))
  (Beat "try-copy" "try-copy" em.id
   "You turn the loose sheet while Ivo holds his book beside it. Em follows the arrow on the copy from the turn to the water. It remains aimed at the water even as the paper changes direction in the room. Ivo checks the tree and water against his original and says the copy matches. The loose sheet can be handed to another reader while Ivo keeps his book closed and safe."
   "The loose copy showed the fixed target while Ivo kept his book." :pattern "try the copy turn with ?thing" :after #("choose-copy"))
  (Beat "finish-book" "finish-book" ivo.id
   "Ivo accepts the book back and closes it. Em gives the next reader the instruction to turn the whole book, then ask where the arrow points on the page. Ivo says the book can be lent again only if he agrees. The next reader will use the original page and must return it; there is no copy to keep. Where the arrow points on the page remains the answer, not a fixed direction in the room."
   "Ivo recovered his book; the next reader can ask to try the original page." :pattern "finish the book demonstration with ?thing" :after #("try-book") :group "ending")
  (Beat "finish-copy" "finish-copy" ivo.id
   "Ivo checks the loose sheet once more and gives it to Em for the next reader. He keeps his puzzle book. The next reader can turn the copy without borrowing the original, provided the tree and water remain in the same places on it. Em writes COPY beside the drawing so nobody mistakes it for the book page. Ivo says he can make another copy later if this one is lost."
   "Em kept a labeled loose copy for the next reader while Ivo kept his book." :pattern "finish the copy demonstration with ?thing" :after #("try-copy") :group "ending")
  (Beat "ask-loan" "ask-loan" ivo.id
   "You ask whether you can take the book before deciding. Ivo closes it and says he is offering a loan for the demonstration only if that method is chosen. He normally keeps it on his desk at home, and he wants it returned before the next activity. Em says they can hold the book's corner while Ivo shows the page, but will not take it from him. You wait until Ivo chooses whether to hand it over."
   "Ivo kept control of his puzzle book until a specific loan is agreed." :pattern "ask ?thing about lending the book" :after #("ask-ivo"))
  (Beat "ask-tree" "ask-tree" ivo.id
   "You ask why the tree matters if the arrow points to the water. Ivo points to the start of the path. ‘If I copy only the arrow, I can turn it and forget where the trip began.’ He shows the tree, then follows the path with a finger to the marked turn. Em asks him not to cover the arrow tip while pointing. Ivo moves his finger below the line. The tree gives the reader a starting place and does not need to be moved."
   "Ivo uses the tree as the path’s start before following the arrow to water." :pattern "ask ?thing about the tree" :after #("ask-ivo"))
  (Beat "ask-copy" "ask-copy" em.id
   "Em makes a quick copy with the tree on one side and the water on the other, then deliberately draws the arrow away from the water. Ivo notices the difference. ‘That is a different path, not the same puzzle on loose paper,’ he says. Em changes the arrow on the scrap, leaving Ivo's book untouched. You compare all three landmarks before the group decides whether a copy will be useful."
   "Ivo checked that a copy preserves the tree, arrow and water in the same places." :pattern "ask ?thing to test a copy" :after #("test-turn"))
  (Beat "ask-room" "ask-room" ivo.id
   "Ivo asks you to stand where the street is to your left. He points the book's arrow toward the street, then turns the book so the arrow points toward the bench. You have not moved. ‘Left in the room is different from toward the water on the page,’ he says. You repeat the distinction and point to the water without naming a direction in the street. Em says that is the idea the next reader needs to try."
   "Ivo showed that left in the room is different from a target on the page." :pattern "ask ?thing about the room" :after #("test-turn"))
  (Beat "ask-mark" "ask-mark" em.id
   "You ask whether the next reader should draw an answer in the original book. Ivo says he wants the page clean so another person can try it. Em suggests pointing first and putting any notes on the loose sheet. Ivo agrees, and offers to say whether a reader can borrow the book when the time comes. A copy can carry a label, but the original will not be marked during this lesson."
   "Ivo wants the original book page unmarked for another reader." :pattern "ask ?thing about marking the answer" :after #("ask-result"))
  (Beat "ask-return" "ask-return" ivo.id
   "Ivo shows you how he wants the book handed back: closed gently, with the pages together and the cover facing him. He practices accepting it from Em. ‘I can keep the place with a finger until it closes,’ he says. You ask whether the copy needs to go inside. Ivo says no; Em can keep a separate sheet if that is the chosen method. The loan and the copy have different return plans."
   "Ivo explained how a person should return his book without folding the page." :pattern "ask ?thing how to return the book" :after #("ask-result"))
  (Beat "ask-hint" "ask-hint" em.id
   "You ask what to do if the next reader says the arrow changed direction. Em suggests asking, ‘Did it change where it points on the page, or where it points in the room?’ Ivo says that question would have helped him before he kept turning the book. They practice letting you look once more before giving the hint. The aim is to give the reader a distinction to test, not to point at the water for them."
   "Em prepared a question that separates the room direction from the page target." :pattern "ask ?thing about a hint" :after #("ask-result"))
  (Beat "ask-second" "ask-second" ivo.id
   "Ivo points to a second arrow elsewhere in the book and then closes that page. ‘That one may have another rule. I don't want to say every arrow is the same just because this one points at water,’ he says. You agree to finish this puzzle before making a rule for all of them. Em suggests writing THIS PAGE on the copy if it is made. The limit keeps a useful result from becoming a claim the group has not tested."
   "Ivo limited the result to this puzzle page rather than every arrow in the book." :pattern "ask ?thing about another arrow" :after #("ask-result")))
 :rooms [spinney.id dove.id]
 :cast {ivo.id spinney.id em.id spinney.id}
 :props {book.id ivo.id}
 :local {}
 :fixtures [book.id]
 :aliases {ivo.id #("ivo") em.id #("em")}
 :answers {"method" method-answer "arrow" arrow-answer "loan" loan-answer "hint" hint-answer}
 :village village))
(setv entry-room spinney.id anchor-facts #("ivo-daw-puzzle-book" "ivo-daw" "em-daw" "dovecote-23-church-spinney" "church-spinney" "dove-street")
 walkthroughs {"finish-book" #("ask ivo about the puzzle" "ask em about turning the page" "test the turning page with ivo" "ask em about the next reader" "choose the book demonstration with ivo" "try the book turn with em" "finish the book demonstration with ivo") "finish-copy" #("ask ivo about the puzzle" "ask em about turning the page" "test the turning page with ivo" "ask em about the next reader" "choose the loose copy with ivo" "try the copy turn with em" "finish the copy demonstration with ivo")})
(setv optional-walkthroughs {"finish-copy" #("ask ivo about the puzzle" "ask ivo about lending the book" "ask ivo about the tree" "ask em about turning the page" "test the turning page with ivo" "ask em to test a copy" "ask ivo about the room" "ask ivo what stays together" "ask em about the next reader" "ask em about marking the answer" "ask ivo how to return the book" "ask em about a hint" "ask ivo about another arrow" "ask em to practice the directions" "choose the loose copy with ivo" "try the copy turn with em" "finish the copy demonstration with ivo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
