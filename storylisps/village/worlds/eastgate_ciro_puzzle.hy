"Ciro's Three Pictures"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) book (village.fact "ciro-lane-puzzle-book") ciro (village.one book.id "owner") home (village.one book.id "kept-at") walk (village.one home.id "street") enzo (village.fact "enzo-lane") square "ciro-puzzle-square" triangle "ciro-puzzle-triangle" circle "ciro-puzzle-circle" first "ciro-puzzle-first" middle "ciro-puzzle-middle" last "ciro-puzzle-last" answer "ciro-puzzle-answer")
(assert (= home.id (get (village.initial-placement book.id) 0)))
(assert (= "solve" (get book.fields "use")))
(assert (book.allowed? "lend" ciro.id))
(assert (= enzo.id (ciro.one "parent")))
(defn result-answer [w] (cond (in "finish-record" w.story) "Ciro wrote square, triangle, circle in his puzzle book; Enzo kept the loose pictures." (in "finish-teach" w.story) "Ciro left the loose pictures in square, triangle, circle order for Enzo to teach; the book page remains unmarked." True "Ciro has not chosen what to do with the checked order."))
(defn clue-answer [w] (if (in "check-clues" w.story) "The square must be first, and the triangle must be immediately before the circle." "The two clues have not both been checked."))
(defn proof-answer [w] (if (in "check-solution" w.story) "Square, triangle, circle fits both clues; moving the triangle away from the circle fails one." "The proposed order has not been checked against both clues."))
(setv story-type
 (connected-story "Ciro's Three Pictures" walk.id
 "On Market Walk, Ciro has brought his puzzle book outside. One page asks for three pictures in an order, but he wants Enzo to help check the clues before he writes in the book. They can record the solution on the page or leave the loose pictures for a teaching game."
 "Use both clues to order the pictures and choose how to keep the solution."
 {"finish-record" #("finish-record" "Ciro records the order in his book.") "finish-teach" #("finish-teach" "Ciro leaves the loose pictures for a teaching game.")}
 #((Beat "ask-ciro" "ask-ciro" ciro.id
    "Ciro opens his puzzle book to a page with a square, a triangle, and a circle. ‘The pictures need an order,’ he says. ‘The square goes first. The triangle goes immediately before the circle.’ He owns the book and asks that nobody write on the page until they have checked both clues. Enzo offers three loose picture cards for trying arrangements."
    "Ciro read two clues and offered to test the order before writing." :pattern "ask ?thing about the puzzle" :reveal #(#(book.id ciro.id) #(square walk.id) #(triangle walk.id) #(circle walk.id)))
   (Beat "ask-enzo" "ask-enzo" enzo.id
    "Enzo places the three loose pictures beside three spaces. ‘First, middle, last,’ he says. ‘One picture belongs in each space. Let's use the clues on the page rather than guess a pattern.’ Ciro agrees and asks Enzo to leave the book with him. The loose cards can be moved without marking the original page."
    "Enzo set out three spaces and kept the loose cards separate from Ciro's book." :pattern "ask ?thing about the spaces" :after #("ask-ciro"))
   (Beat "check-clues" "check-clues" ciro.id
    "Ciro reads the first clue again: the square is first. Then he reads the second: the triangle is immediately before the circle. Enzo asks whether ‘before’ allows another picture between them. Ciro points to ‘immediately’ and says no. The two clues work together, not as two separate puzzles."
    "Ciro confirmed square first and triangle immediately before circle." :pattern "check the clues with ?thing" :after #("ask-enzo"))
   (Beat "place-square" "place-square" ciro.id
    "Ciro puts the square in the first space. Enzo checks it against the first clue and agrees. The triangle and circle are still loose. Ciro says the square cannot also fill either of the remaining spaces because each space takes one card. They have satisfied one clue but have not yet checked the whole order."
    "Ciro placed the square first and left the other two pictures loose." :pattern "place the square with ?thing" :after #("check-clues") :reveal #(#(square first)))
   (Beat "try-pair" "try-pair" enzo.id
    "Enzo puts the circle in the middle and triangle last as a trial. Ciro reads the second clue and points out that the triangle now comes after the circle, not immediately before it. Enzo agrees and lifts both cards back out. The trial preserves the square in first place and shows why the remaining two cannot go in that order."
    "The circle-then-triangle trial failed the immediate-before clue." :pattern "try the other pair with ?thing" :after #("place-square"))
   (Beat "place-pair" "place-pair" ciro.id
    "Ciro puts the triangle in the middle space and the circle in the last. He points from triangle straight to circle, with no picture between them. Enzo checks that the square is still first. The three cards now read square, triangle, circle; they will check both clues once more before deciding what to keep."
    "Ciro placed triangle in the middle and circle last." :pattern "place the pair with ?thing" :after #("try-pair") :reveal #(#(triangle middle) #(circle last)))
   (Beat "check-solution" "check-solution" enzo.id
    "Enzo reads the cards from first to last. Square is first. Triangle is immediately before circle, so both clues hold. Ciro swaps the last two just long enough to see the second clue fail, then puts them back. They have checked the solution against the clues rather than treating the drawing as proof on its own."
    "Square, triangle, circle fits both clues; the reversed pair fails." :pattern "check the solution with ?thing" :after #("place-pair"))
   (Beat "compare" "compare" ciro.id
    "Ciro can write the order in his book or leave the page blank and give Enzo the loose cards for a teaching game. In the first plan he has a record in the book; in the second, someone else can move the cards and try the clues without seeing a written answer on the page. Enzo is willing to help either way."
    "Ciro compared a written answer with a reusable loose-card game." :pattern "compare what to keep with ?thing" :after #("check-solution"))
   (Beat "choose-record" "choose-record" ciro.id
    "Ciro chooses to write the order in his puzzle book. He writes square, triangle, circle on the answer line and reads it back to Enzo. The loose cards go to Enzo, who can put them away. Ciro keeps the book and the answer is now visible on the page."
    "Ciro wrote the checked order in his book and gave Enzo the loose cards." :pattern "choose the written answer with ?thing" :after #("compare") :group "plan" :reveal #(#(answer book.id) #(square enzo.id) #(triangle enzo.id) #(circle enzo.id)))
   (Beat "finish-record" "finish-record" enzo.id
    "Enzo reads the written answer while Ciro points to each clue. They agree it fits both. Enzo gathers the loose cards and Ciro closes his book with the answer on the page. A later reader will see the solution there, so this copy is not a hidden-answer game anymore."
    "The checked answer remains in Ciro's book and Enzo keeps the loose cards." :pattern "finish the written answer with ?thing" :after #("choose-record") :group "ending")
   (Beat "choose-teach" "choose-teach" ciro.id
    "Ciro chooses to keep the answer line blank. He leaves the three loose cards in the checked order and asks Enzo to use them to teach the puzzle. Enzo agrees to mix them before the next player tries, and to read both clues rather than show the solution first. Ciro keeps his unmarked book."
    "Ciro left the book page blank and prepared the loose cards for Enzo's lesson." :pattern "choose the teaching game with ?thing" :after #("compare") :group "plan")
   (Beat "finish-teach" "finish-teach" enzo.id
    "Enzo points to the square, triangle, and circle and repeats the two clues once. He will mix the loose cards before another player begins, but leaves the checked arrangement in place for now. Ciro closes his puzzle book without writing the answer. The cards stay at the three spaces for the teaching game."
    "The loose cards remain in the checked order and Ciro's page remains unmarked." :pattern "finish the teaching game with ?thing" :after #("choose-teach") :group "ending")
   (Beat "ask-places" "ask-places" enzo.id
    "Enzo points to the three spaces in order. Ciro asks whether two cards can share the first space if they both need to be near the start. Enzo says the puzzle gives one picture to each place. He leaves space between the loose cards so they can see which one is first, which is in the middle, and which is last."
    "Enzo confirmed one picture per space." :pattern "ask ?thing about one card per space" :after #("ask-enzo"))
   (Beat "ask-first" "ask-first" ciro.id
    "Ciro covers the second clue and reads only the first. The square must be first, but the first clue alone does not say which order the other two take. Enzo places a hand over the answer line so they will not write too soon. They look at the second clue and agree to test the remaining pair against it."
    "The first clue fixes the square but does not alone order the other two." :pattern "ask ?thing about the first clue" :after #("check-clues"))
   (Beat "ask-before" "ask-before" enzo.id
    "Enzo places two fingers beside one another, then leaves a gap between them. Ciro says the first pair are immediately next to each other; the second pair have a space between. The puzzle uses ‘immediately before,’ so the triangle must touch the circle in the order of the three spaces. They have not yet chosen which card is first."
    "Enzo and Ciro explained immediately before as the next space with no picture between." :pattern "ask ?thing about immediately before" :after #("check-clues"))
   (Beat "ask-square" "ask-square" ciro.id
    "Ciro lifts the square toward the middle as a test. Enzo reads ‘square first’ from the page. Ciro puts it back in the first space. The other two cards remain loose. This move makes the first clue fail, so it is not another solution even if the triangle and circle could still be placed next to each other."
    "Ciro tested the square in the middle and returned it to the required first space." :pattern "ask ?thing about moving the square" :after #("place-square"))
   (Beat "ask-reverse" "ask-reverse" enzo.id
    "Enzo points to the trial in which circle came before triangle. The pictures were next to each other, but the named order was backward. Ciro says the word ‘before’ matters as well as ‘immediately.’ They return both cards to the loose area so they can try the other order without changing the square."
    "The trial pair was adjacent but in the wrong order." :pattern "ask ?thing about the first trial" :after #("try-pair"))
   (Beat "ask-last" "ask-last" ciro.id
    "Ciro tries to put the triangle in the last space. There would be no space after it for the circle, yet the second clue requires the circle immediately after the triangle. He returns the triangle to the loose area. With the square already first, the triangle must use the middle if both clues are to hold."
    "The triangle cannot be last because the circle must follow it immediately." :pattern "ask ?thing about the last space" :after #("try-pair"))
   (Beat "ask-other" "ask-other" enzo.id
    "Enzo asks whether circle, square, triangle could be an answer. Ciro checks the square first: it is in the middle, so the first clue fails. He then checks the pair: the circle comes before the triangle, so the second fails too. They leave the real cards in their checked spaces instead of treating a made-up order as another result."
    "Ciro rejected an order that failed both clues." :pattern "ask ?thing about another order" :after #("check-solution"))
   (Beat "ask-why" "ask-why" ciro.id
    "Ciro explains the solution to Enzo without naming it first. The square has to use the first space. That leaves the middle and last for the pair. The triangle must come immediately before the circle, so triangle takes the middle and circle the last. Enzo repeats the explanation and checks it against the actual cards."
    "Ciro explained why the two remaining spaces force the order of the pair." :pattern "ask ?thing to explain the order" :after #("check-solution"))
   (Beat "ask-page" "ask-page" ciro.id
    "You ask whether the puzzle page already contains an answer. Ciro shows the blank answer line and keeps his hand on the book. If he writes there, a later reader can see the answer; if he keeps it blank, Enzo can teach with the loose cards first. The clues are printed separately, so leaving the answer blank does not remove them."
    "Ciro showed the blank answer line and kept the printed clues visible." :pattern "ask ?thing about the answer line" :after #("compare"))
   (Beat "ask-teach" "ask-teach" enzo.id
    "Enzo says he would read both clues to a new player, then mix the loose cards and let them try. He would not move a card for them without asking. Ciro points out that the checked arrangement can stay in place until the next player starts. The teaching plan leaves the answer line blank and uses the cards for a new attempt."
    "Enzo would mix the loose cards and read both clues for a new player." :pattern "ask ?thing about teaching the puzzle" :after #("compare"))
   (Beat "ask-record" "ask-record" ciro.id
    "Ciro says a written answer would let him find his solution later without arranging the cards again. Enzo asks whether that means the loose cards are no longer useful. Ciro says they can still be mixed, but anyone who opens the book to this page will see the answer. He will write only if the group chooses that plan."
    "Ciro described the benefit and cost of recording the answer in his book." :pattern "ask ?thing about writing the answer" :after #("compare"))
   (Beat "ask-check" "ask-check" enzo.id
    "Enzo repeats the two checks in a different order: triangle is immediately before circle, and square is first. Ciro agrees that changing the order of the checks does not change the cards. Either way they must test both clues. Enzo asks the visitor to choose what happens to the checked solution."
    "Enzo checked both clues in reverse order and found the same arrangement." :pattern "ask ?thing to check again" :after #("compare"))
   (Beat "ask-book" "ask-book" ciro.id
    "You ask to take the puzzle book home. Ciro says it belongs to him; he may lend it, but he has only offered to show this page today. Enzo's loose pictures can be moved during the test without writing in the book. Ciro will decide whether to put an answer on his own page after checking the clues."
    "Ciro kept his puzzle book and offered only the page for this test." :pattern "ask ?thing about the book" :after #("ask-ciro")))
 :rooms [walk.id home.id] :cast {ciro.id walk.id enzo.id walk.id}
 :props {book.id None square None triangle None circle None first walk.id middle walk.id last walk.id answer None}
 :local {square (Entity "feature" "the square picture" #("square") "A loose square picture for the puzzle.") triangle (Entity "feature" "the triangle picture" #("triangle") "A loose triangle picture for the puzzle.") circle (Entity "feature" "the circle picture" #("circle") "A loose circle picture for the puzzle.") first (Entity "feature" "the first space" #("first space") "The first of three places for pictures.") middle (Entity "feature" "the middle space" #("middle space") "The second of three places for pictures.") last (Entity "feature" "the last space" #("last space") "The third of three places for pictures.") answer (Entity "feature" "the written answer" #("answer") "The checked order: square, triangle, circle.")}
 :fixtures [book.id square triangle circle first middle last answer] :closed [home.id] :open-holders {first "on" middle "on" last "on" book.id "in"} :aliases {ciro.id #("ciro") enzo.id #("enzo")}
 :answers {"what happened to the solution" result-answer "what are the two clues" clue-answer "how was the order checked" proof-answer} :village village))
(setv entry-room walk.id anchor-facts #("ciro-lane-puzzle-book" "ciro-lane" "enzo-lane" "eastgate-23-market-walk" "market-walk")
 walkthroughs {"finish-record" #("ask ciro about the puzzle" "ask enzo about the spaces" "check the clues with ciro" "place the square with ciro" "try the other pair with enzo" "place the pair with ciro" "check the solution with enzo" "compare what to keep with ciro" "choose the written answer with ciro" "finish the written answer with enzo") "finish-teach" #("ask ciro about the puzzle" "ask enzo about the spaces" "check the clues with ciro" "place the square with ciro" "try the other pair with enzo" "place the pair with ciro" "check the solution with enzo" "compare what to keep with ciro" "choose the teaching game with ciro" "finish the teaching game with enzo")})
(setv optional-walkthroughs {"finish-record" #("ask ciro about the puzzle" "ask ciro about the book" "ask enzo about the spaces" "ask enzo about one card per space" "check the clues with ciro" "ask ciro about the first clue" "ask enzo about immediately before" "place the square with ciro" "ask ciro about moving the square" "try the other pair with enzo" "ask enzo about the first trial" "ask ciro about the last space" "place the pair with ciro" "check the solution with enzo" "ask enzo about another order" "ask ciro to explain the order" "compare what to keep with ciro" "ask ciro about the answer line" "ask enzo about teaching the puzzle" "ask ciro about writing the answer" "ask enzo to check again" "choose the written answer with ciro" "finish the written answer with enzo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
