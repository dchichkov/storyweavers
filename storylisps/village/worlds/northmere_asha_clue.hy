"Asha changes a guessing game after a friend asks for a turn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) asha (v.fact "asha-finn") orla (v.fact "orla-finn") bryn (v.fact "bryn-lake") home (v.fact "northmere-25-dock-leaf") road (v.one home.id "street") pencil (v.fact "asha-finn-pencil")
 board "asha-clue-board" first "asha-clue-first" middle "asha-clue-middle" last "asha-clue-last" mark "asha-clue-mark" cover "asha-clue-cover" guess "asha-clue-guess" hint "asha-clue-hint" clue-note "asha-clue-clue-note" turns-note "asha-clue-turns-note" test-note "asha-clue-test-note" hidden "asha-clue-covered-middle-back")
(assert (= orla.id (asha.one "parent")))
(assert (= home.id (asha.one "home")))
(assert (= "family" (get home.fields "access")))
(assert (= asha.id (pencil.one "owner")))
(assert (= home.id (pencil.one "kept-at")))
(assert (pencil.allowed? "take" asha.id))
(assert (not (pencil.allowed? "take" bryn.id)))
(assert (in bryn.id (orla.targets "neighbor")))
(defn rule-answer [w] (cond (in "finish-clue" w.story) "Asha gave the agreed place clue; Bryn chose the middle card and Asha revealed the mark there." (in "finish-turns" w.story) "Bryn used two guesses: the first card was empty and the middle card held Asha's mark." (in "choose-clue" w.story) "Asha chose one clue before Bryn's guess; the mark has not yet been revealed." (in "choose-turns" w.story) "Asha chose two guesses without a clue; the mark has not yet been revealed." True "Asha has not yet chosen the changed rule."))
(defn test-answer [w] (cond (in "test-guess" w.story) "Bryn pointed to a practice card and Asha checked it only after Bryn said ready." (in "prepare-cards" w.story) "The practice cards are ready; Bryn has not yet tried a guess." True "The practice cards and guess have not yet been checked."))
(defn pencil-answer [w] (cond (= (.get w.positions pencil.id) asha.id) "Asha has her own pencil outside the family home." (= (.get w.positions pencil.id) board) "Asha's pencil is on the game board." True "Asha's pencil is kept at the family home."))
(setv story-type (connected-story "Asha Gives Another Turn" road.id
 "Asha has made a small guessing game outside her Dock Leaf home. She planned one silent guess, but Bryn asks for more to do after finding that a missed guess would end the round immediately. Asha listens, tests a clear pointing rule, and chooses either to give a clue before one guess or allow two guesses before she reveals her mark."
 "Help Asha test the game, change the rule with Bryn, and play the chosen round."
 {"finish-clue" #("finish-clue" "Bryn uses Asha's place clue and finds the marked middle card.") "finish-turns" #("finish-turns" "Bryn uses two guesses and finds the marked middle card on the second.")}
 #(
 (Beat "ask-asha" "ask-asha" asha.id
 "Asha has made three small cards for a guessing game. She wants to put a mark under one, cover the cards, and let Bryn point to find it. Her first plan allows only one silent guess. ‘If you miss, the round ends,’ she says. Orla offers a small board outside their family home and asks Asha to explain the game before placing her secret mark."
 "Asha proposes one silent guess in a three-card game." :pattern "ask ?thing about the game")
 (Beat "ask-bryn" "ask-bryn" bryn.id
 "Bryn says the first plan is clear but asks for another way to take part if the one guess is wrong. ‘Could I have a clue before I point, or another guess after a miss?’ they ask. Asha had not considered that a player might want a second action in the round. She agrees to try both ideas before deciding which rule she wants to use."
 "Bryn asks for a clue or a second guess, and Asha agrees to consider both." :after #("ask-asha") :pattern "ask ?thing about taking a turn")
 (Beat "ask-orla" "ask-orla" orla.id
 (+ "Orla and Asha live at " (get home.fields "address") ", a family home. Asha owns her pencil and may take it from home; Bryn cannot take it without her permission. Orla offers the board outside so the visitor can play without entering the house. The family door stays closed, and the board must leave the path clear.")
 "Asha brings her own pencil outside while the family home stays private." :after #("ask-bryn") :pattern "ask ?thing about the pencil" :reveal #(#(pencil.id asha.id)))
 (Beat "prepare-board" "prepare-board" orla.id
 "Orla places a board beside the front path and walks past it to check the route to the family door. Asha sets three separate cards on the board: first, middle and last. Bryn can point to any card without reaching over the door path. A separate cover is ready for the real round, but Asha has not yet made the hidden mark."
 "Three separate card places are ready on a board clear of the path." :after #("ask-orla") :pattern "prepare the game board with ?thing" :reveal #(#(board road.id) #(first board) #(middle board) #(last board) #(cover road.id)))
 (Beat "prepare-cards" "prepare-cards" asha.id
 "Asha shows Bryn the first, middle and last cards. For practice, none has a secret mark; the group is only checking how a player indicates a choice. Orla asks Bryn to point beside a card instead of picking it up. Asha says she will lift the selected card only after Bryn says READY. The pencil stays in Asha's hand until the real round."
 "The three practice cards have no secret mark; Asha and Bryn agree how to point." :after #("prepare-board") :pattern "prepare the practice cards with ?thing")
 (Beat "test-guess" "test-guess" bryn.id
 "Bryn points beside the first practice card and says READY. Asha repeats ‘first card?’ and Bryn confirms. Only then does Asha lift the card; there is no mark because this is a practice. Orla sees that Bryn's pointing hand does not cover the other cards. Asha returns the card to its place and says the same confirmation rule can work in either final game."
 "Bryn's practice guess was confirmed before Asha lifted the card." :after #("prepare-cards") :pattern "test a practice guess with ?thing" :reveal #(#(guess first)))
 (Beat "try-clue" "try-clue" asha.id
 "Asha gives a practice clue: ‘The card I mean is between the first and last.’ Bryn points beside the middle card and says READY. Asha confirms the intended place and says a clue like that can give the player information before a single choice. They are still using unmarked practice cards; no secret has been revealed and no final rule has been chosen."
 "A place clue lets Bryn identify the middle practice card before one guess." :after #("test-guess") :pattern "try a place clue with ?thing" :reveal #(#(hint board) #(guess middle)))
 (Beat "try-turns" "try-turns" bryn.id
 "Bryn practices the other idea with the unmarked cards. They point to the first card, hear that the practice target is elsewhere, then point to the middle card. Asha confirms each point before checking. Bryn says two chances would give them something to do after a miss, even without a clue. The real round has not started; Asha will still decide which rule to use."
 "Bryn practices a second guess after a miss, with confirmation each time." :after #("try-clue") :pattern "try two guesses with ?thing" :reveal #(#(guess middle)))
 (Beat "compare-rules" "compare-rules" orla.id
 "Orla compares the two practice rules. A clue gives Bryn information before one guess; two guesses let Bryn try again after a miss without receiving a clue. Both use Asha's confirmation before a card is lifted. Bryn says either would give them a more interesting turn than the original plan. Asha says the game is hers to change and asks for a moment to choose."
 "Both proposed rules change Bryn's turn in a different way." :after #("try-turns") :pattern "compare the game rules with ?thing")
 (Beat "set-round" "set-round" asha.id
 "Asha uses her own pencil to make a small mark on the back of the middle card while Bryn looks away. She closes the separate cover over the card backs. Orla watches only to check that the cards stay in first, middle and last order; she does not tell Bryn the place of the mark. Asha puts her pencil on the board. The real mark will become visible only when the chosen round is played."
 "Asha prepares the covered real round and keeps her pencil on the board." :after #("compare-rules") :pattern "set the real round with ?thing" :reveal #(#(pencil.id board) #(cover board) #(hidden middle) #(mark hidden)))
 (Beat "discuss-choice" "discuss-choice" asha.id
 "Asha compares her changed options. She can give one true place clue before Bryn makes a single guess, or give no clue and allow two confirmed guesses. Bryn says both are acceptable and asks Asha to choose the rule before the round begins. Orla agrees to keep the cover in place until Asha checks the chosen card. The mark has not yet been revealed."
 "Asha can choose a clue and one guess, or no clue and two guesses." :after #("set-round") :pattern "discuss the changed rule with ?thing")
 (Beat "choose-clue" "choose-clue" asha.id
 "Asha chooses a clue and one guess. She tells Bryn, ‘The marked card is between the first and last.’ Bryn repeats the clue and points beside the middle card but waits for Asha to confirm before it is lifted. Orla places a CLUE, THEN ONE GUESS note on the board. The cover is still in place; the actual mark has not yet been shown."
 "Asha gives the place clue and Bryn selects the middle card for checking." :after #("discuss-choice") :group "choice" :pattern "choose the clue rule with ?thing" :reveal #(#(guess middle) #(clue-note board)))
 (Beat "finish-clue" "finish-clue" bryn.id
 "Bryn says READY beside the middle card. Asha confirms that this is the card Bryn chose, lifts its cover, and reveals her mark on it. ‘Your clue told me where to look,’ Bryn says. Orla reads the clue-rule note and confirms that the round used one guess after a clue. The marked middle card stays on the board and Asha keeps her pencil there."
 "Bryn used the clue and Asha revealed the mark on the middle card." :after #("choose-clue") :group "ending" :pattern "finish the clue round with ?thing" :reveal #(#(mark middle) #(cover road.id)))
 (Beat "choose-turns" "choose-turns" asha.id
 "Asha chooses two guesses without a clue. Bryn points beside the first card and says READY. Asha confirms the point, checks that card, and shows it has no mark. Bryn still has one guess. Orla puts a TWO GUESSES, NO CLUE note on the board. The remaining covered cards stay in place while Bryn decides where to point next."
 "Bryn's first confirmed guess was empty; one guess remains." :after #("discuss-choice") :group "choice" :pattern "choose the two guess rule with ?thing" :reveal #(#(guess first) #(turns-note board)))
 (Beat "finish-turns" "finish-turns" bryn.id
 "Bryn points beside the middle card for the second guess and says READY. Asha confirms the point, lifts its cover, and reveals her mark. ‘I got another turn after the miss,’ Bryn says. Orla reads the two-guess note and confirms that no place clue was given in the real round. The marked middle card stays on the board and Asha keeps her pencil there."
 "Bryn found the middle mark on the second confirmed guess." :after #("choose-turns") :group "ending" :pattern "finish the two guess round with ?thing" :reveal #(#(guess middle) #(mark middle) #(cover road.id)))
 (Beat "ask-home" "ask-home" orla.id
 "Orla explains that their Dock Leaf house is for family. Asha brought her own pencil outside and the board leaves the path to the door clear. Bryn can play on the public side without entering the home. Orla will check the path again if the board moves; the game does not require the visitor to take anything from the house."
 "The game is outside the closed family home with the path clear." :after #("ask-orla") :pattern "ask ?thing about the house")
 (Beat "ask-pencil" "ask-pencil" asha.id
 "Asha shows her own pencil. She may take or lend it, but Bryn cannot take it without her permission. Today she will make the real mark herself, and Bryn will point rather than write on the cards. Orla says the pencil can rest on the board afterward. The pencil is not a prize that changes hands when someone guesses correctly."
 "Asha owns and uses the pencil; Bryn points rather than taking it." :after #("prepare-board") :pattern "ask ?thing about her pencil")
 (Beat "ask-point" "ask-point" bryn.id
 "Bryn explains the practice point: they indicate a card from beside it and say READY, Asha repeats which card she understood, and Bryn confirms before she lifts it. This prevents a hand held between two cards from being treated as a decision. The cards had no real mark during that practice. Asha can use the same confirmation in either final rule."
 "Asha confirms the intended card before checking each guess." :after #("test-guess") :pattern "ask ?thing about pointing")
 (Beat "ask-clue" "ask-clue" asha.id
 "Asha describes the place clue used in practice: between first and last points to the middle card. A true clue gives the player information before making a single guess. Bryn says a clue is one possible changed rule, not an instruction to use both a clue and two guesses. Asha will choose one version before the real round."
 "The clue rule offers information before one guess." :after #("try-clue") :pattern "ask ?thing about the clue")
 (Beat "ask-turns" "ask-turns" bryn.id
 "Bryn describes the two-guess practice: after an empty first choice they could point again. Each point still needed Asha's confirmation before she checked a card. Bryn says the extra chance is a different kind of help from a clue. Orla agrees that they should name the chosen rule before the real mark is revealed."
 "The two-guess rule permits a second confirmed choice after a miss." :after #("try-turns") :pattern "ask ?thing about two guesses")
 (Beat "ask-rule" "ask-rule" orla.id
 "Orla repeats what Asha is deciding: a true place clue followed by one guess, or no clue with two guesses. The practice used unmarked cards, while the real round has a mark hidden under its cover. Bryn asked for a more active turn, but Asha still chooses which version to play. Orla will read the selected rule note afterward."
 "The real round uses one changed rule chosen by Asha." :after #("discuss-choice") :pattern "ask ?thing about the rule")
 ) :rooms [road.id home.id] :closed [home.id] :cast {asha.id road.id orla.id road.id bryn.id road.id} :props {pencil.id home.id board None first None middle None last None mark None cover None guess None hint None clue-note None turns-note None test-note None hidden None}
 :local {board (Entity "feature" "three card game board" #("board") "A separate board with first, middle and last card places.") first (Entity "feature" "first game card" #("first card") "The first card in Asha's three-card game.") middle (Entity "feature" "middle game card" #("middle card") "The middle card in Asha's three-card game.") last (Entity "feature" "last game card" #("last card") "The last card in Asha's three-card game.") hidden (Entity "feature" "covered card back" #("covered back") "A covered card back, hidden until Asha reveals it.") mark (Entity "item" "Asha's revealed mark" #("mark") "Asha's pencil mark, revealed on the chosen card.") cover (Entity "feature" "card back cover" #("cover") "A separate cover over the card backs until Asha reveals a chosen card.") guess (Entity "item" "Bryn's guess marker" #("guess marker") "A marker for the card Bryn has pointed to and confirmed.") hint (Entity "item" "practice clue card" #("clue card") "The practice clue says between the first and last.") clue-note (Entity "item" "clue rule note" #("clue note") "CLUE, THEN ONE GUESS.") turns-note (Entity "item" "two guess note" #("turns note") "TWO GUESSES, NO CLUE.") test-note (Entity "item" "pointing test note" #("test note") "Asha checks the intended card after Bryn says READY.")}
 :fixtures [pencil.id board first middle last mark cover guess hint clue-note turns-note test-note hidden] :open-holders {board "on" first "on" middle "on" last "on"} :aliases {asha.id #("asha") orla.id #("orla") bryn.id #("bryn") pencil.id #("pencil")} :answers {"rule" rule-answer "practice" test-answer "pencil" pencil-answer "where is the pencil" (fn [w] (at-item w pencil.id)) "where is the guess marker" (fn [w] (at-item w guess))} :village v))
(setv entry-room road.id anchor-facts #("asha-finn" "asha-finn-pencil" "orla-finn" "bryn-lake" "northmere-25-dock-leaf" "dock-leaf"))
(setv walkthroughs {"finish-clue" #("ask asha about the game" "ask bryn about taking a turn" "ask orla about the pencil" "prepare the game board with orla" "prepare the practice cards with asha" "test a practice guess with bryn" "try a place clue with asha" "try two guesses with bryn" "compare the game rules with orla" "set the real round with asha" "discuss the changed rule with asha" "choose the clue rule with asha" "finish the clue round with bryn") "finish-turns" #("ask asha about the game" "ask bryn about taking a turn" "ask orla about the pencil" "prepare the game board with orla" "prepare the practice cards with asha" "test a practice guess with bryn" "try a place clue with asha" "try two guesses with bryn" "compare the game rules with orla" "set the real round with asha" "discuss the changed rule with asha" "choose the two guess rule with asha" "finish the two guess round with bryn")})
(setv optional-walkthroughs {"finish-turns" #("ask asha about the game" "ask bryn about taking a turn" "ask orla about the pencil" "ask orla about the house" "prepare the game board with orla" "ask asha about her pencil" "prepare the practice cards with asha" "test a practice guess with bryn" "ask bryn about pointing" "try a place clue with asha" "ask asha about the clue" "try two guesses with bryn" "ask bryn about two guesses" "compare the game rules with orla" "set the real round with asha" "discuss the changed rule with asha" "ask orla about the rule" "choose the two guess rule with asha" "finish the two guess round with bryn")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
