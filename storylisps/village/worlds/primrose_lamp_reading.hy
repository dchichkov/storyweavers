"A reader tries two places beside the front lamp."
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) hall (v.fact "meadow-board-room") road (v.one hall.id "street") lamp (v.fact "meadow-board-room-front-lamp") ring (v.fact "meadow-board-room-front-lamp-shade-ring") farah (v.fact "farah-bakr") tariq (v.fact "tariq-bakr") blythe (v.fact "blythe-pope")
 card "lamp-reading-card" near "lamp-reading-near" side "lamp-reading-side" chair "lamp-reading-chair" board "lamp-reading-board" near-note "lamp-reading-near-note" side-note "lamp-reading-side-note" shadow "lamp-reading-shadow")
(setv borrowed "lamp-borrowed-shade-shape"
      line-rest "lamp-shade-line-rest" edge-rest "lamp-shade-edge-rest"
      line-shadow "lamp-shade-last-line" edge-shadow "lamp-shade-blank-edge")
(assert (= "public" (get hall.fields "access")))
(assert (= "public" (get lamp.fields "access")))
(assert (hall.allowed? "manage" farah.id))
(assert (= hall.id (ring.one "owner")))
(assert (ring.allowed? "shift" farah.id))
(assert (not (ring.allowed? "take" tariq.id)))
(assert (= farah.id (tariq.one "parent")))
(defn light-answer [w] (cond (in "test-side" w.story) "At the front place Tariq's hand cast a shadow on the last line; from the side place Blythe read the full card while the path stayed clear." (in "test-near" w.story) "At the front place Tariq's hand cast a shadow on the last line; the side place has not yet been checked." True "Neither reading position has yet been tested."))
(defn result-answer [w]
 (cond
  (in "finish-board" w.story) "Blythe and Tariq read the front card in turn, without a hand holding the card."
  (in "place-front-board" w.story) "Farah set the card on the front board. The readers have yet to take their turns."
  (in "test-line-shade" w.story) "They are checking where the shadow falls before setting up a board at the front."
  (in "finish-side" w.story) "Blythe reads the actual card from the side chair, with the full line in light."
  (in "finish-front" w.story) "Tariq holds the card at the front place and moves his hand so the last line is clear for Blythe."
  (in "choose-side" w.story) "The side chair is chosen; the final reading has not yet happened."
  (in "choose-front" w.story) "The front place is chosen; the final reading has not yet happened."
  True "The group has not chosen a reading arrangement."))
(defn shade-answer [w]
 (cond
  (= (.get w.positions line-shadow) card) "Kim's paper casts a shadow over the last line. The reading card has stayed at the front mark."
  (= (.get w.positions edge-shadow) card) "Kim's same paper now casts a shadow only on the blank edge. The last line is clear."
  (in "finish-board" w.story) "The test shadow is gone. The borrowed shape is back in your pack, and the last line is clear."
  True "They have yet to test Kim's spare shade shape on the reading card."))
(setv story-type (connected-story "The Line in Shadow" road.id
 "Farah is preparing the public Meadow Board Room for a small evening reading. Tariq has a card for Blythe, but the last line falls into the shadow of his hand when he holds it near the front lamp. The group will try a second reading position and decide whether to move the reader or change how the card is held."
 "Test both positions with the real card and help Blythe choose how to read its last line."
 {"finish-side" #("finish-side" "Blythe reads the full card from the side chair.") "finish-front" #("finish-front" "Blythe reads while Tariq holds the card at the front with his hand clear of the last line.")}
 #(
 (Beat "ask-farah" "ask-farah" farah.id
 (+ "Farah manages the public board room at " (get hall.fields "address") ". She has set aside a short time for Blythe to read Tariq's card by the Front Lamp. ‘We can move our chair and the card, but the doorway and passage must remain open,’ she says. The shade ring belongs to the room and stays at the lamp; changing a reader's place does not require taking the lamp apart.")
 "Farah permits a reading test while keeping the passage clear and the lamp together." :pattern "ask ?thing about the reading")
 (Beat "enter-room" "enter-room" farah.id
 "Farah leads Tariq and Blythe into the public room and over to Front Lamp. Tariq carries the actual card, not a copy. Blythe asks to read the words herself before deciding where to sit. Farah checks the route from the door to the lamp and leaves a clear walking space beside it. The group can compare a front place and a side place without blocking the entrance."
 "The group reaches Front Lamp with the real card and a clear route." :after #("ask-farah") :pattern "visit the front lamp with ?thing" :reveal #(#(farah.id lamp.id) #(tariq.id lamp.id) #(blythe.id lamp.id) #(near lamp.id) #(side lamp.id) #(board lamp.id)))
 (Beat "ask-tariq" "ask-tariq" tariq.id
 "Tariq holds out the card for Blythe. The last line gives the time of the small reading, and he wants her to see it without someone supplying the word for her. ‘I was holding the lower edge and my hand covered the light,’ he says. Farah suggests trying the exact card at each place before assuming that the lamp is too dim or that the writing itself is wrong."
 "Tariq wants Blythe to read the actual last line without a supplied answer." :after #("enter-room") :pattern "ask ?thing about the card" :reveal #(#(card tariq.id)))
 (Beat "check-route" "check-route" farah.id
 "Farah places a chair first at the proposed front place, then at the proposed side place, while Blythe walks from the door to each. At both places there is a clear way past the chair. Farah returns the chair to the open space between the two marks. ‘A reading place must work for the reader and for anyone walking past,’ she says. The marks identify places, not ownership of the room."
 "Both proposed chair places leave the walking route clear." :after #("ask-tariq") :pattern "check the route with ?thing" :reveal #(#(chair lamp.id)))
 (Beat "test-near" "test-near" tariq.id
 "Tariq holds the card at the front place with his hand at its lower edge, as he did before. Blythe can read the upper lines, but his hand casts a shadow across the last line. She says which part she cannot see instead of guessing the time. Tariq keeps the card there for the group to inspect, and Farah asks what changes if the hand moves rather than the lamp."
 "At the front place Tariq's hand shades the last line of the actual card." :after #("check-route") :pattern "test the front place with ?thing" :reveal #(#(card near) #(shadow near)))
 (Beat "test-side" "test-side" blythe.id
 "Tariq moves the card to the side place and sets it on the little board. Blythe sits at the side place and reads the whole card, including the last line. Her chair does not block the route Farah checked. She reports only what she can read from this chair with this card, not what every person could read from anywhere in the room. The lamp and its shade ring have not moved."
 "From the side chair Blythe reads the full actual card while the route stays clear." :after #("test-near") :pattern "test the side place with ?thing" :reveal #(#(card board) #(board side) #(chair side) #(blythe.id side)))
 (Beat "test-hand" "test-hand" tariq.id
 "Tariq brings the card back to the front place and holds it by an upper corner instead of the lower edge. His hand no longer shades the last line. Blythe reads the time from the same actual card, and Farah checks that Tariq can hold it without stepping into the walking route. He can, although this plan asks him to stay and hold it for the reading."
 "At the front place the last line is visible when Tariq holds an upper corner." :after #("test-side") :pattern "test the other hand place with ?thing" :reveal #(#(card near) #(tariq.id near) #(blythe.id near)))
 (Beat "discuss-choice" "discuss-choice" blythe.id
 "Blythe compares the tested plans. At the side place she can sit and read the card on the board. At the front place Tariq can hold the card by its upper corner while she reads. Both keep the route clear, and neither requires moving the shade ring. Tariq says he is willing to hold the card if she prefers that. Farah lets Blythe choose how she wants to read."
 "Blythe can use the side board or have Tariq hold the card at the front." :after #("test-hand") :pattern "discuss the reading with ?thing")
 (Beat "choose-side" "choose-side" blythe.id
 "Blythe chooses the side chair and board. Tariq returns the card to the board, and Farah checks the chair is still clear of the walking route. Tariq can sit beside her instead of holding the card. Farah leaves a note at the side place naming the chosen arrangement and the need to keep the way past the chair open."
 "The actual card is on the side board and the chair is in the checked position." :after #("discuss-choice") :group "choice" :pattern "choose the side chair with ?thing" :reveal #(#(card board) #(board side) #(chair side) #(blythe.id side) #(side-note side)))
 (Beat "finish-side" "finish-side" blythe.id
 "Blythe reads the whole card from the side chair. She says the time on its last line without help, and Tariq confirms it matches what he wrote. Farah walks past once more without moving the chair. The card remains on the board at the side place, and the lamp's shade ring stays where the room keeps it. The result is a checked arrangement for this reader and this card."
 "Blythe reads the card from the side chair with the route clear." :after #("choose-side") :group "ending" :pattern "finish the side reading with ?thing")
 (Beat "choose-front" "choose-front" tariq.id
 "Blythe chooses to read at the front while Tariq holds the card. He takes it by its upper corner, leaving the last line clear of his hand. Farah checks he is outside the walking route and places a note at the front place: hold the upper corner, keep the route clear. The side chair can stay empty, and the lamp remains untouched."
 "Tariq holds the card at the front with the last line in light." :after #("discuss-choice") :group "choice" :pattern "choose the front reading with ?thing" :reveal #(#(card tariq.id) #(tariq.id near) #(near-note near) #(blythe.id near)))
 (Beat "finish-front" "finish-front" blythe.id
 "Blythe reads the last line while Tariq keeps his hand at the upper corner. She says the time, and he checks it against the words he wrote. Farah walks past without asking him to move. Tariq keeps holding the actual card for the reading; the note records why this hand position matters. The group has moved the shadow by changing the hand holding the card, not the lamp."
 "Blythe reads the card while Tariq holds the checked upper corner." :after #("choose-front") :group "ending" :pattern "finish the front reading with ?thing")
 (Beat "ask-ring" "ask-ring" farah.id
 "Farah points out the small shade ring kept at Front Lamp. It belongs to the board room. Farah may shift it for room work, but Tariq has no permission to take it; no one needs to remove it for this reading. The group will change the position of their own card or chair instead. The room's equipment stays available for its proper use."
 "The shade ring remains at the lamp under Farah's care." :after #("enter-room") :pattern "ask ?thing about the shade ring")
 (Beat "ask-card" "ask-card" blythe.id
 "Blythe reads the upper lines while Tariq holds the card. She asks him not to say the final time before she has a chance to see it. Tariq agrees. The card has the same words at both test positions, so a change in what she can read will tell them about the arrangement rather than a change in the words. Farah asks the group to use this same card for every check."
 "The same card will be used at both positions, and Blythe will read the time herself." :after #("ask-tariq") :pattern "ask ?thing about the last line")
 (Beat "ask-front" "ask-front" farah.id
 "Farah recalls the first front test: Tariq's lower hand shaded the last line while Blythe could still see the upper lines. The test note records that first shadow. Farah points to the card for anyone who wants to see where the light is now."
 "The first front test shows a hand shadow across the final line." :after #("test-near") :pattern "ask ?thing about the shadow")
 (Beat "ask-side" "ask-side" tariq.id
 "Tariq watches Blythe read the card from the side chair. He notices he is no longer holding it: the board supports it at the position they tried. He asks whether every chair in the hall would work. Farah says they have checked this chair at this side place for this reader, and a different arrangement would need its own test. Tariq leaves the board for Blythe to use if she chooses it."
 "The successful side reading applies to this card, chair and reader." :after #("test-side") :pattern "ask ?thing about the side place")
 (Beat "ask-hold" "ask-hold" tariq.id
 "Tariq holds the card by its upper corner and lets Farah inspect where his hand falls. He can keep the card steady without putting his arm in the path. Blythe reads the last line once more and says the time. Tariq says he is happy to hold it for the short reading, but he will tell Blythe if he needs a rest instead of letting the card slip back into shadow."
 "Tariq agrees to hold the card in the checked way for the short reading." :after #("test-hand") :pattern "ask ?thing about holding the card")
 (Beat "ask-choice" "ask-choice" farah.id
 "Farah asks Blythe whether she wants to sit with the board or have Tariq hold the card. Blythe says she can read under either tested arrangement and would like to choose the one that feels comfortable for this visit. Farah agrees and checks both routes once more. The room's lamp stays fixed; the choice concerns their own chair, board, card, and hands."
 "Blythe can choose between the two tested arrangements." :after #("discuss-choice") :pattern "ask ?thing about the choice")
 ) :rooms [road.id hall.id lamp.id] :cast {farah.id road.id tariq.id road.id blythe.id road.id} :props {ring.id lamp.id card None near None side None chair None board None near-note None side-note None shadow None line-rest None edge-rest None line-shadow None edge-shadow None}
 :local {card (Entity "item" "Tariq's reading card" #("card") "A card whose last line gives the time of the reading.") near (Entity "feature" "front reading place" #("front place") "A place by the lamp where a lower hand can shadow the card.") side (Entity "feature" "side reading place" #("side place") "A checked chair and board position beside the lamp.") chair (Entity "feature" "reading chair" #("chair") "A chair that can be placed at either checked position.") board (Entity "feature" "small reading board" #("board") "A board that supports the card at the side place.") near-note (Entity "item" "front reading note" #("note") "Hold the upper corner and keep the route clear.") side-note (Entity "item" "side reading note" #("note") "The chair and board are at the tested side place; keep the route clear.") shadow (Entity "item" "shadow test note" #("shadow note") "Tariq's lower hand shaded the last line at the front place.")
         line-rest (Entity "feature" "the first shade stand" #("first shade stand") "A spot where the borrowed shape casts its shadow over the last line.")
         edge-rest (Entity "feature" "the edge shade stand" #("edge shade stand") "A spot where the same shape casts its shadow on the blank edge.")
         line-shadow (Entity "feature" "the shadow on the last line" #("line shadow") "The dark patch covers the last line of the reading card.")
         edge-shadow (Entity "feature" "the shadow on the blank edge" #("edge shadow") "The dark patch ends before the words.")}
 :fixtures [ring.id card near side chair board near-note side-note shadow line-rest edge-rest line-shadow edge-shadow]
 :open-holders {near "on" side "on" board "on" chair "on" card "on" line-rest "on" edge-rest "on"}
 :aliases {farah.id #("farah") tariq.id #("tariq") blythe.id #("blythe") ring.id #("shade ring")}
 :answers {"light test" light-answer "reading" result-answer "what does the test shadow cover" shade-answer "where is the card" (fn [w] (at-item w card)) "where is the chair" (fn [w] (at-item w chair)) "where is the shade ring" (fn [w] (at-item w ring.id))} :village v))
(defclass FrontLampReading [story-type]
 (setv import-views {#("northmere-aled-shadow-check" "aled-spare-shade-shape")
        (ItemView borrowed (Entity "item" "Kim's spare shade shape" #("spare shade shape" "shade shape")
         "Kim's spare square of stiff paper from the light test. She gave it to the visitor for checking what a shadow covers."))}
       linked-outcomes {"story" {"finish-board" #("two-readers-at-the-front-board" "Two readers can take turns at a steady front board.")}}
       beats (+ story-type.beats #(
        (Beat "test-line-shade" "test-line-shade" farah.id
         "You lend Kim's shade shape to Farah. Tariq keeps the reading card at its front mark by the upper corner. Farah props the paper between the light and the last line, where his lower hand was. Blythe sees the same part of the card go dark. ‘We can test the shadow without your hand there,’ she says."
         "The borrowed shape puts the last line in shadow while the front card stays in place."
         :after #("discuss-choice") :group "choice" :carry #(borrowed) :pattern "test the borrowed shade with ?thing"
         :reveal #(#(line-rest lamp.id) #(edge-rest lamp.id) #(borrowed line-rest) #(line-shadow card)))
        (Beat "test-edge-shade" "test-edge-shade" tariq.id
         "Tariq slides Kim's paper to the edge stand. The shadow moves off the last line and falls on the blank edge. Blythe reads the words on the card at the same front mark. Farah asks Tariq to keep the paper at the edge while she brings the board up to the front."
         "Moving the same spare shape clears the last line without moving the reading card."
         :after #("test-line-shade") :pattern "move the test shade to the edge with ?thing"
         :reveal #(#(borrowed edge-rest) #(line-shadow None) #(edge-shadow card)))
        (Beat "place-front-board" "place-front-board" farah.id
         "Farah brings the side board to the front mark and rests Tariq's reading card on it. The last line stays clear with the test shade at the blank edge. She walks past the board and sees the way is still open. Tariq lets go of his card and waits for Blythe to read first."
         "The front board holds the reading card, and the path stays clear."
         :after #("test-edge-shade") :pattern "set the board at the front with ?thing" :reveal #(#(board near) #(card board)))
        (Beat "finish-board" "finish-board" blythe.id
         "Farah takes away her stand and gives back Kim's shape. Blythe reads the last line aloud, then steps aside so Tariq can read it from the same place. The board holds the card steady through both turns. Farah leaves the board and card at the front mark, with the way past clear."
         "Blythe and Tariq read in turn from the front board, and Farah returned the borrowed shape."
         :after #("place-front-board") :pattern "finish both reading turns with ?thing"
         :reveal #(#(borrowed "pack") #(edge-shadow None) #(line-rest None) #(edge-rest None))))))
 (defn description [self item]
  (cond
   (and (= item card) (= (.get self.positions line-shadow) card)) "MEET AT THE FRONT LAMP. The last line is under the shadow."
   (and (= item card) (in "test-edge-shade" self.story)) "MEET AT THE FRONT LAMP. WE READ AT SIX."
   True (.description (super) item)))
 (defn take [self item]
  (when (and (= item borrowed) (in (.get self.positions item) #(line-rest edge-rest)))
   (raise (RuleError "Farah is using Kim's shade shape. She will give it back after both turns.")))
  (.take (super) item)))
(setv story-type FrontLampReading)
(setv entry-room road.id anchor-facts #("meadow-board-room" "meadow-board-room-front-lamp" "meadow-board-room-front-lamp-shade-ring" "farah-bakr" "tariq-bakr" "blythe-pope" "low-meadow"))
(setv walkthroughs {"finish-side" #("ask farah about the reading" "visit the front lamp with farah" "go to meadow board room" "go to front lamp" "ask tariq about the card" "check the route with farah" "test the front place with tariq" "test the side place with blythe" "test the other hand place with tariq" "discuss the reading with blythe" "choose the side chair with blythe" "finish the side reading with blythe") "finish-front" #("ask farah about the reading" "visit the front lamp with farah" "go to meadow board room" "go to front lamp" "ask tariq about the card" "check the route with farah" "test the front place with tariq" "test the side place with blythe" "test the other hand place with tariq" "discuss the reading with blythe" "choose the front reading with tariq" "finish the front reading with blythe")})
(setv optional-walkthroughs {"finish-side" #("ask farah about the reading" "visit the front lamp with farah" "go to meadow board room" "go to front lamp" "ask farah about the shade ring" "ask tariq about the card" "ask blythe about the last line" "check the route with farah" "test the front place with tariq" "ask farah about the shadow" "test the side place with blythe" "ask tariq about the side place" "test the other hand place with tariq" "ask tariq about holding the card" "discuss the reading with blythe" "ask farah about the choice" "choose the side chair with blythe" "finish the side reading with blythe")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
