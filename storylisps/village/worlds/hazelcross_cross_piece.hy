"Pio checks a route from Cross Piece."
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(import storylisps.village.worlds.hazelcross-lodge-loop-receiver [reply-detail wrapped-detail])
(setv v (Village) cross (v.fact "cross-piece") paddock (v.fact "long-paddock") crescent (v.fact "hazel-crescent") way (v.fact "kingfisher-way") pio (v.fact "pio-kish") hana (v.fact "hana-kish") oded (v.fact "oded-lowe") box "cross-route-box" green "cross-green-arrow" blue "cross-blue-arrow" board "cross-route-board" message "cross-pio-message" note "cross-route-note" chalk "cross-chalk-mark" card "cross-check-card" gift "hana-kingfisher-join-note")
(assert (in paddock.id (cross.targets "joins")))
(assert (in crescent.id (cross.targets "joins")))
(assert (in way.id (cross.targets "joins")))
(assert (in pio.id (hana.targets "parent")))
(assert (= (get cross.fields "surface") "paved"))
(setv entry-room cross.id anchor-facts #("cross-piece" "long-paddock" "hazel-crescent" "kingfisher-way" "pio-kish" "hana-kish" "oded-lowe"))
(defn result [w] (cond (in "finish-with-booklet" w.story) "Pio reached Kingfisher Way with his message and the wrapped booklet." (in "finish-with-hana" w.story) "Pio reached Kingfisher Way with his own message. Hana agreed to keep the wrapped booklet at Cross Piece." (in "arrow-end" w.story) "Hana left a checked arrow at Cross Piece toward Kingfisher Way. Pio carried his own message that way." (in "walk-end" w.story) "You walked with Pio from Cross Piece to Kingfisher Way; the route board remains without an arrow." True "Pio has not yet chosen how to follow the checked way."))
(defn checked [w] (cond (in "check-way" w.story) "From Cross Piece, the group checked the joins to Long Paddock and Kingfisher Way; Hazel Crescent is another join." (in "check-paddock" w.story) "The group checked the join to Long Paddock; the Kingfisher Way join still needs a check." True "The group has not yet checked both joins."))
(setv base (connected-story "Which Way at Cross Piece" cross.id
 "Pio is carrying a message to someone on Kingfisher Way. Oded thinks the way to Long Paddock may be the turn Pio needs; Hana says the two names lead to different joins at Cross Piece. They can check both before Pio chooses a sign he can follow or company for the walk."
 "Check the two joins and help Pio follow the one he needs."
 {"arrow-end" #("arrow-followed" "Pio followed the checked arrow.") "walk-end" #("walked-together" "You walked the checked way with Pio.")}
 #((Beat "heard" "ask-way" pio.id
 "At Cross Piece, Pio holds a message for someone on Kingfisher Way. Oded points toward Long Paddock. Hana says both roads meet Cross Piece, so they should check the names at the joins before Pio starts. Pio agrees and keeps the message in his own hand."
 "Pio needs Kingfisher Way and agrees to check the joins." :reveal #(#(box cross.id) #(board cross.id) #(green box) #(blue box) #(message pio.id)) :pattern "ask ?thing about the way")
 (Beat "heard-oded" "ask-oded" oded.id
 "Oded says he knows the way to Long Paddock and thought it might also be Kingfisher Way. Hana says the two names are for different streets. Pio asks Oded to help check both, rather than treating a familiar turn as proof of the address."
 "Oded agrees to check the two street names." :after #("heard") :pattern "ask ?thing about the turns")
 (Beat "check-paddock" "check-paddock" hana.id
 "Hana points at the join from Cross Piece to Long Paddock. Pio and Oded read the name together. Oded says, 'That is the road I meant.' Hana puts a blue arrow beside the Long Paddock side of the board. It is a different name from the one on Pio's message."
 "The Long Paddock join was checked." :after #("heard-oded") :reveal #(#(blue board)) :pattern "check long paddock with ?thing")
 (Beat "check-way" "check-way" pio.id
 "Pio and Hana check the other join and read Kingfisher Way. Oded follows the line from Cross Piece to that name with a finger. Pio holds his message beside it: the street name matches. Hana places a green arrow by the checked way. This check identifies the joining street, not an address farther along it."
 "The Kingfisher Way join matches Pio's message." :after #("check-paddock") :reveal #(#(green board)) :pattern "check kingfisher way with ?thing")
 (Beat "gave-join-note" "give-join-note" hana.id
 "Hana writes on a separate small note: 'Cross Piece joins Kingfisher Way.' She checks it against the join the group just read and gives you the note to keep. 'This names only that connection,' she says. 'It does not give an address or say a message was delivered.' Pio keeps his own message."
 "Hana gave the visitor a note of the checked joining streets." :after #("check-way") :reveal #(#(gift "pack")) :pattern "ask ?thing for the joining note")
 (Beat "hear-choice" "ask-choice" oded.id
 "Oded says Pio can use the checked green arrow at Cross Piece, or someone can walk with Pio to the Kingfisher Way join. Hana can leave one clear mark on the board; if Pio wants company instead, the arrows can be put away. Neither plan says where the person lives beyond the join."
 "Pio can follow the arrow or walk with company." :after #("check-way") :pattern "ask ?thing about the two plans")
 (Beat "trace-join" "trace-join" oded.id
 "Oded draws a short chalk line on the separate board from the words Cross Piece to Kingfisher Way. Hana checks that it reaches the same name as the green arrow. Pio points to the street name on his message. The line records this one connection, and the chalk stays beside the board for Hana to clear later."
 "Oded drew the checked connection on the board." :after #("arrow-choice") :reveal #(#(chalk board)) :pattern "trace the checked join with ?thing")
 (Beat "arrow-choice" "choose-arrow" pio.id
 "Pio chooses the arrow. Hana takes the blue arrow down and returns it to the box, leaving the green arrow by the checked Kingfisher Way side. Oded asks which way it points, and Pio answers before taking a step. The message remains in Pio's hand."
 "Pio chose the checked arrow." :after #("hear-choice") :group "plan" :reveal #(#(blue box)) :pattern "choose the arrow with ?thing")
 (Beat "test-arrow" "test-arrow" hana.id
 "Hana asks Pio to point from Cross Piece along the green arrow. He points toward Kingfisher Way, not Long Paddock. Oded checks the name again and agrees. Hana writes 'Kingfisher Way joins Cross Piece' on a separate note; the note does not give any farther address."
 "Pio tested the arrow against the checked street name." :after #("arrow-choice") :reveal #(#(note board)) :pattern "test the green arrow with ?thing")
 (Beat "arrow-end" "finish-arrow" pio.id
 "Pio follows the green arrow to Kingfisher Way with his message. Hana leaves the arrow and short note at Cross Piece. Oded says he now knows which turn he had meant. Pio will still need to find the person himself; reaching the joining street is not delivery."
 "Pio followed the checked arrow to Kingfisher Way." :after #("test-arrow") :reveal #(#(pio.id way.id)) :pattern "follow the green arrow with ?thing")
 (Beat "walk-choice" "choose-walk" pio.id
 "Pio chooses company to the join. Hana puts both arrows back in the box and leaves the board clear. Pio keeps his message, and Oded points once more toward Kingfisher Way. The group will walk the checked street rather than leave a sign for others."
 "Pio chose company and the arrows were put away." :after #("hear-choice") :group "plan" :reveal #(#(green box) #(blue box)) :pattern "choose the walk with ?thing")
 (Beat "walk-way" "walk-way" pio.id
 "Pio walks from Cross Piece toward Kingfisher Way with you. He keeps the message in his hand. Hana and Oded remain at the board, where the arrows are in their box. Pio says he wants to check the street name once more at the join."
 "Pio walked to the checked joining street." :after #("walk-choice") :reveal #(#(pio.id way.id)) :pattern "walk to kingfisher way with ?thing")
 (Beat "walk-end" "finish-walk" pio.id
 "At Kingfisher Way, Pio reads the street name and thanks you for walking with him. He still has the message and will find its person himself. The Cross Piece board was left clear; no arrow was left for another person to follow."
 "Pio reached the joining street with company." :after #("walk-way") :pattern "finish the walk with ?thing")
 (Beat "detail-address" "detail-address" pio.id "Pio shows the street name on the outside of his message without opening it. It says Kingfisher Way. He does not claim that reaching the join is the same as finding the person. He will keep the message until he meets them and decides to hand it over." "They discussed address." :after #("hear-choice") :pattern "ask ?thing about the message")
 (Beat "detail-paddock" "detail-paddock" oded.id "Oded says Long Paddock is the road he knows. Hana agrees that it joins Cross Piece, but the name is different from the one on Pio's message. Oded says he can remember his familiar turn and still check another name before giving someone directions." "They discussed paddock." :after #("hear-choice") :pattern "ask ?thing about long paddock")
 (Beat "detail-way" "detail-way" hana.id "Hana points to the Kingfisher Way join at Cross Piece. The group checked that name against Pio's message. She does not know the person's address farther along the road. Her arrow can show the checked join without claiming to guide Pio all the way to a door." "They discussed way." :after #("hear-choice") :pattern "ask ?thing about kingfisher way")
 (Beat "detail-crescent" "detail-crescent" pio.id "Pio says Hazel Crescent is another street joining Cross Piece. It is not the name on his message. Seeing three names makes him glad the group checked instead of calling every turn the same. Hana says the board need only show the way Pio has chosen for this trip." "They discussed crescent." :after #("hear-choice") :pattern "ask ?thing about hazel crescent")
 (Beat "detail-board" "detail-board" hana.id "Hana brought a small board to hold separate arrows. She can remove the Long Paddock arrow and leave the Kingfisher Way arrow if Pio wants a sign. If he chooses company, both go back into the box. The board stays at Cross Piece and does not become a street marker for the whole village." "They discussed board." :after #("hear-choice") :pattern "ask ?thing about the board")
 (Beat "detail-arrows" "detail-arrows" oded.id "Oded says the blue arrow shows the Long Paddock side and the green arrow shows the Kingfisher Way side after the checks. Hana asks him to name each one instead of relying on color alone. Oded points and names both, then asks Pio which way is on his message." "They discussed arrows." :after #("hear-choice") :pattern "ask ?thing about the arrows")
 (Beat "detail-walk" "detail-walk" pio.id "Pio says he would welcome company as far as the Kingfisher Way join. He can carry the message himself. After reaching the street he will find the person; the visitor does not need to take the message or claim it has been delivered. Hana can clear the arrows from the board." "They discussed walk." :after #("hear-choice") :pattern "ask ?thing about walking together")
 (Beat "detail-sign" "detail-sign" hana.id "Hana says a green arrow can remain at Cross Piece pointing to the checked Kingfisher Way join. Pio can test it by pointing before he walks. The note should name only the two streets whose connection the group checked. It should not invent a house number or a meeting time." "They discussed sign." :after #("hear-choice") :pattern "ask ?thing about leaving a sign")
 (Beat "detail-wrong" "detail-wrong" oded.id "Oded says he pointed to Long Paddock because he knew it. Pio thanks him for helping check rather than treating the first answer as final. Oded says the second name is different, and points to the Kingfisher Way side. Hana leaves the two arrows separate while they decide." "They discussed wrong." :after #("hear-choice") :pattern "ask ?thing about his first turn")
 (Beat "detail-message" "detail-message" pio.id "Pio says the message is his to carry. He has not asked anyone to open it or take it to the person. If he follows an arrow or walks with company, it remains in his hand. Reaching Kingfisher Way is a route step, not proof the message was received." "They discussed message." :after #("hear-choice") :pattern "ask ?thing who carries the message")
 (Beat "detail-check" "detail-check" hana.id "Hana says the group checked two joins from Cross Piece: one to Long Paddock and one to Kingfisher Way. The message names the second street. They have not checked an address beyond the join. Oded repeats the two street names and Pio confirms which he needs." "They discussed check." :after #("hear-choice") :pattern "ask ?thing what was checked")
 (Beat "detail-choice" "detail-choice" oded.id "Oded says the arrow plan leaves a public sign and Pio follows it alone; the walk plan puts both arrows away and gives Pio company to the join. Both use the same checked connection. Pio says he can choose which help he wants and will keep the message either way." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what changes")
 ) :rooms [cross.id paddock.id crescent.id way.id] :cast {pio.id cross.id hana.id cross.id oded.id cross.id}
 :props {box None green None blue None board None message None note None chalk None card None gift None}
 :local {gift (Entity "item" "Hana's joining note" #("joining note" "hana joining note") "Hana checked that Cross Piece joins Kingfisher Way. The note gives no farther address or delivery.") box (Entity "feature" "the arrow box" #("box") "A box for Hana's route arrows.") green (Entity "item" "the green arrow" #("green arrow") "An arrow for the checked Kingfisher Way side.") blue (Entity "item" "the blue arrow" #("blue arrow") "An arrow for the checked Long Paddock side.") board (Entity "feature" "the route board" #("board") "A small board on Cross Piece for the checked arrows.") message (Entity "item" "Pio's message" #("message") "A closed message naming Kingfisher Way.") note (Entity "item" "the checked route note" #("route note" "note") "Kingfisher Way joins Cross Piece; no farther address is given.") chalk (Entity "item" "the checked chalk mark" #("chalk mark") "A mark for the checked joining street.") card (Entity "item" "the route check card" #("check card") "A card for recording one checked connection.")}
 :fixtures [box green blue board message note chalk card] :open-holders {box "in" board "on"} :aliases {pio.id #("pio") hana.id #("hana") oded.id #("oded")}
 :answers {"how did pio go" result "which joins were checked" checked "where is pio" (fn [w] (at-item w pio.id)) "where is the green arrow" (fn [w] (at-item w green)) "where is the message" (fn [w] (at-item w message))} :village v))
(setv received-booklet "cross-aki-booklet" acknowledgement "cross-pio-booklet-reply")
(defn booklet-answer [w]
 (cond (= (.get w.positions received-booklet) hana.id) "Pio received the booklet on Cross Piece. Hana holds it there by agreement."
       (= (.get w.positions received-booklet) pio.id) "Pio received the booklet on Cross Piece. He has it wrapped in his hands."
       (= (.get w.positions received-booklet) "pack") "You have Huw's wrapped booklet for Pio."
       True "Pio has yet to receive a booklet here."))
(defclass BookletAtTheJoin [base]
 (setv import-views {#("hazelcross-lodge-loop-receiver" "lodge-receiver-booklet")
                     (ItemView received-booklet (Entity "item" "Huw's wrapped booklet" #("wrapped booklet" "booklet") wrapped-detail))}
       entities (| base.entities {acknowledgement (Entity "item" "Pio's booklet reply" #("booklet reply") reply-detail)})
       starting-positions (| base.starting-positions {acknowledgement None})
       answers (| base.answers {"who holds the wrapped booklet" booklet-answer})
       linked-outcomes {"story" {"finish-with-booklet" #("booklet-travels-with-pio" "Pio reaches the checked join carrying both things.")
                                 "finish-with-hana" #("hana-keeps-booklet" "Pio carries his message on while Hana holds the booklet.")}}
       beats (+ base.beats #(
        (Beat "receive-booklet" "receive-booklet" pio.id
         "Pio looks from his own message to the parcel you brought. ‘Huw's booklet,’ he says, remembering the agreement at the lodge. He takes the wrapped booklet in his other hand. Hana says she can see that he has both now."
         "Pio received Huw's wrapped booklet on Cross Piece." :after #("hear-choice") :carry #(received-booklet) :group "plan"
         :pattern "give the wrapped booklet to ?thing" :reveal #(#(received-booklet pio.id)))
        (Beat "reply-to-aki" "reply-to-aki" pio.id
         "Pio asks Hana to write while he holds the two things. ‘Pio received the wrapped booklet at Cross Piece. For Aki at the lodge,’ he says. Hana reads it back. Pio agrees and Hana gives you his reply."
         "Pio sent a reply for Aki with the visitor." :after #("receive-booklet") :pattern "ask ?thing for the booklet reply" :reveal #(#(acknowledgement "pack")))
        (Beat "walk-with-booklet" "walk-with-booklet" pio.id
         "Pio chooses to keep both things with him. Hana puts both arrows in their box and points to the checked Kingfisher Way join. Pio walks there, keeping the wrapped booklet and his own message in his hands."
         "Pio walked to Kingfisher Way with the wrapped booklet and his message." :after #("reply-to-aki") :group "booklet-choice"
         :pattern "walk on with the booklet with ?thing" :reveal #(#(green box) #(blue box) #(pio.id way.id)))
        (Beat "finish-with-booklet" "finish-with-booklet" pio.id
         "Pio reads the street name at the join. He has Huw's wrapped booklet in one hand and the message for Kingfisher Way in the other. He will find the person for his message next."
         "Pio reached Kingfisher Way carrying the booklet and his own message." :after #("walk-with-booklet") :pattern "finish carrying both with ?thing")
        (Beat "ask-hana-to-hold" "ask-hana-to-hold" hana.id
         "Pio asks Hana if she can hold the booklet until he comes back. ‘Yes. I'll wait at the board with it wrapped,’ she says. Hana puts both arrows away and holds out her hand. Pio still has the booklet."
         "Hana agreed to hold the booklet while Pio walks on." :after #("reply-to-aki") :group "booklet-choice"
         :pattern "ask ?thing to hold the booklet" :reveal #(#(green box) #(blue box)))
        (Beat "leave-booklet-with-hana" "leave-booklet-with-hana" pio.id
         "Pio hands the actual wrapped booklet to Hana, who accepts it. He keeps his own message and walks toward the checked Kingfisher Way join. Hana stays at Cross Piece beside the board."
         "Pio gave Hana the booklet and walked on with his own message." :after #("ask-hana-to-hold")
         :pattern "leave the booklet with hana with ?thing" :reveal #(#(received-booklet hana.id) #(pio.id way.id)))
        (Beat "finish-with-hana" "finish-with-hana" pio.id
         "Pio reads Kingfisher Way at the join. He remembers giving the booklet to Hana at Cross Piece and keeps the other message in his hand. He can go on to find the person who should read it."
         "Pio reached Kingfisher Way after giving Hana the booklet." :after #("leave-booklet-with-hana") :pattern "finish with hana holding the booklet with ?thing")))))
(setv story-type BookletAtTheJoin)
(setv walkthroughs {"arrow-end" #("ask pio about the way" "ask oded about the turns" "check long paddock with hana" "check kingfisher way with pio" "ask oded about the two plans" "choose the arrow with pio" "test the green arrow with hana" "follow the green arrow with pio") "walk-end" #("ask pio about the way" "ask oded about the turns" "check long paddock with hana" "check kingfisher way with pio" "ask oded about the two plans" "choose the walk with pio" "walk to kingfisher way with pio" "go to kingfisher way" "finish the walk with pio")})
(setv optional-walkthroughs {"arrow-end" #("ask pio about the way" "ask oded about the turns" "check long paddock with hana" "check kingfisher way with pio" "ask hana for the joining note" "ask oded about the two plans" "ask pio about the message" "ask oded about long paddock" "ask hana about kingfisher way" "ask pio about hazel crescent" "ask hana about the board" "ask oded about the arrows" "ask pio about walking together" "ask hana about leaving a sign" "ask oded about his first turn" "ask pio who carries the message" "ask hana what was checked" "ask oded what changes" "choose the arrow with pio" "trace the checked join with oded" "test the green arrow with hana" "follow the green arrow with pio")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
