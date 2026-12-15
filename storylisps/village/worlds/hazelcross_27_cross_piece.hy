"A paper crown makes trouble outside 27 Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "hazelcross-27-cross-piece")
      road (v.fact "cross-piece")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      cafe (v.fact "cross-piece-cafe")
      board "crown-tale-board"
      face "crown-tale-face"
      crown "crown-tale-crown"
      boat "crown-tale-boat"
      stone "crown-tale-stone"
      ribbon "crown-tale-ribbon")

(assert (= (get home.fields "access") "family"))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)))
(assert (and (in deniz.id (home.targets "residents"))
             (in oded.id (home.targets "residents"))))
(assert (cafe.allowed? "manage" deniz.id))

(setv entry-room road.id
      anchor-facts #("hazelcross-27-cross-piece" "cross-piece"
                     "deniz-lowe" "oded-lowe" "cross-piece-cafe"))

(defn crown-place [w]
  (at-item w crown))

(defn face-place [w]
  (if (= (.get w.positions crown) board)
    "The paper king is on the board, covered by the crown."
    "The paper king is visible on the board."))

(defn tale-state [w]
  (cond
    (in "boat-end" w.story)
      "The king sailed away in his crown and left his shoes behind."
    (in "stone-end" w.story)
      "The king stayed on the stone and gave his crown to the wind."
    (in "boat-tale" w.story)
      "The king has finished climbing into the boat; Oded has not finished his story."
    (in "stone-tale" w.story)
      "The king has finished climbing onto the stone; Oded has not finished his story."
    (in "choose-boat" w.story)
      "Oded is ready to send the king by boat, but the crown still needs to move."
    (in "choose-stone" w.story)
      "Oded is ready to keep the king on the stone, but the crown still needs to move."
    (in "begin-tale" w.story)
      "A king with very large shoes has lost his crown. Oded has not finished his story."
    True
      "Oded has not started the story of the king yet."))

(defn joke-state [w]
  (if (in "greet-crown" w.story)
    "Oded made the crown talk. Deniz heard him and played along."
    "A paper crown has just told you that your boot is the mayor."))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn deniz-wish [w]
  (if (in "find-face" w.story)
    "Deniz wants the paper king to be visible and would like to hear Oded's ending."
    "Deniz wants to find out who left the paper crown on the pavement."))

(setv story-type
 (connected-story
  "Oded and the Crown That Spoke"
  road.id
  "‘Your boot is the mayor!’ says a small voice. A paper crown lies on the pavement outside 27 Cross Piece. Oded stands a little way off, trying not to laugh; Deniz is beside him, looking from the crown to your boot. There is a flat board with a paper face on it, a folded paper boat, a stone and a red ribbon nearby. The house door is shut."
  "Help Oded tell his story, and move the crown to give its king an ending."
  {"boat-end" #("king-by-boat" "The crown rests in the paper boat, and the king has sailed away in Oded's story.")
   "stone-end" #("king-on-stone" "The crown rests on the stone, and the king has stayed to listen to the wind.")}
  #(
   (Beat "greet-crown" "greet-crown" oded.id
    "Oded puts a hand over his mouth, but the small voice comes again. ‘Mayor Boot, where is your other foot?’ Deniz bends close to the crown. ‘A very good question,’ they say. Oded's shoulders shake. He admits that he made the voice and hoped you would answer the crown. ‘It works best if the mayor treats the question as very important,’ he says."
    "Oded admitted that he made the crown speak."
    :pattern "answer the crown with ?thing")

   (Beat "mistake-hat" "mistake-hat" deniz.id
    "A breeze lifts an edge of the crown. Deniz thinks it might be a little paper hat someone has lost, and sets it on the flat board to keep it from blowing away. ‘There. The owner can see it.’ Oded opens his mouth, then shuts it. The crown now covers the paper face on the board. Deniz has not noticed what is underneath."
    "Deniz put the crown on the board, covering the paper face."
    :after #("greet-crown") :reveal #(#(crown board))
    :pattern "ask ?thing to save the hat")

   (Beat "find-face" "find-face" oded.id
    "Oded points at the edge of a paper ear showing under the crown. ‘That's my king. Now he can't see!’ Deniz crouches and spots the ear. ‘Oh. I thought the crown was a lost hat. I put it right over his face.’ Oded tries the voice of a king who can't see: ‘Where has everybody gone?’ Deniz laughs, but leaves the crown where it is for the moment."
    "Oded showed Deniz that the crown covers his paper king."
    :after #("mistake-hat")
    :pattern "show the hidden ear to ?thing")

   (Beat "begin-tale" "begin-tale" oded.id
    "Oded sits beside the board and begins in a very quiet voice. ‘There was a king whose shoes were so big that he arrived after his own feet. One morning his crown fell over his eyes. He called for breakfast, but he was speaking to a chair.’ Deniz gives the chair a deep voice: ‘I am not toast.’ Oded nearly loses his place as he laughs."
    "Oded began a story about a king with very large shoes."
    :after #("find-face")
    :pattern "invite ?thing to begin the story")

   (Beat "hear-trouble" "hear-trouble" deniz.id
    "‘The king needs to get his crown off his face,’ Deniz says. ‘But where should it go?’ Oded points to the folded boat and then to the flat stone. In his story the king can travel in the boat, or stay on the stone and listen to the wind. Deniz wants to hear which way you would send him. Neither of them moves the crown."
    "Deniz asked where the crown should go."
    :after #("begin-tale")
    :pattern "consider the kings trouble with ?thing")

   (Beat "offer-ending" "offer-ending" oded.id
    "Oded gives you a nod without a smile. ‘You can move the crown when you've chosen. Then I can see what happens to the king.’ He points out the little space inside the boat and the flat top of the stone. ‘They're both part of the story. The crown is the king until he gets where he's going.’ Deniz settles beside him to listen."
    "Oded invited the visitor to move the crown after choosing."
    :after #("hear-trouble")
    :pattern "accept the story game from ?thing")

   (Beat "choose-boat" "choose-boat" oded.id
    "‘The boat,’ you tell Oded. He holds his hands out as if he is steering and makes a soft splash. ‘Then the king will need to sail without looking at his feet.’ Deniz asks what the boat is made of. ‘Paper,’ Oded says, ‘and a great deal of heart.’ The crown still covers the face; your choice has not moved it."
    "The visitor chose the boat; the crown is still on the board."
    :after #("offer-ending") :group "crown-destination"
    :pattern "choose the boat with ?thing")

   (Beat "sail-crown" "sail-crown" crown
    "You lift the paper crown off the board and set it inside the folded boat. The paper king's face appears again: two round eyes and a very wide mouth. Oded makes the boat's first little splash with his voice. Deniz points at the face. ‘He looks surprised to be able to see.’ The crown stays in the boat, with its points above the sides."
    "The visitor moved the crown from the board into the boat."
    :after #("choose-boat") :reveal #(#(crown boat))
    :pattern "place ?thing in the boat")

   (Beat "boat-tale" "boat-tale" oded.id
    "‘The king got into his boat,’ Oded says, watching the crown. ‘His shoes had to walk along the bank, because they wouldn't fit.’ He taps two fingers on the pavement. ‘Left shoe, right shoe, left shoe, right shoe.’ Deniz asks whether the shoes can swim. ‘Only when nobody is looking,’ Oded says, and quickly covers their eyes with his hand."
    "Oded sent the king off in the boat while his shoes walked beside it."
    :after #("sail-crown")
    :pattern "follow the boat with ?thing")

   (Beat "boat-voice" "boat-voice" deniz.id
    "Deniz gives the left shoe a voice. ‘Wait for me! I've got a stone in my toe!’ Oded gives the right shoe an even smaller voice. ‘That's not a stone. That's breakfast.’ They both look at the real stone, and Oded shakes his head. ‘Not that one. A story stone.’ The crown remains in the boat while they decide what the king will do next."
    "Deniz and Oded gave the king's shoes voices."
    :after #("boat-tale")
    :pattern "give a shoe a voice with ?thing")

   (Beat "boat-end" "boat-end" oded.id
    "Oded leans close to the boat. ‘The king sailed all the way to breakfast. His shoes came too late, so he ate their toast.’ Deniz makes a sound of great surprise on behalf of both shoes. Oded gives you a bow. ‘That was the boat ending.’ He leaves the crown in the boat, and the uncovered paper face smiles up from the board."
    "Oded finished the boat story with the crown in the boat."
    :after #("boat-voice")
    :pattern "finish the sailing story with ?thing")

   (Beat "choose-stone" "choose-stone" oded.id
    "‘The stone,’ you tell Oded. He draws himself up very straight. ‘Then the king will need a throne. A small one, because he isn't very large.’ Deniz touches the pavement beside the stone and says it looks like a good place to sit and listen. The crown still covers the face; nobody has moved it merely by choosing."
    "The visitor chose the stone; the crown is still on the board."
    :after #("offer-ending") :group "crown-destination"
    :pattern "choose the stone with ?thing")

   (Beat "seat-crown" "seat-crown" crown
    "You lift the paper crown off the board and set it on the flat stone. The paper king's face appears again: two round eyes and a very wide mouth. Oded gives the crown a little bow. ‘Your seat, sir.’ Deniz looks at the face and smiles. ‘He can see his throne now.’ The crown stays on the stone, open to the sky."
    "The visitor moved the crown from the board onto the stone."
    :after #("choose-stone") :reveal #(#(crown stone))
    :pattern "set ?thing on the stone")

   (Beat "stone-tale" "stone-tale" oded.id
    "‘The king got onto his stone,’ Oded says, watching the crown. ‘The wind asked to try on his crown. The king said yes, but only if the wind would sit still.’ Deniz holds their breath and sits very still. Oded waits a moment, then makes a long, soft blowing sound. ‘The wind wasn't very good at sitting,’ he says."
    "Oded gave the wind a chance to try the king's crown."
    :after #("seat-crown")
    :pattern "listen for the wind with ?thing")

   (Beat "stone-voice" "stone-voice" deniz.id
    "Deniz speaks as the wind. ‘I can sit still for one whole second.’ They pause, then blow a small puff of air across their hand. Oded gives the king a stern voice. ‘That was only half a second.’ He tries to look stern himself, but his mouth keeps turning up. The paper crown stays on the stone while the wind asks for another turn."
    "Deniz and Oded gave voices to the wind and the king."
    :after #("stone-tale")
    :pattern "give the wind a voice with ?thing")

   (Beat "stone-end" "stone-end" oded.id
    "Oded looks up at the sky. ‘The king gave the wind his crown for a whole second. The wind forgot to take it, because it was busy blowing. So the king kept the stone and shared his toast instead.’ Deniz thanks him in the voice of the wind. Oded gives you a bow. The crown remains on the stone, and the paper face is visible again."
    "Oded finished the stone story with the crown on the stone."
    :after #("stone-voice")
    :pattern "finish the windy story with ?thing")

   (Beat "joke-detail" "joke-detail" oded.id
    "Oded explains how he made his voice sound as if it came from the crown. ‘I looked at it instead of at you. Then I said the first funny thing I could think of.’ Deniz says the mayor's boot looked ready to give a speech. Oded asks what a boot would say to the other boot. ‘Don't go without me,’ Deniz suggests."
    "Oded explained his talking crown joke."
    :after #("greet-crown")
    :pattern "ask ?thing how the crown spoke")

   (Beat "home-detail" "home-detail" deniz.id
    "Deniz glances toward the blue trim of 27 Cross Piece. ‘We brought our game outside so there would be room for a visitor to join in,’ they say. Oded says the board is his stage today. He points to the house, then back to the pavement. ‘The king doesn't live in there. He lives in the story, and sometimes he lives in a shoe.’"
    "Deniz and Oded described their game outside the house."
    :after #("greet-crown")
    :pattern "ask ?thing about the blue house")

   (Beat "paint-detail" "paint-detail" deniz.id
    "Deniz points to the round eyes on the paper king. ‘I paint for work, but Oded made that face himself.’ Oded says the mouth is wide because the king is about to ask for toast. ‘Or sing,’ Deniz suggests. Oded tries a note so low that it comes out as a cough. Deniz offers the king a higher note, and he joins in."
    "Deniz and Oded gave the paper king a song."
    :after #("find-face")
    :pattern "ask ?thing about the painted face")

   (Beat "story-detail" "story-detail" oded.id
    "‘A story can have more than one ending,’ Oded says. ‘I like finding out which one somebody wants to hear.’ He remembers the chair in the beginning and gives it another line: ‘I am still not toast.’ Deniz says that is a very patient chair. Oded shakes his head. ‘It's cross now. The king tried to spread cream on it.’"
    "Oded added a line for the chair in the story."
    :after #("begin-tale")
    :pattern "ask ?thing about the chair")

   (Beat "ribbon-mark" "ribbon-mark" ribbon
    "You lay the red ribbon across the flat stone. It makes a bright line against the grey. Oded says it can be a road for the king's shoes, or a scarf for the wind, depending on the story. Deniz likes the way the red shows against the stone. Neither suggestion moves the crown; the ribbon stays where you put it."
    "The visitor placed the red ribbon on the stone."
    :after #("find-face") :reveal #(#(ribbon stone))
    :pattern "lay ?thing across the stone")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {deniz.id road.id oded.id road.id}
  :props {board road.id face board crown road.id boat road.id
          stone road.id ribbon road.id}
  :local {
   board (Entity "feature" "the story board" #("board")
                 "A flat board makes a small stage on the pavement.")
   face (Entity "feature" "the paper king" #("king" "paper face")
                "A paper face with round eyes and a wide mouth.")
   crown (Entity "feature" "the paper crown" #("crown")
                 "A small paper crown with pointed edges.")
   boat (Entity "feature" "the paper boat" #("boat")
                "A folded paper boat with space inside for the crown.")
   stone (Entity "feature" "the flat stone" #("stone")
                 "A flat grey stone beside the story board.")
   ribbon (Entity "feature" "the red ribbon" #("ribbon")
                  "A short red ribbon for Oded's story game.")}
  :fixtures [board face crown boat stone ribbon]
  :open-holders {board "on" boat "in" stone "on"}
  :holder-covers {board crown}
  :aliases {deniz.id #("deniz") oded.id #("oded")}
  :answers {"where is the paper crown" crown-place
            "where is the paper king" face-place
            "what is the story" tale-state
            "who made the crown speak" joke-state
            "where is the red ribbon" ribbon-place
            "what does deniz want" deniz-wish}
  :village v))

(setv common
 #("answer the crown with oded"
   "where is the paper crown"
   "where is the paper king"
   "ask deniz to save the hat"
   "where is the paper crown"
   "where is the paper king"
   "show the hidden ear to oded"
   "invite oded to begin the story"
   "consider the kings trouble with deniz"
   "accept the story game from oded"))

(setv boat-route
 #("choose the boat with oded"
   "where is the paper crown"
   "what is the story"
   "place crown in the boat"
   "where is the paper crown"
   "where is the paper king"
   "follow the boat with oded"
   "give a shoe a voice with deniz"
   "finish the sailing story with oded"))

(setv stone-route
 #("choose the stone with oded"
   "where is the paper crown"
   "what is the story"
   "set crown on the stone"
   "where is the paper crown"
   "where is the paper king"
   "listen for the wind with oded"
   "give the wind a voice with deniz"
   "finish the windy story with oded"))

(setv walkthroughs
 {"boat-end" (+ common boat-route)
  "stone-end" (+ common stone-route)})

(setv optional-common
 #("answer the crown with oded"
   "ask oded how the crown spoke"
   "ask deniz about the blue house"
   "where is the paper crown"
   "where is the paper king"
   "ask deniz to save the hat"
   "where is the paper crown"
   "where is the paper king"
   "show the hidden ear to oded"
   "ask deniz about the painted face"
   "where is the red ribbon"
   "lay ribbon across the stone"
   "where is the red ribbon"
   "invite oded to begin the story"
   "ask oded about the chair"
   "consider the kings trouble with deniz"
   "accept the story game from oded"))

(setv optional-walkthroughs
 {"boat-end" (+ optional-common boat-route)
  "stone-end" (+ optional-common stone-route)})
