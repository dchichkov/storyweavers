"Cora tells Ivo about a page in his book."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) cora (village.fact "cora-yu") ivo (village.fact "ivo-daw") anna (village.fact "anna-yu") book (village.fact "ivo-daw-puzzle-book") home (village.one cora.id "home") street (village.one home.id "street") board "page-flat-board" divider "page-paper-divider" note "page-care-note")
(assert (in cora.id (anna.targets "child")))
(assert (= (book.one "owner") ivo.id))
(assert (book.allowed? "lend" ivo.id))
(assert (not (book.allowed? "take" cora.id)))
(assert (= (get cora.fields "role") "pupil"))
(setv entry-room street.id anchor-facts #("cora-yu" "ivo-daw" "ivo-daw-puzzle-book" "anna-yu" "dovecote-25-pear-tree-row" "pear-tree-row"))
(defn outcome [w] (cond (in "flat-end" w.story) "Ivo chose to open the folded page and press it gently under a clean board. The page lies flatter, but its crease remains." (in "protect-end" w.story) "Ivo chose to leave the folded page for now and place a loose divider beside it. The fold remains until he decides what to do." True "Ivo has not yet chosen how to care for the folded page."))
(defn talk [w] (if (in "told" w.story) "Cora told Ivo she folded the page by accident and returned his book. Ivo said thank you to her for telling him and chose what to do next." "Cora has not yet told Ivo what happened to the page."))
(setv story-type
 (connected-story "The Folded Page" street.id
  "Ivo lent Cora his puzzle book. On Pear Tree Row, Cora sees that one page folded when she closed it. The puzzle is still readable, but she is worried about telling Ivo. Anna offers a clean board and a loose paper divider. Cora wants to return the book honestly; Ivo, as its owner, can decide whether to flatten the page gently now or protect it and wait."
  "Help Cora tell Ivo, inspect the page together, and follow his choice."
  {"flat-end" #("page-flatter" "Ivo chose to flatten the page gently.") "protect-end" #("page-protected" "Ivo chose a divider and more time.")}
  #((Beat "heard" "ask-page" cora.id
      "Cora holds Ivo's book carefully. ‘He lent it to me, and I folded a page by mistake when I closed it. I don't want him to think I kept it a secret.’ Anna says Cora can show him what happened without trying a repair first. Ivo is nearby, and Cora agrees he should decide what happens to his book."
      "Cora noticed an accidental fold in Ivo's borrowed book." :pattern "ask ?thing about the page")
    (Beat "told" "tell-ivo" ivo.id
      "Cora gives Ivo his book and points to the folded page. ‘I closed it on the corner. I'm sorry,’ she says. Ivo looks disappointed, then says, ‘Thank you for telling me. Please let me see it before anyone tries to fix it.’ Cora agrees. Anna sets the clean board down without touching the book."
      "Cora told Ivo, said sorry, and returned his book." :after #("heard") :reveal #(#(book.id ivo.id)) :pattern "tell ?thing about the fold")
    (Beat "checked" "check-page" ivo.id
      "Ivo opens the book and looks at the page. The puzzle lines remain clear; a corner is folded and has a visible crease. He lets Cora look but keeps the book in his own hands. Anna says a gentle press can make it lie flatter, though the crease may remain. A loose divider can protect the page while Ivo waits."
      "The puzzle is readable and the page has a crease." :after #("told") :pattern "check the page with ?thing")
    (Beat "heard-choice" "ask-choice" ivo.id
      "Ivo says he wants to choose rather than have someone act before asking. Pressing gently now may make the page flatter, but will not make the crease go away. Waiting with a divider avoids pressing it today, but the fold remains. Cora says she will help with whichever plan he chooses."
      "Ivo can flatten gently now or protect the fold and wait." :after #("checked") :pattern "ask ?thing about the two plans")
    (Beat "detail-loan" "detail-loan" ivo.id
      "Ivo says he lent Cora his puzzle book because she wanted to try a page with him. It is still his book, and he decides what to do with it. Cora says she did not take it without asking. She wants to return it and explain the fold before asking to use it again."
      "Cora and Ivo discussed loan." :after #("heard-choice") :pattern "ask ?thing about lending the book")
    (Beat "detail-feeling" "detail-feeling" cora.id
      "Cora thought Ivo might not want to lend her the book again. Anna says that feeling is real, but it does not give Cora the right to hide the page or change it without Ivo. Cora says she is glad she told him. Ivo says he needs a moment to decide what he wants."
      "Cora and Ivo discussed her feeling." :after #("heard-choice") :pattern "ask ?thing why she was worried")
    (Beat "detail-sorry" "detail-sorry" ivo.id
      "Ivo says he heard Cora say sorry. He is still not happy that the page was folded, but is glad she told him. Cora does not ask him to pretend it never happened. Anna gives them room to look at the book together and lets Ivo choose whether he wants help."
      "Cora and Ivo discussed sorry." :after #("heard-choice") :pattern "ask ?thing about the apology")
    (Beat "detail-lines" "detail-lines" cora.id
      "Cora points to the puzzle lines that can still be read. Ivo checks the folded corner and says the lines are not lost. He does not want anyone to draw over them or cut the page. Anna says both offered plans can leave the original puzzle marks alone."
      "Cora and Ivo discussed lines." :after #("heard-choice") :pattern "ask ?thing about the puzzle lines")
    (Beat "detail-crease" "detail-crease" ivo.id
      "Ivo runs a finger near the crease without pulling the page. Anna says a gentle press may help the page lie flatter, but cannot promise to make the line disappear. Ivo asks that any note say the crease remains if he chooses the press. Cora agrees not to call it new again."
      "Cora and Ivo discussed crease." :after #("heard-choice") :pattern "ask ?thing about the crease")
    (Beat "detail-board" "detail-board" anna.id
      "Anna offers a clean flat board. If Ivo chooses it, he can open the corner himself and place the board lightly over the page. Cora can steady the book if he asks. Anna will not use water or heat, and the board does not become part of the book."
      "Cora and Ivo discussed board." :after #("heard-choice") :pattern "ask ?thing about the clean board")
    (Beat "detail-divider" "detail-divider" anna.id
      "Anna offers a separate loose sheet to sit beside the folded corner. It can keep the corner from catching when the book closes, but does not undo the fold. Ivo can remove the sheet later. Cora asks whether writing on it is needed; Ivo says a separate note is enough."
      "Cora and Ivo discussed divider." :after #("heard-choice") :pattern "ask ?thing about the divider")
    (Beat "detail-press" "detail-press" ivo.id
      "Ivo likes the idea of making the page lie flatter, but wants to handle it himself. Anna says the press should be gentle and brief. Cora may hold the rest of the book only with his permission. Ivo understands that the crease will still be part of the page."
      "Cora and Ivo discussed press." :after #("heard-choice") :pattern "ask ?thing about pressing")
    (Beat "detail-wait" "detail-wait" ivo.id
      "Ivo can leave the fold as it is while he decides whether to press it another day. A loose divider can help keep the corner from catching. Cora asks whether that means she cannot help now. Ivo says she can help check the divider, without changing the page itself."
      "Cora and Ivo discussed wait." :after #("heard-choice") :pattern "ask ?thing about waiting")
    (Beat "detail-choice" "detail-choice" cora.id
      "Cora says the press may make the page flatter but puts pressure on it now; the divider leaves the page folded and needs a later choice. Ivo says both plans keep the puzzle readable. Anna asks him to choose the result he prefers, since it is his book."
      "Cora and Ivo discussed choice." :after #("heard-choice") :pattern "ask ?thing what each plan costs")
    (Beat "detail-ask" "detail-ask" ivo.id
      "Ivo says he wants Cora to ask before changing a page in his book, even if she wants to help. Cora repeats that she can point out a problem and offer help without acting on it. Ivo says he will tell her what he wants, rather than leaving her to guess."
      "Cora and Ivo discussed ask." :after #("heard-choice") :pattern "ask ?thing about asking first")
    (Beat "detail-closing" "detail-closing" cora.id
      "Cora shows how the page caught when she closed the book too quickly. Ivo opens it and checks that no other pages are folded. They agree to look at the page edges before closing it next time. Cora does not claim that a careful close now removes the earlier fold."
      "Cora and Ivo discussed closing." :after #("heard-choice") :pattern "ask ?thing about closing the book")
    (Beat "detail-note" "detail-note" anna.id
      "Anna offers a separate note recording Ivo’s choice. It can say the page was pressed and still has a crease, or that a divider was added and the fold remains. Ivo will keep it with his book. The note does not turn a future repair into work already done."
      "Cora and Ivo discussed note." :after #("heard-choice") :pattern "ask ?thing about the care note")
    (Beat "detail-trust" "detail-trust" ivo.id
      "Ivo says he may still show Cora the book, but wants her to ask and close it carefully. Cora says she understands if he wants to hold it himself. Anna does not promise on either person’s behalf; Ivo gets to decide how the next shared puzzle will work."
      "Cora and Ivo discussed trust." :after #("heard-choice") :pattern "ask ?thing about lending again")
    (Beat "detail-other" "detail-other" cora.id
      "Cora wants to look at another puzzle with Ivo after they settle the page. Ivo says that could be pleasant, but first he wants his choice for the folded corner respected. They can choose a different page once the book is ready to open safely."
      "Cora and Ivo discussed other." :after #("heard-choice") :pattern "ask ?thing about the next puzzle")
    (Beat "detail-help" "detail-help" anna.id
      "Anna asks Ivo whether he wants Cora to hold the book, check a divider, or simply wait. He says he will choose when he knows which plan he wants. Cora agrees to offer help rather than take the book back. Ivo thanks her for asking."
      "Cora and Ivo discussed help." :after #("heard-choice") :pattern "ask ?thing how cora can help")
    (Beat "flat-choice" "choose-flat" ivo.id
      "Ivo chooses a gentle press. He opens the corner himself and places the page under Anna's clean board. Cora helps hold the other side of the book steady with his permission. They use no water and do not pull at the crease. Ivo says he wants to check the page himself afterward."
      "Ivo chose a gentle press and Cora steadied the book." :after #("heard-choice") :group "care" :reveal #(#(board street.id) #(book.id street.id)) :pattern "choose the gentle press with ?thing")
    (Beat "flat-check" "check-flat" cora.id
      "Ivo lifts the board. The page lies flatter, though the crease can still be seen. Cora points to the puzzle lines, which remain clear. ‘It isn't exactly as before,’ Ivo says, ‘but I can use it.’ Anna writes ‘pressed gently; crease remains’ on a separate note for him."
      "The page lies flatter and its crease remains visible." :after #("flat-choice") :reveal #(#(note street.id)) :pattern "check the pressed page with ?thing")
    (Beat "flat-end" "finish-flat" ivo.id
      "Ivo keeps his book and the care note. Cora thanks him for letting her help and asks before looking at the next puzzle. Ivo agrees to show her, though he asks her to be careful closing it. The crease remains; telling him gave him the chance to choose what happened next."
      "Ivo kept the book with its flatter page and visible crease." :after #("flat-check") :reveal #(#(book.id ivo.id) #(note ivo.id)) :pattern "finish the gentle press with ?thing")
    (Beat "protect-choice" "choose-protect" ivo.id
      "Ivo sets the open book beside him. Anna offers a separate paper divider, which he places beside the fold. ‘That will keep the corner clear when I close it.’ Cora asks if he wants her to press the page later. ‘Please ask me first,’ he says. She agrees."
      "Ivo placed a loose divider and kept the folded page for now." :after #("heard-choice") :group "care" :reveal #(#(book.id street.id) #(divider book.id)) :pattern "choose to protect the page with ?thing")
    (Beat "protect-check" "check-divider" cora.id
      "Ivo closes the book gently, then opens it for Cora to look. The divider stays beside the folded corner and the puzzle remains clear. Cora reads Anna's separate note. ‘Divider in place. Ask Ivo before changing the page.’ Ivo checks the fold and agrees with the note."
      "The divider is in place and the fold remains." :after #("protect-choice") :reveal #(#(note street.id)) :pattern "check the divider with ?thing")
    (Beat "protect-end" "finish-protect" ivo.id
      "Ivo keeps his book with the divider and the care note. Cora thanks him for explaining what he wanted and asks to look at a different puzzle. Ivo agrees, and asked her to close the book carefully. The fold remains for a later decision; Cora did not hide it or make that decision for him."
      "Ivo kept the book with a divider and the fold unchanged." :after #("protect-check") :reveal #(#(book.id ivo.id) #(note ivo.id)) :pattern "finish the page protection with ?thing"))
  :rooms [street.id] :cast {cora.id street.id ivo.id street.id anna.id street.id}
  :props {book.id cora.id board None divider None note None}
  :local {board (Entity "item" "the clean pressing board" #("board") "A clean board offered for a gentle press.") divider (Entity "item" "the loose paper divider" #("divider") "A separate sheet placed beside the folded page.") note (Entity "item" "the page care note" #("care note" "note") "A note recording what Ivo chose for the page.")}
  :fixtures [book.id board divider note] :open-holders {book.id "in"} :aliases {cora.id #("cora") ivo.id #("ivo") anna.id #("anna")}
  :answers {"what happened to the page" outcome "what did cora tell ivo" talk "where is ivo's puzzle book" (fn [w] (at-item w book.id)) "where is the paper divider" (fn [w] (at-item w divider)) "where is the care note" (fn [w] (at-item w note))} :village village))
(defclass PageChoice [story-type]
 (defn description [self item]
  (if (= item book.id)
   (cond (in "flat-check" self.story) "Ivo's puzzle book has a page that lies flatter after a gentle press; its crease is still visible." (in "protect-choice" self.story) "Ivo's puzzle book has a folded page with a loose divider beside it." True "Ivo's puzzle book has one folded page; the puzzle lines remain readable.")
   (.description (super) item))))
(setv story-type PageChoice)
(setv walkthroughs {"flat-end" #("ask cora about the page" "tell ivo about the fold" "check the page with ivo" "ask ivo about the two plans" "choose the gentle press with ivo" "check the pressed page with cora" "finish the gentle press with ivo") "protect-end" #("ask cora about the page" "tell ivo about the fold" "check the page with ivo" "ask ivo about the two plans" "choose to protect the page with ivo" "check the divider with cora" "finish the page protection with ivo")})
(setv optional-walkthroughs {"protect-end" #("ask cora about the page" "tell ivo about the fold" "check the page with ivo" "ask ivo about the two plans" "ask ivo about lending the book" "ask cora why she was worried" "ask ivo about the apology" "ask cora about the puzzle lines" "ask ivo about the crease" "ask anna about the clean board" "ask anna about the divider" "ask ivo about pressing" "ask ivo about waiting" "ask cora what each plan costs" "ask ivo about asking first" "ask cora about closing the book" "ask anna about the care note" "ask ivo about lending again" "ask cora about the next puzzle" "ask anna how cora can help" "choose to protect the page with ivo" "check the divider with cora" "finish the page protection with ivo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
