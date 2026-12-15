"A little show made from a turn in the paper."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "santi-vega-pencil")
      santi (v.fact "santi-vega")
      inez (v.fact "inez-vega")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      board "vega-show-board"
      stand "vega-show-stand"
      sheet "vega-show-paper"
      dots "vega-show-dots"
      card "vega-show-card"
      card-dots "vega-show-card-dots"
      crease "vega-show-crease"
      strip "vega-show-strip")

(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (pencil.one "owner") santi.id)
             (pencil.allowed? "lend" santi.id)
             (pencil.allowed? "shift" santi.id)))
(assert (and (= (get santi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (= (get home.fields "access") "family")))
(assert (and (in inez.id (huw.targets "neighbor"))
             (= (get huw.fields "role") "bookbinder")
             (= (get bindery.fields "access") "staff")))

(setv entry-room street.id
      anchor-facts #("santi-vega-pencil" "santi-vega" "inez-vega"
                     "huw-lang" "hazel-crescent"
                     "hazelcross-21-hazel-crescent"
                     "clock-lane-bookbindery"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn paper-place [w]
  (at-item w sheet))

(defn card-place [w]
  (at-item w card))

(defn pattern-state [w]
  (cond
    (in "fold-paper" w.story)
      "The dots are inside the fold. The crease can be seen on the outside."
    (in "draw-dots" w.story)
      "The dots on the paper can be seen, and the card has a larger row of dots."
    (in "turn-paper" w.story)
      "The dots are on the side of the paper now facing up."
    True
      "Santi saw dots before the paper turned. The side facing up looks blank."))

(defn show-plan [w]
  (cond
    (in "draw-end" w.story)
      "The larger dots are on the card at the stand. The first paper is on the board."
    (in "fold-end" w.story)
      "The folded paper is at the stand, with its dots inside."
    (in "display-card" w.story)
      "The card with the larger dots is at the stand."
    (in "draw-dots" w.story)
      "The card has larger dots, but it has not been moved to the stand."
    (in "lend-pencil" w.story)
      "Santi has lent his pencil for the dot picture on the board."
    (in "choose-draw" w.story)
      "Santi chose a larger dot picture. He has not lent his pencil yet."
    (in "stand-fold" w.story)
      "The folded paper is at the stand, ready for its turn in the show."
    (in "tilt-fold" w.story)
      "The folded paper is on the board after the light test."
    (in "fold-paper" w.story)
      "The paper is folded on the stand; the dots are inside."
    (in "choose-fold" w.story)
      "Huw and Santi chose a fold for the show. The paper is still open."
    (in "compare-show" w.story)
      "The group has two ideas: draw bigger dots or make a fold."
    True
      "There is not yet a plan for the little show."))

(defn earlier-turn [w]
  (if (in "hear-santi" w.story)
      "Santi said he turned the paper and then saw a blank side."
      "Santi has not yet told you what happened to the paper."))

(setv story-type
 (connected-story
  "Santi's Vanishing Dots"
  street.id
  "‘My dots are gone!’ Santi points at a blank sheet on a low board beside Hazel Crescent. His gray pencil is in his hand. Inez is setting out a card for a little show, and Huw has stopped on his way past. A small stand waits beside the board. The paper gives a soft flap in the air."
  "Find Santi's dots and help make a little show from what happened."
  {"draw-end" #("larger-dots" "The card of larger dots is on the stand, and Santi's first paper is on the board.")
   "fold-end" #("folded-dots" "The folded paper is on the stand, with its dots hidden inside.")}
  #(
   (Beat "hear-santi" "hear-santi" santi.id
    "Santi holds up one finger. ‘There were dots, and then I turned it, and now there aren't!’ He looks from the paper to his pencil. Inez starts to lift the sheet, but Huw asks her to wait a moment. ‘Let's see which side is up first,’ he says. Santi puts his finger near a corner without touching it."
    "Santi described turning the paper before the dots disappeared."
    :pattern "listen to ?thing")

   (Beat "raise-paper" "raise-paper" huw.id
    "Huw points to the small stand. You lift the paper by two corners and rest it there, keeping the same side toward you. Light passes through it, but the dots are still too faint to count. ‘I thought that would show them,’ Huw says, with a little laugh. ‘It doesn't. We can try the other side instead.’"
    "The paper moved from the board to the stand without being turned."
    :after #("hear-santi")
    :reveal #(#(sheet stand))
    :pattern "raise the paper with ?thing")

   (Beat "turn-paper" "turn-paper" santi.id
    "You turn the paper over and lay it on the board. A row of gray dots appears. Santi's mouth opens. ‘There you are!’ He touches the board beside the first dot. Inez leans close, and Huw follows the row with his eyes. The marks did not come through the paper; they were on the other side all along."
    "The paper returned to the board with its dotted side up."
    :after #("raise-paper")
    :reveal #(#(sheet board) #(dots sheet))
    :pattern "turn the paper with ?thing")

   (Beat "compare-show" "compare-show" inez.id
    "Inez holds the blank card beside the dots. ‘We could make them bigger so people can see them from here.’ Huw points to the paper. ‘Or fold the dots inside and let a turn hide them for the show.’ Santi likes both ideas. Inez asks you to help him pick one; she leaves the card on the board."
    "Inez and Huw offered a drawing and a folding idea."
    :after #("turn-paper")
    :pattern "talk about the show with ?thing")

   (Beat "choose-draw" "choose-draw" santi.id
    "Santi spreads his hands wide. ‘Big dots!’ He wants the new row on the card, where someone standing back can see it. Inez smiles and makes space beside the first paper. Santi still has his pencil, and the card is still blank. He looks at you to see whether you want to help make the marks."
    "Santi chose the larger dot picture; nothing moved."
    :after #("compare-show") :group "show-choice"
    :pattern "choose bigger dots with ?thing")

   (Beat "lend-pencil" "lend-pencil" santi.id
    "‘Can I use your pencil here?’ you ask. Santi nods and lays his gray pencil on the board beside the card. ‘Give it back when we're done,’ he says. The wood is light in your fingers. Inez keeps the card from sliding with one hand while Santi points to the first dot on his paper."
    "Santi lent his pencil for use at the board."
    :after #("choose-draw")
    :reveal #(#(pencil.id board))
    :pattern "borrow the pencil from ?thing")

   (Beat "draw-dots" "draw-dots" card
    "You use Santi's pencil to make a row of large gray dots on the card. Santi counts along in his bright voice, sometimes getting ahead of your hand. Inez turns the card toward him when you finish. He points from the small row to the large one. You set the pencil back on the board beside the paper."
    "The card gained a larger row of dots."
    :after #("lend-pencil")
    :reveal #(#(card-dots card))
    :pattern "trace dots on ?thing")

   (Beat "display-card" "display-card" inez.id
    "Inez lifts the card by its edges and places it on the stand. From a few steps away, the larger dots are easy to pick out. Santi stands beside you and counts them once more. The small dots remain on the paper on the board, and his pencil rests there too. ‘That's the one I want people to see,’ he says."
    "Inez moved the marked card from the board to the stand."
    :after #("draw-dots")
    :reveal #(#(card stand))
    :pattern "set the dot card with ?thing")

   (Beat "draw-end" "draw-end" santi.id
    "Santi points at his little row, then at the big row on the stand. ‘Small, big!’ he calls, and gives each word a tap on his knee. Inez stands back to be his first audience. Huw joins in with two quiet taps. Santi gives a bow so quickly that his boots scuff the paving, and then he grins at you."
    "Santi showed the two sizes of dots."
    :after #("display-card")
    :pattern "show the bigger dots with ?thing")

   (Beat "choose-fold" "choose-fold" huw.id
    "Huw bends one finger like a fold, without touching the sheet. Santi watches the finger hide behind Huw's hand and laughs. ‘That one,’ he says. Inez wants a clear place for the paper when the audience comes close, so she points to the stand. The sheet remains open on the board; nobody has folded it yet."
    "Santi chose a folding show; nothing moved."
    :after #("compare-show") :group "show-choice"
    :pattern "choose a fold with ?thing")

   (Beat "fold-paper" "fold-paper" huw.id
    "You bring the two short edges of the paper together while Huw holds one corner steady. The dots meet on the inside. You press the fold with a finger and set the paper on the stand. Santi peers at the plain outside. ‘Gone again!’ he says. This time he knows where to look when the paper opens."
    "The folded paper moved to the stand with the dots inside."
    :after #("choose-fold")
    :reveal #(#(sheet stand) #(dots None) #(crease sheet))
    :pattern "fold the paper with ?thing")

   (Beat "tilt-fold" "tilt-fold" huw.id
    "Huw asks you to lift the folded paper from the stand and tilt it over the board. The crease makes a thin line of shade. Santi leans to one side, then the other, and sees the line change. ‘It moves!’ he says. You rest the folded paper on the board, still closed, so he can try the view."
    "The folded paper moved to the board for a light test."
    :after #("fold-paper")
    :reveal #(#(sheet board))
    :pattern "tilt the fold with ?thing")

   (Beat "stand-fold" "stand-fold" inez.id
    "Inez helps you stand the folded paper on its edge at the small stand. Santi crouches until his eyes are level with the crease. ‘A little roof,’ he says. Huw turns his head to see it too, but leaves the paper where you placed it. The dots are still inside, waiting for Santi to open the fold."
    "The folded paper moved from the board to the stand."
    :after #("tilt-fold")
    :reveal #(#(sheet stand))
    :pattern "stand the fold with ?thing")

   (Beat "fold-end" "fold-end" santi.id
    "Santi holds his hands apart, then brings them together like the paper. ‘Now you see them, now you don't!’ he says. Inez gives a soft clap, and Huw makes his own hands into a little roof. Santi wants to leave the folded paper standing for his audience to see before he opens it. Its crease catches the light."
    "Santi showed how the fold can hide the dots."
    :after #("stand-fold")
    :pattern "show the hiding fold with ?thing")

   (Beat "ask-about-turn" "ask-about-turn" santi.id
    "Santi shows you the turn he made earlier, using his hands instead of the paper. One palm faces up, then the other. ‘I thought the dots fell off,’ he says. He looks at his fingers and laughs. Inez asks whether they made a sound when they fell. Santi shakes his head. ‘No sound. That was funny.’"
    "Santi described what he thought after his first turn."
    :after #("turn-paper")
    :pattern "ask ?thing about the turn")

   (Beat "ask-about-fold" "ask-about-fold" huw.id
    "Huw holds his hands close together. ‘A fold can hide a mark without rubbing it out,’ he says. ‘It can also make a line that catches shade.’ He speaks softly, as if he is telling you a small secret. Santi tries the shape with his own hands. Huw lets him work it out without taking hold of them."
    "Huw described what a fold can do."
    :after #("compare-show")
    :pattern "ask ?thing about folds")

   (Beat "ask-about-audience" "ask-about-audience" inez.id
    "‘A show can be very small,’ Inez says. ‘One person can point, and another can watch.’ She takes two steps back and holds her hands at her sides to show where an audience might stand. ‘Santi likes to tell people what he sees. I want to leave him time to do that, not speak over him.’"
    "Inez explained what she wants for Santi's audience."
    :after #("compare-show")
    :pattern "ask ?thing about the audience")

   (Beat "make-strip" "make-strip" inez.id
    "Inez takes a spare strip of paper from her pocket and lays it on the board. ‘Let's give the audience a way to try the light too.’ The strip has no marks on it. She bends one end upward with her fingertip, then lets it lie flat. Santi follows the little movement with his eyes."
    "Inez placed a spare paper strip on the board."
    :after #("compare-show")
    :reveal #(#(strip board))
    :pattern "find a spare strip with ?thing")

   (Beat "move-strip" "move-strip" strip
    "You lift the spare strip and rest it on the small stand. Its edge throws a narrow line of shade. Inez shifts her head, and the line looks different from where she stands. ‘That can be for someone else to try,’ she says. Santi reaches toward the line, then stops and looks at his own shadow instead."
    "The spare strip moved from the board to the stand."
    :after #("make-strip")
    :reveal #(#(strip stand))
    :pattern "rest the strip on the stand with ?thing")

   (Beat "ask-about-sound" "ask-about-sound" santi.id
    "‘What sound should the show have?’ you ask. Santi taps one boot, then the other. ‘This one!’ He tries a quick pair of taps and waits for you to answer with your feet. Inez joins in more slowly. Santi listens, then makes a long quiet pause before his next tap. Huw smiles at the change."
    "Santi invented a tapping sound and a pause for the show."
    :after #("compare-show")
    :pattern "ask ?thing for a show sound")

   (Beat "ask-about-keeping" "ask-about-keeping" inez.id
    "Inez says she likes a place for things when a show is over. ‘A flat card can lie flat; a folded sheet may need a little more room,’ she says. She holds her hands apart to show the difference. ‘Santi can tell me what he wants to keep.’ He nods, but says he wants to play first."
    "Inez considered room for the things after the show."
    :after #("compare-show")
    :pattern "ask ?thing about keeping the show")
   )
  :rooms [street.id home.id bindery.id]
  :closed [home.id bindery.id]
  :cast {santi.id street.id inez.id street.id huw.id street.id}
  :props {pencil.id santi.id
          board street.id stand street.id sheet board dots None
          card board card-dots None crease None strip None}
  :local {
    board (Entity "feature" "the low board" #("board")
           "A low board with room for paper and a card.")
    stand (Entity "feature" "the small stand" #("stand")
           "A small stand beside the board, where a show can be seen.")
    sheet (Entity "feature" "the paper" #("paper" "sheet")
           "A light sheet of paper with a mark on one side.")
    dots (Entity "feature" "the dot pattern" #("dots" "pattern")
          "A row of small gray dots made by Santi.")
    card (Entity "feature" "the card" #("card")
          "A card large enough for a row of dots.")
    card-dots (Entity "feature" "the larger dots" #("larger dots" "big dots")
               "A row of gray dots, larger than Santi's first row.")
    crease (Entity "feature" "the fold crease" #("crease")
            "A line where the paper has been folded.")
    strip (Entity "feature" "the spare strip" #("strip")
           "A narrow strip of plain paper.")}
  :fixtures [pencil.id board stand sheet dots card card-dots crease strip]
  :open-holders {board "on" stand "on" sheet "on" card "on"}
  :aliases {santi.id #("santi") inez.id #("inez") huw.id #("huw")
            pencil.id #("pencil")}
  :answers {"where is santis pencil" pencil-place
            "where is the paper" paper-place
            "where is the card" card-place
            "what happened to the dots" pattern-state
            "what is the show plan" show-plan
            "what did santi see" earlier-turn}
  :village v))

(setv common
 #("listen to santi"
   "where is the paper"
   "raise the paper with huw"
   "where is the paper"
   "turn the paper with santi"
   "what happened to the dots"
   "talk about the show with inez"))

(setv draw-route
 #("choose bigger dots with santi"
   "where is santis pencil"
   "borrow the pencil from santi"
   "where is santis pencil"
   "trace dots on card"
   "what happened to the dots"
   "set the dot card with inez"
   "where is the card"
   "show the bigger dots with santi"))

(setv fold-route
 #("choose a fold with huw"
   "what is the show plan"
   "fold the paper with huw"
   "what happened to the dots"
   "tilt the fold with huw"
   "where is the paper"
   "stand the fold with inez"
   "where is the paper"
   "show the hiding fold with santi"))

(setv walkthroughs
 {"draw-end" (+ common draw-route)
  "fold-end" (+ common fold-route)})

(setv optional-talk
 #("ask santi about the turn"
   "ask huw about folds"
   "ask inez about the audience"
   "find a spare strip with inez"
   "rest the strip on the stand with strip"
   "ask santi for a show sound"
   "ask inez about keeping the show"
   "what did santi see"))

(setv optional-walkthroughs
 {"draw-end" (+ common optional-talk draw-route)
  "fold-end" (+ common optional-talk fold-route)})
