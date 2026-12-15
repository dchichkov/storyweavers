"An oval, a card, and a small mistake on Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazelcross-27-cross-piece-doormat")
      home (v.fact "hazelcross-27-cross-piece")
      street (v.fact "cross-piece")
      road (v.fact "long-paddock")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      card "cross-card-picture"
      board "cross-card-flat-board"
      crease "cross-card-folding-board"
      slot "cross-card-display-slot"
      chalk "cross-card-blue-chalk"
      line "cross-card-new-line")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" deniz.id))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("hazelcross-27-cross-piece-doormat"
                     "hazelcross-27-cross-piece"
                     "cross-piece"
                     "long-paddock"
                     "deniz-lowe"
                     "oded-lowe"))

(defn card-place [w]
  (at-item w card))

(defn mat-state [w]
  (if (= (.get w.positions card) mat.id)
    "The card lies on the doormat, blank side up. The mat is still at 27 Cross Piece."
    "The card is no longer on the doormat. The mat remains at 27 Cross Piece."))

(defn drawing-state [w]
  (cond
    (in "draw-line" w.story)
      "The blue oval has a new chalk line across the rubbed place."
    (in "fold-picture" w.story)
      "Oded's blue oval is folded into a standing picture; the rubbed place is inside the fold."
    (in "turn-card" w.story)
      "The blue oval is on the other side of the card. A strip of it has rubbed away."
    True
      "The side Oded saw after the fall looked blank. The other side has not been checked."))

(defn plan-state [w]
  (cond
    (in "choose-redraw" w.story)
      "Oded chose a flat picture with a new chalk line."
    (in "choose-fold" w.story)
      "Oded chose a standing picture with the rubbed place folded inside."
    (in "compare-ideas" w.story)
      "Oded has two ideas: redraw the rubbed line, or fold the card into a standing picture."
    True
      "Oded has not chosen what to do with the card."))

(defn witness-state [w]
  (cond
    (in "turn-card" w.story)
      "Oded first saw the blank side after the fall. When the card was turned, he found the blue oval on the other side."
    (in "point-corner" w.story)
      "Oded saw a little blue at the edge. He has not yet seen the other side."
    (in "hear-fall" w.story)
      "Deniz saw the card turn as it fell. Oded saw the blank side afterward."
    True
      "Oded saw a blank side when the card fell. He thinks his picture may be gone."))

(defn line-place [w]
  (if (in "draw-line" w.story)
    (at-item w line)
    "There is no new chalk line yet."))

(setv story-type
  (connected-story
    "Oded and the Blue Oval"
    street.id
    "A card lands blank side up on the blue doormat at 27 Cross Piece. Oded stops with one boot in the air. ‘Oh. My picture is gone!’ he says.

Deniz is beside him on the front path, and you are on the public street. A small board, a folding board, a display slot and a piece of blue chalk wait on the path. Oded had meant to show Deniz something before they went in."
    "Find out what happened to Oded's picture, then help him give it a form he likes."
    {"flat-end" #("flat-picture" "The card rests flat, with a new blue line on its face.")
     "standing-end" #("standing-picture" "The folded card stands in the slot, with its rubbed place inside.")}
    #((Beat "hear-card" "hear-card" oded.id
        "Oded lowers his boot without touching the card. ‘I was going to wipe my feet, then show Deniz. It slipped when I took it out of my pocket.’ He points at the blank side. ‘I think the mat rubbed the whole picture off.’ His voice is small, but he stays beside you rather than going after the card."
        "Oded thinks the picture has rubbed away."
        :pattern "hear ?thing about the card")
      (Beat "hear-fall" "hear-fall" deniz.id
        "Deniz watches Oded's face, then looks toward the mat. ‘I saw the card turn in the air,’ they say. ‘I didn't see which side was up before it fell.’ They crouch at the edge of the path and tip their head. A little blue shows at one corner, though the broad side facing up is still white."
        "Deniz saw the card turn and noticed blue at a corner."
        :after #("hear-card") :pattern "hear ?thing about the fall")
      (Beat "point-corner" "point-corner" oded.id
        "You point out the blue corner to Oded. He crouches too, his glasses slipping a little down his nose. ‘That's my blue,’ he says, and pushes them back. ‘But it could just be a bit at the edge.’ Deniz agrees that the corner alone doesn't show what is on the other side. Oded asks them to pick the card up."
        "The blue corner gives Oded a reason to check."
        :after #("hear-fall") :pattern "point out the corner to ?thing")
      (Beat "recover-card" "recover-card" deniz.id
        "Deniz reaches down at the doorway, lifts the card off the coir and brings it to you on the path. They pass it into your hands with the white side still up. ‘You noticed that bit with us. Will you turn it over?’ Oded leans close, keeping his hands behind his back. The oval mat stays where it is."
        "Deniz recovered the card and handed it to the visitor."
        :after #("point-corner") :reveal #(#(card "pack"))
        :pattern "invite ?thing to recover the card")
      (Beat "turn-card" "turn-card" card
        "You turn the card over. A blue oval fills most of the small sheet, with a little gray edge around it. Part of the blue line has rubbed away, and a soft blue smear crosses the white card. ‘It isn't all gone!’ Oded says. Then he sees the gap. ‘But that was the round bit I liked best.’"
        "The drawing was still there, with a rubbed gap."
        :after #("recover-card") :carry #(card) :pattern "turn over ?thing")
      (Beat "follow-edge" "follow-edge" oded.id
        "You follow the edge of the oval with a finger, stopping before the rubbed patch. Oded follows it from the other end. His finger stops at the same place. ‘The two ends still point at each other,’ he says. Deniz smiles. ‘They do. And there's enough card below the picture to make a fold, if you want one.’"
        "Oded found the ends of the rubbed line and room for a fold."
        :after #("turn-card") :carry #(card)
        :pattern "follow the blue edge with ?thing")
      (Beat "compare-ideas" "compare-ideas" oded.id
        "Oded holds his fingers apart over the gap. ‘We could draw the line again. Then it could lie flat.’ He bends his fingers like a little roof. ‘Or we could fold the bottom back and make it stand. The rubbed bit would be inside.’ Deniz lets him consider both. The card remains in your hands; nothing has been folded or drawn yet."
        "Oded considered a new line and a standing fold."
        :after #("follow-edge") :carry #(card)
        :pattern "compare the two ideas with ?thing")

      (Beat "choose-redraw" "choose-redraw" oded.id
        "‘The line,’ Oded says. ‘I want the whole round shape to show.’ He points to the flat board and the short piece of blue chalk. Deniz asks if he would like you to draw while he watches the ends of the gap. He nods. For now the card is still in your hands, and the chalk is still on the board."
        "Oded chose to redraw the oval."
        :after #("compare-ideas") :group "picture-choice"
        :pattern "choose to redraw with ?thing")
      (Beat "lay-card" "lay-card" oded.id
        "At Oded's invitation, you lay the card face up on the flat board. He puts one finger beside the paper, not on the drawing, to keep it from sliding. The board gives the card a firm place to rest. ‘Start here,’ he says, pointing to one end of the broken blue line. The short chalk waits beside the card."
        "The card is face up on the flat board."
        :after #("choose-redraw") :carry #(card)
        :reveal #(#(card board))
        :pattern "lay the card flat with ?thing")
      (Beat "draw-line" "draw-line" card
        "You take the blue chalk and draw between the two ends. The first stroke is pale, so you go over it once, slowly. Oded watches the curve meet the old line. ‘There!’ he says. A few blue crumbs gather on the board. You set the chalk beside the card again; the new line is a little darker than the old one."
        "A new chalk line joins the ends of the oval."
        :after #("lay-card") :reveal #(#(line card))
        :pattern "redraw the oval on ?thing")
      (Beat "follow-new-line" "follow-new-line" oded.id
        "Oded follows the oval with his eyes, moving his head as he goes. At the new line he stops. ‘I can tell which bit you drew,’ he says. For a moment Deniz waits. Then he smiles. ‘That's good. You helped me make it.’ He brushes the loose crumbs off the board without brushing the picture."
        "Oded recognized the new line as the visitor's work."
        :after #("draw-line") :pattern "follow the new line with ?thing")
      (Beat "flat-end" "flat-end" deniz.id
        "Deniz bends over the board. ‘That's our mat,’ they say. Oded points out the gray edge and the blue that is darker in one place. ‘Now you can see all of it at once.’ Deniz thanks him, and he leaves the card flat on the board a little longer, turning it so they can enjoy the shape together."
        "Oded's repaired picture remains flat on the board."
        :after #("follow-new-line") :pattern "show the flat picture to ?thing")

      (Beat "choose-fold" "choose-fold" oded.id
        "Oded bends a finger into a little roof again. ‘I want it to stand up. The gap can be inside, like a secret.’ Deniz holds the folding board steady for him to see. He asks you to make the fold because he wants to watch where the blue line goes. The card is still in your hands, unchanged."
        "Oded chose to fold the card into a standing picture."
        :after #("compare-ideas") :group "picture-choice"
        :pattern "choose to fold with ?thing")
      (Beat "lay-for-fold" "lay-for-fold" oded.id
        "You set the card face up on the folding board. Oded points to the blank strip below the oval. ‘That much can go under,’ he says. Deniz steadies the board with one hand while you line the paper up with its straight edge. The rubbed part is still showing; you have not made the fold yet."
        "The card is on the folding board, ready to crease."
        :after #("choose-fold") :carry #(card)
        :reveal #(#(card crease))
        :pattern "place the card for folding with ?thing")
      (Beat "fold-picture" "fold-picture" card
        "You bend the lower part of the card back against the straight edge. The paper makes a crisp little sound as you press the crease. Oded peers at the front. The rubbed patch is tucked inside, while the upper blue curve and gray edge still show. ‘It looks like the top of the mat,’ he says, pleased."
        "The card now has a crease that hides the rubbed patch."
        :after #("lay-for-fold") :pattern "crease the bottom of ?thing")
      (Beat "stand-picture" "stand-picture" oded.id
        "Oded points to the small display slot beside the boards. You lift the folded card from the folding board and settle its lower edge in the slot. It stands with the blue curve facing him. He moves a step to one side, then back again. ‘It stays up!’ he says, holding his hands clear of it."
        "The folded card stands in the display slot."
        :after #("fold-picture") :reveal #(#(card slot))
        :pattern "stand the folded picture with ?thing")
      (Beat "standing-end" "standing-end" deniz.id
        "Deniz comes around to the front of the little standing picture. ‘I know that blue,’ they say. Oded shows them the gray edge with a finger, without touching the chalk. ‘The rest is folded behind it.’ Deniz crouches until their eyes are level with the card. Oded leaves it standing in the slot for them to see."
        "Oded's folded picture remains standing in the slot."
        :after #("stand-picture") :pattern "show the standing picture to ?thing")

      (Beat "ask-picture" "ask-picture" oded.id
        "‘I drew our mat because Deniz always wipes their boots there,’ Oded says. ‘I was going to show them before we went in.’ He makes an oval in the air with both hands. ‘I wanted it blue, but without a shine.’ Deniz hears him and gives a quick smile. The card was a surprise, not a plan for a new mat."
        "Oded explained why he drew the mat."
        :after #("turn-card") :pattern "ask ?thing why he drew the mat")
      (Beat "ask-coir" "ask-coir" deniz.id
        "Deniz points toward the doorway. ‘It's coir,’ they say. ‘Those little fibres are good for wiping boots. They can catch at chalk on a card, too.’ Oded rubs his finger and thumb together, trying to remember how the mat felt under his boots. Deniz says he can look at the blue line rather than guess what each of the fibres did."
        "Deniz described the coir and the chalk."
        :after #("turn-card") :pattern "ask ?thing about the coir")
      (Beat "ask-voice" "ask-voice" oded.id
        "Oded says he called the card blank because that was what he could see. ‘I didn't know it turned over. I was ready to feel bad before I looked at the back.’ He laughs a little at himself. ‘Next time I'll ask to see both sides.’ Deniz says they didn't know which side had been up before the fall either."
        "Oded explained his first guess."
        :after #("turn-card") :pattern "ask ?thing about his first guess")
      (Beat "ask-paint" "ask-paint" deniz.id
        "Deniz looks at the chalk. ‘At work I often have to look closely at a colour. Two shades of blue can be near each other without being the same.’ They hold a finger beside the piece of chalk, then pull it away. ‘Oded picked this blue himself. I like the gray edge he added, too.’ Oded grins at their kind words."
        "Deniz noticed Oded's choice of blue and gray."
        :after #("turn-card") :pattern "ask ?thing about the blue"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {deniz.id street.id oded.id street.id}
    :props {mat.id home.id
            card mat.id
            board street.id
            crease street.id
            slot street.id
            chalk board
            line None}
    :local {card (Entity "feature" "the picture card" #("card" "picture")
                   "A small card with a white side and a blue picture on the other.")
            board (Entity "feature" "the flat board" #("flat board" "board")
                    "A small, firm board on the path.")
            crease (Entity "feature" "the folding board" #("folding board")
                     "A board with a straight edge for folding paper.")
            slot (Entity "feature" "the display slot" #("slot" "display slot")
                   "A small wooden support with a slot for a card.")
            chalk (Entity "feature" "the blue chalk" #("chalk" "blue chalk")
                    "A short piece of blue chalk.")
            line (Entity "feature" "the new chalk line" #("new line" "chalk line")
                   "A blue chalk line on the picture card.")}
    :fixtures [mat.id card board crease slot chalk line]
    :open-holders {mat.id "on" board "on" crease "on" slot "on" card "on"}
    :aliases {deniz.id #("deniz") oded.id #("oded") mat.id #("doormat" "mat")}
    :answers {"where is the card" card-place
              "what is on the mat" mat-state
              "what happened to the drawing" drawing-state
              "what is oded planning" plan-state
              "what did oded see" witness-state
              "where is the new line" line-place}
    :village v))

(setv common
  #("hear oded about the card"
    "hear deniz about the fall"
    "point out the corner to oded"
    "invite deniz to recover the card"
    "turn over card"
    "follow the blue edge with oded"
    "compare the two ideas with oded"))

(setv walkthroughs
  {"flat-end"
    (+ common #("choose to redraw with oded"
                "lay the card flat with oded"
                "redraw the oval on card"
                "follow the new line with oded"
                "show the flat picture to deniz"))
   "standing-end"
    (+ common #("choose to fold with oded"
                "place the card for folding with oded"
                "crease the bottom of card"
                "stand the folded picture with oded"
                "show the standing picture to deniz"))})

(setv optional-walkthroughs
  {"flat-end"
    (+ common #("ask oded why he drew the mat"
                "ask deniz about the coir"
                "ask oded about his first guess"
                "ask deniz about the blue"
                "go to long paddock"
                "go to cross piece"
                "choose to redraw with oded"
                "lay the card flat with oded"
                "redraw the oval on card"
                "follow the new line with oded"
                "show the flat picture to deniz"))
   "standing-end"
    (+ common #("ask oded why he drew the mat"
                "ask deniz about the coir"
                "ask oded about his first guess"
                "ask deniz about the blue"
                "choose to fold with oded"
                "place the card for folding with oded"
                "crease the bottom of card"
                "stand the folded picture with oded"
                "show the standing picture to deniz"))})
