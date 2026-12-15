"Mei's notebook and a sentence with two places."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "mei-vale-notebook")
      mei (v.fact "mei-vale")
      kit (v.fact "kit-vale")
      nora (v.fact "nora-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close")
      tray "vale-dot-tray"
      board "vale-dot-board"
      card "vale-dot-card"
      stone "vale-dot-stone"
      patch "vale-dot-patch")

(assert (and (= (notebook.one "owner") mei.id)
             (notebook.allowed? "shift" mei.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (get notebook.fields "slot") "desk")))
(assert (and (= (get mei.fields "pronouns") "she")
             (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (< (get kit.fields "age") (get mei.fields "age"))
             (< (get mei.fields "age") (get nora.fields "age"))))
(assert (= (get home.fields "access") "family"))
(assert (and (in close.id (lane.targets "joins"))
             (= (lane.attribute "access") "open")))

(setv entry-room lane.id
      anchor-facts #("mei-vale-notebook" "mei-vale" "kit-vale" "nora-vale"
                     "four-wren-lane" "wren-lane" "alder-close"))

(defn card-place [w] (at-item w card))
(defn book-place [w] (at-item w notebook.id))
(defn stone-place [w] (at-item w stone))

(defn words-state [w]
  (cond
    (in "compare-readings" w.story)
      "Kit meant the dot to be beside the book. The others have seen why putting it on the book also fits the words."
    (in "kit-correct" w.story)
      "Kit said he meant the dot to be beside the book, not on its page."
    (in "hear-words" w.story)
      "Kit's words were, 'Put the dot by the book.' Nora thinks the dot should go on the book."
    True
      "Kit has not yet told you the words that caused the trouble."))

(defn wind-state [w]
  (if (in "wind-shift" w.story)
    (+ "A breeze carried the card from the tray to the patch. " (card-place w))
    "The card has not yet been carried off by the breeze."))

(defn plan-state [w]
  (cond
    (in "tuck-card" w.story)
      "The card is tucked under the board's lip, with its dot showing."
    (in "set-stone" w.story)
      "The stone holds an edge of the card on the tray, with its dot showing."
    (in "slide-board" w.story)
      "The card is on the board, but its edge has not yet been tucked under the lip."
    (in "choose-board" w.story)
      "Mei chose the board and its lip. The card has not moved there yet."
    (in "choose-stone" w.story)
      "Nora chose the stone on the tray. The stone has not moved yet."
    (in "compare-readings" w.story)
      "They want the dot beside the book and the writing visible. They have not chosen how to hold the card."
    True
      "They have not yet settled on a place for the dot."))

(setv story-type
  (connected-story
    "The Dot Beside Mei's Book"
    lane.id
    "‘Stop! That's not what I meant!’ Kit calls across Wren Lane. Nora has her hand over a red card, and Mei holds a tan notebook open against her coat. On a broad tray are a little board with a lip and a smooth stone. A breeze lifts one corner of the card. Kit points at the notebook, then at the space beside it."
    "Find out what Kit meant, try both readings, and help the family leave the dot where it can be seen."
    {"board-end" #("dot-under-lip" "The red card stays on the little board beside Mei's open notebook.")
     "stone-end" #("dot-under-stone" "The red card stays on the tray beside Mei's open notebook.")}
    #(
      (Beat "call-kit" "call-kit" kit.id
        "Kit lowers his pointing hand. ‘I said where the dot should go, but Mum heard something else.’ He gives the red card a small tap. Its dark dot is easy to see against the red. ‘Please don't cover Mei's writing. I want her to read it and see my dot at the same time.’ Nora draws back her hand and waits for you to hear the words."
        "Kit wants the dot and Mei's writing visible."
        :pattern "call ?thing about the cry")

      (Beat "open-page" "open-page" mei.id
        "Mei sets her notebook open on the broad tray. She brought it out from its desk herself, and she keeps one hand near its rounded edge as the paper settles. ‘This is the page I want to read,’ she says quietly. The writing is near the middle; the outer edge is blank. Kit bends close, leaving room for the card beside the book."
        "Mei placed her open notebook on the tray."
        :after #("call-kit") :reveal #(#(notebook.id tray))
        :pattern "ask ?thing to open the notebook")

      (Beat "hear-words" "hear-words" nora.id
        "Nora repeats Kit's instruction in her low voice: ‘Put the dot by the book.’ She points at the open page. ‘I thought he wanted the card on the book, so the dot would be right there.’ Kit opens his mouth, but Nora smiles at him. ‘Let's see what I heard first. Then you can show me what you meant.’"
        "Nora understood Kit's words to mean on the book."
        :after #("open-page") :pattern "hear the words from ?thing")

      (Beat "try-on" "try-on" card
        "You slide the red card onto the open notebook, dot up. It lands across some of Mei's writing. Nora leans over it. ‘That's what I had in mind. The dot is by the book, but now I can't read those words.’ Mei lifts her hand from the page and waits. Kit's finger is still pointing at the empty space next to the notebook."
        "The card on the notebook covers some writing."
        :after #("hear-words") :reveal #(#(card notebook.id))
        :pattern "slide ?thing onto the book")

      (Beat "kit-correct" "kit-correct" kit.id
        "‘Beside it,’ Kit says. ‘Not on the writing. I meant the dot should be next to the book.’ Nora looks at the card, then at him. ‘You're right about what you wanted. I heard the same words another way.’ Kit gives a quick smile. ‘I should have said beside. Can we try that so Mei can see her page?’"
        "Kit corrected Nora and named the place he intended."
        :after #("try-on") :pattern "hear the correction from ?thing")

      (Beat "try-beside" "try-beside" card
        "You slide the card off the notebook and onto the tray beside it. The dot faces up, and Mei's writing is uncovered. She reads a line aloud, softly, while Kit watches the card. ‘That's my place,’ he says. Nora nods, but before she can say more, a little breeze lifts the red card at one edge."
        "The card is beside the notebook and the writing is uncovered."
        :after #("kit-correct") :reveal #(#(card tray))
        :pattern "slide ?thing beside the book")

      (Beat "wind-shift" "wind-shift" nora.id
        "Nora reaches for the lifted edge a moment too late. The card slips off the tray and lands dot up on the paved patch below. ‘Oh,’ she says. ‘Beside is clear, but loose isn't much good here.’ Kit crouches to see that the dot is still showing. Mei keeps her hand on the notebook while you decide how to get the card back."
        "A breeze moved the loose card from the tray to the patch."
        :after #("try-beside") :reveal #(#(card patch))
        :pattern "watch the breeze with ?thing")

      (Beat "recover-card" "recover-card" card
        "You lift the card from the patch and return it to the tray beside the book. A little grit stays on your fingers, but the red face and its dot are clear. Kit watches the edge that lifted before. ‘It needs something to hold it,’ he says. Nora points to the smooth stone and then to the lip on the little board."
        "You returned the card to the tray beside the book."
        :after #("wind-shift") :reveal #(#(card tray))
        :pattern "lift ?thing from the patch")

      (Beat "compare-readings" "compare-readings" mei.id
        "Mei points first to the writing the card covered, then to the clear space beside the book. ‘Beside is the better word for what Kit wants,’ she says. ‘We can see both things there.’ The card needs holding, though. She suggests the board's lip; Nora offers the stone on the tray. Kit likes either, as long as the dot stays in sight."
        "They chose beside as the clearer reading and compared two ways to hold the card."
        :after #("recover-card") :pattern "compare the places with ?thing")

      (Beat "ask-kit-words" "ask-kit-words" kit.id
        "Kit tries his sentence again, slowly. ‘Put the card beside the book, with the dot facing up.’ He likes the sound of it and repeats it once without rushing. ‘That says where the card goes and which side we want.’ Nora asks him to say it to her again later; he says he can, though he might use fewer words next time."
        "Kit made his instruction more exact."
        :after #("kit-correct") :pattern "ask ?thing for the clear words")

      (Beat "ask-mei-page" "ask-mei-page" mei.id
        "Mei tells you that she wrote the line in her notebook earlier. ‘I want to read it without lifting anything off the page,’ she says. Her finger traces the air above the middle rather than touching the paper. ‘The blank edge is useful too, if I want to add a word.’ She smiles at Kit. ‘Your dot can have its own place.’"
        "Mei wants to read and add to her page."
        :after #("open-page") :pattern "ask ?thing about the writing")

      (Beat "ask-nora-breeze" "ask-nora-breeze" nora.id
        "Nora remembers seeing the card's edge lift before it slipped. ‘I thought I could catch it. I was too slow,’ she says. She holds a finger above the tray and lets the air pass over it. ‘The board has a lip, and that stone has a flat side. We can use either without putting the dot over Mei's words.’"
        "Nora noticed the lifted edge and considered the two supports."
        :after #("wind-shift") :pattern "ask ?thing about the breeze")

      (Beat "ask-kit-dot" "ask-kit-dot" kit.id
        "Kit points at the dark dot on the red card. ‘I made it big enough to see while I'm standing,’ he says. ‘If something has to hold the card, it can go on an edge instead.’ He spreads his finger and thumb to show the space he wants left clear. ‘Then Mei can read, and I don't have to pick the card up to find the dot.’"
        "Kit wants the dot visible without lifting the card."
        :after #("compare-readings") :pattern "ask ?thing about the dot")

      (Beat "choose-board" "choose-board" mei.id
        "Mei points to the little board. Its lip leaves a narrow opening at one end. ‘Let's use that. The card can lie beside my book, and its edge can go under the lip.’ Kit checks the distance with his finger and says he can still see the page from where he stands. The card is still on the tray; Mei has only chosen a place."
        "Mei chose the board and lip; the card has not moved."
        :after #("compare-readings") :group "card-support"
        :pattern "choose the board with ?thing")

      (Beat "slide-board" "slide-board" card
        "You slide the red card onto the little board beside the notebook. Its dot faces up, and the edge of the card is near the board's lip. Mei reads the first few words on her page without leaning around it. Kit gives the card a careful look. ‘It isn't under yet,’ he says, pointing to the small gap under the lip."
        "You moved the card onto the board, beside the notebook."
        :after #("choose-board") :reveal #(#(card board))
        :pattern "slide ?thing onto the board")

      (Beat "tuck-card" "tuck-card" card
        "You ease one edge of the card under the board's lip. The dot remains in the open, and the card stays on the board when the air moves again. Kit bends down until his eyes are level with it. ‘There. Beside, and held.’ Nora runs a finger along the board without covering the dot. Mei's notebook remains open on the tray."
        "The board's lip holds the card with its dot visible."
        :after #("slide-board") :pattern "tuck ?thing under the lip")

      (Beat "board-end" "board-end" kit.id
        "Kit stands back and reads his new instruction aloud. ‘The card is beside the book, with the dot up.’ Mei follows the line in her notebook, and Nora looks from the page to the red card on the board. ‘I can see both,’ she says. Kit gives the board a little nod. The stone remains unused on the tray."
        "The card remains tucked on the board beside the notebook."
        :after #("tuck-card") :pattern "finish the board display with ?thing")

      (Beat "choose-stone" "choose-stone" nora.id
        "Nora picks out the flat side of the smooth stone with a finger. ‘We could leave the card on the tray and use this edge to hold it,’ she says. Kit measures the space above the dot with his thumb. Mei likes having the board free for her hand. The stone and card are still where they were; Nora has not moved either one."
        "Nora chose the stone and tray; neither object has moved."
        :after #("compare-readings") :group "card-support"
        :pattern "choose the stone with ?thing")

      (Beat "set-stone" "set-stone" stone
        "You lift the smooth stone and set its flat side on an edge of the red card. The dot is not covered. The card remains on the tray beside Mei's notebook, with one corner held by the stone. Kit waits for the breeze, then points: the free edge moves a little, but the card does not slip away."
        "The stone holds the card on the tray."
        :after #("choose-stone") :reveal #(#(stone card))
        :pattern "settle ?thing on the card")

      (Beat "check-dot" "check-dot" kit.id
        "Kit stands where he was when he first spoke and looks across the tray. ‘I can see the dot from here.’ He moves one step to the side and reads a word from Mei's page too. Nora tries the same view, then laughs. ‘That is much easier than guessing what you meant from one small word.’ The stone stays on the card's edge."
        "Kit checked that the dot and writing can both be seen."
        :after #("set-stone") :pattern "check the dot with ?thing")

      (Beat "stone-end" "stone-end" mei.id
        "Mei reads her line aloud without lifting the card or the stone. Kit listens, his hands in his pockets, and Nora follows the words from the other side of the tray. When Mei finishes, she leaves the notebook open. The red card remains beside it under the stone, and the little board is clear. ‘Now I have room for another line,’ she says."
        "The card remains on the tray under the stone."
        :after #("check-dot") :pattern "finish the stone display with ?thing")
      )
    :rooms [lane.id close.id home.id]
    :closed [home.id]
    :cast {mei.id lane.id kit.id lane.id nora.id lane.id}
    :props {notebook.id mei.id tray lane.id board tray card tray stone tray patch lane.id}
    :local {tray (Entity "feature" "the broad tray" #("tray")
                       "A broad, flat tray with room for an open book.")
            board (Entity "feature" "the little board" #("board")
                        "A little board with a narrow lip along one edge.")
            card (Entity "feature" "the red card" #("card")
                       "A red card with a dark dot on one face.")
            stone (Entity "feature" "the smooth stone" #("stone")
                        "A small, smooth stone with a flat side.")
            patch (Entity "feature" "the paved patch" #("patch")
                        "A clear patch of paving below the tray.")}
    :fixtures [notebook.id tray board card stone patch]
    :open-holders {tray "on" board "on" notebook.id "on" card "on" patch "on"}
    :aliases {mei.id #("mei") kit.id #("kit") nora.id #("nora")
              notebook.id #("notebook" "book")}
    :answers {"where is the red card" card-place
              "where is meis notebook" book-place
              "where is the stone" stone-place
              "what did kit mean" words-state
              "what happened in the breeze" wind-state
              "how is the card held" plan-state}
    :village v))

(setv common
  #("call kit about the cry"
    "where is the red card"
    "where is meis notebook"
    "ask mei to open the notebook"
    "where is meis notebook"
    "hear the words from nora"
    "what did kit mean"
    "where is the red card"
    "slide card onto the book"
    "where is the red card"
    "hear the correction from kit"
    "what did kit mean"
    "where is the red card"
    "slide card beside the book"
    "where is the red card"
    "watch the breeze with nora"
    "where is the red card"
    "what happened in the breeze"
    "lift card from the patch"
    "where is the red card"
    "compare the places with mei"
    "what did kit mean"))

(setv board-route
  #("choose the board with mei"
    "how is the card held"
    "where is the red card"
    "slide card onto the board"
    "where is the red card"
    "tuck card under the lip"
    "how is the card held"
    "finish the board display with kit"))

(setv stone-route
  #("choose the stone with nora"
    "how is the card held"
    "where is the stone"
    "settle stone on the card"
    "where is the stone"
    "how is the card held"
    "check the dot with kit"
    "finish the stone display with mei"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "stone-end" (+ common stone-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask kit for the clear words"
        "ask mei about the writing"
        "ask nora about the breeze"
        "ask kit about the dot"
        "go to alder close"
        "where is the red card"
        "go to wren lane")
      board-route)
   "stone-end"
   (+ common
      #("ask mei about the writing"
        "ask nora about the breeze"
        "ask kit for the clear words"
        "ask kit about the dot"
        "go to alder close"
        "where is meis notebook"
        "go to wren lane")
      stone-route)})
