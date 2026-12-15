"An ordinary shopping bag catches at the cart on Elm Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "tao-park-cloth-bag")
      tao (v.fact "tao-park")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      cart "tao-cart-handcart"
      crate "tao-cart-crate"
      frame "tao-cart-frame"
      shelf "tao-cart-shelf"
      wedge "tao-cart-wedge"
      paper "tao-cart-paper")

(assert (and (= (bag.one "owner") tao.id)
             (bag.allowed? "shift" tao.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "use") "shop")))
(assert (and (= (get tao.fields "pronouns") "he")
             (= (get sami.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in tao.id (sami.targets "child"))))

(setv entry-room street.id
      anchor-facts #("tao-park-cloth-bag" "tao-park" "sami-park"
                     "lise-clay" "maplefold-27-elm-turn" "elm-turn"))

(defn bag-place [w] (at-item w bag.id))
(defn frame-place [w] (at-item w frame))
(defn wedge-place [w] (at-item w wedge))
(defn paper-place [w] (at-item w paper))

(defn cart-event [w]
  (cond
    (.get w.story "spot-thread")
      "The first pull sent the bag into the crate. You saw a loose thread catch on the wooden frame."
    (.get w.story "try-lift")
      "Tao's first pull sent the bag into the crate. You haven't found what caught it yet."
    True
      "Tao's bag is caught at the cart. He hasn't tried lifting it yet."))

(defn tao-plan [w]
  (cond
    (.get w.story "hand-end")
      "Tao has his bag in hand and plans to shop with it."
    (.get w.story "shelf-end")
      "Tao has left his bag on the shelf with the paper marking the loose thread."
    (.get w.story "shelf-mark")
      "Tao's bag is on the shelf, with the paper at the loose thread."
    (.get w.story "shelf-free")
      "Tao's bag is on the shelf. The paper hasn't been placed on it yet."
    (.get w.story "hand-free")
      "Tao has his bag in hand. He plans to take it shopping."
    (.get w.story "choose-hand")
      "Tao chose to take the bag in hand. The choice itself didn't move it."
    (.get w.story "choose-shelf")
      "Tao chose the shelf so he can see the thread. The choice itself didn't move the bag."
    (.get w.story "compare")
      "Tao can take the bag in hand or leave it on the shelf to mark the loose thread."
    True
      "Tao wants his shopping bag, but hasn't chosen what to do with it at the cart."))

(defn reach-state [w]
  (cond
    (.get w.story "hand-free")
      "Tao has the bag in his hand."
    (.get w.story "shelf-free")
      "The bag is on the low shelf, where Tao can see it."
    (or (.get w.story "hand-frame") (.get w.story "shelf-frame"))
      "The frame is clear of the crate. Tao can reach the bag."
    (.get w.story "try-lift")
      "The bag is in the crate, beneath the frame. Tao can't reach it properly from the side."
    True
      "The bag is caught at the rim of the cart. Tao hasn't tried lifting it yet."))

(setv story-type
  (connected-story
    "Tao and the Thread at the Cart"
    street.id
    "A gray cloth bag hangs from the rim of a hand cart on Elm Turn. Tao Park gives it a confused look: a moment ago he was taking it shopping, and now it won't come away. A wooden frame lies across an open crate. Lise Clay has stopped beside the cart; Sami Park is at its wheel. The cart takes up much of the path, and Tao can't see the far side of the bag."
    "Help Tao find what caught his bag and decide where it should go."
    {"hand-end" #("bag-in-hand"
                  "Tao walks toward the bend with the bag in his hand. The frame stays beside the cart.")
     "shelf-end" #("bag-on-shelf"
                   "The bag stays on the low shelf, its loose thread marked by the paper. The frame stays beside the cart.")}
    #(
      (Beat "try-lift" "try-lift" tao.id
        "Tao grips the handle and gives it the small lift he uses when he takes the bag from its hook. The handle comes up, but the bag doesn't. It slips off the rim and drops into the crate with a soft thump. The frame across the top stops his arm. ‘Oh. That wasn't what I meant to do,’ he says."
        "Tao's pull dropped the bag into the crate."
        :reveal #(#(bag.id crate))
        :pattern "try lifting the bag with ?thing")

      (Beat "spot-thread" "spot-thread" tao.id
        "You crouch with Tao and look through the end of the frame. A loose gray thread from the bag has caught on a rough bit of wood. From where Tao stood, the handle hid it. ‘I thought the whole bag was stuck under the crate,’ he says. The thread is still caught; pulling the handle again would only draw it tight."
        "You found the thread caught on the frame."
        :after #("try-lift")
        :pattern "find the snag with ?thing")

      (Beat "view-gap" "view-gap" lise.id
        "Lise moves to the other end of the cart and asks you to look along the frame with her. From here there is a gap between its short end and the crate, but not enough room for Tao's hand and the bag together. ‘The frame can come away first,’ she says in a low voice. ‘Keep the thread clear as it moves.’"
        "Lise showed you the gap at the frame."
        :after #("spot-thread")
        :pattern "sight along the frame with ?thing")

      (Beat "ask-frame" "ask-frame" lise.id
        "Lise taps the frame with one finger. ‘It's light enough to lift, but a quick lift could take that thread with it.’ She turns wood for her work, and the rough edge catches her attention. ‘I can watch this end while you move the other. Tao can tell us if he sees the bag start to rise.’"
        "Lise offered to watch the caught thread."
        :after #("view-gap")
        :pattern "discuss the rough edge with ?thing")

      (Beat "steady-cart" "steady-cart" sami.id
        "Sami puts a hand on the cart. One wheel turns a little on the paved slope. He points to a wooden wedge on the low shelf, and you set it beside the wheel, snug against it. The cart stays still when he eases his hand away. ‘That's better,’ he says. ‘Now we can pay attention to the frame.’"
        "You set the wedge against the cart wheel."
        :after #("ask-frame")
        :reveal #(#(wedge street.id))
        :pattern "steady the cart with ?thing")

      (Beat "compare" "compare" tao.id
        "Tao looks from the crate to the shelf. ‘I'd like to get to the shop. I could hold the bag and deal with the thread later.’ Lise points to the shelf: he could instead leave the bag there and mark the loose thread with a square of paper. Sami says he'll wait for either. Tao asks which plan you think he should try."
        "Tao considered holding the bag or marking it on the shelf."
        :after #("steady-cart")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-hand" "choose-hand" tao.id
        "‘In my hand, please,’ Tao says when you suggest taking the bag along. ‘I know where it is then, and I can still get my apples.’ He agrees to leave the loose thread alone until he has time to deal with it. The frame remains across the crate and the bag remains inside; choosing a plan hasn't freed either one."
        "Tao chose to hold his bag."
        :after #("compare") :group "bag-destination"
        :pattern "choose the hand plan with ?thing")

      (Beat "hand-frame" "hand-frame" tao.id
        "You lift your end of the frame while Lise watches the thread. ‘A little to me,’ she says. Tao peers through the gap and tells you when the gray loop has slipped free. You carry the frame clear and lean it beside the cart. The bag stays in the crate. Tao reaches toward it, then waits for you to put the frame down."
        "You moved the frame clear for the hand plan."
        :after #("choose-hand")
        :reveal #(#(frame street.id))
        :pattern "lift the frame for the hand plan with ?thing")

      (Beat "hand-free" "hand-free" tao.id
        "Tao reaches into the open crate and lifts his own bag by both handles. This time the cloth follows his hand. He holds the bag against his side and turns it so the loose thread faces outward. ‘There you are,’ he says, with a quick smile. The crate is empty of the bag, and nobody has pulled the thread away."
        "Tao lifted the bag and holds it."
        :after #("hand-frame")
        :reveal #(#(bag.id tao.id))
        :pattern "free the bag into the hand of ?thing")

      (Beat "hand-settle" "hand-settle" sami.id
        "Sami asks Tao to take a step with the bag. The handles stay in his hand and the loose thread doesn't brush the cart. ‘I can see it from here,’ Tao says. Sami lets him choose how to carry it, though he offers to wait if Tao wants another look. Tao shakes his head and keeps the bag at his side."
        "Tao tried a step while holding the bag."
        :after #("hand-free")
        :pattern "try a step beside ?thing")

      (Beat "hand-end" "hand-end" tao.id
        "Tao gives you a bright smile. ‘Apples first. Thread later.’ He keeps hold of the bag rather than setting it back on the cart. Lise moves her hand away from the frame and gives him room at the bend. Sami falls into step beside him; the little wooden wedge remains by the wheel, and the paper remains on the shelf."
        "Tao took the bag along in his hand."
        :after #("hand-settle")
        :pattern "head for the shop with ?thing")

      (Beat "choose-shelf" "choose-shelf" tao.id
        "Tao looks at the paper, then nods at your suggestion. ‘Let's use the shelf. I want to be able to find that thread again.’ He can take his bag shopping afterward, but for now he wants a good look at it. The choice hasn't moved anything: the frame is still across the crate, and the bag is still inside."
        "Tao chose to mark the bag on the shelf."
        :after #("compare") :group "bag-destination"
        :pattern "choose the shelf plan with ?thing")

      (Beat "shelf-frame" "shelf-frame" lise.id
        "You take one end of the frame. Lise watches the gray loop and guides the other end up slowly. The thread slips off the rough wood without taking the bag with it. You lean the frame beside the cart, away from the shelf. ‘Now there's room for his hand,’ Lise says. Tao can see into the crate, but hasn't lifted the bag yet."
        "You moved the frame clear for the shelf plan."
        :after #("choose-shelf")
        :reveal #(#(frame street.id))
        :pattern "lift the frame for the shelf plan with ?thing")

      (Beat "shelf-free" "shelf-free" tao.id
        "Tao reaches into the crate, gathers both handles, and lifts the bag onto the low shelf. He spreads the gray cloth just enough to show the loose thread. The paper is beside it, still where it was. ‘I nearly pulled that right past my eyes,’ he says. Lise bends close, but lets Tao keep the bag where he wants it."
        "Tao moved the bag from the crate to the shelf."
        :after #("shelf-frame")
        :reveal #(#(bag.id shelf))
        :pattern "set the bag on the shelf with ?thing")

      (Beat "shelf-mark" "shelf-mark" lise.id
        "Lise points to the loose thread without touching it. You take the square of paper from beside the bag and lay it on the cloth, with one corner pointing at the loop. Tao moves his head from side to side to check that he can still see the gray thread. ‘There,’ he says. ‘I won't have to search for it again.’"
        "You placed the paper on the bag to mark the thread."
        :after #("shelf-free")
        :reveal #(#(paper bag.id))
        :pattern "mark the thread with ?thing")

      (Beat "shelf-end" "shelf-end" tao.id
        "Tao leaves the bag on the shelf with the paper resting on it. ‘I can deal with that before I take it to the shop,’ he says. Lise gives him a little space to look, and Sami stands by the cart rather than hurrying him. The apples will have to wait a moment. The gray loop shows beside the paper's corner."
        "Tao left the marked bag on the shelf."
        :after #("shelf-mark")
        :pattern "leave the marked bag with ?thing")

      (Beat "routine" "recall-routine" tao.id
        "‘I usually take my bag from the hook and go,’ Tao says. ‘It's the one I use for shopping. I was thinking about apples, not the cart.’ He gives the gray cloth a warm glance. ‘It's light, and the handles fit my hand. I didn't expect a bit of wood to stop me before I even reached the bend.’"
        "Tao described his usual shopping start."
        :pattern "ask ?thing about the shopping routine")

      (Beat "sami-wish" "hear-sami" sami.id
        "Sami smiles at Tao. ‘I was ready to come along for the walk, not race you to the shop.’ He looks at the cart and then at you. ‘I'd rather have time to see what's in the way than have everyone tug at once.’ His voice stays bright, but he keeps his hands to himself while Tao decides about his bag."
        "Sami wants time for a careful look."
        :pattern "hear what ?thing wants")

      (Beat "lise-wood" "hear-lise" lise.id
        "‘Wood can feel smooth one way and rough the other,’ Lise says. She rubs a thumb against her own palm to show you. ‘When I turn a piece, I look at it from more than one side. A thread can find a rough bit before a hand does.’ She smiles. ‘That doesn't make every rough bit easy to see.’"
        "Lise described how a thread can catch on wood."
        :pattern "hear ?thing talk about wood")

      (Beat "remember-snag" "recall-snag" lise.id
        "Lise asks what you saw through the end of the frame. You describe the gray loop and the rough bit of wood. ‘Yes,’ she says. ‘From the handle side, it looked like the bag itself was caught. From the end, we could see the little thread.’ She makes a narrow gap between her fingers to show the view you had."
        "You and Lise recalled the view of the caught thread."
        :after #("spot-thread")
        :pattern "recall the snag with ?thing")

      (Beat "tao-apples" "hear-apples" tao.id
        "‘Apples,’ Tao says when you ask what he wanted at the shop. ‘I had the word in my head all the way down the path.’ He laughs at himself. ‘I wasn't thinking about how a bag could catch on a cart.’ He holds up a finger and adds, ‘I still want apples, though. That part of my plan hasn't changed.’"
        "Tao still wants to shop for apples."
        :pattern "ask ?thing about the apples")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tao.id street.id sami.id street.id lise.id street.id}
    :props {bag.id cart
            cart street.id
            crate cart
            frame cart
            shelf street.id
            wedge shelf
            paper shelf}
    :local {cart (Entity "feature" "the handcart" #("cart")
                    "A hand cart with a low crate and a wooden frame.")
            crate (Entity "feature" "the open crate" #("crate")
                     "An open wooden crate on the cart.")
            frame (Entity "feature" "the wooden frame" #("frame")
                     "A light wooden frame with two long bars and a short end.")
            shelf (Entity "feature" "the low shelf" #("shelf")
                     "A low shelf beside the cart.")
            wedge (Entity "feature" "the wooden wedge" #("wedge")
                     "A small wedge of wood.")
            paper (Entity "feature" "the square of paper" #("paper")
                     "A plain square of paper.")}
    :fixtures [bag.id cart crate frame shelf wedge paper]
    :open-holders {cart "on" crate "in" shelf "on" bag.id "on"}
    :aliases {tao.id #("tao") sami.id #("sami") lise.id #("lise")
              bag.id #("cloth bag" "shopping bag")}
    :answers {"where is taos bag" bag-place
              "where is the frame" frame-place
              "where is the wedge" wedge-place
              "where is the paper" paper-place
              "what happened at the cart" cart-event
              "what is taos plan" tao-plan
              "what can tao reach" reach-state}
    :village v))

(setv common
  #("ask tao about the shopping routine"
    "where is taos bag"
    "where is the frame"
    "try lifting the bag with tao"
    "where is taos bag"
    "what happened at the cart"
    "find the snag with tao"
    "sight along the frame with lise"
    "discuss the rough edge with lise"
    "where is the wedge"
    "steady the cart with sami"
    "where is the wedge"
    "weigh the two plans with tao"))

(setv hand-route
  #("choose the hand plan with tao"
    "what is taos plan"
    "where is the frame"
    "where is taos bag"
    "lift the frame for the hand plan with tao"
    "where is the frame"
    "where is taos bag"
    "what can tao reach"
    "free the bag into the hand of tao"
    "where is taos bag"
    "what can tao reach"
    "try a step beside sami"
    "head for the shop with tao"))

(setv shelf-route
  #("choose the shelf plan with tao"
    "what is taos plan"
    "where is the frame"
    "where is taos bag"
    "lift the frame for the shelf plan with lise"
    "where is the frame"
    "where is taos bag"
    "what can tao reach"
    "set the bag on the shelf with tao"
    "where is taos bag"
    "where is the paper"
    "mark the thread with lise"
    "where is the paper"
    "what is taos plan"
    "leave the marked bag with tao"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "shelf-end" (+ common shelf-route)})

(setv optional-walkthroughs
  {"hand-end"
    (+ common
       #("hear what sami wants"
         "hear lise talk about wood"
         "recall the snag with lise"
         "ask tao about the apples")
       hand-route)
   "shelf-end"
    (+ common
       #("hear what sami wants"
         "hear lise talk about wood"
         "recall the snag with lise"
         "ask tao about the apples")
       shelf-route)})
