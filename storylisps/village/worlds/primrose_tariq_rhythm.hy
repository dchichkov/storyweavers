"The Beat Behind the Cart"
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) tariq (village.fact "tariq-bakr") farah (village.fact "farah-bakr") home (village.one tariq.id "home") meadow (village.one home.id "street") zo (village.fact "zo-webb") score "tariq-heard-score" unknown "tariq-middle-unknown" two "tariq-two-possibility" three "tariq-three-possibility" note "tariq-hearing-note" stick "tariq-hearing-stick" board "tariq-hearing-board")
(assert (= farah.id (tariq.one "parent")))
(assert (= 15 (get tariq.fields "age")))
(setv cloth "tariq-borrowed-writing-cloth" middle "tariq-cloth-middle-place"
      rest "tariq-cloth-rest" cloth-note "tariq-cloth-test-note"
      seen-note "tariq-farah-move-note" heard-note "tariq-zo-heard-note")
(defn result-answer [w] (cond
 (in "finish-cloth" w.story) "The cart record keeps its question mark. Zo's separate cloth note says they heard two taps when Tariq made three moves."
 (in "choose-cloth" w.story) "They are testing Ren's cloth. The earlier cart record still has its question mark."
 (in "finish-gap" w.story) "Tariq kept one record with a question mark at the covered middle; Farah has the note."
 (in "finish-pair" w.story) "Tariq kept two possible patterns side by side, both marked as possible; Farah has the note."
 True "The group has not chosen how to record the covered middle."))
(defn cloth-answer [w]
 (cond
  (in "finish-cloth" w.story) "Zo's note records two clear taps with the cloth and three with the cloth off the board. Ren's cloth is back with you."
  (in "test-bare-board" w.story) "Zo heard all three taps after Farah took the cloth off the board."
  (in "lift-middle-cloth" w.story) "The cloth is off the middle mark. Tariq has yet to play the same moves again."
  (in "test-cloth-middle" w.story) "Farah saw three moves. Zo heard the first and last taps, with no clear tap from the cloth in the middle."
  (in "choose-cloth" w.story) "The cloth is over the middle mark. Tariq has yet to play the new example."
  True "They have yet to set out Ren's cloth."))
(defn evidence-answer [w] (if (in "compare" w.story) "They heard the first and last taps, but a passing cart covered the middle; either a tap or a pause there remains possible." "The group has not compared the two possible middle sounds."))
(defn sample-answer [w]
 (cond
  (in "test-bare-board" w.story) "Tariq tried a pause and three bare taps, then compared the same three moves with the cloth at the middle and with it removed."
  (in "test-cloth-middle" w.story) "Tariq tried a pause and three bare taps, then made three moves with Ren's cloth at the middle. The repeat without cloth is still ahead."
  (in "try-three" w.story) "Tariq played both a tap-pause-tap example and a tap-tap-tap example; neither proves the covered sound."
  True "Both example patterns have not yet been tried."))
(setv story-type
 (connected-story "The Beat Behind the Cart" meadow.id
 "On Low Meadow, Tariq and Zo heard a tap, then a cart passed, then another tap. They could not hear the middle clearly. Farah offers a board for trying two possible patterns. Tariq wants to keep what they heard without pretending to know whether a middle tap happened."
 "Test two possible patterns and choose how to record the not heard middle."
 {"finish-gap" #("finish-gap" "One record marks the middle as unknown.") "finish-pair" #("finish-pair" "Two possible patterns are kept side by side.")}
 #((Beat "ask-tariq" "ask-tariq" tariq.id
    "Tariq points along Low Meadow. ‘We heard a tap, then a cart made a loud sound, then we heard another tap,’ he says. ‘Zo thinks there may have been a tap behind the cart. I thought there may have been a pause. We did not hear the middle clearly enough to choose.’ He asks Farah for a board to try both ideas."
    "Tariq heard first and last taps but could not hear the middle through the cart." :pattern "ask ?thing about the sound")
   (Beat "ask-zo" "ask-zo" zo.id
    "Zo says they heard the same first and last taps. ‘I thought I caught something in the middle, but the cart was loud,’ they say. Tariq asks if Zo can be sure it was a tap. Zo says no. Farah suggests trying a tap-pause-tap pattern and a three-tap pattern, then asking what those examples can and cannot tell them."
    "Zo cannot be sure whether the covered middle contained a tap." :pattern "ask ?thing what they heard" :after #("ask-tariq"))
   (Beat "check-space" "check-space" farah.id
    "Farah puts a small board beside the path on Low Meadow and keeps the path clear. She gives Tariq a practice stick and Zo three separate paper marks. The marks can stand for first, middle, and last positions. The board and marks are for making examples; they do not recover a sound lost beneath the cart."
    "Farah set out a board and three marks for examples beside a clear path." :pattern "check the practice space with ?thing" :after #("ask-zo") :reveal #(#(board meadow.id) #(stick tariq.id) #(score meadow.id) #(unknown meadow.id)))
   (Beat "mark-heard" "mark-heard" zo.id
    "Zo points to the first and last paper positions. ‘We heard a tap at each of these,’ they say. The middle remains covered by a question mark. Tariq agrees that the cart sound makes that position uncertain. Farah puts the note beside them with space for the source: both listeners were here during the passing cart."
    "Zo marked the heard first and last positions and left the middle unknown." :pattern "mark what was heard with ?thing" :after #("check-space") :reveal #(#(unknown score) #(note meadow.id)))
   (Beat "try-pause" "try-pause" tariq.id
    "Tariq plays a tap at the first position, waits through the middle, and plays the last tap. Zo points to the two sounds and the quiet middle. Farah asks whether this example proves the original had a pause. Tariq says no: it is one pattern that fits the parts they heard, but the cart covered the middle position."
    "Tariq tried tap, pause, tap as one possible pattern." :pattern "try a quiet middle with ?thing" :after #("mark-heard"))
   (Beat "try-three" "try-three" tariq.id
    "Tariq now plays a tap at each of the three positions. Zo points to the middle tap and says it could have been hidden by the cart. Farah asks whether this example proves the original had three taps. Zo says no. Both examples share the heard first and last taps; the not heard middle is the difference."
    "Tariq tried three taps as another possible pattern." :pattern "try a middle tap with ?thing" :after #("try-pause"))
   (Beat "compare" "compare" zo.id
    "Zo compares the examples. Both have a first and last tap. One has a pause in the middle and the other a tap. Tariq asks whether their present examples make the cart sound disappear from the earlier event. Zo says no: the middle remains unknown. They can record the gap once or show both possibilities without choosing one as fact."
    "Zo compared two examples and retained uncertainty about the original middle." :pattern "compare the examples with ?thing" :after #("try-three"))
   (Beat "agree-label" "agree-label" farah.id
    "Farah asks Tariq to label any record with the heard first and last taps and the reason the middle is uncertain. Tariq agrees. One card can carry a question mark at the middle; two separate cards can show tap or pause there, each labeled ‘possible.’ Neither plan records a guess as something heard."
    "Farah and Tariq agreed to mark the not heard position and its cause." :pattern "agree the record labels with ?thing" :after #("compare"))
   (Beat "choose-gap" "choose-gap" tariq.id
    "You choose one record with an unknown middle. Tariq keeps the first and last tap marks and places a question mark between them. He writes ‘cart covered this part’ below. Farah keeps the note naming the two listeners. The example cards stay separate; no middle tap or pause is said to be heard."
    "Tariq made one record with a question mark at the covered middle." :pattern "choose the unknown middle with ?thing" :after #("agree-label") :group "plan" :reveal #(#(unknown score) #(score tariq.id) #(note farah.id)))
   (Beat "finish-gap" "finish-gap" zo.id
    "Zo reads the record: first tap heard, middle unknown while the cart passed, last tap heard. Tariq keeps that card and Farah keeps the listening note. The group has preserved what it knows without selecting either example as the original sound."
    "Tariq retained one record of the heard ends and unknown middle." :pattern "finish the unknown record with ?thing" :after #("choose-gap") :group "ending")
   (Beat "choose-pair" "choose-pair" tariq.id
    "You choose two possible patterns. Tariq sets one card for tap-pause-tap and another for three taps. He marks both ‘possible’ and writes that the cart covered the middle. Farah keeps the note naming the listeners. Neither card is called the original; the pair shows the two explanations they tested."
    "Tariq set out two labeled possible patterns without choosing one as fact." :pattern "choose the two possibilities with ?thing" :after #("agree-label") :group "plan" :reveal #(#(two tariq.id) #(three tariq.id) #(note farah.id)))
   (Beat "finish-pair" "finish-pair" zo.id
    "Zo reads both cards: tap, pause, tap is possible; three taps are possible too. The first and last positions match what they heard, while the middle differs. Tariq keeps the two cards and Farah keeps the listening note. The group does not claim to know which example happened behind the cart."
    "Tariq retained both labeled possibilities and Farah kept the listening note." :pattern "finish the possible patterns with ?thing" :after #("choose-pair") :group "ending")
   (Beat "ask-first" "ask-first" tariq.id
    "Tariq says he heard the first tap before the cart passed. Zo agrees that this is one of the sounds they can both describe. Farah asks who made it. Neither listener saw the person who made the sound, so they do not add a name. The first position records a heard tap, not the identity of a player."
    "Tariq identified the first heard tap without naming its source." :pattern "ask ?thing about the first tap" :after #("ask-tariq"))
   (Beat "ask-cart" "ask-cart" zo.id
    "Zo describes the cart sound as loud enough that they could not hear the middle clearly. Tariq asks if that means a middle tap must have happened. Zo says no: a covered sound could have been a tap, but there could also have been a pause. They agree to preserve the uncertainty on the card."
    "Zo said the cart covered the middle without proving a tap or pause." :pattern "ask ?thing about the cart" :after #("ask-zo"))
   (Beat "ask-positions" "ask-positions" farah.id
    "Farah points to the three paper positions. They are a simple way to compare the two examples, not proof that the original sound contained exactly three beats. The first and last positions stand for sounds heard on either side of the cart. The middle position represents a question they cannot answer from that hearing."
    "Farah described the three positions as a comparison tool, not a full score they know to be true." :pattern "ask ?thing about the three positions" :after #("check-space"))
   (Beat "ask-path" "ask-path" farah.id
    "Farah moves the practice board to the side of Low Meadow so another cart or person can pass. Tariq can reach the board and Zo can see the paper positions without blocking the path. Farah keeps the stick nearby for the examples. They will stop the practice if someone needs the space."
    "Farah left a clear path beside the practice board." :pattern "ask ?thing about the path" :after #("check-space"))
   (Beat "ask-question" "ask-question" zo.id
    "Zo puts a finger on the question mark at the middle position. It means they do not know whether a tap happened there. Tariq asks whether the mark means silence. Zo says no: silence is one possible pattern, while the question mark leaves the matter open. They keep the two heard ends separate from that uncertainty."
    "Zo distinguished an unknown middle from a known pause." :pattern "ask ?thing about the question mark" :after #("mark-heard"))
   (Beat "ask-pause" "ask-pause" tariq.id
    "Tariq repeats the quiet-middle example. Zo hears two taps with a space between them. Farah asks whether Zo can hear an example middle pause now. Zo says yes, in this practice; it does not reveal what happened while the cart passed earlier. Tariq sets the stick down between trials."
    "Zo heard a pause in the example but did not treat it as an observed earlier fact." :pattern "ask ?thing about the quiet example" :after #("try-pause"))
   (Beat "ask-three" "ask-three" zo.id
    "Zo points to the middle tap in Tariq's second example. It fits between the same two end positions. Tariq asks if hearing it now means Zo heard it beneath the cart. Zo says no: the practice makes the possibility clear, but it happened after the event. Both examples remain open."
    "Zo distinguished the new middle tap from the sound covered earlier." :pattern "ask ?thing about the three-tap example" :after #("try-three"))
   (Beat "ask-source" "ask-source" farah.id
    "Farah asks whether either example came from the person who made the original sound. Tariq says he played both practice versions; they do not know who made the first sound. Farah writes that distinction on the listening note. A later reader can see which sounds were heard on the street and which were made as examples."
    "Farah separated Tariq's later examples from the earlier unknown source." :pattern "ask ?thing about the source" :after #("compare"))
   (Beat "ask-other" "ask-other" zo.id
    "Zo asks if there could have been another sound behind the cart apart from the two examples. Farah says yes; the group tried a pause and a tap because those are useful to compare, not because they have ruled out every other sound. Tariq agrees that two possible cards should not be labeled as the only possibilities."
    "Zo noted that the two examples need not cover every possible hidden sound." :pattern "ask ?thing about another possibility" :after #("compare"))
   (Beat "ask-gap" "ask-gap" tariq.id
    "Tariq shows the question-mark plan: one card would preserve the first and last taps with the middle left open. A reader would not see the two examples unless Tariq explained them. This way, no particular middle is drawn as part of the original. Farah will keep the note explaining the cart."
    "Tariq described the single unknown-middle record." :pattern "ask ?thing about the single record" :after #("agree-label"))
   (Beat "ask-pair" "ask-pair" tariq.id
    "Tariq shows the two-card plan: one example has a pause and one has a tap in the middle. Both need the word ‘possible’ and the note about the cart. Zo points out that a reader must not mistake the two cards for two sounds that were heard. Tariq agrees to keep them as examples."
    "Tariq described two labeled examples rather than two heard sounds." :pattern "ask ?thing about the two records" :after #("agree-label"))
   (Beat "ask-choice" "ask-choice" zo.id
    "Zo names both choices: one record with an unknown middle, or two labeled examples of possible middle sounds. Farah will keep the listening note in either case. Tariq accepts both and asks the visitor to choose. Neither choice decides what actually happened behind the cart."
    "Zo accepted either record without selecting a sound not heard as fact." :pattern "ask ?thing which record to use" :after #("agree-label"))
   (Beat "ask-stick" "ask-stick" farah.id
    "You ask to take the practice stick. Farah says she offered it for these examples, not for someone to take home. Tariq can use it while they compare the patterns and return it to her afterward. The examples are separate from the sound they heard before the cart passed."
    "Farah retained the practice stick for the examples." :pattern "ask ?thing about the practice stick" :after #("check-space")))
 :rooms [meadow.id home.id] :cast {tariq.id meadow.id farah.id meadow.id zo.id meadow.id}
 :props {score None unknown None two None three None note None stick None board None middle None rest None cloth-note None
         seen-note None heard-note None}
 :local {score (Entity "feature" "the heard-position card" #("score" "card") "First and last taps were heard; the middle can be marked unknown.") unknown (Entity "feature" "the question mark" #("question mark") "A mark for the position covered by the cart.") two (Entity "feature" "the quiet-middle possibility" #("quiet card") "A possible pattern: tap, pause, tap.") three (Entity "feature" "the middle-tap possibility" #("tap card") "A possible pattern: tap, tap, tap.") note (Entity "feature" "the listening note" #("note") "A note of who heard the first and last taps while a cart covered the middle.") stick (Entity "feature" "the practice stick" #("stick") "A stick Farah offered for the examples.") board (Entity "feature" "the practice board" #("board") "A flat board beside the path for the sound examples.")
         middle (Entity "feature" "the middle tap place" #("middle tap place") "The mark for the middle move on the practice board.")
         rest (Entity "feature" "the cloth rest" #("cloth rest") "A place beside the board where the folded cloth can wait.")
         cloth-note (Entity "feature" "the cloth test note" #("cloth test note") "THREE MOVES EACH TIME. CLOTH ON: TWO CLEAR TAPS. CLOTH OFF: THREE CLEAR TAPS.")
         seen-note (Entity "feature" "Farah's move note" #("move note") "FARAH SAW THREE MOVES. THE STICK TOUCHED CLOTH IN THE MIDDLE.")
         heard-note (Entity "feature" "Zo's heard note" #("heard note") "ZO HEARD TWO CLEAR TAPS ON THE FIRST TRY WITH THE CLOTH.")}
 :fixtures [score unknown two three note stick board middle rest cloth-note seen-note heard-note] :closed [home.id]
 :open-holders {score "on" board "on" middle "on" rest "on"} :aliases {tariq.id #("tariq") farah.id #("farah") zo.id #("zo")}
 :answers {"how was the sound recorded" result-answer "what was heard through the cart" evidence-answer "what examples were tested" sample-answer
           "what happened in the cloth test" cloth-answer} :village village))
(defclass TariqClothTest [story-type]
 (setv import-views {#("coppermead-slate-two-hearings" "ren-writing-cloth")
        (ItemView cloth (Entity "item" "Ren's writing cloth" #("writing cloth" "soft cloth")
         "Ren's folded writing cloth from Copper Notice Room. It is soft and lies flat when unfolded."))}
       linked-outcomes {"story" {"finish-cloth" #("three-moves-two-clear-taps" "Their new cloth test separates what a watcher saw from what a listener heard.")}}
       beats (+ story-type.beats #(
        (Beat "choose-cloth" "choose-cloth" farah.id
         "You lend Ren's cloth to Farah. She folds it over the middle tap place, leaving the two ends of the board bare. Zo turns away so they can listen. Farah watches Tariq's hand. They keep the earlier listening card with its question mark."
         "Farah placed the cloth over the middle mark before the new test."
         :after #("agree-label") :group "plan" :carry #(cloth) :pattern "set the writing cloth with ?thing"
         :reveal #(#(middle board) #(rest meadow.id) #(cloth middle)))
        (Beat "test-cloth-middle" "test-cloth-middle" tariq.id
         "Tariq taps the board at the first mark, the cloth in the middle and the board at the last mark. Farah sees all three moves. Zo hears two clear taps. They write their accounts on separate slips."
         "Farah saw three moves while Zo heard two clear taps."
         :after #("choose-cloth") :pattern "play the cloth middle with ?thing"
         :reveal #(#(seen-note board) #(heard-note board)))
        (Beat "lift-middle-cloth" "lift-middle-cloth" farah.id
         "Farah takes the cloth off the board and puts it on the rest beside her. The same middle mark is clear. Zo keeps facing away, and Tariq holds the same stick ready for the same three moves."
         "The cloth is now beside the board. The next sound test is still to come."
         :after #("test-cloth-middle") :pattern "lift the cloth from the middle with ?thing"
         :reveal #(#(cloth rest)))
        (Beat "test-bare-board" "test-bare-board" tariq.id
         "Tariq makes the same three moves with the same stick. This time it touches bare board at all three marks. Zo hears three clear taps. Farah says she saw three moves in both tries. ‘That tells us what the cloth changed today,’ Zo says. ‘The cart still leaves a question.’"
         "Zo heard three clear taps in the check with the cloth off the board."
         :after #("lift-middle-cloth") :pattern "play the bare board with ?thing")
        (Beat "finish-cloth" "finish-cloth" zo.id
         "Zo writes one note for the two cloth tests and leaves the original question mark on its own card. Tariq puts the stick down on the board. Farah returns Ren's cloth to you. The new note tells what they saw and heard here. The middle beat behind the cart stays open."
         "They recorded the two cloth checks separately and returned Ren's cloth."
         :after #("test-bare-board") :pattern "finish the cloth test record with ?thing"
         :reveal #(#(cloth-note board) #(stick board) #(score tariq.id) #(note farah.id) #(cloth "pack"))))))
 (defn take [self item]
  (when (and (= item cloth) (in (.get self.positions item) #(middle rest)))
   (raise (RuleError "Farah is using Ren's cloth. She will return it after the two checks.")))
  (.take (super) item)))
(setv story-type TariqClothTest)
(setv entry-room meadow.id anchor-facts #("tariq-bakr" "farah-bakr" "zo-webb" "primrose-23-low-meadow" "low-meadow")
 walkthroughs {"finish-gap" #("ask tariq about the sound" "ask zo what they heard" "check the practice space with farah" "mark what was heard with zo" "try a quiet middle with tariq" "try a middle tap with tariq" "compare the examples with zo" "agree the record labels with farah" "choose the unknown middle with tariq" "finish the unknown record with zo") "finish-pair" #("ask tariq about the sound" "ask zo what they heard" "check the practice space with farah" "mark what was heard with zo" "try a quiet middle with tariq" "try a middle tap with tariq" "compare the examples with zo" "agree the record labels with farah" "choose the two possibilities with tariq" "finish the possible patterns with zo")})
(setv optional-walkthroughs {"finish-gap" #("ask tariq about the sound" "ask tariq about the first tap" "ask zo what they heard" "ask zo about the cart" "check the practice space with farah" "ask farah about the practice stick" "ask farah about the three positions" "ask farah about the path" "mark what was heard with zo" "ask zo about the question mark" "try a quiet middle with tariq" "ask tariq about the quiet example" "try a middle tap with tariq" "ask zo about the three-tap example" "compare the examples with zo" "ask farah about the source" "ask zo about another possibility" "agree the record labels with farah" "ask tariq about the single record" "ask tariq about the two records" "ask zo which record to use" "choose the unknown middle with tariq" "finish the unknown record with zo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
