"Blythe makes a guessing game with a checkable clue."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(import storylisps.village.worlds.alderbank-mina-rope-shape [paper sheet-detail])
(setv v (Village) blythe (v.fact "blythe-pope") home (v.one blythe.id "home") road (v.one home.id "street") sacha (v.fact "sacha-noel") abel (v.fact "abel-nunn") table "blythe-guess-table" tray "blythe-guess-choice-tray" dots-card "blythe-guess-dots-card" line-card "blythe-guess-line-card" guess-rest "blythe-guess-choice-rest" cover "blythe-guess-closed-cover" target "blythe-guess-hidden-picture" dot-one "blythe-guess-target-one" dot-two "blythe-guess-target-two" reveal-rest "blythe-guess-reveal-rest" note "blythe-guess-result-note" note-rest "blythe-guess-note-rest")
(assert (in sacha.id (blythe.targets "neighbor"))) (assert (in abel.id (blythe.targets "neighbor")))
(defn board-answer [w] (cond (= (.get w.positions dots-card) guess-rest) "The two-dot choice is on the guessing rest; the line choice remains in the tray." (= (.get w.positions line-card) guess-rest) "The line choice is on the guessing rest; the two-dot choice remains in the tray." (in "prepare" w.story) "The two-dot and line choices are both in the tray." True "The choice cards have not been set out."))
(defn target-answer [w] (cond (= (.get w.positions target) reveal-rest) "Blythe's target picture is on the reveal rest with two separate dots visible." (= (.get w.positions target) cover) "Blythe's target picture is under the closed cover; its marks cannot be seen now." True "The target picture has not been set out."))
(defn clue-answer [w] (if (in "give-clue" w.story) "Blythe said the hidden picture has two separate marks and no line; Sacha heard that clue." "Blythe has not yet given Sacha the clue."))
(defn guess-answer [w] (cond (in "reveal-dots" w.story) "Sacha chose the two-dot card, and the revealed target also has two dots: this guess matches." (in "reveal-line" w.story) "Sacha chose the line card, but the revealed target has two dots: this first guess did not match." (in "place-dots" w.story) "Sacha placed the two-dot card on the guessing rest; Blythe has not yet revealed the target." (in "choose-dots" w.story) "Sacha chose the two-dot card, but it remains in the tray until they place it." (in "place-line" w.story) "Sacha placed the line card on the guessing rest; Blythe has not yet revealed the target." (in "choose-line" w.story) "Sacha chose the line card, but it remains in the tray until they place it." True "Sacha has not chosen a card."))
(defn note-answer [w] (cond (in "reveal-dots" w.story) "The note says TWO DOTS CHOSEN; TARGET TWO DOTS; MATCH." (in "reveal-line" w.story) "The note says LINE CHOSEN; TARGET TWO DOTS; TRY THE OTHER CARD." (in "prepare" w.story) "The game note is blank." True "The game note has not been set out."))
(defn knowledge-answer [w] (cond (in "reveal-dots" w.story) "Sacha saw the two dots on the target when Blythe uncovered it after the guess." (in "reveal-line" w.story) "Sacha saw the two dots on the target when Blythe uncovered it after the first guess." (in "give-clue" w.story) "Sacha heard Blythe's clue but has not yet seen the hidden picture." True "Sacha has not yet heard the clue or seen the hidden picture."))
(setv base (connected-story "Blythe's Hidden Mark Game" road.id
 "On Low Meadow, Blythe has an idea for a small guessing game. She makes a hidden picture and two visible choice cards, then gives Sacha one true clue. Sacha can choose a card, and Blythe will reveal the actual picture so everyone can check the guess. Abel offers to keep the game table clear while Blythe explains her rule."
 "Hear Blythe's clue, let Sacha choose a card, and reveal the actual picture to check the result."
 {"finish-dots" #("the-two-dot-guess-matches" "Sacha's two-dot choice matches Blythe's revealed picture.") "finish-line" #("the-line-guess-can-be-tried-again" "Sacha's line choice does not match; the other card remains ready for another try.")}
 #(
 (Beat "ask-blythe" "ask-blythe" blythe.id
 "Blythe says she wants to make a game where a guess can be checked without anyone having to take her word for the answer. ‘I'll hide one small picture, give one true clue, and open it after Sacha chooses,’ she says. Abel asks whether a wrong guess ends the game. ‘No,’ Blythe says. ‘We can leave the other choice ready for another try.’ The target is hers to prepare, and Sacha will control the guess."
 "Blythe proposes a clue, a guess and a check of the actual hidden picture." :pattern "ask ?thing about her game")
 (Beat "ask-sacha" "ask-sacha" sacha.id
 "‘Will you tell me which card to pick?’ Sacha asks. Blythe shakes her head. ‘I'll give you a clue. You get to point.’ Sacha likes that and asks Abel where they can lay out the cards."
 "Sacha will use a clue to choose one visible card, without seeing the target first." :after #("ask-blythe") :pattern "ask ?thing about guessing")
 (Beat "ask-abel" "ask-abel" abel.id
 "Abel points to a place beside Low Meadow where a table can stand clear of the path. ‘I'll read the result with you,’ he says. Blythe takes the cover. She'll be the one to open it."
 "Abel offers a public game place and will wait for Blythe to reveal the target." :after #("ask-sacha") :pattern "ask ?thing about the game place")
 (Beat "prepare" "prepare" blythe.id
 "Blythe, Sacha and Abel set a small table at the side of public Low Meadow, leaving room to pass. Blythe places two separate choice cards in a tray: one shows two dots, and the other shows one line. A separate guessing rest, reveal rest, closed cover and blank result note sit on the table. The hidden picture is not yet under the cover."
 "Blythe sets out the two visible choices, two rests, a closed cover and a blank note." :after #("ask-abel") :group "game-setup" :pattern "prepare the guessing game with ?thing" :reveal #(#(table road.id) #(tray table) #(dots-card tray) #(line-card tray) #(guess-rest table) #(reveal-rest table) #(cover table) #(note-rest table) #(note note-rest)))
 (Beat "check-choices" "check-choices" sacha.id
 "Sacha looks at each actual choice card. The first has two separate dots; the second has one line. They point to the two dots without moving the first card, then trace the line in the air above the second. Abel says the two cards remain in the tray until Sacha makes a choice. The marks on a choice card do not reveal the hidden picture."
 "Sacha checks the two visible choices without making a guess." :after #("prepare") :pattern "check the choice cards with ?thing")
 (Beat "hide-target" "hide-target" blythe.id
 "Blythe places her own target picture under the separate closed cover. She does so without showing its face to Sacha or Abel. The target face remains hidden by the cover. Sacha can see the outside of the cover, not the picture beneath it. The two choice cards remain visible in their tray."
 "Blythe places her target picture under the closed cover without showing its face." :after #("check-choices") :pattern "hide the target picture with ?thing" :reveal #(#(target cover) #(dot-one target) #(dot-two target)))
 (Beat "check-cover" "check-cover" abel.id
 "Abel leans over the closed cover. ‘I can see the cover,’ he says. Sacha looks beside him and sees only its outside as well. Both choices are still in the tray."
 "Abel confirms that the cover hides the target from his current view." :after #("hide-target") :pattern "check the closed cover with ?thing")
 (Beat "ask-rule" "ask-rule" sacha.id
 "Sacha asks what happens after they choose. Blythe says to put one card on the guessing rest, then she will lift the target out and turn its face up on the reveal rest. If the marks match, the guess works. If they do not, the chosen card stays as a record of the first guess and the other remains available for another try. The rule does not require anyone to call a wrong guess a failure."
 "Blythe explains how to place one guess and check it against the revealed target." :after #("check-cover") :pattern "ask ?thing about the game rule")
 (Beat "give-clue" "give-clue" blythe.id
 "Blythe says, ‘My hidden picture has two separate marks and no line.’ Sacha hears the clue and repeats it. Abel points to the two visible choices but does not choose for them. The target remains under its cover: a clue about it is not a view of it. Blythe asks Sacha to decide which card they want to put on the guessing rest."
 "Blythe gives the clue: two separate marks and no line." :after #("ask-rule") :pattern "give the clue with ?thing")
 (Beat "discuss" "discuss" sacha.id
 "Sacha says the two-dot card has two separate marks, while the line card has a line. They can choose either card, including the line card if they want to see what a guess that does not match looks like. Blythe agrees to reveal the same target in either case. Abel says the visible choice must actually move to the guessing rest before the reveal, so the group can tell what was chosen."
 "Sacha considers both choices and will place the actual selected card before the reveal." :after #("give-clue") :pattern "discuss the guess with ?thing")
 (Beat "choose-dots" "choose-dots" sacha.id
 "Sacha chooses the two-dot card because it has two separate marks and no line. Blythe agrees to wait until Sacha places it before opening her target. The actual two-dot card is still in the tray now, the guessing rest is empty, and the target remains hidden. Choosing is not yet the physical placement."
 "Sacha chooses the two-dot card, but it is still in the tray until they place it." :after #("discuss") :group "choice" :pattern "choose the two dot card with ?thing")
 (Beat "place-dots" "place-dots" sacha.id
 "Sacha moves the actual two-dot card from the tray onto the guessing rest. The line card stays in the tray. Blythe points out that Sacha's selection is now visible to everyone, but her target is still under the closed cover. Abel leaves the result note blank until the target is actually revealed."
 "Sacha places the actual two-dot choice on the guessing rest." :after #("choose-dots") :pattern "place the two dot guess with ?thing" :reveal #(#(dots-card guess-rest)))
 (Beat "reveal-dots" "reveal-dots" blythe.id
 "Blythe lifts her actual target picture out from beneath the cover and sets it face up on the reveal rest. Two separate dots are visible on it. Sacha compares the two-dot guess with the two actual target dots and says the marks match. Abel writes TWO DOTS CHOSEN; TARGET TWO DOTS; MATCH on the separate result note. The line card remains in the tray."
 "Blythe reveals the two-dot target, matching Sacha's actual two-dot choice." :after #("place-dots") :pattern "reveal the target for the dot guess with ?thing" :reveal #(#(target reveal-rest)))
 (Beat "check-dots" "check-dots" abel.id
 "Abel points to Sacha's two-dot card on the guessing rest and then to the actual two dots on Blythe's picture. He reads MATCH on the result note. Sacha says the clue made the choice possible, while the reveal let them check it rather than merely trust an answer. Blythe leaves the picture face up for this finished round."
 "Abel checks the selected card, visible target and match note." :after #("reveal-dots") :pattern "check the matching guess with ?thing")
 (Beat "finish-dots" "finish-dots" blythe.id
 "Sacha's two-dot card is on the guessing rest, Blythe's two-dot picture is visible on the reveal rest, and the result note says the guess matched. The line card remains in the tray. Blythe says the game can be reset later with a different hidden picture if the players want."
 "The two-dot guess matches the revealed two-dot picture." :after #("check-dots") :pattern "finish the matching guess with ?thing" :group "ending")
 (Beat "choose-line" "choose-line" sacha.id
 "Sacha chooses the line card to see what happens when a choice does not follow the clue. Blythe agrees to reveal the same target after the actual card is placed. The line card is still in the tray now, the guessing rest is empty, and the target remains hidden. Choosing is not yet the physical placement."
 "Sacha chooses the line card, but it is still in the tray until they place it." :after #("discuss") :group "choice" :pattern "choose the line card with ?thing")
 (Beat "place-line" "place-line" sacha.id
 "Sacha moves the actual line card from the tray onto the guessing rest. The two-dot card stays in the tray. Blythe points out that Sacha's selection is now visible to everyone, but her target is still under the closed cover. Abel leaves the result note blank until the target is actually revealed."
 "Sacha places the actual line choice on the guessing rest." :after #("choose-line") :pattern "place the line guess with ?thing" :reveal #(#(line-card guess-rest)))
 (Beat "reveal-line" "reveal-line" blythe.id
 "Blythe lifts her actual target picture out from beneath the cover and sets it face up on the reveal rest. Two separate dots are visible on it. Sacha compares the line guess with the two actual target dots and says the marks do not match. Abel writes LINE CHOSEN; TARGET TWO DOTS; TRY THE OTHER CARD on the separate result note. The two-dot card remains in the tray for a later try."
 "Blythe reveals the two-dot target, which does not match Sacha's actual line choice." :after #("place-line") :pattern "reveal the target for the line guess with ?thing" :reveal #(#(target reveal-rest)))
 (Beat "check-line" "check-line" abel.id
 "Abel points to Sacha's line card on the guessing rest and then to the actual two dots on Blythe's picture. He reads TRY THE OTHER CARD on the result note. Sacha says the clue said two separate marks and no line, and the revealed picture confirms that this first guess did not match. Blythe leaves the unused two-dot card in the tray rather than moving it for Sacha."
 "Abel checks the first guess that did not match and the still-available other card." :after #("reveal-line") :pattern "check the other guess with ?thing")
 (Beat "finish-line" "finish-line" blythe.id
 "Sacha's line card is on the guessing rest, Blythe's two-dot picture is visible on the reveal rest, and the result note says to try the other card. The unused two-dot card remains in the tray. Sacha can choose a later try; Blythe does not move the card or call the first guess a failure."
 "The line guess does not match, and the other card remains ready for another try." :after #("check-line") :pattern "finish the first guess with ?thing" :group "ending")
 (Beat "ask-board" "ask-board" abel.id "Abel answers about the choices." "Abel answers about the choices." :after #("prepare") :pattern "ask ?thing where the choice cards are")
 (Beat "ask-guess" "ask-guess" sacha.id "Sacha answers about the guess." "Sacha answers about the guess." :after #("discuss") :pattern "ask ?thing what they chose")
 (Beat "ask-target" "ask-target" blythe.id "Blythe answers about the target." "Blythe answers about the target." :after #("hide-target") :pattern "ask ?thing where the target is")
 (Beat "ask-knowledge" "ask-knowledge" sacha.id "Sacha answers about what they saw." "Sacha answers about what they saw." :after #("give-clue") :pattern "ask ?thing what they saw")
 ) :rooms [road.id home.id] :closed [home.id] :cast {blythe.id road.id sacha.id road.id abel.id road.id} :props {table None tray None dots-card None line-card None guess-rest None cover None target None dot-one None dot-two None reveal-rest None note None note-rest None}
 :local {table (Entity "feature" "the guessing game table" #("game table" "table") "A small game table beside Low Meadow.") tray (Entity "feature" "the choice card tray" #("choice tray" "tray") "A tray for the two visible choices.") dots-card (Entity "feature" "the two dot choice card" #("two dot card") "A visible choice card with two separate dots.") line-card (Entity "feature" "the line choice card" #("line card") "A visible choice card with one line.") guess-rest (Entity "feature" "the guessing rest" #("guessing rest") "A rest for Sacha's actual selected card.") cover (Entity "feature" "the closed target cover" #("target cover" "cover") "A closed cover for Blythe's target picture.") target (Entity "feature" "the target picture" #("target picture" "target") "Blythe's picture for checking the guess.") dot-one (Entity "feature" "the first target dot" #("first target dot") "One dot on the target picture.") dot-two (Entity "feature" "the second target dot" #("second target dot") "One dot on the target picture.") reveal-rest (Entity "feature" "the target reveal rest" #("reveal rest") "A rest where the target can be shown face up.") note (Entity "feature" "the game result note" #("result note" "note") "A note for the checked guess.") note-rest (Entity "feature" "the game note rest" #("note rest") "A rest for the game result note.")}
 :fixtures [table tray dots-card line-card guess-rest cover target dot-one dot-two reveal-rest note note-rest] :open-holders {table "on" tray "on" guess-rest "on" target "on" reveal-rest "on" note-rest "on"} :aliases {blythe.id #("blythe") sacha.id #("sacha") abel.id #("abel")} :answers {"where are the choice cards" board-answer "where is the target picture" target-answer "what was the clue" clue-answer "what was the guess" guess-answer "what does the result note say" note-answer "what did sacha see" knowledge-answer} :village v))
(defclass BlytheGuess [base]
 (defn play-beat [self beat] (cond (= beat.id "ask-board") (.play-beat (super) (beat._replace :reply (board-answer self))) (= beat.id "ask-guess") (.play-beat (super) (beat._replace :reply (guess-answer self))) (= beat.id "ask-target") (.play-beat (super) (beat._replace :reply (target-answer self))) (= beat.id "ask-knowledge") (.play-beat (super) (beat._replace :reply (knowledge-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item target) (target-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv borrowed "blythe-guess-borrowed-shapes" shape-target "blythe-guess-shape-target"
      open-choice "blythe-guess-apart" closed-choice "blythe-guess-meet"
      first-end "blythe-guess-first-end" last-end "blythe-guess-last-end")
(defn shape-answer [w]
 (cond
  (in "reveal-shape" w.story) "Both lines bend. The revealed target has two ends apart."
  (in "ask-shape-ends" w.story) "Both lines bend. Blythe says the target's ends are apart. The target is still covered."
  (in "try-bend-clue" w.story) "Both lines bend. The clue leaves two choices. The target is still covered."
  True "Blythe has yet to try the new clue."))
(defclass BlytheWithShapes [BlytheGuess]
 (setv import-views {#("alderbank-mina-rope-shape" paper)
         (ItemView borrowed (Entity "item" "Mina's shape drawing" #("shape drawing") sheet-detail))}
       entities (| BlytheGuess.entities
         {shape-target (Entity "feature" "Blythe's other picture" #("other picture" "shape picture") "A picture for the new clue.")
          open-choice (Entity "feature" "the ends apart card" #("ends apart card") "A bent line with its ends apart.")
          closed-choice (Entity "feature" "the ends meet card" #("ends meet card") "A bent line with its ends together.")
          first-end (Entity "feature" "the left end" #("left end") "The line starts here.")
          last-end (Entity "feature" "the right end" #("right end") "The line stops here, away from the left end.")})
       starting-positions (| BlytheGuess.starting-positions {shape-target None open-choice None closed-choice None first-end None last-end None})
       open-holders (| BlytheGuess.open-holders {shape-target "on"})
       answers (| BlytheGuess.answers {"what did the shape drawing show" shape-answer})
       linked-outcomes {"story"
         {"finish-shape-match" #("the-ends-apart-match" "The new clue picks out the ends apart card, which matches the revealed picture.")
          "finish-shape-wait" #("two-shape-choices-wait" "Both possible choices stay on the tray and the target stays covered.")}}
       beats (+ BlytheGuess.beats #(
         (Beat "show-shape-sheet" "show-shape-sheet" blythe.id
          "Blythe lays Mina's sheet on the game table and makes two choice cards from it. One line closes and one has two ends apart. While Sacha reads the sheet, Blythe sets a fresh target under the closed cover. Abel leaves the guessing rest empty."
          "Mina's actual sheet supplied two shapes for a new game."
          :after #("ask-abel") :group "game-setup" :carry #(borrowed) :pattern "show the shape drawing to ?thing"
          :reveal #(#(table road.id) #(borrowed table) #(tray table) #(guess-rest table) #(reveal-rest table) #(cover table)
                    #(shape-target cover) #(first-end shape-target) #(last-end shape-target) #(open-choice tray) #(closed-choice tray)))
         (Beat "try-bend-clue" "try-bend-clue" sacha.id
          "‘My line bends,’ Blythe says. Sacha traces the two lines on Mina's sheet. ‘So does this one. And so does that one.’ Both cards stay in the tray. They can ask where the ends lie or save the two choices for another turn."
          "Sacha used both lines on Mina's drawing to test the first clue."
          :after #("show-shape-sheet") :pattern "try the bend clue with ?thing")
         (Beat "ask-shape-ends" "ask-shape-ends" blythe.id
          "‘Do your ends meet?’ Sacha asks. Blythe taps the closed cover. ‘There's a space between them,’ she says. Sacha points to the card with two ends apart and leaves it in the tray until they are ready to place their guess."
          "Blythe's second clue distinguished the two shapes."
          :after #("try-bend-clue") :group "shape-plan" :pattern "ask ?thing where the ends lie")
         (Beat "place-shape-guess" "place-shape-guess" sacha.id
          "Sacha puts the ends apart card on the guessing rest. The ends meet card stays in the tray. The target remains under the cover. ‘Now you can show us,’ Sacha says."
          "Sacha placed the ends apart guess before Blythe opened the cover."
          :after #("ask-shape-ends") :pattern "place the ends apart guess with ?thing" :reveal #(#(open-choice guess-rest)))
         (Beat "reveal-shape" "reveal-shape" blythe.id
          "Blythe lifts the target to the reveal rest. Sacha points to the two ends on it and checks the ends on the card they chose. ‘Here and here. They don't meet.’ The other card stays in the tray."
          "The two separate visible ends matched Sacha's guess."
          :after #("place-shape-guess") :pattern "reveal the new picture with ?thing" :reveal #(#(shape-target reveal-rest)))
         (Beat "finish-shape-match" "finish-shape-match" abel.id
          "Abel leaves the guess and picture where the next player can compare them. Blythe hands you Mina's sheet. ‘Tell her I had to say more than “a bend”,’ she says."
          "Blythe left the checked guess out and sent back Mina's drawing."
          :after #("reveal-shape") :pattern "keep the checked shape with ?thing" :reveal #(#(borrowed "pack")))
         (Beat "finish-shape-wait" "finish-shape-wait" sacha.id
          "‘Let's save my question,’ Sacha says. They leave both cards in the tray and the guessing rest empty. The picture stays under its cover. Blythe gives you Mina's sheet and says she'll keep both cards here for another turn."
          "Sacha left both choices open and Blythe sent back the original drawing."
          :after #("try-bend-clue") :group "shape-plan" :pattern "save both shape choices with ?thing" :reveal #(#(borrowed "pack"))))))
 (defn take [self item]
  (when (and (= item borrowed) (= (.get self.positions item) table))
    (raise (RuleError "Blythe will give back Mina's drawing when the round ends.")))
  (.take (super) item)))
(setv story-type BlytheWithShapes entry-room road.id anchor-facts #("blythe-pope" "primrose-31-low-meadow" "low-meadow" "sacha-noel" "abel-nunn")
 common #("ask blythe about her game" "ask sacha about guessing" "ask abel about the game place" "prepare the guessing game with blythe" "check the choice cards with sacha" "hide the target picture with blythe" "check the closed cover with abel" "ask sacha about the game rule" "give the clue with blythe" "discuss the guess with sacha")
 walkthroughs {"finish-dots" (+ common #("choose the two dot card with sacha" "place the two dot guess with sacha" "reveal the target for the dot guess with blythe" "check the matching guess with abel" "finish the matching guess with blythe"))
 "finish-line" (+ common #("choose the line card with sacha" "place the line guess with sacha" "reveal the target for the line guess with blythe" "check the other guess with abel" "finish the first guess with blythe"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
