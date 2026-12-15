"A paper moon gives an audience the last word outside Littlefield Store."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      store (v.fact "littlefield-store")
      street (v.fact (store.one "street"))
      noel (v.fact "noel-kim")
      anwar (v.fact "anwar-hess")
      board "moon-ending-board"
      basket "moon-ending-basket"
      sky "moon-ending-sky-card"
      moon "moon-ending-paper-moon"
      marker "moon-ending-choice-marker")

(assert (= (get store.fields "access") "public"))
(assert (= (street.attribute "access") "open"))
(assert (= (get noel.fields "pronouns") "he"))
(assert (= (get anwar.fields "pronouns") "he"))
(assert (in anwar.id (store.targets "workers")))

(setv entry-room street.id
      anchor-facts #("littlefield-store" "birch-walk" "noel-kim" "anwar-hess"))

(defn moon-place [w] (at-item w moon))
(defn marker-place [w] (at-item w marker))

(defn breath-result [w]
  (if (in "try-breath" w.story)
    "Anwar blew at the paper moon to make it rise. It fell onto the paving instead."
    "Anwar hasn't tried blowing at the paper moon."))

(defn ending-choice [w]
  (cond
    (in "basket-ending" w.story)
      "You chose Noel's ending, and he has told it."
    (in "sky-ending" w.story)
      "You chose Anwar's ending, and he has told it."
    (in "choose-basket" w.story)
      "You chose Noel's basket ending. He hasn't told the ending yet."
    (in "choose-sky" w.story)
      "You chose Anwar's sky ending. He hasn't told the ending yet."
    True "No ending has been chosen."))

(defn ending-offers [w]
  (if (in "hear-endings" w.story)
    "Noel wants the moon to stay in the basket. Anwar wants it to go back into the sky."
    "Noel and Anwar disagree about the ending, but they haven't offered both endings yet."))

(defn moon-history [w]
  (+ (cond
       (in "return-moon" w.story)
         "After Anwar's breath sent it onto the paving, you brought the moon back to the board. "
       (in "try-breath" w.story)
         "Anwar's breath sent the moon onto the paving. "
       (in "lift-moon" w.story)
         "You lifted the moon from the paving onto the board. "
       True "The moon slipped onto the paving before you arrived. ")
     (moon-place w)))

(defn telling-state [w]
  (cond
    (in "basket-ending" w.story) "Noel has told the basket ending."
    (in "sky-ending" w.story) "Anwar has told the sky ending."
    (in "basket-ready" w.story) "The basket ending is ready, but Noel hasn't told it yet."
    (in "sky-ready" w.story) "The sky ending is ready, but Anwar hasn't told it yet."
    True "Neither ending has been told."))

(setv story-type
 (connected-story
  "Noel, Anwar and the Paper Moon"
  street.id
  "A paper moon slips off a board and lands on the paving outside Littlefield Store. Noel reaches for it; Anwar reaches too. ‘It has to go back into the sky,’ Anwar says. ‘I think it wants a rest,’ says Noel. A small basket, a blue card and a round marker wait beside them. They were telling a story, and neither man will give up the ending."
  "Help the two storytellers let their audience choose an ending, then make that ending real."
  {"basket-ending" #("moon-in-basket" "The paper moon rests in the basket, with the choice marker beside it.")
   "sky-ending" #("moon-in-sky" "The paper moon rests on the blue sky card, with the choice marker beside it.")}
  #(
    (Beat "steady-story" "steady-story" noel.id
     "Noel holds the board while you stop the paper moon from sliding any farther along the paving. ‘We were nearly at the end,’ he says in his quiet voice. Anwar smiles. ‘Nearly at my end.’ Noel gives him a look. The store's wide window catches their faces, and the little basket rocks once against the board."
     "Noel steadied the board and explained that the story is nearly at its end."
     :pattern "steady the story with ?thing")

    (Beat "lift-moon" "lift-moon" anwar.id
     "You lift the paper moon from the paving and set it on the board. Its pale edge has a little dust on it, but it is still round. Anwar bends close. ‘There. I thought we'd lost the sky before we'd even finished it.’ Noel holds the board level for you, and the round choice marker stays where it is."
     "The visitor lifted the moon onto the board."
     :after #("steady-story")
     :reveal #(#(moon board))
     :pattern "lift the moon with ?thing")

    (Beat "try-breath" "try-breath" anwar.id
     "Anwar wants to show how his ending might work. ‘A little breath, and up it goes.’ He blows across the board. The paper moon lifts, turns over, and drops onto the paving again. He blinks at it. ‘That was supposed to be up.’ Noel's mouth moves as if he is trying not to laugh; Anwar laughs first."
     "Anwar's breath sent the moon back onto the paving."
     :after #("lift-moon")
     :reveal #(#(moon street.id))
     :pattern "test the wind with ?thing")

    (Beat "return-moon" "return-moon" noel.id
     "You pick up the moon again and lay it on the board. Noel steadies one edge while you brush off the grit. ‘Perhaps the sky needs a hand,’ he says. Anwar nods and folds his hands behind him. ‘All right. I won't blow it there.’ The blue card and the basket are still waiting for an ending."
     "The visitor returned the moon to the board."
     :after #("try-breath")
     :reveal #(#(moon board))
     :pattern "rescue the moon with ?thing")

    (Beat "hear-endings" "hear-endings" anwar.id
     "Anwar points to the blue card. ‘My moon goes back up. It has seen the basket, but it belongs in the sky.’ Noel touches the basket's rim. ‘Mine stays for a rest. It can leave another day.’ They turn to you. The marker can show which ending you want; choosing won't move the moon by itself."
     "Noel and Anwar, each a man, offered the audience different endings."
     :after #("return-moon")
     :pattern "hear the endings with ?thing")

    (Beat "choose-basket" "choose-basket" noel.id
     "You tell Noel you want his ending: the moon stays in the basket. His quick smile returns. Anwar opens his mouth, then closes it and gives you a small bow. ‘A rest it is,’ he says. The marker and the moon remain on the board. Noel points to the basket so you can make your choice visible."
     "The visitor chose Noel's basket ending; nothing moved yet."
     :after #("hear-endings") :group "moon-ending-choice"
     :pattern "choose the basket ending with ?thing")

    (Beat "mark-basket" "mark-basket" noel.id
     "You lift the round marker from the board and place it in the little basket. It makes a soft tap against the bottom. Noel tilts the basket just enough for Anwar to see the marker, then sets it level again. The paper moon is still on the board; the marker says which ending you have chosen, not where the moon has gone."
     "The visitor placed the choice marker in the basket."
     :after #("choose-basket")
     :reveal #(#(marker basket))
     :pattern "mark the basket with ?thing")

    (Beat "settle-moon" "settle-moon" noel.id
     "You pick up the paper moon and lower it into the basket beside the marker. Its edge rests against the curved side. Noel watches it settle. ‘Now it can hear the end from there,’ he says. Anwar leans over to see. ‘It looks very comfortable. I still think it could have managed a little more sky.’"
     "The visitor placed the moon in the basket."
     :after #("mark-basket")
     :reveal #(#(moon basket))
     :pattern "settle the moon with ?thing")

    (Beat "basket-ready" "basket-ready" anwar.id
     "Anwar turns the basket a little so the marker and moon can both be seen. ‘I can be the sky,’ he offers, spreading his arms. Noel gives him a look. ‘Can the sky be quiet for one moment?’ Anwar lowers his arms with a soft laugh. You have made the ending visible; Noel takes a breath to tell it."
     "Anwar made room for Noel to tell the basket ending."
     :after #("settle-moon")
     :pattern "make room for noel with ?thing")

    (Beat "basket-ending" "basket-ending" noel.id
     "‘The moon stayed in the basket,’ Noel says. ‘It listened to the night outside and rested until it was ready to rise again.’ Anwar looks down at the paper circle. ‘Does it want a blanket?’ Noel considers the small basket, then says quietly, ‘It'll ask for a pillow next.’ Anwar laughs, and the moon stays beside the marker."
     "Noel told the chosen basket ending."
     :after #("basket-ready")
     :pattern "hear the basket ending from ?thing")

    (Beat "choose-sky" "choose-sky" anwar.id
     "You tell Anwar you want his ending: the moon goes back into the sky. He lifts both hands, then remembers the paper and keeps them still. Noel gently pats the basket. ‘Another day, perhaps.’ The marker and moon remain on the board. Anwar points to the blue card so you can show everyone your choice."
     "The visitor chose Anwar's sky ending; nothing moved yet."
     :after #("hear-endings") :group "moon-ending-choice"
     :pattern "choose the sky ending with ?thing")

    (Beat "mark-sky" "mark-sky" anwar.id
     "You lift the round marker from the board and lay it on the blue card. Its pale circle stands out against the blue. Anwar turns the card so Noel can see it, then leaves it flat. The paper moon is still on the board; the marker shows the ending you have chosen, but the moon has not risen yet."
     "The visitor placed the choice marker on the sky card."
     :after #("choose-sky")
     :reveal #(#(marker sky))
     :pattern "mark the sky with ?thing")

    (Beat "raise-moon" "raise-moon" anwar.id
     "You lift the paper moon and set it on the blue card beside the marker. Anwar follows it with his eyes as though it were much higher than the board. ‘There it goes,’ he says, almost singing. Noel peers at the two pale circles. ‘This sky has room for a friend, anyway.’ The basket remains empty."
     "The visitor placed the moon on the sky card."
     :after #("mark-sky")
     :reveal #(#(moon sky))
     :pattern "raise the moon with ?thing")

    (Beat "sky-ready" "sky-ready" noel.id
     "Noel holds the board steady while Anwar looks at the moon on its blue card. ‘You can let the sky do the moving in the story,’ Noel says. Anwar takes a breath, then stops himself before blowing. ‘Just words this time.’ You can see the moon and marker together; Anwar is ready to tell his ending."
     "Noel steadied the board for Anwar's ending."
     :after #("raise-moon")
     :pattern "make room for anwar with ?thing")

    (Beat "sky-ending" "sky-ending" anwar.id
     "‘The moon rose past the basket,’ Anwar says, ‘and went back into the sky. It could still see the little basket below, waiting for another night.’ He gives a small bow. Noel studies the paper moon on the blue card and says quietly, ‘It didn't even say thank you.’ Anwar laughs, and the two pale circles stay together."
     "Anwar told the chosen sky ending."
     :after #("sky-ready")
     :pattern "hear the sky ending from ?thing")

    (Beat "basket-wish" "basket-wish" noel.id
     "‘Why a basket?’ Noel repeats. He runs a finger along its rim. ‘I spend a lot of time going from one place to another. I like a story where someone can stop without being told to hurry on.’ He smiles at Anwar. ‘Even if that someone is a paper moon.’ Anwar says he can understand the wish, though he likes his own ending better."
     "Noel explained why he likes the basket ending."
     :after #("steady-story")
     :pattern "ask ?thing why the basket")

    (Beat "sky-wish" "sky-wish" anwar.id
     "Anwar opens his hands over the board. ‘A moon in a basket is a good surprise,’ he says, ‘but I want to see it go somewhere afterward. The sky is big enough for it to make a wide turn.’ He draws the turn in the air with one finger. ‘And I like a story I can tell with my arms.’"
     "Anwar explained why he likes the sky ending."
     :after #("steady-story")
     :pattern "ask ?thing why the sky")

    (Beat "first-lift" "first-lift" noel.id
     "‘When you lifted it the first time, I saw the dust on the edge,’ Noel says. ‘I thought the paper might be torn, but it was only dirty.’ He rubs his own thumb and finger together. ‘It's a very small moon. A small bit of grit looks big on it.’ Anwar says that is also true of a small loaf."
     "Noel described what he noticed at the first lift."
     :after #("lift-moon")
     :pattern "ask ?thing about the first lift")

    (Beat "breath-talk" "breath-talk" anwar.id
     "Anwar presses his lips together, then lets out a little laugh. ‘I thought a breath would lift it cleanly. Instead it turned over and fell.’ He makes a small turning motion with his hand. ‘I saw where it landed, anyway. Next time I want something to go up, I might ask a hand to help.’"
     "Anwar described his mistaken try with the moon."
     :after #("try-breath")
     :pattern "ask ?thing about his breath")

    (Beat "choice-talk" "choice-talk" noel.id
     "Noel taps the edge of the board. ‘A word can be missed if two people speak at once. The marker gives us something we can both see.’ He holds his finger up. ‘The marker is not the moon, though. It tells us which ending the audience wants; someone still has to move the moon for the telling.’"
     "Noel explained the difference between the marker and the moon."
     :after #("hear-endings")
     :pattern "ask ?thing about the marker")

    (Beat "story-start" "story-start" anwar.id
     "‘It began with a basket left outside under the night sky,’ Anwar says. ‘The moon came down to look inside, and the basket asked it to stay. That's where Noel and I began to disagree.’ He gives Noel a sideways smile. ‘I wanted the moon to have another journey. He wanted it to have a rest.’"
     "Anwar told the beginning of the moon story."
     :after #("hear-endings")
     :pattern "ask ?thing how the story began")
   )
  :rooms [street.id]
  :cast {noel.id street.id anwar.id street.id}
  :props {board street.id basket street.id sky board moon street.id marker board}
  :local {board (Entity "feature" "the story board" #("board")
                 "A small board holds the things for the moon story.")
          basket (Entity "feature" "the little basket" #("basket")
                  "A small open basket is part of Noel's ending.")
          sky (Entity "feature" "the blue sky card" #("sky card" "blue card")
               "A flat blue card is part of Anwar's ending.")
          moon (Entity "feature" "the paper moon" #("moon" "paper moon")
                "A round paper moon with a pale edge.")
          marker (Entity "feature" "the choice marker" #("marker" "choice marker")
                  "A small round marker shows what the audience chose.")}
  :fixtures [board basket sky moon marker]
  :open-holders {board "on" basket "in" sky "on"}
  :aliases {noel.id #("noel") anwar.id #("anwar")}
  :answers {"where is the paper moon" moon-place
            "where is the choice marker" marker-place
            "what did anwar try" breath-result
            "which ending was chosen" ending-choice
            "what are the endings" ending-offers
            "what happened to the moon" moon-history
            "who has told the ending" telling-state}
  :village v))

(setv common
 #("steady the story with noel"
   "where is the paper moon"
   "lift the moon with anwar"
   "where is the paper moon"
   "test the wind with anwar"
   "where is the paper moon"
   "rescue the moon with noel"
   "where is the paper moon"
   "hear the endings with anwar"
   "where is the choice marker"))

(setv basket-route
 #("choose the basket ending with noel"
   "where is the choice marker"
   "mark the basket with noel"
   "where is the choice marker"
   "where is the paper moon"
   "settle the moon with noel"
   "where is the paper moon"
   "make room for noel with anwar"
   "hear the basket ending from noel"))

(setv sky-route
 #("choose the sky ending with anwar"
   "where is the choice marker"
   "mark the sky with anwar"
   "where is the choice marker"
   "where is the paper moon"
   "raise the moon with anwar"
   "where is the paper moon"
   "make room for anwar with noel"
   "hear the sky ending from anwar"))

(setv walkthroughs
 {"basket-ending" (+ common basket-route)
  "sky-ending" (+ common sky-route)})

(setv optional-common
 #("steady the story with noel"
   "ask noel why the basket"
   "ask anwar why the sky"
   "where is the paper moon"
   "lift the moon with anwar"
   "where is the paper moon"
   "ask noel about the first lift"
   "test the wind with anwar"
   "where is the paper moon"
   "ask anwar about his breath"
   "rescue the moon with noel"
   "where is the paper moon"
   "hear the endings with anwar"
   "ask noel about the marker"
   "ask anwar how the story began"
   "where is the choice marker"))

(setv optional-walkthroughs
 {"basket-ending" (+ optional-common basket-route)
  "sky-ending" (+ optional-common sky-route)})
