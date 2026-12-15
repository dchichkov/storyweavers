"Irma's Removable Loop"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "basin-edge") home (village.fact "northmere-27-basin-edge") irma (village.fact "irma-pond") luka (village.fact "luka-pond") aled (village.fact "aled-pond") case (village.fact "irma-pond-needle-case") board "irma-loop-board" card "irma-loop-card" slot "irma-loop-slot" loop "irma-loop-sample" pocket "irma-loop-pocket" loop-note "irma-loop-note" pocket-note "irma-pocket-note" spare "irma-spare-cloth-loop" practice "irma-practice-card")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= irma.id (case.one "owner")))
(assert (= home.id (case.one "kept-at")))
(assert (case.allowed? "shift" irma.id))
(assert (= irma.id (luka.one "grandparent")))
(assert (= aled.id (luka.one "parent")))
(defn result-answer [w] (cond (in "finish-loop" w.story) "Irma made a removable loop for Luka's card; it can hang and be removed without changing the card." (in "finish-pocket" w.story) "Irma made a separate pocket for Luka's card; the card slides in and the pocket rests flat." True "Luka has not chosen how to keep his card."))
(defn test-answer [w] (cond (in "test-pocket" w.story) "The loop held and released the card on the practice hook, and the separate pocket held it flat." (in "remove-practice" w.story) "The loop held the practice card on the hook and opened without tearing it." (in "test-loop" w.story) "The loop holds the practice card on the hook; removal has not yet been tested." True "The two ways to keep the card have not both been tested."))
(defn case-answer [w] (if (= (.get w.positions case.id) irma.id) "Irma has her needle case and handles the needle herself." "Irma's needle case is at the family home; she has not brought it out."))
(setv story-type (connected-story "Irma's Removable Loop" road.id
 "Outside their home on Basin Edge, Luka has a small card he wants to keep for a later game. Irma offers to use her needle case to make either a removable loop for hanging it or a separate pocket for keeping it flat. Aled asks them to try both with practice pieces before Luka chooses."
 "Try the loop and pocket, let Luka choose, and check the finished holder."
 {"finish-loop" #("finish-loop" "A removable loop holds Luka's card on the practice hook.") "finish-pocket" #("finish-pocket" "A separate pocket holds Luka's card flat.")}
 #(
 (Beat "ask-irma" "ask-irma" irma.id
 "Irma brings out her needle case and puts it beside her on a separate board. ‘The needle stays with me,’ she tells Luka. ‘We can use a practice card to compare a loop that opens with a pocket that lies flat.’ Aled asks Luka which card he wants to keep. Luka shows his small game card and says he wants to be able to take it out without tearing it."
 "Irma handles her own needle case and offers two removable ways to keep Luka's card." :pattern "ask ?thing about the case" :reveal #(#(case.id irma.id)))
 (Beat "ask-luka" "ask-luka" luka.id
 "Luka points to his card. He would like to see it during a game, but may want to carry it flat another time. ‘Can the loop come off without making a new hole?’ he asks. Irma offers a cloth loop with a small button that opens around a card's existing slot; the other option is a separate pocket. Aled says the practice card has a slot, so they can test without changing Luka's card first."
 "Luka wants the card removable without tearing or a new hole." :pattern "ask ?thing about the card" :after #("ask-irma"))
 (Beat "set-practice" "set-practice" aled.id
 "Aled sets a practice card and a small hook on the board, away from the public path. Irma opens her case, takes out a needle, and works the cloth loop herself. Luka watches from beside Aled and does not reach into the case. The button lets the loop open and close around the practice card's existing slot. Irma returns the needle to her case before the group tries the loop."
 "Irma makes a buttoned practice loop and returns the needle to her case." :pattern "set the practice with ?thing" :after #("ask-luka") :reveal #(#(loop board)))
 (Beat "test-loop" "test-loop" luka.id
 "Luka asks Irma to open the buttoned loop. With his permission she passes it through the practice card's slot and closes it. Luka hangs the card on the small practice hook. The loop remains closed and the card hangs there so the group can inspect it before removing it. Aled notes that this test shows a fit with this practice slot and hook, not every card or hook."
 "The loop holds the practice card on this hook; removal remains to test." :pattern "test the loop with ?thing" :after #("set-practice") :reveal #(#(loop practice) #(practice slot)))
 (Beat "remove-practice" "remove-practice" luka.id
 "Irma opens the button while Luka holds the practice card. He removes the loop from the existing slot without pulling or tearing the paper, then sets the card and loop separately on the board. Aled checks the slot and finds no new tear. ‘Now we have tested both hanging and taking it off,’ he says. Irma agrees that a different card or hook will still need its own fit check."
 "Luka removes the opened loop from the practice card without a tear." :pattern "remove the practice loop with ?thing" :after #("test-loop") :reveal #(#(practice board) #(loop board)))
 (Beat "ask-removal" "ask-removal" irma.id
 "Luka asks why the button matters after the card is hanging. Irma says opening the button lets the cloth pass back through the existing slot without cutting a stitch or pulling the paper. Aled asks Luka to hold the card while Irma opens it. Luka agrees and waits until the button is open before removing the loop. The actual game card stays with Luka during this practice."
 "Irma will open the button before Luka removes the practice loop." :pattern "ask ?thing about removal" :after #("test-loop"))
 (Beat "ask-material" "ask-material" aled.id
 "Aled feels the separate cloth loop and points out the button that joins its ends. It is soft and can open; it is not a hook and cannot prove that a different hook will fit. Irma asks him to return it to the board after looking. Luka agrees that the practice card and hook are enough to try the method here before he chooses for his own card."
 "The cloth loop opens with a button and is tested against the local practice pieces." :pattern "ask ?thing about the cloth" :after #("set-practice"))
 (Beat "test-pocket" "test-pocket" luka.id
 "Irma opens the loop and sets it aside. Luka slides the practice card into a separate cloth pocket on the board, then pulls it out again. The pocket keeps the card flat but does not hang it by itself. Aled asks whether the pocket changes the card. Luka points out that it has no new hole or stitch. Both practice methods have now been tried and remain separate from his actual card."
 "The separate pocket holds a card flat and lets Luka remove it." :pattern "test the pocket with ?thing" :after #("remove-practice") :reveal #(#(loop board) #(pocket board)))
 (Beat "ask-choice" "ask-choice" irma.id
 "Irma compares the trials. The loop makes a way to hang a card whose existing slot accepts it; the pocket keeps a card flat but needs a surface. Luka wants to choose for his game card. Aled says Irma can make the chosen holder without altering the card, then Luka can test removal himself. The practice hook and card are only examples; a different hook or slot needs its own fit check."
 "Luka can choose the removable loop or the flat pocket for his card." :pattern "ask ?thing about the two holders" :after #("test-pocket"))
 (Beat "choose-loop" "choose-loop" luka.id
 "Luka chooses the loop. Irma checks that his game card already has a slot and that the buttoned cloth can pass through without pulling it. She opens the loop, passes it through, and closes the button. Luka hangs the card on the practice hook and takes it down. Irma keeps her needle case in her hand; the card remains Luka's."
 "Luka chooses the loop and tests it on his card's existing slot." :pattern "choose the loop with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(loop card) #(loop-note board)))
 (Beat "choose-pocket" "choose-pocket" luka.id
 "Luka chooses the separate pocket. Irma uses a piece of cloth and her own needle to make the pocket, returning the needle to its case when she finishes. Luka slides his card inside without sewing or cutting the card. Aled places the pocket on the board so it lies flat. The practice loop remains separate and available for another use."
 "Luka chooses a separate pocket and slides his card inside without changing it." :pattern "choose the pocket with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(card pocket) #(pocket board) #(pocket-note board)))
 (Beat "finish-loop" "finish-loop" aled.id
 "Aled asks Luka to remove the card as well as hang it. Irma opens the button, and Luka takes his card free without a tear. He asks her to close the loop around the existing slot again, then hangs it on the practice hook. The loop and card remain together there for his game. Irma closes her needle case and keeps it; Aled reads the note that this hook and slot were the ones tested."
 "Luka removed and rehung his card with the loop; Irma keeps her needle case." :pattern "finish the loop holder with ?thing" :after #("choose-loop") :group "ending" :reveal #(#(card slot)))
 (Beat "finish-pocket" "finish-pocket" aled.id
 "Aled asks Luka to take the card out of the pocket and put it back. Luka does both without pulling on the card. The pocket lies flat on the board, and the game card remains inside. Irma closes her needle case and keeps it. Aled reads the note: the pocket holds the card flat but needs a surface; the unused loop stays separately on the board."
 "Luka removed and replaced his card in the flat pocket; Irma keeps her needle case." :pattern "finish the pocket holder with ?thing" :after #("choose-pocket") :group "ending")
 (Beat "ask-home" "ask-home" irma.id
 "You ask whether there is another needle inside. Irma says the home is for family and she brought her own case out for this work. She will take out and put away the needle herself. Luka can test the practice pieces without reaching into the case, and Aled keeps the board clear of the path. The visitor does not need to enter the house or handle a needle."
 "Irma handles her needle and keeps the family home private." :pattern "ask ?thing about the home" :after #("ask-irma"))
 (Beat "ask-slot" "ask-slot" luka.id
 "Luka points to the existing slot on the practice card. Irma says the loop opens so it can pass through that slot and close again; she will not force it through a narrow opening. Aled asks whether the practice slot proves the fit on Luka's own card. Luka says no: Irma should check his actual slot if he chooses the loop. The practice card remains unchanged."
 "The practice slot must not be treated as proof that every card will fit." :pattern "ask ?thing about the slot" :after #("set-practice"))
 (Beat "ask-button" "ask-button" irma.id
 "Irma opens and closes the small button on the cloth loop. It can be removed: the loop can come off without cutting the card or undoing a permanent stitch on it. Luka asks whether a hook must also fit through the loop. ‘Yes,’ Irma says. ‘The practice hook fits this loop; another hook needs its own check.’ Aled puts the hook back on the board after the demonstration."
 "The button lets the loop come off; another hook still needs a fit check." :pattern "ask ?thing about the button" :after #("test-loop"))
 (Beat "ask-pocket" "ask-pocket" luka.id
 "Luka slides the practice card partway into the pocket and pulls it out. He says he can use the pocket on a table but cannot hang it from the practice hook by itself. Irma agrees. Aled asks which arrangement is better. Luka says that depends on whether he wants the card hanging during this game or flat for carrying; he will choose after hearing both."
 "The pocket keeps a card flat but does not hang from the hook by itself." :pattern "ask ?thing about the pocket" :after #("test-pocket"))
 (Beat "offer-spare" "offer-spare" irma.id
 "Irma shows a separate spare cloth loop with a button. She opens it, passes it through the practice card's existing slot, closes it, and hangs it on the practice hook. Luka removes it without tearing the card. ‘You may take this spare to try elsewhere,’ Irma says, handing it to you. ‘Check the actual card slot and hook before using it; this test only showed our practice pieces fit.’ Aled points toward Mirror Turn and the Basin Sports Hut, where a hanging card might need its own check."
 "Irma tests a separate buttoned loop on the practice card and offers it for another fit check." :pattern "ask ?thing for the spare loop" :after #("remove-practice") :reveal #(#(spare "pack")))
 )
 :rooms [road.id home.id] :closed [home.id] :cast {irma.id road.id luka.id road.id aled.id road.id} :props {case.id None board road.id card luka.id slot board loop None pocket None loop-note None pocket-note None spare None practice board}
 :local {practice (Entity "feature" "practice card" #("practice card") "A separate card with an existing slot for the loop test.") board (Entity "feature" "loop practice board" #("board") "A board outside the home for the practice pieces.") card (Entity "feature" "Luka's game card" #("game card") "Luka's card has an existing slot for a checked removable loop.") slot (Entity "feature" "practice hook" #("hook") "A small hook for testing the practice card and loop.") loop (Entity "item" "buttoned cloth loop" #("loop") "A cloth loop with a button that opens and closes around an existing slot.") pocket (Entity "feature" "separate cloth pocket" #("pocket") "A pocket that holds a card flat without changing it.") loop-note (Entity "item" "loop holder note" #("note") "The tested loop opens through Luka's existing slot and fits this practice hook.") pocket-note (Entity "item" "pocket holder note" #("note") "The separate pocket holds Luka's card flat and needs a surface.") spare (Entity "item" "Irma's spare cloth loop" #("spare loop") "A separate buttoned cloth loop tested with a practice card slot and hook; another card and hook need their own fit check.")}
 :fixtures [case.id board card slot loop pocket loop-note pocket-note] :open-holders {board "on" card "on" slot "on" pocket "in" practice "on"} :aliases {irma.id #("irma") luka.id #("luka") aled.id #("aled") case.id #("needle case")}
 :answers {"result" result-answer "test" test-answer "case" case-answer} :village village))
(setv entry-room road.id anchor-facts #("basin-edge" "northmere-27-basin-edge" "irma-pond" "luka-pond" "aled-pond" "irma-pond-needle-case") walkthroughs {"finish-loop" #("ask irma about the case" "ask luka about the card" "set the practice with aled" "test the loop with luka" "remove the practice loop with luka" "test the pocket with luka" "ask irma about the two holders" "choose the loop with luka" "finish the loop holder with aled") "finish-pocket" #("ask irma about the case" "ask luka about the card" "set the practice with aled" "test the loop with luka" "remove the practice loop with luka" "test the pocket with luka" "ask irma about the two holders" "choose the pocket with luka" "finish the pocket holder with aled")})
(setv optional-walkthroughs {"finish-pocket" #("ask irma about the case" "ask irma about the home" "ask luka about the card" "set the practice with aled" "ask luka about the slot" "ask aled about the cloth" "test the loop with luka" "ask irma about removal" "remove the practice loop with luka" "ask irma about the button" "ask irma for the spare loop" "test the pocket with luka" "ask luka about the pocket" "ask irma about the two holders" "choose the pocket with luka" "finish the pocket holder with aled")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
