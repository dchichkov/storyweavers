"A story with two endings and one pair of gray gloves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "oded-lowe-gloves")
      oded (v.fact "oded-lowe")
      deniz (v.fact "deniz-lowe")
      home (v.fact "hazelcross-27-cross-piece")
      street (v.fact "cross-piece")
      road (v.fact "long-paddock")
      board "glove-ending-board"
      middle "glove-ending-middle-card"
      red "glove-ending-red-card"
      blue "glove-ending-blue-card"
      counter "glove-ending-counter"
      mat "glove-ending-mat"
      stool "glove-ending-stool"
      arrow "glove-ending-arrow")

(assert (and (= (gloves.one "owner") oded.id)
             (gloves.allowed? "shift" oded.id)))
(assert (= (gloves.attribute "base") "wool"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))
(assert (and (= (get oded.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("oded-lowe-gloves" "oded-lowe" "deniz-lowe"
                     "hazelcross-27-cross-piece" "cross-piece" "long-paddock"))

(defn glove-place [w]
  (cond
    (in "wear-gloves" w.story)
      "Oded put on his gloves. They are on his hands."
    (in "shelf-gloves" w.story)
      "Oded placed his gloves on the stool. You can see the pair there."
    (in "test-gloves" w.story)
      "Oded's gloves slid onto the mat. They are visible there."
    True
      "Oded has his gloves. He brought them out with him."))

(defn counter-place [w]
  (at-item w counter))

(defn ending-voice [w]
  (cond
    (in "oded-tells" w.story)
      "Oded has told his ending."
    (in "deniz-tells" w.story)
      "Deniz has told their ending."
    (in "choose-oded" w.story)
      "The counter is on red: Oded will tell the ending, but he has not told it yet."
    (in "choose-deniz" w.story)
      "The counter is on blue: Deniz will tell the ending, but they have not told it yet."
    (in "offer-choice" w.story)
      "Both want to tell it. The audience can slide the counter to red for Oded or blue for Deniz."
    True
      "Oded and Deniz both want a turn. They have not yet offered the audience a choice."))

(defn glove-test [w]
  (if (in "test-gloves" w.story)
    "Oded tried to stand the gloves against the board. They slipped onto the mat; Deniz saw that happen."
    (if (in "hear-deniz" w.story)
      "Deniz thinks the gloves will stand against the board. Oded has not tried it yet."
      "The gloves have not been tested against the board.")))

(defn board-state [w]
  (cond
    (in "mark-board" w.story)
      "An arrow is on the middle card. Red and blue are on either side."
    (in "offer-choice" w.story)
      "The board has a middle card and a card for each voice. There is no arrow on it yet."
    (in "steady-board" w.story)
      "The board is steady. Its three cards are ready, but the choice has not been offered yet."
    True
      "The board is tipping while Oded and Deniz try to speak at once."))

(defn early-voices [w]
  (cond
    (in "hear-deniz" w.story)
      "Oded imagined the gloves finding warm hands. Deniz imagined them waiting for another story."
    (in "hear-oded" w.story)
      "Oded imagined the gloves finding warm hands. You have not yet heard Deniz's idea."
    True
      "You have not yet heard either idea all the way through."))

(setv story-type
 (connected-story
  "The Gloves That Would Not Stand"
  street.id
  "‘And then the gloves—’ Oded begins. ‘Wait, they find a boat,’ says Deniz at the same time. The little board between them tips toward the pavement. Oded has his gray gloves; Deniz has a story with a very different ending. Both stop talking and reach for the board. On Cross Piece, there is room for one more person to be their audience."
  "Help Oded and Deniz make room for one ending, then choose which voice you want to hear."
  {"oded-end" #("oded-ending" "Oded's hands are warm inside his gloves, and his ending is the one the audience heard.")
   "deniz-end" #("deniz-ending" "The gloves rest on the stool, and Deniz's ending is the one the audience heard.")}
  #(
   (Beat "steady-board" "steady-board" deniz.id
    "You catch the edge of the board before it reaches the pavement. Deniz steadies the other side and laughs. ‘I was going to let him finish,’ they say. Oded raises the hair above his eyes. ‘After your boat?’ The board has three cards on it, red, middle and blue, with a small counter in the middle. The two of them look at you."
    "You steadied the board while both voices stopped."
    :pattern "steady the board with ?thing")

   (Beat "hear-oded" "hear-oded" oded.id
    "Oded holds his hands close together. ‘My gloves are in the story. They go out in the cold and find two hands. Then the hands aren't cold anymore.’ He speaks quietly, but he does not stop when Deniz opens their mouth. ‘I want to say the last bit too.’ He gives you a quick smile, then waits for your answer."
    "Oded wants to tell an ending about warm hands."
    :after #("steady-board") :pattern "hear the warm hands idea from ?thing")

   (Beat "hear-deniz" "hear-deniz" deniz.id
    "‘Mine has a boat,’ Deniz says. They draw its shape in the air. ‘The gloves are the passengers. They come back and wait for the next story.’ Oded says gloves cannot sit up in a boat. ‘They could stand against the board,’ Deniz says. They look so sure that Oded brings the pair forward for a try."
    "Deniz proposed a boat story and thought the gloves could stand."
    :after #("hear-oded") :pattern "hear the boat idea from ?thing")

   (Beat "test-gloves" "test-gloves" oded.id
    "Oded sets his gloves against the board. For a breath they stay upright. Then the soft wool folds, and the pair slides down onto the mat. ‘Your passengers fell out,’ he says. Deniz bends to see, but leaves the gloves where they landed. The gray pair lies in a small pile, plain sides up. The board is still standing."
    "Oded's test left the gloves on the mat."
    :after #("hear-deniz") :reveal #(#(gloves.id mat))
    :pattern "try the standing gloves with ?thing")

   (Beat "notice-slip" "notice-slip" deniz.id
    "Deniz looks from the fallen gloves to the board. ‘I thought they'd stand. I was wrong.’ They turn one hand as if it were a boat tipping sideways. Oded grins. ‘They can still be in a boat in the story.’ Deniz nods. ‘And the real ones don't have to stand for it.’ Neither of them moves the pair."
    "Deniz noticed the fall and changed their idea."
    :after #("test-gloves") :pattern "notice the slip with ?thing")

   (Beat "offer-choice" "offer-choice" oded.id
    "Oded points to the red card. ‘That can be me.’ Deniz points to blue. ‘And that can be me.’ The counter waits on the middle card between them. Oded asks you to slide it to the voice you want for the last part. ‘Not both at once,’ he says. Deniz folds their arms and gives him the space to finish."
    "Oded and Deniz offered the audience a choice of voice."
    :after #("notice-slip") :pattern "make a place for each voice with ?thing")

   (Beat "choose-oded" "choose-oded" counter
    "You slide the counter from the middle card onto red. It makes a soft scrape over the card and stops there. ‘That's mine,’ Oded says, with a quick glance at Deniz. They give a small bow. ‘I'll listen.’ Oded looks toward his gloves on the mat. He has an idea for them, but he has not picked them up yet."
    "The audience chose Oded by moving the counter to red."
    :after #("offer-choice") :group "ending-voice"
    :reveal #(#(counter red)) :pattern "slide ?thing toward oded")

   (Beat "wear-gloves" "wear-gloves" oded.id
    "Oded picks up his gloves from the mat and pulls them on, one hand and then the other. He spreads his fingers. The gray wool fits, though the fingertips make his hands look a little bigger. ‘Now the hands in my story are here,’ he says. Deniz sits back on their heels and waits instead of reaching for the pair."
    "Oded put on his own gloves."
    :after #("choose-oded") :reveal #(#(gloves.id oded.id))
    :pattern "ask ?thing to wear the gloves")

   (Beat "oded-tells" "oded-tells" oded.id
    "Oded tucks his gloved hands into his pockets. ‘The gloves found two hands, and the hands found two pockets. It was so warm that nobody wanted to come out again.’ He holds the last word a moment. Then one hand comes out and waves. ‘Except to say hello.’ Deniz laughs at the wave, and Oded gives a little bow."
    "Oded told his warm-hands ending."
    :after #("wear-gloves") :pattern "invite the last words from ?thing")

   (Beat "deniz-listens" "deniz-listens" deniz.id
    "‘I didn't know about the pockets,’ Deniz says. ‘I was waiting for a boat.’ They hold out an empty hand, palm up, as if a tiny boat might land there. Oded puts one gloved finger in it instead. Deniz closes their hand around the finger for an instant and lets go. ‘That is a good hello,’ they say."
    "Deniz listened and answered Oded's ending."
    :after #("oded-tells") :pattern "welcome the warm ending with ?thing")

   (Beat "oded-end" "close-oded" oded.id
    "Oded takes his hand back and gives you a second, smaller wave. ‘You can tell the gloves were pleased,’ he says. ‘Their hands stayed with them.’ He keeps the pair on as he stands beside Deniz. The red card holds the counter, and the mat where the gloves slipped is empty. Deniz makes no attempt to add a boat."
    "Oded closed his ending with the gloves on his hands."
    :after #("deniz-listens") :pattern "close the warm story with ?thing")

   (Beat "choose-deniz" "choose-deniz" counter
    "You slide the counter from the middle card onto blue. It crosses the edge of the card with a little rasp. Deniz looks surprised, then smiles at Oded. ‘May I have the last bit?’ He nods. ‘But my gloves don't have to stand up.’ They agree. The gloves remain on the mat while Oded considers where to place them."
    "The audience chose Deniz by moving the counter to blue."
    :after #("offer-choice") :group "ending-voice"
    :reveal #(#(counter blue)) :pattern "slide ?thing toward deniz")

   (Beat "shelf-gloves" "shelf-gloves" oded.id
    "Oded lifts his gloves from the mat and lays them flat on the small stool beside the board. He smooths one cuff, then leaves both gloves together. ‘They can wait here,’ he says. Deniz leans close enough to see the gray wool. ‘A good place for passengers after a long trip.’ Oded moves his hand away; the pair stays visible."
    "Oded placed his own gloves on the stool."
    :after #("choose-deniz") :reveal #(#(gloves.id stool))
    :pattern "ask ?thing to settle the gloves")

   (Beat "deniz-tells" "deniz-tells" deniz.id
    "Deniz cups their hands as a boat. ‘The gloves sailed past a very big wave,’ they say. Their hands rise and fall. ‘When they came back, they were tired of being passengers. So they lay down and waited for someone to begin a new story.’ Deniz opens their hands. The real gloves lie flat on the stool, just as Oded placed them."
    "Deniz told the boat ending."
    :after #("shelf-gloves") :pattern "invite the boat ending from ?thing")

   (Beat "oded-listens" "oded-listens" oded.id
    "‘Did the wave get them wet?’ Oded asks. Deniz thinks for a moment. ‘Only in the story. It was a very polite wave.’ Oded makes a wave with his hand and lets it pass the stool without touching the gloves. ‘Then they can wait a bit longer,’ he says. Deniz does not pick them up or add another ending."
    "Oded answered Deniz's ending with a question about the wave."
    :after #("deniz-tells") :pattern "welcome the boat ending with ?thing")

   (Beat "deniz-end" "close-deniz" deniz.id
    "Deniz gives the little boat one last turn in the air and opens their hands. ‘There,’ they say. Oded looks at the gloves on the stool and makes a very quiet sound like a wave. The counter stays on blue. Deniz hears him and smiles, but lets the sound be the last thing the audience hears."
    "Deniz closed their ending with the gloves on the stool."
    :after #("oded-listens") :pattern "close the boat story with ?thing")

   (Beat "wool-detail" "wool-detail" oded.id
    "Oded tells you that the gray pair is wool. He turns his own hands over to show which sides he means. ‘They're plain on the back and plain on the front. That means they can be anyone in a story.’ He tries a deep voice for one glove, then a high voice for the other. The second voice makes him laugh."
    "Oded gave the plain wool gloves two voices."
    :after #("hear-oded") :pattern "ask ?thing about the wool")

   (Beat "boat-detail" "boat-detail" deniz.id
    "‘I like a story that goes somewhere and comes back,’ Deniz says. ‘Oded likes the bit when someone gets warm. I heard him say that before I told you about my boat.’ They draw a small circle in the air. ‘A boat could bring the gloves back, but it doesn't have to be in his ending. He can leave it out.’"
    "Deniz described their boat idea and Oded's different wish."
    :after #("hear-deniz") :pattern "ask ?thing why a boat")

   (Beat "remember-fall" "remember-fall" oded.id
    "Oded holds up two fingers. ‘First they stood like this. Then they went like this.’ He bends both fingers at the middle. ‘I thought they'd stay up too, until they folded.’ He tries the movement again, slower this time. ‘The funny part was how sure we were.’ He does not need the gloves in his hands to show you."
    "Oded showed how the gloves folded during the test."
    :after #("notice-slip") :pattern "ask ?thing to show the fall")

   (Beat "mark-board" "mark-board" board
    "You draw a small arrow on a scrap of paper and set it on the middle card, pointing between red and blue. The arrow gives the eye a place to start without pointing at either voice. Oded turns his head one way and then the other. ‘Now it looks like a choice,’ he says. Deniz leaves the counter where it is."
    "You added an arrow to the middle card."
    :after #("offer-choice") :reveal #(#(arrow middle))
    :pattern "mark the middle of ?thing")

   (Beat "listening-detail" "listening-detail" deniz.id
    "Deniz keeps their voice low. ‘I like making up the end so much that I sometimes start before the other person stops.’ They press their lips together for a moment, then smile. ‘Oded's face told me he wanted more time. I can listen, even when I have a boat waiting in my head.’ Oded gives them a nod of approval."
    "Deniz explained why they are trying to listen."
    :after #("offer-choice") :pattern "ask ?thing about listening")
  )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {oded.id street.id deniz.id street.id}
  :props {gloves.id oded.id
          board street.id
          middle board
          red board
          blue board
          counter middle
          mat street.id
          stool street.id
          arrow None}
  :local {board (Entity "feature" "the story board" #("board")
            "A small board with room for three cards.")
          middle (Entity "feature" "the middle card" #("middle card")
            "A card between red and blue.")
          red (Entity "feature" "the red card" #("red card")
            "A red card on the story board.")
          blue (Entity "feature" "the blue card" #("blue card")
            "A blue card on the story board.")
          counter (Entity "feature" "the story counter" #("counter")
            "A small counter that can be slid over the cards.")
          mat (Entity "feature" "the soft mat" #("mat")
            "A soft mat beside the board.")
          stool (Entity "feature" "the small stool" #("stool")
            "A small stool with a flat top.")
          arrow (Entity "feature" "the paper arrow" #("arrow")
            "A small paper arrow for the middle card.")}
  :details {gloves.id "Oded's pair of gray wool gloves has plain sides and round edges."
            street.id "The paved street gives the little story board a place in the open."
            road.id "Long Paddock joins Cross Piece."}
  :aliases {oded.id #("oded") deniz.id #("deniz") gloves.id #("gloves")}
  :fixtures [gloves.id board middle red blue counter mat stool arrow]
  :open-holders {board "on" middle "on" red "on" blue "on" mat "on" stool "on"}
  :answers {"where are odeds gloves" glove-place
            "where is the counter" counter-place
            "who will tell the ending" ending-voice
            "what happened in the test" glove-test
            "what is on the board" board-state
            "what were their ideas" early-voices}
  :village v))

(setv common
  #("steady the board with deniz"
    "what happened in the test"
    "hear the warm hands idea from oded"
    "hear the boat idea from deniz"
    "what happened in the test"
    "try the standing gloves with oded"
    "where are odeds gloves"
    "what happened in the test"
    "notice the slip with deniz"
    "make a place for each voice with oded"
    "who will tell the ending"))

(setv walkthroughs
  {"oded-end"
   (+ common #("slide counter toward oded"
               "where is the counter"
               "who will tell the ending"
               "where are odeds gloves"
               "ask oded to wear the gloves"
               "where are odeds gloves"
               "invite the last words from oded"
               "welcome the warm ending with deniz"
               "close the warm story with oded"))
   "deniz-end"
   (+ common #("slide counter toward deniz"
               "where is the counter"
               "who will tell the ending"
               "where are odeds gloves"
               "ask oded to settle the gloves"
               "where are odeds gloves"
               "invite the boat ending from deniz"
               "welcome the boat ending with oded"
               "close the boat story with deniz"))})

(setv optional-walkthroughs
  {"oded-end"
   (+ common #("ask oded about the wool"
               "ask deniz why a boat"
               "ask oded to show the fall"
               "mark the middle of board"
               "what is on the board"
               "ask deniz about listening"
               "slide counter toward oded"
               "ask oded to wear the gloves"
               "invite the last words from oded"
               "welcome the warm ending with deniz"
               "close the warm story with oded"))
   "deniz-end"
   (+ common #("ask oded about the wool"
               "ask deniz why a boat"
               "ask oded to show the fall"
               "mark the middle of board"
               "ask deniz about listening"
               "slide counter toward deniz"
               "ask oded to settle the gloves"
               "invite the boat ending from deniz"
               "welcome the boat ending with oded"
               "close the boat story with deniz"))})
