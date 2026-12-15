"Ewan decides how to share a puzzle from his own book."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) book (v.fact "ewan-knox-puzzle-book") ewan (v.one book.id "owner")
 home (v.one ewan.id "home") hill (v.one home.id "street")
 middle (v.fact "fern-road") library (v.fact "cress-steps-library") lane (v.one library.id "street") sam (v.one library.id "stewards")
 alcove (v.fact "cress-steps-library-picture-alcove") marker (v.fact "cress-steps-library-picture-alcove-location-marker")
 drawer (v.fact "cress-steps-library-label-drawer") tab (v.fact "cress-steps-library-label-drawer-index-tab")
 slot (v.fact "cress-steps-library-return-slot") slot-marker (v.fact "cress-steps-library-return-slot-location-marker")
 ramp (v.fact "cress-steps-library-curb-ramp") ramp-marker (v.fact "cress-steps-library-curb-ramp-location-marker")
 card "ewan-puzzle-card" pieces "ewan-puzzle-pieces" answer "ewan-puzzle-answer" tray "ewan-puzzle-tray" pocket "ewan-puzzle-pocket")
(assert (= (book.one "owner") ewan.id))
(assert (book.allowed? "shift" ewan.id))
(assert (book.allowed? "lend" ewan.id))
(assert (not (book.allowed? "take" sam.id)))
(assert (= (v.initial-placement book.id) #(home.id "desk")))
(assert (= (get library.fields "access") "public"))
(assert (library.allowed? "manage" sam.id))
(assert (in middle.id (hill.targets "joins")))
(assert (in lane.id (middle.targets "joins")))
(for [item [marker tab slot-marker ramp-marker]] (assert (= (item.one "owner") library.id))
 (assert (item.allowed? "shift" sam.id)) (assert (not (item.allowed? "take" ewan.id))))

(defn sharing-answer [w]
 (cond (in "lend-book" w.story) "Ewan has lent Sam his puzzle book until the agreed return. Sam keeps the answer covered for the reader."
       (in "share-copy" w.story) "A separate puzzle card and paper pieces are at the picture alcove; Ewan keeps his own book."
       (in "private-solution" w.story) "Ewan keeps the book and answer to himself; Sam leaves a question inviting a future shared attempt."
       True "Ewan has not decided how much of his puzzle to share."))
(defn book-answer [w]
 (cond (in "lend-book" w.story) "Sam has Ewan's book by agreement and will return it tomorrow."
       (in "share-copy" w.story) "Ewan has his book; the separate card is for library visitors."
       (in "private-solution" w.story) "Ewan has his book and has not shown the answer."
       True "Ewan owns the book and has not yet agreed to lend it."))
(defn test-answer [w]
 (if (in "test-pieces" w.story) "Three paper pieces cover the drawn shape without overlapping when the long piece is turned; the test does not require marking the book." "The paper pieces have not yet been tested against the shape."))
(setv story-type
 (connected-story "The Page Ewan Can Keep" hill.id
  (str "Ewan has brought his puzzle book from home and is standing at the turn toward Cress Steps Library. Sam has asked whether he could share a shape puzzle with visitors waiting for a reading. Ewan likes the puzzle, but the next page shows his own answer in pencil. ‘I want people to have the fun of trying,’ he says. ‘I don't know if I want to hand them the page where I worked it out.’ Sam says he can decide what to share; the book is his.")
  "Help Ewan test a way to share the puzzle while keeping control of his own answer."
  {"lend-book" #("a-book-with-a-return" "Sam puts the agreed cover over the answer and invites a reader to try the puzzle. Ewan knows who has the book and when it will come back. The reader gets time to think before seeing his work.")
   "share-copy" #("a-puzzle-of-its-own" "A visitor turns the long paper piece and fills the last gap. Ewan watches from the other end of the table, his book still closed in his hands. The visitor can try again without touching his answer.")
   "private-solution" #("a-question-for-another-day" "Ewan closes the book and puts it in his bag. Sam leaves a question about shape and space for visitors, with no copy of Ewan's page. Ewan can decide another day whether to show anyone his solution.")}
  #((Beat "ask-ewan" "ask-about-book" ewan.id
     (+ "‘It's my book,’ Ewan says, showing you the " (book.attribute "hue" "spring-morning") " cover. He brought it from the desk at home. ‘I don't mind people seeing the question. The next page has my crossed-out tries, and I want to keep those until I decide otherwise.’ Sam says he will not turn a page without asking. Ewan opens to the puzzle himself and keeps one hand over the answer page.")
     "Ewan owns the book and offers to show the puzzle, not his answer page." :pattern "ask ?thing about the book")
    (Beat "hear-puzzle" "hear-the-shape" ewan.id
     "The page shows an outline and three simple pieces: a long piece, a square, and a small corner. The task is to fill the outline without placing one piece on top of another. Ewan points to the long piece. ‘I kept putting it the same way and leaving a gap,’ he says. Sam asks for the answer. Ewan smiles. ‘You can ask for a hint. I'm not ready to give the answer away yet.’ Sam accepts the hint instead."
     "The puzzle asks for three pieces to fill an outline without overlap; Ewan keeps the answer private." :after #("ask-ewan") :pattern "hear the puzzle from ?thing")
    (Beat "ask-sam" "ask-about-library" sam.id
     (+ "Sam points along " lane.name " to the public library at " (get library.fields "address") ". ‘The picture alcove has a place for a small activity while people wait. I can keep the return slot clear and take the activity down when the reading starts.’ Ewan asks whether the puzzle has to be his actual book. ‘No,’ Sam says. ‘A separate card would do, if you want to make one. Or you can decide not to put it out at all.’")
     "Sam offers a temporary activity at the public library and accepts Ewan's choice not to share." :after #("hear-puzzle") :reveal #(#(ewan.id alcove.id) #(sam.id alcove.id) #(book.id alcove.id)) :pattern "ask ?thing about the library")
    (Beat "check-alcove" "check-alcove" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker identifies Picture Alcove. Sam leaves it on its shelf for visitors finding the reading. A small tray fits at the side without covering the path. Ewan lays the closed book on the tray and sees that it can be opened away from the doorway. ‘If I lend it, I want it to stay where someone can sit with it,’ he says. Sam agrees not to pass it from person to person without asking.")
     "A tray at the alcove can hold a small activity without covering the path." :after #("ask-sam") :reveal #(#(tray alcove.id) #(book.id alcove.id)) :pattern "check the space by ?thing")
    (Beat "trace-shape" "make-shape-card" ewan.id
     "Ewan places a separate card beside his book and draws the outer shape, then copies the outlines of the three pieces without the answer. You ask him to check the size before cutting. He lays each paper piece over its outline on the card. The pieces match, and he turns the original page back toward himself. ‘Now someone can try without drawing in my book,’ he says. Sam asks before touching the new card too."
     "Ewan makes a separate outline and three paper pieces without exposing his answer." :after #("check-alcove") :reveal #(#(card alcove.id) #(pieces alcove.id)) :pattern "make a shape card with ?thing")
    (Beat "test-pieces" "test-paper-pieces" pieces
     "Sam puts the square in one end of the outline and the corner beside it. The long piece leaves a gap when it lies across the top. Ewan says, ‘Try turning just that one.’ Sam turns it and the three pieces cover the outline without overlap. Ewan checks the edges against the card rather than opening his answer page. ‘That works for this copy,’ he says. Sam scrambles the pieces again so the next person can try."
     "Turning the long piece lets all three paper pieces cover the copied outline without overlap." :after #("trace-shape") :pattern "test ?thing")
    (Beat "test-hint" "try-a-hint" sam.id
     "Sam asks for a hint that will not give away the answer. Ewan writes TRY TURNING ONE PIECE on a separate strip. Sam tests it by turning the square first, then the long piece. ‘It tells me something to try without telling me which piece goes where,’ he says. Ewan agrees the hint can be offered only after a visitor asks. The strip goes face down beside the tray, not on the answer page."
     "A face-down hint suggests turning a piece without revealing the solution." :after #("test-pieces") :reveal #(#(answer alcove.id)) :pattern "try a hint with ?thing")
    (Beat "check-tab" "ask-about-index" tab.id
     (+ "The " (tab.attribute "hue" "spring-morning") " index tab stays at Label Drawer. Sam shows Ewan how it points to a group of labels without covering the ones behind it. Ewan folds a separate paper tab to cover his answer page. ‘This one belongs with my book,’ he says. Sam agrees not to use the library's tab or lift the paper cover without Ewan's permission. Ewan checks that the folded cover does not crease the page.")
     "Ewan makes his own answer cover; the library's index tab stays in its drawer." :after #("test-pieces") :pattern "ask sam about ?thing")
    (Beat "check-slot" "check-return-path" slot-marker.id
     "At Return Slot a visitor arrives with a book. Sam points to the location marker and leaves it on its shelf. Ewan carries the puzzle tray to one side while the visitor returns the book. The pieces slide when he tips the tray, so he places a shallow paper pocket on it. The visitor passes without moving the activity. Sam says the return slot is for library books, not a place to leave Ewan's personal book after a loan."
     "The return route stays clear, and a personal loan must be returned to Ewan rather than the library slot." :after #("test-pieces") :reveal #(#(pocket alcove.id)) :pattern "check the return path by ?thing")
    (Beat "check-ramp" "check-ramp-route" ramp-marker.id
     "You follow the curb ramp marker from the door. Sam leaves the marker in place. Ewan carries the tray at waist height while you approach from the other direction. You both fit when he stops at the side; if he keeps walking with the tray across the path, you must turn sideways. ‘We can stop while someone passes,’ he says. Sam agrees to keep the activity in the alcove rather than put loose pieces on the ramp."
     "The ramp remains clear when the tray is stopped at the side for passersby." :after #("test-pieces") :pattern "check the ramp by ?thing")
    (Beat "discuss-choice" "discuss-sharing" ewan.id
     "You ask Ewan whether he wants to lend the covered book, leave only the separate card, or keep the solution private for now. ‘I like the card,’ he says, ‘but I also like the idea of someone seeing the puzzle in the book as long as they don't see my answer.’ Sam offers a clear return time if Ewan lends it. He also says that Ewan may take everything home. ‘A good activity doesn't need to cost you a page you aren't ready to share.’"
     "Ewan may lend his covered book, share a separate card, or keep the solution private." :after #("test-pieces") :pattern "discuss sharing with ?thing")
    (Beat "agree-loan" "agree-on-book-return" ewan.id
     "Ewan asks Sam to return the book to him tomorrow, not put it in the library's return slot. Sam agrees and writes the time on a separate card. Ewan folds his answer cover over the next page and checks that it can be removed without marking the book. He hands the book to Sam only after Sam repeats the terms: one reader at a time, answer covered, returned directly to Ewan tomorrow."
     "Ewan explicitly lends Sam the covered book until tomorrow, to be returned directly to him." :after #("discuss-choice" "check-tab" "check-slot") :reveal #(#(book.id sam.id)) :pattern "agree on the book return with ?thing")
    (Beat "prepare-private" "keep-the-answer" ewan.id
     "Ewan looks at the copied card and the answer cover. ‘I made the copy, but I don't have to leave it here today,’ he says. Sam agrees and asks if visitors could still hear a general question about fitting shapes. Ewan suggests asking whether turning a piece can change what space it fills. The question does not show his page or give the answer. He puts the paper pieces back in their pocket and closes the book."
     "Ewan keeps the book and copy while allowing a general question that does not reveal his solution." :after #("discuss-choice") :pattern "keep the answer with ?thing")
    (Beat "lend-book" "leave-the-covered-book" sam.id
     "Sam places Ewan's book on the tray at the picture alcove with the answer cover in place. A reader asks for it. Sam explains that it is Ewan's own book, for one careful turn, and that the covered page is not part of the activity. Ewan watches the reader begin, then gives Sam the return card. The library return slot remains free for library books."
     "Sam holds Ewan's book under an explicit loan, with its answer covered and a direct return agreed." :after #("agree-loan") :group "sharing" :reveal #(#(book.id sam.id) #(card sam.id)) :pattern "leave the covered book with ?thing")
    (Beat "share-copy" "leave-the-copy" ewan.id
     "Ewan puts the paper pieces in their pocket on the tray and leaves the separate outline card beside them. He keeps the book in his own hands, answer page shut. Sam agrees to offer the face-down hint only if a visitor asks, and to collect the pieces when the reading begins. A visitor can turn and rearrange the pieces without making any mark in Ewan's book. Ewan checks the return path once more before stepping aside."
     "The separate puzzle card is available at the alcove; Ewan keeps his book." :after #("discuss-choice" "test-hint" "check-slot") :group "sharing" :reveal #(#(book.id ewan.id) #(card alcove.id) #(pieces pocket) #(answer alcove.id)) :pattern "leave the copy with ?thing")
    (Beat "private-solution" "leave-a-question" sam.id
     "Sam writes CAN TURNING A PIECE CHANGE THE SPACE IT FILLS? on a fresh card and puts it beside the alcove for the reading group. Ewan takes his puzzle book, separate pieces, and answer cover with him. Sam does not display the copied outline. ‘If I want to share the puzzle later, I know how to make another card,’ Ewan says. Sam answers, ‘And if you don't, the question is still worth thinking about.’"
     "Ewan keeps the book and pieces; Sam offers a general question without the copied puzzle." :after #("prepare-private") :group "sharing" :reveal #(#(book.id ewan.id) #(pieces ewan.id) #(card ewan.id) #(answer alcove.id)) :pattern "leave a question with ?thing"))
  :rooms [hill.id home.id middle.id lane.id library.id alcove.id drawer.id slot.id ramp.id] :closed [home.id] :cast {ewan.id hill.id sam.id hill.id}
  :props {book.id hill.id marker.id None tab.id None slot-marker.id None ramp-marker.id None card None pieces None answer None tray None pocket None}
  :local {card (Entity "item" "the separate puzzle card" #("puzzle card") "A copied outline without Ewan's answer.") pieces (Entity "item" "the paper pieces" #("pieces") "Three pieces can be turned without marking the book.") answer (Entity "item" "the face down hint" #("hint") "The hint suggests turning a piece without showing which.") tray (Entity "feature" "the puzzle tray" #("tray") "A small tray fits at the side of the alcove.") pocket (Entity "feature" "the paper piece pocket" #("pocket") "The pocket keeps the pieces together on the tray.")}
  :fixtures [book.id marker.id tab.id slot-marker.id ramp-marker.id card pieces answer] :open-holders {tray "on" pocket "in"}
  :aliases {ewan.id #("ewan") sam.id #("sam") book.id #("puzzle book") marker.id #("alcove marker") tab.id #("index tab") slot-marker.id #("slot marker") ramp-marker.id #("ramp marker")}
  :answers {"how is the puzzle shared" sharing-answer "who has the book" book-answer "what did the piece test show" test-answer "where is ewan's puzzle book" (fn [w] (at-item w book.id)) "where is the index tab" (fn [w] (at-item w tab.id))}
  :village v))
(setv entry-room hill.id anchor-facts #("ewan-knox-puzzle-book" "ewan-knox" "cress-steps-library" "sam-flint" "cress-steps-library-picture-alcove-location-marker" "cress-steps-library-label-drawer-index-tab" "cress-steps-library-return-slot-location-marker" "cress-steps-library-curb-ramp-location-marker"))
(setv walkthroughs {"lend-book" #("Ask Ewan Knox about the book." "Hear the puzzle from Ewan Knox." "Ask Sam Flint about the library." "Go to Fern Road." "Go to Cress Lane." "Go to Cress Steps Library." "Go to Picture Alcove." "Check the space by Picture Alcove location marker." "Make a shape card with Ewan Knox." "Test the paper pieces." "Discuss sharing with Ewan Knox." "Go to Cress Steps Library." "Go to Label Drawer." "Ask sam about Label Drawer index tab." "Go to Cress Steps Library." "Go to Return Slot." "Check the return path by Return Slot location marker." "Go to Cress Steps Library." "Go to Picture Alcove." "Agree on the book return with Ewan Knox." "Leave the covered book with Sam Flint.")
 "share-copy" #("Ask Ewan Knox about the book." "Hear the puzzle from Ewan Knox." "Ask Sam Flint about the library." "Go to Fern Road." "Go to Cress Lane." "Go to Cress Steps Library." "Go to Picture Alcove." "Check the space by Picture Alcove location marker." "Make a shape card with Ewan Knox." "Test the paper pieces." "Discuss sharing with Ewan Knox." "Try a hint with Sam Flint." "Go to Cress Steps Library." "Go to Return Slot." "Check the return path by Return Slot location marker." "Go to Cress Steps Library." "Go to Picture Alcove." "Leave the copy with Ewan Knox.")
 "private-solution" #("Ask Ewan Knox about the book." "Hear the puzzle from Ewan Knox." "Ask Sam Flint about the library." "Go to Fern Road." "Go to Cress Lane." "Go to Cress Steps Library." "Go to Picture Alcove." "Check the space by Picture Alcove location marker." "Make a shape card with Ewan Knox." "Test the paper pieces." "Discuss sharing with Ewan Knox." "Keep the answer with Ewan Knox." "Leave a question with Sam Flint.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
