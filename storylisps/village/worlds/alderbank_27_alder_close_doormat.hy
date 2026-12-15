"A garden seat tries a short ride."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "alderbank-27-alder-close-doormat")
      home (v.fact "alderbank-27-alder-close")
      street (v.fact "alder-close")
      lane (v.fact "wren-lane")
      morgan (v.fact "morgan-dill")
      ada (v.fact "ada-firth")
      morgan-pronouns (get morgan.fields "pronouns")
      ada-pronouns (get ada.fields "pronouns")
      street-access (street.attribute "access")
      home-access (get home.fields "access"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (not (mat.allowed? "shift" morgan.id)))
(assert (and (= home-access "family") (= street-access "open")))
(assert (and (= morgan-pronouns "they") (= ada-pronouns "she")))
(assert (in lane.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("alderbank-27-alder-close-doormat"
                     "alderbank-27-alder-close" "alder-close" "wren-lane"
                     "morgan-dill" "ada-firth")
      seat "seat-gift-frame"
      board "seat-gift-board"
      stand "seat-gift-low-stand"
      trestle "seat-gift-trestle"
      trolley "seat-gift-trolley"
      paving "seat-gift-paving")

(defn seat-place [w] (at-item w seat))
(defn board-place [w] (at-item w board))
(defn trolley-place [w] (at-item w trolley))
(defn ada-place [w] (at-item w ada.id))
(defn mat-place [w] (at-item w mat.id))

(defn prediction [w]
  (cond
    (in "try-ride" w.story)
      "You predicted that the seat would balance on the trolley. It tipped when the trolley started."
    (in "predict-ride" w.story)
      "You predicted that the seat would balance on the trolley. The test has not happened yet."
    True "You have not made a prediction about the trolley."))

(defn arrangement [w]
  (cond
    (in "assemble" w.story)
      "The board is back on the seat at Wren Lane."
    (in "send-trolley" w.story)
      "Morgan has taken the trolley to Wren Lane with the frame and board on it."
    (in "load-parts" w.story)
      "The frame and board are on the trolley as separate pieces."
    (in "remove-board" w.story)
      "The board is on the low stand; the frame is separate."
    (in "raise-seat" w.story)
      "The seat is on the trestle on Alder Close."
    (in "choose-parts" w.story)
      "Morgan has agreed to take the seat apart, but has not done it yet."
    (in "choose-visit" w.story)
      "Morgan has agreed to leave the seat together, but has not raised it yet."
    (in "recover-seat" w.story)
      "The seat is back on the low stand after the test."
    (in "try-ride" w.story)
      "The seat tipped during the test and is on the paving."
    (in "load-seat" w.story)
      "The whole seat is on the trolley, ready for the test."
    True "The whole seat is on the low stand."))

(setv story-type
 (connected-story
  "Morgan's Seat Takes a Turn"
  street.id
  "A wooden seat gives a loud clack on Alder Close. Morgan has caught one end just before it slides off a low stand. Ada reaches for the other end, then stops: it is a surprise for her. The seat is much too wide for Morgan to carry alone. A small trolley waits beside them, and Wren Lane is a short way along the street."
  "Try the trolley, then help Morgan and Ada find a way for Ada to enjoy the gift."
  {"visit-end" #("ada-visits-seat" "Ada stays by her gift on Alder Close, with the seat on the trestle.")
   "delivery-end" #("seat-reaches-ada" "The seat is together again on Wren Lane, beside Ada.")}
  #(
   (Beat "steady-seat" "steady-seat" morgan.id
    "You catch the end Morgan cannot reach. The wood is smooth under your palm, and the clack stops. Morgan lets out a breath and gives you a quick, shy smile. ‘Thank you. I thought the stand was wider.’ Ada circles the seat with her hands behind her back. ‘Is that really for me?’ she asks. Morgan nods, still holding their end."
    "You helped Morgan steady the gift."
    :pattern "steady ?thing before the lift")

   (Beat "hear-purpose" "hear-purpose" morgan.id
    "Morgan shows you the wide board that forms the top of the seat. ‘Ada wanted somewhere to sit after working in the garden. I made this for her, and I meant to bring it to Wren Lane.’ Ada runs a finger along the edge. ‘I'd like that very much. But I don't want you to carry it all the way on your own.’"
    "Morgan explained the gift and the intended delivery."
    :after #("steady-seat") :pattern "hear the gift plan from ?thing")

   (Beat "arrange-test" "arrange-test" ada.id
    "Ada pulls the little trolley close to the low stand. Its flat top is much shorter than the seat. ‘Let's try it here before anyone sets off,’ she says. Morgan looks from one end of the board to the other. You suggest laying the seat across the trolley while all three of you can watch it. Ada likes the idea and leaves the trolley beside the stand."
    "Ada agreed to a trolley test."
    :after #("hear-purpose") :pattern "arrange the trolley test with ?thing")

   (Beat "load-seat" "load-seat" morgan.id
    "You and Morgan lift the whole seat from the low stand and lay it across the trolley. Ada keeps the trolley still. The board stretches a long way beyond both sides, and the wood gives a small squeak. Morgan takes their hands away for a moment; the seat stays up. ‘That looks better than I expected,’ they say. Nothing has traveled yet."
    "You and Morgan set the whole seat on the trolley."
    :after #("arrange-test") :reveal #(#(seat trolley))
    :pattern "lift the seat with ?thing")

   (Beat "predict-ride" "predict-ride" ada.id
    "You tell Ada you think the seat will balance when the trolley starts. She looks at the long ends, then gives the trolley a tap as she thinks. ‘It might,’ she says. ‘Standing still isn't quite the same as moving.’ Morgan takes hold of the handle, waiting for you to be ready to watch. The seat remains across the trolley; your prediction has not moved it."
    "You predicted that the seat would balance in motion."
    :after #("load-seat") :pattern "predict a balanced ride to ?thing")

   (Beat "try-ride" "try-ride" morgan.id
    "Morgan rolls the trolley a short way. One end of the seat dips, the other rises, and the board knocks against the handle. ‘Oh!’ Morgan stops, but the seat slides off onto the paving with a wooden thump. You and Ada catch it before it can tip any farther. The board is still on the frame. Morgan looks at the small trolley and admits, ‘I was wrong about that.’"
    "The seat tipped off the trolley during the test."
    :after #("predict-ride") :reveal #(#(seat paving))
    :pattern "test the loaded trolley with ?thing")

   (Beat "recover-seat" "recover-seat" morgan.id
    "You lift one end while Morgan takes the other, and together you return the seat to the low stand. Ada checks the board with her fingertips. It has a fresh pale mark but is still attached. Morgan rubs the mark with a thumb. ‘The trolley can move,’ they say, ‘but that doesn't mean the whole seat will stay on it.’ Ada nods at the stand."
    "You and Morgan returned the seat to the low stand."
    :after #("try-ride") :reveal #(#(seat stand))
    :pattern "recover the seat with ?thing")

   (Beat "discuss-ways" "discuss-ways" morgan.id
    "Ada has an idea. ‘The seat doesn't have to come to my door today. I could come back here and sit on it.’ Morgan offers another: take off the board, stand the smaller frame on the trolley, and bring both pieces to Wren Lane. Ada goes ahead to Wren Lane to make room while you help Morgan decide. The seat stays on its stand."
    "Ada went ahead; Morgan offered two ways to use the gift."
    :after #("recover-seat") :reveal #(#(ada.id lane.id))
    :pattern "discuss the two ways with ?thing")

   (Beat "choose-visit" "choose-visit" morgan.id
    "You suggest leaving the seat together and asking Ada to come back to it. Morgan looks at the trestle beside the path. ‘We can set it there, where she can try it without bending so low.’ They like the thought of Ada seeing the whole thing at once. The seat remains on the low stand while Morgan clears a place for the trestle."
    "You chose to invite Ada back to the whole seat."
    :after #("discuss-ways") :group "seat-choice"
    :pattern "choose a visit with ?thing")

   (Beat "raise-seat" "raise-seat" morgan.id
    "You take one end of the seat again, and Morgan takes the other. This time you lift it only as far as the trestle and settle the frame squarely on top. Morgan presses each end in turn. The seat stays level. ‘I can finish the pale mark another day,’ they say. The board is still attached, and the low stand is empty."
    "You and Morgan raised the assembled seat onto the trestle."
    :after #("choose-visit") :reveal #(#(seat trestle))
    :pattern "raise the seat with ?thing")

   (Beat "invite-return" "invite-return" ada.id
    "You find Ada on Wren Lane and tell her that the whole seat is waiting on a trestle. She laughs. ‘So I'm the one who gets the walk!’ She leaves the space she was clearing and goes back along the lane toward Alder Close. ‘Come and see if it suits you,’ you call. Ada waves without turning. The seat has not traveled with her."
    "Ada returned to Alder Close to see the seat."
    :after #("raise-seat") :reveal #(#(ada.id street.id))
    :pattern "invite ?thing back to the seat")

   (Beat "visit-end" "visit-end" morgan.id
    "Back on Alder Close, Ada lowers herself onto the seat. Morgan holds their breath until she moves up and down a little on the board. ‘Room for my hat and me,’ she says. Morgan's quick smile comes back. Ada rests her hands on the smooth wood and looks down the street. The gift is still on the trestle, and she is happy to sit with it there."
    "Ada tried the assembled seat on Alder Close."
    :after #("invite-return") :pattern "share the waiting seat with ?thing")

   (Beat "choose-parts" "choose-parts" morgan.id
    "You suggest taking the seat apart for the short journey. Morgan studies the board and its two wooden pegs. ‘Yes. The frame can stand on the trolley if the board comes off, and the board can go beside it.’ They look pleased at the chance to bring the gift to Ada after all. Neither piece has moved yet."
    "You chose to carry the seat in separate pieces."
    :after #("discuss-ways") :group "seat-choice"
    :pattern "choose the separate pieces with ?thing")

   (Beat "remove-board" "remove-board" morgan.id
    "Morgan loosens the two pegs while you hold the board. When they nod, you lift it clear and lay it on the empty end of the low stand. The frame stays where it is. Morgan slips the pegs into their deep pocket. ‘I made it so I could take the top off,’ they say, ‘but I hadn't thought about using that for the journey.’"
    "You and Morgan separated the board from the frame."
    :after #("choose-parts") :reveal #(#(board stand))
    :pattern "free the board with ?thing")

   (Beat "load-parts" "load-parts" morgan.id
    "You help Morgan stand the frame lengthwise on the trolley. The board goes beside it, its long edge resting against the frame. Morgan keeps a hand on each piece while you move the handle a little. Neither piece slides. ‘That is a much smaller load across the trolley,’ they say. The low stand is empty, and the two parts are ready to travel."
    "You and Morgan loaded the separate pieces onto the trolley."
    :after #("remove-board") :reveal #(#(seat trolley) #(board trolley))
    :pattern "load the separate pieces with ?thing")

   (Beat "send-trolley" "send-trolley" morgan.id
    "Morgan takes the handle and walks the trolley toward Wren Lane, keeping the frame and board together with one hand. This time the narrow load stays on top as the wheels turn. At the corner they glance back and lift a hand to you. The trolley, its two pieces, and Morgan continue into Wren Lane. You can follow them along the road."
    "Morgan took the trolley and both pieces to Wren Lane."
    :after #("load-parts") :reveal #(#(trolley lane.id) #(morgan.id lane.id))
    :pattern "send the trolley onward with ?thing")

   (Beat "assemble" "assemble" morgan.id
    "On Wren Lane, you help Morgan lower the frame from the trolley onto the paving. Ada holds the board while Morgan finds the pegs in their pocket. The board settles onto the frame with a soft wooden click; Morgan pushes the pegs home. Ada presses the top and grins. ‘That's the seat I saw on the stand, not a smaller one after all.’"
    "You and Morgan put the seat together on Wren Lane."
    :after #("send-trolley") :reveal #(#(seat lane.id) #(board seat))
    :pattern "assemble the gift with ?thing")

   (Beat "delivery-end" "delivery-end" ada.id
    "Ada sits down and lets out a long, pleased breath. ‘Now I can watch for you coming along the lane,’ she tells Morgan. They touch the pale mark left by the trolley test and raise their shoulders. ‘That can stay until I have my tools.’ The trolley stands empty nearby. Ada pats the board beside her, making room for a second person."
    "Ada received and tried the assembled seat on Wren Lane."
    :after #("assemble") :pattern "enjoy the delivered seat with ?thing")

   (Beat "mat-memory" "mat-memory" morgan.id
    "Morgan remembers coming out of 27 Alder Close with the seat. ‘I wiped my boots on the cream coir mat before I went back for the board,’ they say. ‘It's a plain oval, and it stays on the floor at home.’ They hold up a dusty boot now and smile. The mat is not here on the street and has not been used for the trolley."
    "Morgan recalled the doormat at home."
    :after #("steady-seat") :pattern "ask ?thing about the doormat")

   (Beat "ada-wish" "ada-wish" ada.id
    "Ada tells you why she wanted a seat. ‘After I have been bending over plants, I like to sit and see what I've done. A little room for my hat would be good too.’ She runs a hand through her short hair and laughs. ‘I didn't ask Morgan to make me one. That's why I nearly reached for it before I knew it was mine.’"
    "Ada described the seat she hoped for."
    :after #("hear-purpose") :pattern "hear the garden wish from ?thing")

   (Beat "board-detail" "board-detail" morgan.id
    "Morgan describes the two pegs that hold the board to the frame. ‘They fit through here,’ they say, showing you with two fingers. ‘I wanted to be able to take the board off when it needs work.’ Their voice is low, but their hands are quick. ‘A joint can make a job easier without making the whole thing any smaller while it's together.’"
    "Morgan explained the removable board."
    :after #("hear-purpose") :pattern "hear about the pegs from ?thing")
  )
  :rooms [street.id lane.id home.id]
  :closed [home.id]
  :cast {morgan.id street.id ada.id street.id}
  :props {mat.id home.id
          seat stand board seat stand street.id trestle street.id
          trolley street.id paving street.id}
  :local {
    seat (Entity "feature" "garden seat" #("seat" "frame")
          "A wide wooden garden seat with a removable top board.")
    board (Entity "feature" "seat board" #("board")
           "A smooth, wide board held to the frame by two wooden pegs.")
    stand (Entity "feature" "low stand" #("stand")
           "A low stand beside the public path.")
    trestle (Entity "feature" "wooden trestle" #("trestle")
             "A wooden trestle with room for the garden seat.")
    trolley (Entity "feature" "small trolley" #("trolley")
             "A small trolley with wheels, a short flat top and a handle.")
    paving (Entity "feature" "clear paving" #("paving")
            "A clear patch of paving beside the low stand.")}
  :fixtures [mat.id seat board stand trestle trolley paving]
  :open-holders {seat "on" stand "on" trestle "on" trolley "on" paving "on"}
  :aliases {morgan.id #("morgan") ada.id #("ada") mat.id #("doormat" "mat")}
  :answers {"where is the seat" seat-place
            "where is the board" board-place
            "where is the trolley" trolley-place
            "where is ada" ada-place
            "where is the doormat" mat-place
            "what did i predict" prediction
            "what is the arrangement" arrangement}
  :village v))

(setv common
 #("steady morgan before the lift"
   "hear the gift plan from morgan"
   "arrange the trolley test with ada"
   "where is the seat"
   "lift the seat with morgan"
   "where is the seat"
   "what did i predict"
   "predict a balanced ride to ada"
   "what did i predict"
   "where is the seat"
   "test the loaded trolley with morgan"
   "where is the seat"
   "what did i predict"
   "recover the seat with morgan"
   "where is the seat"
   "discuss the two ways with morgan"))

(setv walkthroughs
 {"visit-end"
  (+ common
   #("what is the arrangement"
     "where is the seat"
     "choose a visit with morgan"
     "where is the seat"
     "raise the seat with morgan"
     "where is the seat"
     "go to wren lane"
     "where is ada"
     "invite ada back to the seat"
     "where is ada"
     "go to alder close"
     "share the waiting seat with morgan"))
  "delivery-end"
  (+ common
   #("what is the arrangement"
     "where is the board"
     "choose the separate pieces with morgan"
     "where is the board"
     "free the board with morgan"
     "where is the board"
     "where is the seat"
     "load the separate pieces with morgan"
     "where is the seat"
     "where is the board"
     "where is the trolley"
     "send the trolley onward with morgan"
     "where is the trolley"
     "go to wren lane"
     "where is the seat"
     "where is the board"
     "assemble the gift with morgan"
     "where is the seat"
     "where is the board"
     "enjoy the delivered seat with ada"))})

(setv optional-walkthroughs
 {"visit-end"
  (+ #("steady morgan before the lift"
       "ask morgan about the doormat"
       "where is the doormat"
       "hear the gift plan from morgan"
       "hear the garden wish from ada"
       "hear about the pegs from morgan")
     #("arrange the trolley test with ada"
       "lift the seat with morgan"
       "predict a balanced ride to ada"
       "test the loaded trolley with morgan"
       "recover the seat with morgan"
       "discuss the two ways with morgan"
       "choose a visit with morgan"
       "raise the seat with morgan"
       "go to wren lane"
       "invite ada back to the seat"
       "go to alder close"
       "share the waiting seat with morgan"))
  "delivery-end"
  (+ #("steady morgan before the lift"
       "hear the gift plan from morgan"
       "arrange the trolley test with ada"
       "lift the seat with morgan"
       "predict a balanced ride to ada"
       "test the loaded trolley with morgan"
       "recover the seat with morgan"
       "ask morgan about the doormat"
       "hear about the pegs from morgan"
       "discuss the two ways with morgan"
       "choose the separate pieces with morgan"
       "free the board with morgan"
       "load the separate pieces with morgan"
       "send the trolley onward with morgan"
       "go to wren lane"
       "hear the garden wish from ada"
       "assemble the gift with morgan"
       "enjoy the delivered seat with ada")
     #())})
