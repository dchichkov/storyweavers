"A Label for the Next Turn"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "east-avenue") room (village.fact "eastgate-parcel-room") box (village.fact "eastgate-parcel-room-lost-label-box") marker (village.fact "eastgate-parcel-room-lost-label-box-location-marker") reem (village.fact "reem-moss") faris (village.fact "faris-moss") table "label-test-table" packet "label-test-packet" label "label-test-label" sleeve "label-test-sleeve" band "label-test-band" sleeve-note "label-sleeve-note" band-note "label-band-note" spare "reem-spare-clear-sleeve")
(assert (= road.id (room.one "street")))
(assert (= room.id (box.one "building")))
(assert (= "public" (get room.fields "access") (get box.fields "access")))
(assert (room.allowed? "manage" reem.id))
(assert (= box.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" reem.id))
(defn result-answer [w] (cond (in "finish-sleeve" w.story) "Reem saved the sleeve sample and its note at the lost label box; Faris can remove the card without undoing the band." (in "finish-band" w.story) "Reem saved the band sample and its note at the lost label box; Faris can see the card but must lift the band to change it." True "The group has not chosen which sample to save."))
(defn test-answer [w] (cond (in "test-band" w.story) "Both samples held the card through the turn; the sleeve lets the card slide out while the band holds it directly." (in "test-sleeve" w.story) "The sleeve held the practice card when the packet was turned." True "Neither way has been tested through a turn."))
(defn box-answer [w] "The lost label box is a public place for labels that need a home; Reem keeps its location marker with it.")
(setv story-type (connected-story "A Label for the Next Turn" road.id
 "Outside Eastgate Parcel Room, Reem and Faris want to make a reusable sample for people who bring packets. A label has come loose before, so they will test two ways to keep a practice card with an empty packet when it is turned."
 "Try the sleeve and the band, then save one sample at the lost label box."
 {"finish-sleeve" #("finish-sleeve" "The sleeve sample is saved at the box.") "finish-band" #("finish-band" "The band sample is saved at the box.")}
 #(
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem opens the public Parcel Room. ‘Labels arrive loose in the lost label box,’ she says. ‘I want a sample people can try before they send a packet, so they can see how a card stays in place when the packet turns.’ Faris has brought an empty practice packet. Reem offers two ways: a clear sleeve under a band, or a card held directly under the band. The group will test both before choosing a sample."
 "Reem offers two ways to keep a practice card with a packet." :pattern "ask ?thing about the sample")
 (Beat "enter-room" "enter-room" reem.id
 "Reem brings Faris inside and sets the empty practice packet on a table near the Lost Label Box. Its location marker stays at the box so visitors can find it. She brings out a blank practice card, a sleeve, and a band. ‘There is no real address,’ she says. ‘We can turn the empty packet and see exactly what moves without putting a delivery at risk.’"
 "Reem prepares an empty packet and blank practice card in the public room." :pattern "enter the room with ?thing" :after #("ask-reem") :reveal #(#(reem.id room.id) #(faris.id room.id) #(table room.id) #(packet table) #(label table) #(sleeve table) #(band table)))
 (Beat "ask-faris" "ask-faris" faris.id
 "Faris points to the practice card. ‘I want the next person to be able to change the card without writing over someone else's address,’ he says. Reem agrees that both tests should use the same empty packet and the same card. They will turn it once in each setup, then check whether the card stayed and how it comes out. Faris asks to do the turning while Reem watches the edge."
 "Faris will turn the same packet once in each setup while Reem watches the card." :pattern "ask ?thing about the test" :after #("enter-room"))
 (Beat "test-sleeve" "test-sleeve" faris.id
 "Reem slips the blank card into the clear sleeve and places the sleeve under the band on the packet. Faris turns the packet over once and sets it down. The sleeve and card stay together. He slides the card out without moving the band, then puts it back. Reem notes that the sleeve opening must face a way that keeps the card from sliding out during the turn. They take the sample apart for the second test."
 "The sleeve held the card through a turn and allowed it to slide out without moving the band." :pattern "test the sleeve with ?thing" :after #("ask-faris") :reveal #(#(label sleeve) #(sleeve packet) #(band packet)))
 (Beat "test-band" "test-band" faris.id
 "Reem takes the sleeve away and tucks the blank card directly under the band. Faris turns the packet once, then sets it down. The card stays in place. He lifts the band to remove it and puts it back. ‘That is one fewer piece,’ he says, ‘but the band must move when the card changes.’ Reem agrees that both methods held during this one turn; neither test proves what will happen on every journey."
 "The band held the card through a turn; changing the card required lifting the band." :pattern "test the band with ?thing" :after #("test-sleeve") :reveal #(#(sleeve table) #(label band)))
 (Beat "ask-choice" "ask-choice" reem.id
 "Reem sets the sleeve beside the packet. ‘The sleeve adds a piece but lets the card slide out without lifting the band. The band alone takes fewer pieces to set up, but needs lifting to change the card,’ she says. Faris asks to save the chosen example at the lost label box with a note explaining how to try it. Reem agrees; visitors can test the sample themselves rather than rely on a promise that it will work in every case."
 "Both tests held for one turn; the methods differ when the card is changed." :pattern "ask ?thing about the choice" :after #("test-band"))
 (Beat "choose-sleeve" "choose-sleeve" reem.id
 "You suggest saving the sleeve sample. Reem puts the card back in the sleeve and secures the sleeve under the band on the empty packet. She writes a note: turn the packet, then slide the card out without moving the band. Faris repeats that the opening needs attention during the turn. Reem places the sample beside the lost label box, where a visitor can find it without taking the location marker."
 "Reem saves the sleeve sample and a note at the box." :pattern "choose the sleeve with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(label sleeve) #(sleeve packet) #(packet box.id) #(sleeve-note box.id)))
 (Beat "choose-band" "choose-band" reem.id
 "You suggest saving the band sample. Reem keeps the blank card directly under the band on the empty packet. She writes a note: turn the packet, then lift the band to change the card. Faris repeats that the card needs to be held securely when it is replaced. Reem places the sample beside the lost label box, where a visitor can find it without taking the location marker."
 "Reem saves the band sample and a note at the box." :pattern "choose the band with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(packet box.id) #(band-note box.id)))
 (Beat "finish-sleeve" "finish-sleeve" faris.id
 "Faris turns the saved sleeve sample once more, then slides the card out and replaces it. He reads the note and sees that it names both actions. Reem keeps the sample and note at the box for the next visitor. ‘A sample can show what we tried,’ she says. ‘The person sending a real packet still needs to check their own card and packet.’ The marker stays at the box."
 "The sleeve sample remains at the box with instructions for turning and changing the card." :pattern "finish the sleeve sample with ?thing" :after #("choose-sleeve") :group "ending")
 (Beat "finish-band" "finish-band" faris.id
 "Faris turns the saved band sample once more, lifts the band, and replaces the card. He reads the note and sees that it names both actions. Reem keeps the sample and note at the box for the next visitor. ‘A sample can show what we tried,’ she says. ‘The person sending a real packet still needs to check their own card and packet.’ The marker stays at the box."
 "The band sample remains at the box with instructions for turning and changing the card." :pattern "finish the band sample with ?thing" :after #("choose-band") :group "ending")
 (Beat "ask-box" "ask-box" reem.id
 "You ask why Reem chose the lost label box for the sample. She says people who find a loose label already come here, so it is a useful place to show a way to keep the next one with its packet. The location marker belongs with the box; it is not a label for the sample. Faris agrees to leave it in place and use a separate note for the chosen test."
 "The sample will stay near the lost label box without replacing its location marker." :pattern "ask ?thing about the box" :after #("enter-room"))
 (Beat "ask-blank" "ask-blank" faris.id
 "Faris shows both sides of the card. It is blank, and the packet is empty. Reem says this allows the group to turn and remove the card without showing a person's name or putting contents at risk. A visitor can later use the sample as a practice, then check the actual packet separately. Faris puts the card back on the table for the first setup."
 "The test uses a blank card and an empty packet." :pattern "ask ?thing about the card" :after #("ask-faris"))
 (Beat "ask-opening" "ask-opening" reem.id
 "Reem points to the sleeve opening. If it faces down while the packet turns, a loose card could move toward the opening. Faris tries moving the empty sleeve and sees that its position matters. They agree to watch the opening during the turn and check the card afterward. ‘We will report what happens in this test, not promise it cannot move,’ Reem says."
 "The sleeve opening needs attention when the packet turns." :pattern "ask ?thing about the opening" :after #("ask-faris"))
 (Beat "offer-spare" "offer-spare" reem.id
 "Reem takes a separate clear plastic sleeve for a small paper card from her supplies. ‘You may take this one if another place can use it,’ she says. ‘The sample we tested stays here. Try the spare with the other card and holder before relying on it.’ Faris points along East Avenue toward Stone Arch and Rose Bend, where a notice might need a removable cover. Reem hands the spare sleeve to you."
 "Reem offers a separate clear sleeve to try on the road toward Stone Arch and Rose Bend." :pattern "ask ?thing for a spare sleeve" :after #("test-sleeve") :reveal #(#(spare "pack")))
 (Beat "ask-turn" "ask-turn" faris.id
 "Faris practices the same movement with empty hands: lift the packet, turn it over once, then set it down before checking. Reem asks him not to shake one setup and gently turn the other. ‘The two trials should give us something we can compare,’ she says. Faris agrees to use the same packet and the same turn for both. They will look at the card after each turn rather than guess what happened."
 "Faris will use the same packet and turn for both tests." :pattern "ask ?thing about turning" :after #("ask-faris"))
 (Beat "ask-change" "ask-change" reem.id
 "Reem shows how the sleeve lets a card slide through its opening without lifting the band. Faris asks whether that also means it might slide out during a turn. ‘It could, if the opening and card allow it,’ she says. They agree to check the opening as well as the band. The direct band method has no sleeve opening, but Faris will need to lift the band to remove the card."
 "The sleeve permits a card change without lifting the band, and its opening needs checking." :pattern "ask ?thing about changing cards" :after #("test-sleeve"))
 (Beat "ask-repeat" "ask-repeat" faris.id
 "Faris asks to repeat the turn after the group chooses. Reem agrees: the saved example should be something the next person can try, not just a note saying it once worked. They will keep the empty packet with the selected pieces and use a blank card. Faris can check the turn and card change once more before they leave the example at the box."
 "The chosen setup will be tried again before it is left as a sample." :pattern "ask ?thing about another turn" :after #("test-band"))
 (Beat "ask-visitor" "ask-visitor" reem.id
 "Reem imagines someone finding a loose label and coming to the box. They can try turning the empty packet, remove the blank card, and put it back. ‘That does not tell them which real packet a lost label belongs to,’ she says. ‘It gives them a way to practice keeping a future label with a packet.’ Faris says the note should keep those two jobs clear."
 "The sample teaches a future attachment test; it does not identify a lost label." :pattern "ask ?thing about the next visitor" :after #("ask-choice"))
 (Beat "ask-limit" "ask-limit" faris.id
 "Faris asks whether one successful turn guarantees a packet will keep its label on a long trip. Reem says no. The test shows only that these practice pieces held through the turn they made. A different card, band, or packet may behave differently. Faris agrees to put the instruction to check on the sample note, so a visitor can try the method with their own things."
 "One practice turn is evidence about this setup, not a guarantee for every packet." :pattern "ask ?thing about the result" :after #("test-band")))
 :rooms [road.id room.id box.id] :cast {reem.id road.id faris.id road.id} :props {marker.id box.id table None packet None label None sleeve None band None sleeve-note None band-note None spare None}
 :local {spare (Entity "item" "spare clear sleeve" #("spare sleeve") "A clear plastic sleeve for a small paper card, offered by Reem after the practice test.") table (Entity "feature" "test table" #("table") "A table for the empty packet and practice pieces.") packet (Entity "feature" "practice packet" #("packet") "An empty packet for turning and testing the card.") label (Entity "item" "blank practice card" #("card") "A blank card for testing how a label stays with a packet.") sleeve (Entity "feature" "clear sleeve" #("sleeve") "A sleeve that holds the card while the band holds the sleeve.") band (Entity "feature" "practice band" #("band") "A band for holding the sleeve or card against the packet.") sleeve-note (Entity "item" "sleeve sample note" #("note") "Turn the packet; slide the card out without moving the band. Check the sleeve opening.") band-note (Entity "item" "band sample note" #("note") "Turn the packet; lift the band to change the card, then check it holds.")}
 :fixtures [table packet sleeve band label sleeve-note band-note marker.id] :open-holders {table "on" packet "on" sleeve "in" band "on"} :aliases {reem.id #("reem") faris.id #("faris") box.id #("lost label box")}
 :answers {"result" result-answer "test" test-answer "box" box-answer} :village village))
(setv entry-room road.id anchor-facts #("east-avenue" "eastgate-parcel-room" "eastgate-parcel-room-lost-label-box" "eastgate-parcel-room-lost-label-box-location-marker" "reem-moss" "faris-moss") walkthroughs {"finish-sleeve" #("ask reem about the sample" "enter the room with reem" "go to eastgate parcel room" "ask faris about the test" "test the sleeve with faris" "test the band with faris" "ask reem about the choice" "choose the sleeve with reem" "finish the sleeve sample with faris") "finish-band" #("ask reem about the sample" "enter the room with reem" "go to eastgate parcel room" "ask faris about the test" "test the sleeve with faris" "test the band with faris" "ask reem about the choice" "ask reem about the next visitor" "choose the band with reem" "finish the band sample with faris")})
(setv optional-walkthroughs {"finish-band" #("ask reem about the sample" "enter the room with reem" "go to eastgate parcel room" "ask reem about the box" "ask faris about the test" "ask faris about the card" "ask faris about turning" "ask reem about the opening" "test the sleeve with faris" "ask reem about changing cards" "ask reem for a spare sleeve" "test the band with faris" "ask faris about another turn" "ask faris about the result" "ask reem about the choice" "ask reem about the next visitor" "choose the band with reem" "finish the band sample with faris")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
