"A small boat finds two endings outside Red Sill Grocer."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "red-sill-grocer-step-dispenser-grip-mat")
      dispenser (v.fact "red-sill-grocer-step-dispenser")
      shop (v.fact "red-sill-grocer")
      street (v.fact "acorn-row")
      road (v.fact "red-sill")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      shelf "sill-boat-keeper-shelf"
      counter "sill-boat-counter"
      board "sill-boat-board"
      ground "sill-boat-landing"
      boat "sill-boat-paper-boat"
      lane "sill-boat-lane")

(assert (and (= (mat.one "owner") shop.id)
             (= (mat.one "kept-at") dispenser.id)))
(assert (and (= (mat.attribute "base") "rubber")
             (= (get mat.fields "slot") "shelf")
             (mat.allowed? "shift" moss.id)))
(assert (and (= (get dispenser.fields "setting") "outside")
             (= (dispenser.one "street") street.id)))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (in moss.id (rin.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("red-sill-grocer-step-dispenser-grip-mat"
                     "red-sill-grocer-step-dispenser"
                     "red-sill-grocer"
                     "acorn-row"
                     "moss-dan"
                     "rin-dan"
                     "red-sill"))

(defn mat-place [w] (at-item w mat.id))
(defn boat-place [w] (at-item w boat))

(defn prediction [w]
  (cond
    (in "slide" w.story)
      "You guessed the boat would stay on the board. It slid off when Rin raised one end."
    (in "predict" w.story)
      "You guessed the boat would stay on the board. Rin hasn't raised the end yet."
    True
      "You haven't made a guess about the boat yet."))

(defn ending-state [w]
  (cond
    (in "dock-end" w.story)
      "Rin's captain reaches a blue island and stays there. The boat is on the mat."
    (in "sail-end" w.story)
      "Rin's captain sails down to the stone landing. The boat is on the landing."
    (in "seat-boat" w.story)
      "The captain has reached the blue mat, but Rin hasn't told the last part yet."
    (in "launch-boat" w.story)
      "The boat has reached the landing, but Rin hasn't told the last part yet."
    (in "choose-dock" w.story)
      "You chose an island ending. The boat hasn't reached the mat yet."
    (in "choose-sail" w.story)
      "You chose an ending with a boat trip. The boat hasn't reached the landing yet."
    True
      "Rin hasn't been given an ending yet."))

(defn mat-plan [w]
  (cond
    (in "shift-mat" w.story)
      "Moss shifted the mat from its shelf to the counter for the island ending."
    (in "offer" w.story)
      "Moss offered to shift the mat if you choose the island. It is still on its shelf."
    True
      "Moss hasn't offered to shift the mat for the story."))

(defn first-slide [w]
  (cond
    (in "recover" w.story)
      "The boat slid onto the landing; afterward you set it back on the board."
    (in "slide" w.story)
      "The boat slid off the board and landed on the stone."
    (in "predict" w.story)
      "Rin is ready to raise the board, but hasn't done it yet."
    True
      "Rin hasn't tried the raised board yet."))

(setv story-type
  (connected-story
    "Rin and the Captain's Blue Island"
    street.id
    "A paper boat slides quickly out from under Rin's hand and catches on their sleeve. ‘The captain got away!’ they shout. Moss catches the other end of the paper before it falls. Outside the Step Dispenser on Acorn Row, a little board rests on the counter. Rin wants a story with a captain; Moss wants to find out whether the captain can stay aboard."
    "Help Rin tell the captain's story, make a guess, and give the captain an ending."
    {"dock-end" #("blue-island" "The captain's paper boat rests on the blue island.")
     "sail-end" #("stone-landing" "The captain's paper boat rests at the stone landing.")}
    #((Beat "begin" "begin-captain" moss.id
       "Moss gives Rin the paper boat and puts on a very low voice. ‘Captain,’ they say, ‘your ship has no water.’ Rin answers for the captain: ‘Then bring me a hill.’ Moss looks at the little board on the counter. ‘A hill may be easier to find.’ Rin holds the boat close, waiting for you to help set the scene."
       "Moss began a story about a captain who wants a hill."
       :pattern "listen to ?thing begin")
      (Beat "set-boat" "set-captain" rin.id
       "Rin holds out the boat. You set it on the flat board, with its pointed end facing the street. The paper makes a dry little sound against the wood. ‘There,’ says Rin. ‘Captain is ready for the hill.’ Moss keeps a hand near the board, not touching the boat. The blue mat remains high on the keeper's shelf."
       "You set Rin's boat on the flat board."
       :after #("begin") :reveal #(#(boat board))
       :pattern "set the boat with ?thing")
      (Beat "predict" "predict-captain" rin.id
       "Rin puts a finger at one end of the board. ‘Will Captain stay?’ they ask. You guess the boat will stay where it is when that end goes up. Rin nods as if this is a very important answer. Moss says nothing, but their quick smile gives away how much they want to see what happens."
       "You predicted that the boat would stay on the raised board."
       :after #("set-boat") :pattern "guess the boat will stay with ?thing")
      (Beat "slide" "slide-captain" rin.id
       "Rin raises the end of the board. The boat slides down, slips off the counter and lands on the stone. ‘Captain has found the sea!’ Rin calls. Moss looks at the dry landing and says, ‘That is a very hard sea.’ Your guess was wrong: the boat didn't stay. Rin lowers the board again and looks at the boat."
       "Rin raised the board and the boat slid to the landing."
       :after #("predict") :reveal #(#(boat ground))
       :pattern "raise the board with ?thing")
      (Beat "recover" "recover-captain" rin.id
       "You pick the paper boat up from the stone and set it back on the flat board. One point is bent, but the boat still stands. Rin gives the point a gentle touch. ‘Captain says the sea was a mistake.’ Moss answers in the captain's low voice, ‘A very good mistake, if you like stones for breakfast.’ Rin laughs."
       "You returned the fallen boat to the board."
       :after #("slide") :reveal #(#(boat board))
       :pattern "return the boat with ?thing")
      (Beat "landing" "study-landing" moss.id
       "Moss crouches beside the landing and points to the edge of the counter. ‘The boat went all the way off here. I thought it might stop halfway down the board.’ They look up at Rin. ‘You made a better hill than I expected.’ Rin grins and makes a little falling sound, then stops to listen for your idea."
       "Moss noticed that the boat went farther than they expected."
       :after #("recover") :pattern "study the landing with ?thing")
      (Beat "invite" "invite-ending" rin.id
       "Rin taps the board beside the boat. ‘Captain needs an ending. Not just a fall.’ They want to hear the captain speak again, but can't decide where the boat should go. Moss points toward the blue mat on the high shelf, then toward the bare board. ‘An island, perhaps. Or another trip down the hill.’ Rin turns to you."
       "Rin invited you to choose an ending for the captain."
       :after #("landing") :pattern "offer an ending to ?thing")
      (Beat "offer" "offer-mat" moss.id
       "Moss looks at the small blue mat on the keeper's shelf. ‘I can shift it to the counter if you want an island,’ they say. ‘It belongs to the grocer, so I'll handle it.’ Rin holds a finger over the boat like a captain's hat. Moss leaves the mat where it is while you decide. The boat remains on the board."
       "Moss offered to shift the grocer's mat for an island."
       :after #("invite") :pattern "ask ?thing about the blue island")
      (Beat "choose-dock" "choose-island" rin.id
       "‘An island,’ you tell Rin. Their captain gives a loud little shout. ‘I shall be king of the blue!’ Moss gives them a curious look. ‘Will the island agree?’ Rin considers this. ‘The island can be king too.’ Nobody moves the boat or the mat yet; Moss waits for you to ask for the mat, and Rin watches the captain."
       "You chose an island ending; neither prop moved."
       :after #("offer") :group "ending-choice"
       :pattern "choose an island with ?thing")
      (Beat "shift-mat" "shift-island" moss.id
       "At your request, Moss reaches the high shelf and shifts the little blue mat onto the counter beside the board. Its plain rubber face looks dark against the wood. They press one round edge flat, then move their hand away. ‘A whole island, and no boat on it yet,’ they say. Rin salutes the captain with a very small gesture."
       "Moss shifted the mat from its shelf onto the counter."
       :after #("choose-dock") :reveal #(#(mat.id counter))
       :pattern "ask ?thing to shift the mat")
      (Beat "seat-boat" "seat-captain" rin.id
       "You lift the paper boat from the board and set it on the blue mat. It stays there, its bent point aimed at Rin. They lean close and say, ‘Captain has found a soft sea that doesn't move.’ Moss taps the counter beside the mat. ‘Perhaps that's why it is called an island.’ Rin gives the captain time to think."
       "You set the boat on the mat."
       :after #("shift-mat") :reveal #(#(boat mat.id))
       :pattern "land the boat with ?thing")
      (Beat "dock-end" "finish-island" rin.id
       "Rin speaks for the captain. ‘Island, will you be king with me?’ In a deeper voice they answer, ‘Only if you stop eating my stones.’ Moss bends over and laughs. ‘A sensible island.’ The paper boat stays on the blue mat while Rin gives the two kings a big wave. Moss keeps the board flat beside them."
       "Rin gave the captain and the island their ending."
       :after #("seat-boat") :pattern "hear the island ending from ?thing")
      (Beat "choose-sail" "choose-voyage" rin.id
       "‘Another trip,’ you tell Rin. Their captain calls, ‘I know the way now!’ Moss says the captain may be surprised by the same hill twice. Rin shakes their head. ‘Not surprised. Ready.’ The boat stays on the board while you choose where to line it up. The blue mat stays on the keeper's shelf."
       "You chose an ending with a boat trip; neither prop moved."
       :after #("offer") :group "ending-choice"
       :pattern "choose a voyage with ?thing")
      (Beat "line-boat" "line-captain" rin.id
       "You move the boat to the marked end of the board, well away from the edge where it fell. Rin presses the bent paper point straight. ‘Captain has a longer way to go this time.’ Moss steadies the board with one hand. The little boat stands in its lane, ready for Rin to lift the other end."
       "You lined the boat up at the end of the board."
       :after #("choose-sail") :reveal #(#(boat lane))
       :pattern "line the boat up with ?thing")
      (Beat "launch-boat" "launch-captain" rin.id
       "Rin lifts the board again. This time you both watch the boat travel down its full length. It slides off and comes to rest on the stone landing, a little way from the counter. ‘Land ahead!’ calls Rin. Moss makes a low sound like a very small bell. The mat has not left the high shelf."
       "Rin sent the boat down the board to the landing."
       :after #("line-boat") :reveal #(#(boat ground))
       :pattern "launch the boat with ?thing")
      (Beat "sail-end" "finish-voyage" rin.id
       "Rin crouches beside the boat and speaks for the captain. ‘I have sailed the whole sea, and I have brought back one stone.’ Moss asks, ‘Where is it?’ Rin points to the landing. ‘Under my ship. It was too big to carry.’ Moss gives the captain a very proper bow. The boat stays on the stone."
       "Rin gave the captain's trip its ending."
       :after #("launch-boat") :pattern "hear the voyage ending from ?thing")
      (Beat "captain-voice" "question-captain" rin.id
       "Rin explains that the captain's voice is usually loud, except when asking for breakfast. Then it becomes very small. They try both voices for you: ‘Bring me a hill!’ and ‘Please, one stone.’ Moss puts a hand over their mouth, but their shoulders move. Rin looks pleased to have made Moss laugh without moving the boat."
       "Rin showed you two of the captain's voices."
       :after #("begin") :pattern "ask ?thing about the captain")
      (Beat "paper-point" "question-paper" rin.id
       "Rin shows you how the paper was folded into a boat, tracing the two sides in the air. ‘The point was straight before the sea,’ they say. They don't try to make it perfect again. Moss says a captain with a bent ship can still have a fine story. Rin agrees, particularly if the ship can find breakfast."
       "Rin recalled how the paper point was bent."
       :after #("recover") :pattern "ask ?thing about the paper point")
      (Beat "moss-guess" "question-surprise" moss.id
       "Moss admits that they expected the boat to stop somewhere on the board. ‘I didn't say so before Rin lifted it. I wanted to see it first.’ They make a short sliding sound and open their hand at the end. ‘I was wrong too.’ Rin says being wrong was useful because it gave the captain a sea."
       "Moss described what they had expected about the first slide, though they had been mistaken."
       :after #("slide") :pattern "ask ?thing about the surprise")
      (Beat "mat-detail" "question-rubber" moss.id
       "Moss describes the little mat: blue, plain and oval, with a rubber base and a round edge. ‘It's made for grip,’ they say. ‘I thought it might make a good island for a paper captain.’ Rin asks whether an island can have a captain too. Moss says that in this story, Rin gets to decide."
       "Moss described the mat and their island idea."
       :after #("offer") :pattern "ask ?thing about the rubber")
      (Beat "story-wish" "question-ending" rin.id
       "Rin says the captain should have someone to talk to at the end. ‘Even if it's only a stone. Stones are good at listening.’ Moss asks whether a stone ever answers. Rin puts on the lowest voice they can manage and says, ‘No.’ Then they laugh and say a stone in a story can do as it likes."
       "Rin wanted the captain to have someone to talk to."
       :after #("invite") :pattern "ask ?thing what the captain wants"))
    :rooms [street.id road.id]
    :cast {moss.id street.id rin.id street.id}
    :props {mat.id shelf shelf street.id counter street.id board counter
            ground street.id boat rin.id lane board}
    :local {shelf (Entity "feature" "the keeper shelf" #("keeper shelf" "shelf")
                    "A high shelf at the outside dispenser.")
            counter (Entity "feature" "the dispenser counter" #("counter")
                      "The outside counter has room for a little board.")
            board (Entity "feature" "the little board" #("board")
                    "A small board that can be raised at one end.")
            ground (Entity "feature" "the stone landing" #("landing" "stone landing")
                     "The stone below the edge of the counter.")
            boat (Entity "feature" "the paper boat" #("boat" "paper boat")
                   "A little folded paper boat.")
            lane (Entity "feature" "the boat lane" #("lane" "boat lane")
                   "A starting place at one end of the board.")}
    :fixtures [mat.id shelf counter board ground boat lane]
    :open-holders {shelf "on" counter "on" board "on" ground "on"
                   lane "on" mat.id "on"}
    :aliases {moss.id #("moss") rin.id #("rin") mat.id #("mat" "grip mat")}
    :answers {"where is the grip mat" mat-place
              "where is the boat" boat-place
              "what did i predict" prediction
              "what happened on the first slide" first-slide
              "what did moss offer" mat-plan
              "how does the story end" ending-state}
    :village v))

(setv common
  #("listen to moss begin"
    "where is the boat"
    "set the boat with rin"
    "where is the boat"
    "guess the boat will stay with rin"
    "what did i predict"
    "where is the boat"
    "raise the board with rin"
    "where is the boat"
    "what did i predict"
    "what happened on the first slide"
    "return the boat with rin"
    "where is the boat"
    "study the landing with moss"
    "offer an ending to rin"
    "ask moss about the blue island"
    "what did moss offer"))

(setv island
  #("choose an island with rin"
    "how does the story end"
    "where is the grip mat"
    "ask moss to shift the mat"
    "where is the grip mat"
    "what did moss offer"
    "where is the boat"
    "land the boat with rin"
    "where is the boat"
    "how does the story end"
    "hear the island ending from rin"))

(setv voyage
  #("choose a voyage with rin"
    "how does the story end"
    "where is the boat"
    "line the boat up with rin"
    "where is the boat"
    "launch the boat with rin"
    "where is the boat"
    "where is the grip mat"
    "how does the story end"
    "hear the voyage ending from rin"))

(setv walkthroughs
  {"dock-end" (+ common island)
   "sail-end" (+ common voyage)})

(setv optional-walkthroughs
  {"dock-end"
   (+ common
      #("ask rin about the captain"
        "ask rin about the paper point"
        "ask moss about the surprise"
        "ask moss about the rubber"
        "ask rin what the captain wants")
      island)
   "sail-end"
   (+ common
      #("ask rin about the captain"
        "ask rin about the paper point"
        "ask moss about the surprise"
        "ask moss about the rubber"
        "ask rin what the captain wants")
      voyage)})
