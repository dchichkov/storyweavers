"Mara and Elin decide how to keep a promise to learn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) mara (village.fact "mara-venn") elin (village.fact "elin-venn") salim (village.fact "salim-dari") card (village.fact "mara-venn-dough-card") shop (village.fact "mill-bakehouse") street (village.one shop.id "street") dough "mara-practice-dough" tray "mara-practice-tray" note "mara-lesson-note")
(assert (= (get mara.fields "role") "baker"))
(assert (in elin.id (mara.targets "child")))
(assert (= (card.one "owner") mara.id))
(assert (card.allowed? "lend" mara.id))
(assert (not (card.allowed? "take" elin.id)))
(assert (in mara.id (shop.targets "workers")))
(assert (= (get shop.fields "access") "public"))
(setv entry-room street.id anchor-facts #("mara-venn" "elin-venn" "mara-venn-dough-card" "mill-bakehouse" "salim-dari" "miller-row"))
(defn outcome [w] (cond (in "practice-end" w.story) "Elin tried Mara's dough card on a small piece. Mara finished her work later and the larger lesson remains for another day." (in "later-end" w.story) "Mara finished her work now. Elin has a time and a plan for the longer lesson; she has not used the card yet." True "Mara and Elin have not settled the lesson."))
(defn promise [w] (if (in "heard-elin" w.story) "Mara promised to show Elin how the dough card works; Elin wants a real try or a time she can count on." "Elin has not yet explained the promise."))
(defn dough-state [w] (cond (in "practice-test" w.story) "Elin used the card to gather the practice dough into one folded piece." (in "later-end" w.story) "The small practice piece remains untouched; Elin will try it at the later lesson." True "The practice dough has not been worked with the card."))
(setv story-type
 (connected-story "The Card and the Promise" street.id
  "Outside Mill Bakehouse, Mara has her dough card and a small piece of practice dough. She promised to show Elin how to lift and fold dough with the card, but an order needs her attention. Salim can keep the practice tray safe. Mara can stop for one short try now, finishing her work later, or agree on a longer lesson after the order. Elin wants to know which promise she can depend on."
  "Hear Elin's request, agree on a lesson, and make the result clear."
  {"practice-end" #("one-try" "Elin made one try and Mara finished later.") "later-end" #("lesson-later" "Elin kept a time for a longer lesson.")}
  #((Beat "heard" "ask-order" mara.id
      "Mara holds her dough card. ‘I promised Elin I would show her how to use this. The order is ready for my attention now. I can make one small try with her before I finish, or give her a real time after the order.’ Salim offers a separate clean tray for practice. The customer's order and the practice piece will stay apart."
      "Mara can make a short try now or a longer lesson later." :pattern "ask ?thing about the order")
    (Beat "heard-elin" "ask-promise" elin.id
      "Elin says, ‘You said you would show me, but we never chose a time. I don't want the card taken from you; I want to feel how it lifts the dough.’ Mara says the card is hers and Elin must ask to borrow it. She is willing to lend it for the short try, or to keep it ready for a later lesson."
      "Elin wants a real try with Mara's permission or a clear time." :after #("heard") :pattern "ask ?thing about the promise")
    (Beat "detail-card" "detail-card" mara.id
      "Mara turns her card so Elin can see the broad face and the working edge. It is a tool for lifting and gathering dough, not a paper recipe. Mara owns it and is willing to lend it for one try while she watches. Elin says she will hand it back when the try is done."
      "Mara and Elin discussed card." :after #("heard-elin") :pattern "ask ?thing about the dough card")
    (Beat "detail-piece" "detail-piece" salim.id
      "Salim sets out a small piece of dough for practice, separate from the order. He asks Mara whether it can be folded and handled. She says yes; it was put aside for this lesson. Elin can make a mistake with it without changing food promised to a customer."
      "Mara and Elin discussed piece." :after #("heard-elin") :pattern "ask ?thing about the practice piece")
    (Beat "detail-order" "detail-order" mara.id
      "Mara says she needs to finish the order while the bakehouse is open. She can delay her own work for one short try, but cannot offer a full lesson now without making the delay much longer. Salim agrees to keep the practice tray out of her way while she decides."
      "Mara and Elin discussed order." :after #("heard-elin") :pattern "ask ?thing what the order needs")
    (Beat "detail-promise" "detail-promise" elin.id
      "Elin remembers Mara saying “I will show you how” and then both being busy. She did not want to interrupt the order, but she also did not know whether the promise still mattered. Mara says it does. She asks Elin to help choose a plan they can both name and keep."
      "Mara and Elin discussed promise." :after #("heard-elin") :pattern "ask ?thing what she remembers")
    (Beat "detail-time" "detail-time" mara.id
      "Mara expects to finish the order before four. If Elin chooses the longer lesson, Mara will name four as a plan, not claim she can control every delay. She will tell Elin if the work takes longer and agree a new time. Elin asks Salim to write that beside the time."
      "Mara and Elin discussed time." :after #("heard-elin") :pattern "ask ?thing about four")
    (Beat "detail-waiting" "detail-waiting" elin.id
      "Elin says waiting is easier when she knows how long and what will happen if a plan changes. She would rather hear an honest new time than come back to an empty tray without a word. Mara agrees that saying “later” by itself has not been enough."
      "Mara and Elin discussed waiting." :after #("heard-elin") :pattern "ask ?thing about waiting")
    (Beat "detail-short" "detail-short" elin.id
      "Elin says one lift and fold would show her how the card feels. She would still need another lesson to learn more. Mara says she can lend the card for that one action and then take it back to finish her work. They agree not to call one try a complete lesson."
      "Mara and Elin discussed short." :after #("heard-elin") :pattern "ask ?thing about one try")
    (Beat "detail-long" "detail-long" elin.id
      "Elin would like time to try again if the dough moves away. A longer lesson after the order could make room for that. She understands that she would not use the card before Mara finishes today. Salim asks Mara to name a time rather than leaving Elin to guess."
      "Mara and Elin discussed long." :after #("heard-elin") :pattern "ask ?thing about the longer lesson")
    (Beat "detail-edge" "detail-edge" mara.id
      "Mara holds the card above the clean tray and points to the flat edge. She explains that Elin can bring the edge under a practice piece and then lift. If she only pushes against the side, the piece may slide away. Elin traces the direction in the air without taking the tool."
      "Mara and Elin discussed edge." :after #("heard-elin") :pattern "ask ?thing about the edge")
    (Beat "detail-tray" "detail-tray" salim.id
      "Salim sets the clean practice tray apart from the customer’s order. He can steady it if Elin tries the card, or keep it clear until the later lesson. Mara asks that the practice piece stay on this tray. Elin agrees not to use the order for a test."
      "Mara and Elin discussed tray." :after #("heard-elin") :pattern "ask ?thing about the tray")
    (Beat "detail-mistake" "detail-mistake" elin.id
      "Elin is worried she will push the piece away on the first try. Mara says she can stop, look at the edge, and try again with the small practice piece. Salim can hold the tray steady. A first wrong move can show where the edge was, rather than end the lesson."
      "Mara and Elin discussed mistake." :after #("heard-elin") :pattern "ask ?thing about a mistake")
    (Beat "detail-return" "detail-return" mara.id
      "Mara explains that the dough card belongs to her and goes back to her after the try. Elin asks if she may hold it while showing Salim what happened. Mara agrees for the short test, then asks for it back. The loan is for practice, not a gift or a way to take over the order."
      "Mara and Elin discussed return." :after #("heard-elin") :pattern "ask ?thing about returning the card")
    (Beat "detail-work" "detail-work" salim.id
      "Salim manages the bakehouse and needs Mara to finish the order. He can make room for a short try if Mara accepts the delay, or keep the practice tray while she works. He does not choose for Elin. He asks both of them to state the cost of their plan aloud."
      "Mara and Elin discussed work." :after #("heard-elin") :pattern "ask ?thing about the work")
    (Beat "detail-note" "detail-note" elin.id
      "Elin asks for a note that says what actually happened. If she tries one fold, it can record that one try; if she waits, it can name four and the late plan. Salim says the note should not say the longer lesson is finished before she has had it."
      "Mara and Elin discussed note." :after #("heard-elin") :pattern "ask ?thing what to write")
    (Beat "detail-choice" "detail-choice" mara.id
      "Mara names the trade: one try now means the order waits, while a later lesson means Elin waits and has not yet held the card. Elin repeats both choices in her own words. Mara says she will honor either choice and keep the larger lesson open if they make only one try."
      "Mara and Elin discussed choice." :after #("heard-elin") :pattern "ask ?thing what each plan costs")
    (Beat "detail-next" "detail-next" elin.id
      "Elin wants another chance even if she chooses the short try. Mara says one successful fold does not cover every way to work dough. They can agree on a longer lesson later. Elin likes having the small result named without being told that she has learned everything."
      "Mara and Elin discussed next." :after #("heard-elin") :pattern "ask ?thing about another lesson")
    (Beat "try-choice" "choose-try" elin.id
      "Elin chooses one short try now. Mara lends her dough card to Elin and puts the separate practice piece on Salim's tray. ‘I will finish my order later,’ Mara says. ‘We have time for one lift and fold, not the whole lesson.’ Elin agrees and takes the card by its clean edge."
      "Elin borrowed the dough card for one short try." :after #("heard-elin") :group "lesson" :reveal #(#(card.id elin.id) #(dough street.id) #(tray street.id)) :pattern "choose one try with ?thing")
    (Beat "practice-test" "test-card" elin.id
      "Elin slides the edge beneath the soft practice dough. At first she pushes the piece across the tray instead of lifting it. Mara suggests holding the tray steady and putting the edge flat. Elin tries again; the card lifts the dough and she folds it into one piece. ‘Now I felt it,’ she says. The practice piece has changed shape; the order was not touched."
      "Elin used the card to lift and fold the practice piece." :after #("try-choice") :pattern "try the card with ?thing")
    (Beat "practice-check" "check-fold" salim.id
      "Salim holds the tray while Elin points to the folded edge. He asks her to tell Mara what she changed. ‘The card went under it instead of pushing it away,’ Elin says. Mara agrees. Elin returns the card to its owner. Salim keeps the separate tray and folded practice dough clear of the order."
      "Elin explained the fold and returned the borrowed card." :after #("practice-test") :reveal #(#(card.id mara.id)) :pattern "check the fold with ?thing")
    (Beat "practice-end" "finish-practice" mara.id
      "Mara thanks Elin for returning the card and goes to finish the order later than she planned. Elin has had one real try, not a complete lesson. Salim gives her a note that says ‘one lift and fold tried’; Mara offers to show more another day. The folded practice piece stays on the separate tray."
      "One try was completed and Mara's order was delayed." :after #("practice-check") :reveal #(#(note elin.id)) :pattern "finish the short lesson with ?thing")
    (Beat "later-choice" "choose-later" elin.id
      "Elin chooses to wait for the longer lesson. Mara says she can meet her here at four after finishing the order. Salim writes the time on a separate note. ‘If the order takes longer, I will tell you and agree on a new time,’ Mara says. Elin agrees, though she will not touch the card today before the order."
      "Mara named four for the lesson and a plan if she is late." :after #("heard-elin") :group "lesson" :reveal #(#(note street.id) #(dough street.id) #(tray street.id)) :pattern "choose the later lesson with ?thing")
    (Beat "later-check" "check-time" salim.id
      "Salim reads the note aloud: ‘Lesson with the dough card at four; Mara will tell Elin if the order runs late.’ Elin asks that the note say they have not used the practice piece yet. Salim adds that line. Mara keeps her card, and Salim keeps the untouched piece separate from the order."
      "The note records the time, the late plan, and the untouched practice piece." :after #("later-choice") :pattern "check the lesson time with ?thing")
    (Beat "later-end" "finish-later" mara.id
      "Mara leaves to finish the order on time with her card. Elin keeps the note and knows when to return; the work of learning is still ahead. Salim keeps the untouched practice tray apart. Mara has changed an open promise into a time and a way to speak if it must change."
      "The order comes first and the longer lesson has a clear time." :after #("later-check") :reveal #(#(note elin.id) #(card.id mara.id)) :pattern "finish the later lesson plan with ?thing"))
  :rooms [street.id] :cast {mara.id street.id elin.id street.id salim.id street.id}
  :props {card.id mara.id dough None tray None note None}
  :local {dough (Entity "item" "the practice dough" #("practice dough" "dough") "A small untouched piece of dough for practice.") tray (Entity "feature" "the practice tray" #("tray") "A clean tray separate from the customer's order.") note (Entity "item" "the lesson note" #("lesson note" "note") "A separate note for the lesson and what was actually tried.")}
  :fixtures [card.id dough tray note] :aliases {mara.id #("mara") elin.id #("elin") salim.id #("salim")}
  :answers {"what happened to the promise" outcome "what did elin ask for" promise "what happened to the practice dough" dough-state "where is the dough card" (fn [w] (at-item w card.id)) "where is the lesson note" (fn [w] (at-item w note))} :village village))
(defclass PromiseLesson [story-type]
 (defn description [self item]
  (if (and (= item dough) (in "practice-test" self.story)) "The small practice piece has been lifted and folded into one piece on the tray." (.description (super) item))))
(setv story-type PromiseLesson)
(setv walkthroughs {"practice-end" #("ask mara about the order" "ask elin about the promise" "choose one try with elin" "try the card with elin" "check the fold with salim" "finish the short lesson with mara") "later-end" #("ask mara about the order" "ask elin about the promise" "choose the later lesson with elin" "check the lesson time with salim" "finish the later lesson plan with mara")})
(setv optional-walkthroughs {"practice-end" #("ask mara about the order" "ask elin about the promise" "ask mara about the dough card" "ask salim about the practice piece" "ask mara what the order needs" "ask elin what she remembers" "ask mara about four" "ask elin about waiting" "ask elin about one try" "ask elin about the longer lesson" "ask mara about the edge" "ask salim about the tray" "ask elin about a mistake" "ask mara about returning the card" "ask salim about the work" "ask elin what to write" "ask mara what each plan costs" "ask elin about another lesson" "choose one try with elin" "try the card with elin" "check the fold with salim" "finish the short lesson with mara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
