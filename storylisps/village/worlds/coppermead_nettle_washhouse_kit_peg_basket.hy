"Two turns for the peg basket."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "nettle-washhouse-kit-peg-basket")
      washhouse (v.fact "nettle-washhouse")
      street (v.fact "nettle-end")
      road (v.fact "pond-walk")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      zaki (v.fact "zaki-ames"))

(assert (and (= (basket.attribute "base") "reed")
             (= (basket.one "owner") washhouse.id)))
(assert (and (basket.allowed? "shift" mika.id)
             (basket.allowed? "lend" mika.id)))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))
(assert (and (= (get washhouse.fields "access") "public")
             (in mika.id (washhouse.targets "stewards"))))

(setv entry-room street.id
      anchor-facts #("nettle-washhouse-kit-peg-basket" "nettle-washhouse"
                     "nettle-end" "pond-walk" "mika-north" "jay-north" "zaki-ames")
      cloth "peg-turn-folded-cloth"
      patch "peg-turn-clear-patch"
      loose "peg-turn-loose-peg"
      stool "peg-turn-low-stool"
      mat "peg-turn-jay-mat"
      crate "peg-turn-zaki-crate"
      sheet "peg-turn-blue-sheet"
      apron "peg-turn-white-apron"
      sheet-line "peg-turn-sheet-line"
      apron-line "peg-turn-apron-line"
      blue-peg "peg-turn-blue-peg"
      red-peg "peg-turn-red-peg"
      ribbon "peg-turn-yellow-ribbon")

(defn basket-place [w] (at-item w basket.id))
(defn peg-place [w] (at-item w loose))
(defn sheet-place [w] (at-item w sheet))
(defn apron-place [w] (at-item w apron))

(defn promises [w]
  (cond
    (in "promise-zaki" w.story)
      "You promised Jay a turn with the basket and promised Zaki a turn too."
    (in "promise-jay" w.story)
      "You promised Jay a turn. You haven't promised Zaki his turn yet."
    True "You haven't promised either of them a turn yet."))

(defn order-state [w]
  (cond
    (in "choose-jay" w.story)
      "Jay will have the first turn and Zaki the second."
    (in "choose-zaki" w.story)
      "Zaki will have the first turn and Jay the second."
    True "No one has been chosen for the first turn."))

(defn test-state [w]
  (if (in "test-cloth" w.story)
    "You lifted the folded cloth. The loose peg rolled onto the patch."
    "The loose peg is resting on the folded cloth; you haven't tested it."))

(setv story-type
  (connected-story
    "Jay's Sheet and Zaki's Apron"
    street.id
    "A peg jumps from Jay's fingers and lands on a folded cloth on Nettle End. Above it, a blue sheet flaps against Jay's shoulder. Zaki has a white apron over his arm, and Mika holds the washhouse peg basket. Both Jay and Zaki want the basket for a short turn. A breeze lifts the edge of the cloth, and the peg starts to roll."
    "Keep a promise to Jay and Zaki by arranging two turns with the washhouse basket."
    {"jay-first-end" #("jay-then-zaki" "The basket rests by Zaki's apron, with both turns complete.")
     "zaki-first-end" #("zaki-then-jay" "The basket rests by Jay's sheet, with both turns complete.")}
    #(
      (Beat "test-cloth" "test-cloth" jay.id
        "You lift one edge of the folded cloth, hoping to carry the loose peg in its middle. It rolls straight off and taps the paving. Jay catches the cloth before the breeze can take that too. ‘Oh! I thought the fold would hold it,’ they say. The peg lies on a clear patch, where everyone can see it."
        "The loose peg rolled from the cloth onto the patch."
        :reveal #(#(loose patch))
        :pattern "test the folded cloth with ?thing")

      (Beat "first-idea" "first-idea" jay.id
        "You suggest that one person carry the basket while the other follows close behind. Jay shakes their head. ‘I'd be watching their feet instead of my sheet. Can we have turns instead?’ They hold up the blue hem, which has been brushing the paving. ‘I only need the basket beside me while I find a peg and hang this corner.’"
        "Jay rejected the following plan and asked for a turn."
        :after #("test-cloth")
        :pattern "suggest following along to ?thing")

      (Beat "hear-zaki" "hear-zaki" zaki.id
        "Zaki pulls the white apron clear of his boots. ‘I've a turn at the cafe later, and I want this dry first. I can wait a little, but I need a peg as well.’ He points to a second line, a few steps from Jay's. ‘The basket doesn't have to travel with us both at once. It just has to reach us both.’"
        "Zaki needs a turn to hang his apron."
        :after #("first-idea")
        :pattern "hear the apron plan from ?thing")

      (Beat "promise-jay" "promise-jay" jay.id
        "You promise Jay a turn with the basket, though you don't yet say who will go first. Jay stops trying to keep the sheet and the folded cloth in the same arm. They set the cloth flat and gather the blue hem. ‘Good. Please leave me enough time to find the right peg. My fingers are cold,’ they say with a smile."
        "You promised Jay a turn without choosing its order."
        :after #("hear-zaki")
        :pattern "promise a sheet turn to ?thing")

      (Beat "promise-zaki" "promise-zaki" zaki.id
        "You promise Zaki a turn as well. He gives the apron a little shake, then folds its ties over his arm so they won't trail. ‘I'll wait for my turn if Jay goes first,’ he says. ‘And if I go first, I'll leave the basket ready for them.’ Neither promise says that the basket has moved yet."
        "You promised Zaki a turn without choosing its order."
        :after #("promise-jay")
        :pattern "promise an apron turn to ?thing")

      (Beat "lend-basket" "lend-basket" mika.id
        "Mika listens to both promises. ‘You can move the basket between them,’ they say quietly. ‘It belongs to the washhouse. Please leave it where I can see it when you're done.’ They lower the small brown reed basket onto a low stool. A blue peg and a red peg sit inside. Mika's hand comes away from the round edge."
        "Mika lent the basket for the two turns."
        :after #("promise-zaki")
        :reveal #(#(basket.id stool))
        :pattern "ask ?thing to lend the basket")

      (Beat "gather-peg" "gather-peg" loose
        "You pick the loose peg off the patch and set it in the basket beside the blue and red pegs. It clicks against the reed. Jay lets out a breath. ‘That one's mine. I don't want to lose it again.’ Mika nods toward the two lines. The basket is still on the stool; the promises haven't settled which turn comes first."
        "The loose peg moved from the patch into the basket."
        :after #("lend-basket")
        :reveal #(#(loose basket.id))
        :pattern "return ?thing to the basket")

      (Beat "choose-jay" "choose-jay" jay.id
        "You offer Jay the first turn. They look at Zaki, who lifts a hand and says, ‘Go ahead. I'll keep my apron clear until you're done.’ Jay points to a small mat beside the sheet line. ‘There, please. I can reach the basket without standing on the hem.’ The basket remains on the stool while you agree."
        "Jay was chosen for the first turn; the basket has not moved."
        :after #("gather-peg")
        :group "turn-order"
        :pattern "offer the first turn to ?thing")

      (Beat "slide-to-jay" "slide-to-jay" basket.id
        "You lift the basket from the stool and set it on Jay's mat. The pegs knock softly together, but none falls out. Jay crouches beside the mat and holds the sheet clear of the basket. ‘That's close enough,’ they say. Zaki waits by his own line, with the apron over his arm and its ties tucked in."
        "You moved the basket from the stool to Jay's mat."
        :after #("choose-jay")
        :reveal #(#(basket.id mat))
        :pattern "carry ?thing to jay")

      (Beat "jay-hang-first" "jay-hang-first" jay.id
        "Jay takes the blue peg from the basket and clips the blue hem to the sheet line. They pull gently at the corner; it stays up. The rest of the sheet hangs clear of the paving. ‘There! I can reach it without chasing anyone,’ they say. The loose peg and the red peg remain in the basket on the mat."
        "Jay hung the sheet with the blue peg."
        :after #("slide-to-jay")
        :reveal #(#(sheet sheet-line) #(blue-peg sheet))
        :pattern "help ?thing hang the sheet first")

      (Beat "slide-to-zaki-second" "slide-to-zaki-second" basket.id
        "Jay steps back from the line, and you carry the basket to the crate beside Zaki. He steadies the crate with one boot while you lower the basket onto it. The red peg and Jay's loose peg are still inside. ‘My turn,’ he says, not quite hiding his smile. The blue sheet moves gently behind you."
        "You moved the basket from Jay's mat to Zaki's crate."
        :after #("jay-hang-first")
        :reveal #(#(basket.id crate))
        :pattern "carry ?thing to zaki next")

      (Beat "zaki-hang-second" "zaki-hang-second" zaki.id
        "Zaki takes the red peg and clips his apron to its line. He smooths the white cloth with the flat of his hand and checks that the ties hang clear. ‘Now the air can get at it,’ he says. The loose peg stays in the basket on the crate. Jay watches the apron lift once and settle."
        "Zaki hung the apron with the red peg."
        :after #("slide-to-zaki-second")
        :reveal #(#(apron apron-line) #(red-peg apron))
        :pattern "help ?thing hang the apron next")

      (Beat "jay-first-end" "jay-first-finish" zaki.id
        "Zaki moves his boot away from the crate. The basket stays where Mika can see it, with Jay's loose peg inside. ‘I can leave the apron here for a little while,’ he says. Jay points at the blue peg on the sheet and gives him a small wave. Mika smiles at the space between the two lines."
        "Both turns are complete; the basket remains on Zaki's crate."
        :after #("zaki-hang-second")
        :pattern "finish the second turn with ?thing")

      (Beat "choose-zaki" "choose-zaki" zaki.id
        "You offer Zaki the first turn. He looks at Jay before he answers. ‘All right, if you're happy to wait.’ Jay gathers the sheet against their coat and nods. Zaki points to a crate beside his line. ‘Could the basket go there? I can keep the apron from touching the ground while I reach in.’ It remains on the stool for now."
        "Zaki was chosen for the first turn; the basket has not moved."
        :after #("gather-peg")
        :group "turn-order"
        :pattern "offer the apron turn first to ?thing")

      (Beat "slide-to-zaki" "slide-to-zaki" basket.id
        "You lift the basket from the stool and set it on the crate by Zaki's line. The pegs give a little wooden clatter. Zaki catches a loose apron tie before it can brush the basket. ‘That's a good height,’ he says. Jay waits beside the other line, holding the sheet up against their coat."
        "You moved the basket from the stool to Zaki's crate."
        :after #("choose-zaki")
        :reveal #(#(basket.id crate))
        :pattern "carry ?thing to zaki")

      (Beat "zaki-hang-first" "zaki-hang-first" zaki.id
        "Zaki takes the red peg from the basket and clips his apron to the line. He smooths the white cloth and lets the ties hang free. ‘A little air will do it good,’ he says. He steps away so you can reach the basket. The blue peg and Jay's loose peg remain inside it on the crate."
        "Zaki hung the apron with the red peg."
        :after #("slide-to-zaki")
        :reveal #(#(apron apron-line) #(red-peg apron))
        :pattern "help ?thing hang the apron first")

      (Beat "slide-to-jay-second" "slide-to-jay-second" basket.id
        "You carry the basket from Zaki's crate to the mat beside Jay's line. Jay lifts the blue hem while you lower it, leaving the mat clear for the basket. The blue peg and the loose peg are still inside. ‘Now I can reach,’ they say. Zaki's apron hangs behind him, its ties stirring in the air."
        "You moved the basket from Zaki's crate to Jay's mat."
        :after #("zaki-hang-first")
        :reveal #(#(basket.id mat))
        :pattern "carry ?thing to jay next")

      (Beat "jay-hang-second" "jay-hang-second" jay.id
        "Jay takes the blue peg and clips the blue hem to the sheet line. They give the corner a gentle pull. It holds, and the sheet hangs clear of the paving. ‘I was afraid I'd be carrying it all afternoon,’ they say. The loose peg remains in the basket on the mat, close to their boots."
        "Jay hung the sheet with the blue peg."
        :after #("slide-to-jay-second")
        :reveal #(#(sheet sheet-line) #(blue-peg sheet))
        :pattern "help ?thing hang the sheet next")

      (Beat "zaki-first-end" "zaki-first-finish" jay.id
        "Jay steps away from the sheet and leaves the basket on the mat, where Mika can see it. Their loose peg is still inside. Zaki points to the blue corner and says, ‘That looks better than a sheet over your head.’ Jay laughs. The two lines move a little in the breeze, and Mika watches from the stool."
        "Both turns are complete; the basket remains on Jay's mat."
        :after #("jay-hang-second")
        :pattern "finish the sheet turn with ?thing")

      (Beat "mark-patch" "mark-patch" patch
        "You tie a short yellow ribbon around the edge of the clear patch, where the peg rolled. Jay laughs. ‘A flag for one very small journey!’ The ribbon marks the place of the accident, not the peg's present position. Mika likes the bright spot against the paving. It stays there while the work continues around it."
        "You marked the place where the peg fell."
        :after #("test-cloth")
        :reveal #(#(ribbon patch))
        :pattern "mark ?thing with ribbon")

      (Beat "jay-story" "jay-story" jay.id
        "Jay points at the folded cloth. ‘I thought the middle was deep enough for a peg. Then you lifted the edge and it went the other way.’ They make a quick rolling motion with one finger. ‘Next time I'll use a hand, or something with sides.’ They smile at the cloth rather than blame you for trying it."
        "Jay remembered why the folded cloth failed."
        :after #("test-cloth")
        :pattern "ask ?thing about the folded cloth")

      (Beat "mika-story" "mika-story" mika.id
        "Mika describes the basket's round edge with a finger. ‘It's light, but it has a firm grip. I keep it at the washhouse, on a hook when it's put away.’ They smile at Jay's folded cloth. ‘A basket has sides. Even so, I'd rather carry it level than test how far a peg can jump.’"
        "Mika described the washhouse basket and its hook."
        :after #("test-cloth")
        :pattern "ask ?thing about the reed basket")
      )
    :rooms [street.id road.id]
    :cast {mika.id street.id jay.id street.id zaki.id street.id}
    :props {basket.id mika.id
            cloth street.id patch street.id loose cloth
            stool street.id mat street.id crate street.id
            sheet jay.id apron zaki.id
            sheet-line street.id apron-line street.id
            blue-peg basket.id red-peg basket.id ribbon None}
    :local {
      cloth (Entity "feature" "the folded cloth" #("cloth")
        "A folded cloth with a shallow middle.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the folded cloth.")
      loose (Entity "feature" "the loose peg" #("loose peg")
        "Jay's small wooden peg.")
      stool (Entity "feature" "the low stool" #("stool")
        "A low stool with a flat top.")
      mat (Entity "feature" "Jay's mat" #("jay mat" "mat")
        "A small mat beside the sheet line.")
      crate (Entity "feature" "Zaki's crate" #("zaki crate" "crate")
        "A wooden crate beside the apron line.")
      sheet (Entity "feature" "the blue sheet" #("sheet")
        "A sheet with a blue hem.")
      apron (Entity "feature" "the white apron" #("apron")
        "A white apron with long ties.")
      sheet-line (Entity "feature" "the sheet line" #("sheet line")
        "A line beside Jay's mat.")
      apron-line (Entity "feature" "the apron line" #("apron line")
        "A line beside Zaki's crate.")
      blue-peg (Entity "feature" "the blue peg" #("blue peg")
        "A peg with a blue mark.")
      red-peg (Entity "feature" "the red peg" #("red peg")
        "A peg with a red mark.")
      ribbon (Entity "feature" "the yellow ribbon" #("ribbon")
        "A short yellow ribbon.")}
    :fixtures [basket.id cloth patch loose stool mat crate sheet apron
               sheet-line apron-line blue-peg red-peg ribbon]
    :open-holders {cloth "on" patch "on" stool "on" mat "on" crate "on"
                   basket.id "in" sheet-line "on" apron-line "on"
                   sheet "on" apron "on"}
    :aliases {mika.id #("mika") jay.id #("jay") zaki.id #("zaki")
              basket.id #("basket" "peg basket")}
    :answers {
      "where is the basket" basket-place
      "where is the loose peg" peg-place
      "where is the sheet" sheet-place
      "where is the apron" apron-place
      "what did i promise" promises
      "who has the first turn" order-state
      "what happened to the folded cloth" test-state}
    :village v))

(setv common
  #("test the folded cloth with jay"
    "suggest following along to jay"
    "hear the apron plan from zaki"
    "promise a sheet turn to jay"
    "promise an apron turn to zaki"
    "ask mika to lend the basket"
    "return loose peg to the basket"))

(setv jay-route
  #("offer the first turn to jay"
    "carry basket to jay"
    "help jay hang the sheet first"
    "carry basket to zaki next"
    "help zaki hang the apron next"
    "finish the second turn with zaki"))

(setv zaki-route
  #("offer the apron turn first to zaki"
    "carry basket to zaki"
    "help zaki hang the apron first"
    "carry basket to jay next"
    "help jay hang the sheet next"
    "finish the sheet turn with jay"))

(setv walkthroughs
  {"jay-first-end" (+ common jay-route)
   "zaki-first-end" (+ common zaki-route)})

(setv optional-walkthroughs
  {"jay-first-end"
    (+ #("test the folded cloth with jay"
         "what happened to the folded cloth"
         "mark patch with ribbon"
         "ask jay about the folded cloth"
         "ask mika about the reed basket"
         "go to pond walk"
         "go to nettle end")
       (cut common 1 None)
       #("where is the basket" "what did i promise")
       jay-route)
   "zaki-first-end"
    (+ common
       #("where is the loose peg" "who has the first turn"
         "mark patch with ribbon" "ask mika about the reed basket")
       zaki-route)})
