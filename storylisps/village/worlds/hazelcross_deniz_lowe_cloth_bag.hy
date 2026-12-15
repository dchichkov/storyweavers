"An early invitation and a card that won't stay still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "deniz-lowe-cloth-bag")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      pio (v.fact "pio-kish")
      home (v.fact "hazelcross-27-cross-piece")
      street (v.fact "cross-piece")
      crescent (v.fact "hazel-crescent")
      card "early-welcome-card"
      board "early-welcome-board"
      patch "early-welcome-patch"
      ledge "early-welcome-ledge"
      stone "early-welcome-stone")

(assert (and (= (bag.one "owner") deniz.id)
             (= (bag.one "kept-at") home.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" deniz.id)))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")
             (= (get pio.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in pio.id (deniz.targets "neighbor"))
             (in crescent.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("deniz-lowe-cloth-bag" "deniz-lowe" "oded-lowe"
                     "pio-kish" "hazelcross-27-cross-piece" "cross-piece"
                     "hazel-crescent"))

(defn bag-place [w] (at-item w bag.id))
(defn card-place [w] (at-item w card))
(defn stone-place [w] (at-item w stone))

(defn invitation-state [w]
  (cond
    (in "clarify" w.story)
      "Deniz meant that Pio could come early and help make the welcome card. They did not ask him to move their bag."
    (in "hear-pio" w.story)
      "Pio thought the invitation meant he should move Deniz's bag into place. Deniz has not yet explained what they meant."
    True
      "Pio has arrived early. He thinks the invitation gives him something to do, but you have not heard his account yet."))

(defn promise-state [w]
  (if (in "remember" w.story)
    "Oded remembers promising Deniz that he would ask them before anyone moved their cloth bag. Deniz says they will move it themselves."
    "Oded has not yet told you what he promised Deniz about the bag."))

(defn welcome-state [w]
  (cond
    (in "bag-end" w.story)
      "The card is on the board with Deniz's bag at its edge. Pio has read the welcome aloud."
    (in "stone-end" w.story)
      "The card is on the board with the stone at its edge. Pio has read the welcome aloud."
    (in "bag-weight" w.story)
      "Deniz has set the bag at the edge of the card on the board."
    (in "stone-weight" w.story)
      "The stone is at the edge of the card on the board."
    (in "steady" w.story)
      "The card is back on the board. Its edge is still free."
    (in "test" w.story)
      "The card slipped onto the patch when you tested its free edge."
    True
      "The welcome card is on the board with a free edge."))

(defn choice-state [w]
  (cond
    (in "choose-bag" w.story)
      "Pio chose to help with the bag plan. Deniz will decide when to move their bag."
    (in "choose-stone" w.story)
      "Pio chose the stone plan. Deniz can set their bag on the ledge."
    (in "plan" w.story)
      "Pio can help with the bag plan or the stone plan; nothing has been moved by choosing yet."
    True
      "Pio has not yet compared the two plans."))

(setv story-type
 (connected-story
  "Pio Comes Before the Card"
  street.id
  "A card snaps against a low board on Cross Piece. Pio has arrived early and reaches toward Deniz's small tan bag, then stops when Oded says, ‘Wait!’ Deniz stands beside them, holding the bag. Pio thought an invitation meant he should put things in place. Oded has something important to tell you before anyone moves the bag."
  "Find out what Deniz meant, then help Pio and Oded make a welcome that stays visible."
  {"bag-end" #("bag-welcome" "The bag holds the edge of the welcome card on the board.")
   "stone-end" #("stone-welcome" "The stone holds the card, and Deniz's bag rests on the ledge.")}
  #((Beat "hear-pio" "hear-pio" pio.id
     "Pio draws his hand back. ‘Deniz said, “Come early and help us get ready.” I saw the bag and thought I should put it on the board.’ He looks at Oded rather than reaching again. ‘I didn't move it. Did I get the invitation wrong?’ A corner of the card taps softly against the board."
     "Pio explained what he thought the invitation meant."
     :pattern "hear what happened from ?thing")
    (Beat "show-card" "show-card" oded.id
     "Oded points to the card on the board. In his quiet voice he reads the big word, ‘Welcome.’ There is room under it for another word. ‘I wanted Pio to see it first,’ he says. ‘He came before I was ready.’ Pio smiles, but waits for Oded to finish rather than touching the card."
     "Oded showed Pio the unfinished welcome card."
     :after #("hear-pio") :pattern "read the welcome with ?thing")
    (Beat "remember" "remember" deniz.id
     "Oded looks up at Deniz. ‘I promised I'd ask you before anyone moved your cloth bag.’ Deniz nods. ‘You remembered. I'll move it myself when I want it somewhere else.’ Pio rubs his hand on his coat. ‘I nearly forgot to ask what you wanted.’ The small bag stays in Deniz's hand."
     "Oded recalled his promise; Deniz will move their own bag."
     :after #("show-card") :pattern "ask ?thing about the promise")
    (Beat "test" "test" pio.id
     "You lift the free edge of the card to see whether it will stay on the board. A little breeze catches it; the card slips out of your fingers and lands on the clear patch below. ‘That was my idea of a test,’ Pio says. He had expected the card to stay. Now both of you can see it won't."
     "The test sent the card from the board to the patch."
     :after #("remember") :reveal #(#(card patch))
     :pattern "test the loose edge with ?thing")
    (Beat "steady" "steady" oded.id
     "Oded kneels beside the patch and points to the clean side of the card. You slide it back onto the low board. ‘The word is still there,’ he says, tracing it in the air without covering it. Pio watches the free edge lift again. ‘We need something at that end,’ he says, ‘but not over the letters.’"
     "You returned the card to the board."
     :after #("test") :reveal #(#(card board))
     :pattern "steady the welcome with ?thing")
    (Beat "clarify" "clarify" deniz.id
     "Deniz smiles at Pio. ‘I meant come early and help us make the welcome, not move my bag. I'm glad you're here.’ Pio lets out a breath. ‘I thought I'd already done the wrong thing.’ ‘You stopped,’ Oded says. He points to the space under Welcome. ‘You can help me choose the next word.’"
     "Deniz explained the invitation and welcomed Pio."
     :after #("steady") :pattern "ask ?thing what early meant")
    (Beat "plan" "plan-welcome" pio.id
     "Pio studies the card and the little stone beside the board. ‘Deniz could hold the card down with their bag, if they want. Or we could use that stone and leave the bag somewhere else.’ Oded wants the letters clear in either case. Pio looks to you: ‘Which way shall we ask them to try?’"
     "Pio offered a bag plan and a stone plan."
     :after #("clarify") :pattern "compare the plans with ?thing")

    (Beat "choose-bag" "choose-bag" pio.id
     "You suggest the bag plan. Pio nods. ‘I'll help Oded find a place for the word. Deniz can set the bag down when they're ready.’ He points to the card's bare corner, then keeps his hands at his sides. Deniz still holds the bag; the choice has not moved it."
     "Pio chose to help with the bag plan."
     :after #("plan") :group "welcome-choice"
     :pattern "choose the bag plan with ?thing")
    (Beat "bag-weight" "bag-weight" deniz.id
     "At your request, Deniz lowers their cloth bag onto the board, just over the blank corner of the card. The card stops tapping. They pull their hand away, and the bag stays there. ‘That's enough of an edge,’ they say. Oded bends close and finds that he can still see every letter of Welcome."
     "Deniz placed their bag at the card's edge."
     :after #("choose-bag") :reveal #(#(bag.id board))
     :pattern "ask ?thing to weight the card")
    (Beat "bag-word" "bag-word" oded.id
     "Oded tries a word in the air with one finger. ‘Here,’ he says, then shakes his head. ‘No. Early!’ Pio laughs. ‘That's me.’ Oded writes EARLY under Welcome on the card, leaving a little space between the two words. Deniz watches the free side of the card; it lifts, but the bag holds the other side."
     "Oded added Early to the card."
     :after #("bag-weight") :pattern "offer a word to ?thing")
    (Beat "bag-read" "bag-read" pio.id
     "Pio steps back and reads, ‘Welcome early.’ He gives Oded a questioning look. Oded grins. ‘It's for you. You came early.’ Pio reads it again, this time as if the two words belong together. The card stays on the board, and the bag rests at its blank corner rather than over the writing."
     "Pio read Oded's words beside the bag."
     :after #("bag-word") :pattern "hear the bag welcome from ?thing")
    (Beat "bag-end" "bag-end" deniz.id
     "Deniz stands beside Pio and reads the card with him. ‘I like that he put early on it,’ they say. Oded gives Pio the first turn to welcome the next person who comes along. Pio stands a little more upright. Deniz leaves their bag on the board for now, holding the card in place."
     "Pio has a part in the welcome; the bag remains on the board."
     :after #("bag-read") :pattern "finish the bag welcome with ?thing")

    (Beat "choose-stone" "choose-stone" pio.id
     "You suggest the stone plan. Pio nods toward the little stone. ‘Then I can help Oded with the card, and Deniz can find a place for their bag.’ He does not pick either thing up. Oded checks the card's blank corner with his finger. The stone remains beside the board and the bag remains in Deniz's hand."
     "Pio chose to help with the stone plan."
     :after #("plan") :group "welcome-choice"
     :pattern "choose the stone plan with ?thing")
    (Beat "stone-weight" "stone-weight" oded.id
     "Oded points to the blank corner. You lift the small stone from the patch and set it there. The card gives one last soft tap and stays still. ‘Not on the letters,’ Oded says, pleased. Pio leans close to check the space below Welcome, where there is still room for another word."
     "You placed the stone at the card's edge."
     :after #("choose-stone") :reveal #(#(stone board))
     :pattern "place the stone with ?thing")
    (Beat "bag-ledge" "bag-ledge" deniz.id
     "Deniz looks at the ledge beside the board. ‘I'll put my bag here while we finish.’ They set it on the ledge, clear of the card. Pio keeps his hands on his own coat and watches the stone instead. The bag's gray trim shows against the pale ledge; its owner has chosen its place."
     "Deniz placed their bag on the ledge."
     :after #("stone-weight") :reveal #(#(bag.id ledge))
     :pattern "ask ?thing to set the bag aside")
    (Beat "stone-word" "stone-word" oded.id
     "Oded holds his finger over the space under Welcome. ‘Early,’ he says. ‘Pio came early, and I want him to know I saw.’ He writes the word in big letters. Pio reads it once under his breath, then smiles at Oded. The stone holds the corner without covering either word."
     "Oded added Early to the card beside the stone."
     :after #("bag-ledge") :pattern "make a word with ?thing")
    (Beat "stone-end" "stone-end" pio.id
     "Pio reads the two words aloud. ‘Welcome early.’ Oded laughs at the sound of them together. ‘It's yours to say first,’ he tells Pio. Pio turns toward the street, ready to greet the next person. Deniz's bag is on the ledge, and the stone keeps the card on the board."
     "Pio has a part in the welcome; the stone holds the card."
     :after #("stone-word") :pattern "finish the stone welcome with ?thing")

    (Beat "early-detail" "early-detail" pio.id
     "Pio says, ‘I don't much like standing still when I think someone needs help. I got here early and saw a job before I'd heard the whole plan.’ He smiles at Oded. ‘Next time I can ask what the words mean first. I do like having the first turn to welcome someone.’"
     "Pio described why he wanted a job."
     :after #("clarify") :pattern "ask ?thing about arriving early")
    (Beat "word-detail" "word-detail" oded.id
     "Oded says the welcome is for someone who might think they have come at the wrong time. ‘If I write it big, Pio can see it from the street. I want him to know I saw him, too.’ He makes the shape of a big letter in the air and asks you to guess which one."
     "Oded described the words he wanted Pio to see."
     :after #("clarify") :pattern "ask ?thing about big letters")
    (Beat "promise-detail" "promise-detail" deniz.id
     "Deniz says the small cloth bag is useful for a shop trip. ‘Oded and I spoke about asking before moving it. I don't want him to think he has to look after all my things; I just wanted him to tell me before someone shifted it.’ Oded says remembering the promise was easier once he saw Pio's hand."
     "Deniz explained their conversation with Oded."
     :after #("remember") :pattern "hear the promise from ?thing")
    (Beat "breeze-detail" "breeze-detail" pio.id
     "Pio remembers how sure he was that the card would stay. ‘I saw you lift it, and then the breeze took it. I was wrong about that edge.’ He points to the board. ‘A small thing can hold a corner without hiding the words.’ Oded says the words are the part he wants people to see."
     "Pio recalled the card test."
     :after #("steady") :pattern "ask ?thing about the breeze"))
  :rooms [street.id crescent.id home.id]
  :closed [home.id]
  :cast {deniz.id street.id oded.id street.id pio.id street.id}
  :props {bag.id deniz.id card board board street.id patch street.id
          ledge street.id stone patch}
  :local {card (Entity "feature" "the welcome card" #("card")
                  "A card with large writing and a blank corner.")
          board (Entity "feature" "the low board" #("board")
                   "A low board beside the public path.")
          patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch below the board.")
          ledge (Entity "feature" "the pale ledge" #("ledge")
                   "A pale ledge beside the board.")
          stone (Entity "feature" "the small stone" #("stone")
                   "A small, smooth stone.")}
  :fixtures [bag.id card board patch ledge stone]
  :open-holders {board "on" patch "on" ledge "on"}
  :aliases {deniz.id #("deniz") oded.id #("oded") pio.id #("pio")
            bag.id #("bag" "cloth bag")}
  :answers {"where is denizs bag" bag-place
            "where is the card" card-place
            "where is the stone" stone-place
            "what did the invitation mean" invitation-state
            "what did oded promise" promise-state
            "what holds the welcome" welcome-state
            "what did pio choose" choice-state}
  :village v))

(setv bag-question "where is denizs bag?"
      card-question "where is the card?"
      stone-question "where is the stone?"
      common #("hear what happened from pio"
               "read the welcome with oded"
               "ask deniz about the promise"
               "where is the card?"
               "test the loose edge with pio"
               "where is the card?"
               "steady the welcome with oded"
               "where is the card?"
               "ask deniz what early meant"
               "compare the plans with pio")
      bag-route #( "choose the bag plan with pio"
                   "where is denizs bag?"
                   "ask deniz to weight the card"
                   "where is denizs bag?"
                   "offer a word to oded"
                   "hear the bag welcome from pio"
                   "finish the bag welcome with deniz")
      stone-route #( "choose the stone plan with pio"
                     "where is the stone?"
                     "place the stone with oded"
                     "where is the stone?"
                     "where is denizs bag?"
                     "ask deniz to set the bag aside"
                     "where is denizs bag?"
                     "make a word with oded"
                     "finish the stone welcome with pio")
      walkthroughs {"bag-end" (+ common bag-route)
                    "stone-end" (+ common stone-route)}
      optional-walkthroughs
        {"bag-end" (+ common
                       #("ask pio about arriving early"
                         "ask oded about big letters"
                         "hear the promise from deniz"
                         "ask pio about the breeze"
                         "go to hazel crescent"
                         "go to cross piece")
                       bag-route)
         "stone-end" (+ common
                         #("hear the promise from deniz"
                           "ask pio about the breeze"
                           "ask oded about big letters"
                           "ask pio about arriving early")
                         stone-route)})
