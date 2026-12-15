"A wide gift takes two different roads to its new owner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "arno-noel-notebook")
      arno (v.fact "arno-noel")
      sacha (v.fact "sacha-noel")
      blythe (v.fact "blythe-pope")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      meadow (v.fact "low-meadow")
      mat "wide-gift-mat"
      board "wide-gift-board"
      trestle "wide-gift-trestle"
      sleeve "wide-gift-sleeve"
      cart "wide-gift-cart")

(assert (and (= (notebook.one "owner") arno.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.attribute "size") "small")
             (notebook.allowed? "lend" arno.id)))
(assert (and (= (get arno.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")
             (= (get blythe.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (in meadow.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("arno-noel-notebook" "arno-noel" "sacha-noel"
                     "blythe-pope" "primrose-21-primrose-road"
                     "primrose-road" "low-meadow"))

(defn board-place [w] (at-item w board))
(defn notebook-place [w] (at-item w notebook.id))

(defn trial-state [w]
  (cond
    (in "try-sleeve" w.story)
      "The sleeve was too narrow. After the test, Sacha set the board back on the mat."
    (in "try-trestle" w.story)
      "Arno and Sacha set the board on the trestle. They haven't tried the sleeve yet."
    True "Arno and Sacha haven't tried the arrangement yet."))

(defn travel-plan [w]
  (cond
    (in "cart-journey" w.story)
      "Arno and Sacha took the board on the cart to Low Meadow."
    (in "invite-blythe" w.story)
      "Blythe went to Primrose Road to see the board."
    (in "choose-cart" w.story)
      "Arno and Sacha plan to take the board to Blythe on the cart."
    (in "choose-visit" w.story)
      "The board is to stay on Primrose Road, and Blythe is to come and see it."
    (in "weigh-plans" w.story)
      "Arno and Sacha have two plans, but haven't chosen one."
    True "No travel plan has been chosen."))

(setv story-type
 (connected-story
  "The Bird Too Wide"
  road.id
  "A painted bird is wider than Arno's arms. Its board lies on a mat on Primrose Road, beside a paper sleeve that looks much too small. Arno wants to give it to Blythe on Low Meadow. Sacha holds a trestle steady in the breeze. ‘We had a plan,’ Arno says, ‘but I think the bird has grown.’"
  "Help Arno try his arrangement, then get Blythe and the gift together."
  {"cart-end" #("board-travels" "Blythe has her gift on Low Meadow.")
   "visit-end" #("blythe-travels" "Blythe sees her gift on Primrose Road.")}
  #(
    (Beat "hear-surprise" "hear-surprise" arno.id
     "Arno points to the blue bird painted across the board. ‘Blythe likes birds. I wanted to carry this to her before she came out.’ He spreads his arms and stops short of either edge. Sacha smiles, but doesn't lift it for him. Arno says he wrote down an idea at home and wants to see if it will work."
     "Arno wants Blythe to have his painted board."
     :pattern "ask ?thing about the surprise")

    (Beat "fetch-book" "fetch-book" sacha.id
     "‘Your notebook is on your desk,’ Sacha tells Arno. He goes home for it and comes back to the road with the small blue book in his hand. Its paper has a faint smell of wood. ‘I wrote the plan before I painted the wings,’ he says. Sacha waits for him to open it rather than reading over his shoulder."
     "Arno brought his notebook from home."
     :after #("hear-surprise")
     :reveal #(#(notebook.id arno.id))
     :pattern "ask ?thing about the notebook")

    (Beat "borrow-book" "borrow-book" arno.id
     "Arno opens the notebook to a little drawing of a board and a sleeve. ‘You can hold it while we try,’ he says, and lends it to you. The drawing shows a much narrower bird than the one on the mat. He taps the page with his left hand. ‘I forgot to leave room for the wings.’"
     "Arno lent you his notebook for the trial."
     :after #("fetch-book")
     :reveal #(#(notebook.id "pack"))
     :pattern "borrow the notebook from ?thing")

    (Beat "try-trestle" "try-trestle" arno.id
     "With the notebook open, you point to the drawing. Arno takes one end of the board and Sacha takes the other. Together they lift it from the mat onto the trestle. The painted bird stands where all three of you can see it. ‘That part works,’ Arno says. The sleeve is still beside the mat."
     "The board is on the trestle for the trial."
     :after #("borrow-book")
     :carry #(notebook.id)
     :reveal #(#(board trestle))
     :pattern "try the drawing with ?thing")

    (Beat "try-sleeve" "try-sleeve" sacha.id
     "Sacha holds the sleeve open while Arno eases one end of the board toward it. The paper catches on a painted wing; the other edge won't fit at all. ‘I thought it would stretch,’ Arno admits. They stop and set the board back on the mat. The bird is unmarked, but the sleeve has a small tear."
     "The sleeve was too narrow; the board is back on the mat."
     :after #("try-trestle")
     :reveal #(#(board mat))
     :pattern "test the sleeve with ?thing")

    (Beat "weigh-plans" "weigh-plans" arno.id
     "Arno looks from the torn sleeve to the cart. ‘We could wheel it to Blythe,’ he says, ‘or ask her to come here and see it on the trestle.’ Sacha likes the steady cart; Arno likes the thought of showing the bird where the light is good. They ask you to help choose. Nothing moves yet."
     "Arno and Sacha considered taking the board or inviting Blythe."
     :after #("try-sleeve")
     :pattern "weigh the plans with ?thing")

    (Beat "choose-cart" "choose-cart" sacha.id
     "You choose the cart. Sacha checks the open space beside it with one boot. ‘We can take the long side across the cart and walk beside it,’ they say. Arno wants to bring the surprise to Blythe himself. He kneels by the mat, ready to lift when Sacha is ready. The board stays where it is for now."
     "The cart plan was chosen; the board has not moved."
     :after #("weigh-plans") :group "gift-route"
     :pattern "choose the cart with ?thing")

    (Beat "load-cart" "load-cart" sacha.id
     "You help Sacha and Arno lift the board onto the cart. They turn it so its long side rests across the flat top, with the painted bird facing up. Arno presses gently near one edge; the cart doesn't tip. ‘Now she can see it as soon as we arrive,’ he says. The mat is empty."
     "The board was lifted from the mat onto the cart."
     :after #("choose-cart")
     :reveal #(#(board cart))
     :pattern "load the cart with ?thing")

    (Beat "cart-journey" "cart-journey" sacha.id
     "Sacha takes the cart handle and Arno walks beside the painted wing. At the bend they slow down and turn the cart together, keeping the wide board on top. They reach Low Meadow and stop near Blythe. Arno waves for you to follow. From here the bird still faces the sky; it hasn't been handed over."
     "Sacha and Arno took the loaded cart to Low Meadow."
     :after #("load-cart")
     :reveal #(#(cart meadow.id) #(arno.id meadow.id) #(sacha.id meadow.id))
     :pattern "send the cart with ?thing")

    (Beat "cart-end" "cart-end" arno.id
     "You return the notebook to Arno. He closes it and asks Blythe to look at the cart. ‘The wings got bigger,’ he tells her. Blythe laughs and bends to see the blue bird. ‘I'm glad they did.’ She accepts the board as her gift, leaving it on the cart while she and Sacha decide where to place it next."
     "Blythe accepted the board on the cart; Arno has his notebook."
     :after #("cart-journey") :carry #(notebook.id)
     :reveal #(#(notebook.id arno.id))
     :pattern "offer the cart gift with ?thing")

    (Beat "choose-visit" "choose-visit" arno.id
     "You choose to invite Blythe instead. Arno looks at the patch of light beside the trestle and gives a quick smile. ‘She can see the whole bird from there,’ he says. Sacha agrees to stay with him and the board while you ask her. The board remains on the mat; choosing hasn't lifted it."
     "The visit plan was chosen; the board has not moved."
     :after #("weigh-plans") :group "gift-route"
     :pattern "choose the visit with ?thing")

    (Beat "show-board" "show-board" sacha.id
     "You help Sacha and Arno lift the board back onto the trestle. This time Arno turns the painted side toward the road, then steps back to judge the light. The blue wings show clearly above the edge. Sacha steadies the trestle while he adjusts one corner. ‘Now we need Blythe,’ he says."
     "The board was arranged on the trestle for Blythe."
     :after #("choose-visit")
     :reveal #(#(board trestle))
     :pattern "arrange the display with ?thing")

    (Beat "invite-blythe" "invite-blythe" blythe.id
     "On Low Meadow, Blythe listens as you ask her to come to Primrose Road. ‘A surprise in the light? That's a good reason for a walk,’ she says. She goes ahead to Arno and Sacha, leaving you to follow. She hasn't been told what the gift is. The board is still on the trestle."
     "Blythe went to Primrose Road after your invitation."
     :after #("show-board")
     :reveal #(#(blythe.id road.id))
     :pattern "invite ?thing to the road")

    (Beat "send-sleeve" "send-sleeve" arno.id
     "Arno picks up the empty sleeve. ‘I wanted a bird that fitted inside it,’ he says. ‘Noel Kim makes birds out of paper. I wonder if he'd like it?’ Sacha folds the sleeve along its old lines and you put it away for Noel. The tear runs in from one corner."
     "Arno sent the empty sleeve to Noel for a smaller bird."
     :after #("invite-blythe" "sleeve-story") :reveal #(#(sleeve "pack"))
     :pattern "ask ?thing to send the sleeve to noel")

    (Beat "visit-end" "visit-end" blythe.id
     "You return Arno's notebook to him as Blythe stops before the trestle. Arno points at the bird. ‘I made it for you. I thought I could carry it, but look at those wings.’ Blythe smiles. ‘Let me look a little longer.’ She accepts the gift and leaves it standing in the light beside them."
     "Blythe accepted the board on the trestle; Arno has his notebook."
     :after #("invite-blythe") :carry #(notebook.id)
     :reveal #(#(notebook.id arno.id))
     :pattern "show the standing gift to ?thing")

    (Beat "bird-story" "bird-story" arno.id
     "‘I started with a little bird,’ Arno says. ‘Then I wanted Blythe to see it from far away, so I made the wings wider.’ He traces a line in the air, well past his shoulder. ‘The drawing in my notebook is from before that. I like the big bird better, even if it makes a bigger problem.’"
     "Arno explained why he painted wide wings."
     :after #("borrow-book")
     :pattern "ask ?thing about the bird")

    (Beat "sleeve-story" "sleeve-story" sacha.id
     "Sacha touches the tear in the paper sleeve. ‘Arno saw one end go in and thought the rest would follow. I thought so too, for a moment.’ They hold their hands apart to show the width. ‘The wing caught before the board was halfway in.’ The sleeve is still beside the mat, with the tear showing."
     "Sacha described the failed sleeve trial."
     :after #("try-sleeve")
     :pattern "ask ?thing about the sleeve")

    (Beat "blythe-wish" "blythe-wish" blythe.id
     "Blythe looks up as you come near. ‘I was watching the birds,’ she says. ‘One sat still long enough for me to see the blue on its wing, and then it was gone.’ She laughs softly. ‘I like a picture that lets me look as long as I please. A real bird has other plans.’"
     "Blythe said she likes having time to look at a picture."
     :pattern "ask ?thing about birds")
    )
  :rooms [road.id meadow.id home.id]
  :closed [home.id]
  :cast {arno.id road.id sacha.id road.id blythe.id meadow.id}
  :props {notebook.id home.id mat road.id board mat trestle road.id
          sleeve mat cart road.id}
  :local {mat (Entity "feature" "the gift mat" #("mat")
                "A mat spread beside the public path.")
          board (Entity "feature" "the painted board" #("board" "bird")
                  "A broad board with a blue bird painted across it.")
          trestle (Entity "feature" "the display trestle" #("trestle")
                    "A low trestle with room for the broad board.")
          sleeve (Entity "item" "Arno's paper sleeve" #("sleeve" "paper sleeve")
                   "A paper sleeve made for a narrower board.")
          cart (Entity "feature" "the flat cart" #("cart")
                 "A small cart with a flat top and a handle.")}
  :fixtures [mat board trestle sleeve cart]
  :open-holders {mat "on" trestle "on" cart "on"}
  :aliases {arno.id #("arno") sacha.id #("sacha") blythe.id #("blythe")
            notebook.id #("notebook")}
  :answers {"where is the board" board-place
            "where is arnos notebook" notebook-place
            "what happened in the trial" trial-state
            "who is travelling" travel-plan}
  :village v))

(setv common
 #("ask arno about the surprise"
   "where is the board"
   "where is arnos notebook"
   "ask sacha about the notebook"
   "where is arnos notebook"
   "borrow the notebook from arno"
   "where is arnos notebook"
   "try the drawing with arno"
   "where is the board"
   "test the sleeve with sacha"
   "where is the board"
   "weigh the plans with arno"))

(setv cart-route
 #("choose the cart with sacha"
   "where is the board"
   "load the cart with sacha"
   "where is the board"
   "send the cart with sacha"
   "where is the board"
   "go to low meadow"
   "offer the cart gift with arno"
   "where is arnos notebook"))

(setv visit-route
 #("choose the visit with arno"
   "where is the board"
   "arrange the display with sacha"
   "where is the board"
   "go to low meadow"
   "invite blythe to the road"
   "where is the board"
   "go to primrose road"
   "show the standing gift to blythe"
   "where is arnos notebook"))

(setv walkthroughs
 {"cart-end" (+ common cart-route)
  "visit-end" (+ common visit-route)})

(setv optional-walkthroughs
 {"visit-end"
  (+ common
     #("ask arno about the bird"
       "ask sacha about the sleeve"
       "go to low meadow"
       "ask blythe about birds"
       "go to primrose road")
     (cut visit-route 0 -2)
     #("ask arno to send the sleeve to noel")
     (cut visit-route -2 None))})
