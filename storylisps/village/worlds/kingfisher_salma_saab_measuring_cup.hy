"A wide gift, a green cup, and a change of direction."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cup (v.fact "salma-saab-measuring-cup")
      salma (v.fact "salma-saab")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      sue (v.fact "sue-hale")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road"))

(assert (= (cup.one "owner") salma.id))
(assert (and (= (cup.attribute "base") "steel")
             (= (cup.attribute "loan") "ask")
             (cup.allowed? "shift" salma.id)
             (cup.allowed? "lend" salma.id)))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (= (get sue.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))
             (= (get salma.fields "role") "cook")))

(setv entry-room street.id
      anchor-facts #("salma-saab-measuring-cup" "salma-saab" "beni-saab"
                     "fia-saab" "sue-hale" "kingfisher-way" "leat-road"
                     "kingfisher-21-kingfisher-way")
      mat "wide-gift-mat"
      box "wide-gift-box"
      bench "wide-gift-bench"
      tray "wide-gift-tray"
      paper "wide-gift-paper")

(defn gift-place [w] (at-item w tray))
(defn cup-place [w] (at-item w cup.id))
(defn sue-place [w] (at-item w sue.id))

(defn paper-state [w]
  (cond
    (= (.get w.positions paper) mat)
      "The paper is open on the mat. Two short lines and a little sun show which side of the tray Fia wants facing the light."
    (in "read-paper" w.story)
      "Fia folded the paper away. You saw two short lines and a little sun: she wants the broad side facing the light."
    (in "fold-paper" w.story)
      "Fia folded the paper away before you read its marks."
    True
      "A corner of Fia's folded paper is caught under the tray. Its marks aren't visible."))

(defn box-state [w]
  (cond
    (in "test-box" w.story)
      (+ "Beni tried the tray across the box. Its wide edge hung over, so the box didn't make a good carrier. "
         (at-item w tray))
    True
      "Beni hasn't tried the tray on the box."))

(defn travel-state [w]
  (cond
    (in "invite-sue" w.story)
      "Sue agreed to walk over to Kingfisher Way. Beni didn't carry the tray to her."
    (in "carry-tray" w.story)
      "You and Beni carried the tray to Leat Road. Sue didn't have to walk over for it."
    (in "choose-sue" w.story)
      "Beni suggested asking Sue to come over. She hasn't been asked yet."
    (in "choose-carry" w.story)
      "Beni agreed to carry one end with you. The tray hasn't left the box yet."
    True
      "No one has chosen who will travel with or toward the tray."))

(setv story-type
  (connected-story
    "The Green Cup and the Wide Gift"
    street.id
    "A corner of paper snaps in the breeze, and Fia catches at it just as a wide wooden tray tips on its mat. Beni reaches for the other edge. Salma stands beside them with her green measuring cup. The tray is a gift for Sue, but it is much wider than Fia expected. Sue is on Leat Road, and the family must find a way to bring her and the gift together."
    "Help the family make a real arrangement for Sue and her wide gift."
    {"sue-end" #("sue-comes" "Sue has her gift on Kingfisher Way, with room to see its broad side.")
     "carry-end" #("gift-travels" "Sue has her gift on Leat Road, resting on the low bench.")}
    #((Beat "catch-corner" "catch-corner" fia.id
        "You hold the tray steady while Fia frees the paper from under its edge. She opens it on the mat and puts a finger on each corner. Two short lines and a little sun are drawn inside. ‘Don't let it fly yet,’ she says. ‘That's the side I want Sue to see.’ Beni keeps one hand on the wide wooden tray."
        "Fia opened her paper on the mat."
        :reveal #(#(paper mat))
        :pattern "catch the corner with ?thing")

      (Beat "read-paper" "read-paper" paper
        "The lines run along the broad side of a little drawing of the tray. The sun is on that side too. Fia points without covering it. ‘The wide side should face the light. Then Sue can see the birds on it.’ The marks are only a plan for this gift, not marks on Salma's cup or on the street."
        "You saw Fia's plan for the broad side."
        :after #("catch-corner")
        :pattern "read the marks on ?thing")

      (Beat "fold-paper" "fold-paper" fia.id
        "Fia folds the paper into a small square before the breeze can lift it again. She slips it into her pocket. ‘Now both hands are free,’ she says, pressing the pocket shut. Beni eases his hand off the tray and points at a low box nearby. The drawing is no longer open for you to inspect."
        "Fia folded the paper away."
        :after #("catch-corner")
        :reveal #(#(paper None))
        :pattern "fold the paper with ?thing")

      (Beat "test-box" "test-box" beni.id
        "Beni thinks the tray will fit if it goes across the box at an angle. You help him lift it onto the box. Wood taps wood; one long edge hangs well beyond the side, and the box rocks when he tries to lift it. ‘Oh,’ he says. ‘I was looking at the short end.’ He sets the box flat again, with the tray still across it."
        "Beni's slanted arrangement left the tray hanging over the edge."
        :after #("fold-paper")
        :reveal #(#(tray box))
        :pattern "test the box with ?thing")

      (Beat "measure-edge" "measure-edge" salma.id
        "Salma brings her cup to the edge hanging over the box. ‘Let's use something we can both see,’ she says. She holds the cup against the edge, then sets it on the mat beside the box. The tray reaches farther than a cup's width beyond the box. Beni stops trying to lift the box. Fia leans down for a better view."
        "Salma used her cup to show the overhang and set it on the mat."
        :after #("test-box")
        :reveal #(#(cup.id mat))
        :pattern "measure the edge with ?thing")

      (Beat "trace-route" "trace-route" beni.id
        "You trace the way to Leat Road with Beni. He spreads his hands as wide as the tray. ‘I can't carry this on the box by myself. You could take one end while I take the other.’ Salma points along the street. ‘Or we could ask Sue to walk over and see it here.’ Beni looks from the tray to the road. Neither plan has moved it."
        "Beni and Salma offered two ways to bring Sue and the tray together."
        :after #("measure-edge")
        :pattern "trace the route with ?thing")

      (Beat "cup-talk" "cup-talk" salma.id
        "Salma turns the green cup so you can see its plain side. ‘It's mine. I brought it out because I was measuring,’ she says. ‘It was handy for showing Beni the edge, too.’ She smiles at his doubtful look. ‘I didn't say the cup made the tray any smaller.’ Its steel base catches a little soft light on the mat."
        "Salma explained why she used her cup."
        :after #("measure-edge")
        :pattern "ask ?thing about her cup")

      (Beat "fia-wish" "fia-wish" fia.id
        "Fia runs a finger just above the painted birds on the tray. ‘I made these for Sue to see while she has tea,’ she says. ‘I want her to notice the little one as well as the big one.’ She bends close to the edge, then straightens. ‘It's a very wide picture. I didn't think about that when I started.’"
        "Fia wants Sue to notice both painted birds."
        :after #("catch-corner")
        :pattern "ask ?thing about the birds")

      (Beat "box-talk" "box-talk" beni.id
        "Beni holds his hands a short distance apart. ‘That's the end I saw first. I thought the rest would follow it onto the box.’ He spreads his hands farther apart and laughs at himself. ‘I should have looked at the other side before I asked you to lift.’ The overhang was what made him stop, not the weight of the cup."
        "Beni explained his mistake about the tray's width."
        :after #("test-box")
        :pattern "ask ?thing about the box")

      (Beat "hook-talk" "hook-talk" salma.id
        "‘The cup has a hook at home,’ Salma says. ‘I brought it out with me today.’ She rubs a thumb over her apron. ‘When I'm cooking, I use it to measure. For this job I only wanted a width we could see without guessing.’ She lets Beni look at the cup without asking him to take it."
        "Salma described the cup's usual place and use."
        :after #("measure-edge")
        :pattern "ask ?thing about the hook")

      (Beat "remember-paper" "remember-paper" fia.id
        "You tell Fia what you saw on her paper: two lines and a sun by the broad side. She gives a quick smile. ‘Yes. The little bird is over there, near the edge. I don't want it turned away from Sue.’ Fia pats her closed pocket but doesn't open the paper again. The drawing remains tucked away."
        "You and Fia recalled the drawing."
        :after #("read-paper" "fold-paper")
        :pattern "remember the drawing with ?thing")

      (Beat "choose-sue" "choose-sue" beni.id
        "‘Let's ask Sue to come to the tray,’ Beni says. He looks toward Leat Road, then at the box. ‘If she wants to walk over, we can set it down here for her to see. If she doesn't, we'll have to think again.’ He leaves both hands at his sides. The tray is still across the box; Sue hasn't been asked."
        "Beni chose to ask whether Sue will come over."
        :after #("trace-route")
        :group "wide-gift-choice"
        :pattern "choose to invite sue with ?thing")

      (Beat "invite-sue" "invite-sue" sue.id
        "You find Sue on Leat Road and tell her that Fia has a wide gift on Kingfisher Way. ‘A gift too wide for a box?’ she says. ‘Now I have to see it.’ She agrees to walk over and sets off at her quick pace. She goes ahead toward the others; you can follow when you're ready. The tray has not traveled."
        "Sue agreed to come and walked to Kingfisher Way."
        :after #("choose-sue")
        :reveal #(#(sue.id street.id))
        :pattern "invite ?thing to kingfisher way")

      (Beat "settle-tray" "settle-tray" sue.id
        "Sue waits while you and Beni lift the tray off the box. Together you set it flat on the mat, with its broad painted side toward her and the light. The box gives a little sound as its weight comes off. Sue bends her head, and Fia points out the smaller bird without touching the paint. Salma's cup remains beside the tray."
        "You and Beni set the tray on the mat for Sue."
        :after #("invite-sue")
        :reveal #(#(tray mat))
        :pattern "settle the tray for ?thing")

      (Beat "sue-end" "sue-end" sue.id
        "‘There's the little one,’ Sue says, following Fia's finger. ‘I might have missed it from the other end.’ Fia tells her the tray is a gift, and Sue accepts it with a happy laugh. She leaves it on the mat for the moment so they can look together. Beni pushes the empty box aside with his foot."
        "Sue accepted the tray and left it on the mat for the moment."
        :after #("settle-tray")
        :pattern "offer the gift here to ?thing")

      (Beat "choose-carry" "choose-carry" beni.id
        "Beni puts one hand near each end of the tray, without lifting it. ‘If you take that end, I'll take this one. We can leave the box behind and carry the tray between us.’ Salma asks him to make sure you both have a grip before starting. He nods. The tray remains on the box while you get ready."
        "Beni chose to carry the tray with you."
        :after #("trace-route")
        :group "wide-gift-choice"
        :pattern "choose to carry with ?thing")

      (Beat "carry-tray" "carry-tray" beni.id
        "You take one end and Beni takes the other. Together you lift the tray clear of the box and carry it along Kingfisher Way to Leat Road. The painted side stays up between you. Outside, near Sue, you set it down for a moment. Beni opens and closes his hands. ‘That's better than relying on the box,’ he says."
        "You and Beni carried the tray to Leat Road."
        :after #("choose-carry")
        :reveal #(#(tray road.id) #(beni.id road.id))
        :pattern "carry the tray with ?thing")

      (Beat "bench-tray" "bench-tray" beni.id
        "On Leat Road, you and Beni lift the tray once more and set it on the low bench. He turns it so Sue can see the broad painted side in the light. ‘There,’ he says, stepping back to make room for her. The bench supports the tray without the rocking that stopped him lifting the box. Sue comes closer to look."
        "You and Beni placed the tray on the bench."
        :after #("carry-tray")
        :reveal #(#(tray bench))
        :pattern "place the tray on the bench with ?thing")

      (Beat "carry-end" "carry-end" sue.id
        "Beni tells Sue that Fia painted the tray for her. Sue studies the birds, then smiles. ‘Please tell Fia I found the small one too.’ She accepts the gift and leaves it on the bench while she looks at the paint. Beni points out the edge that would not fit over the box. ‘I believe it,’ Sue says."
        "Sue accepted the tray on the bench."
        :after #("bench-tray")
        :pattern "offer the gift there to ?thing")

      (Beat "sue-talk" "sue-talk" sue.id
        "Sue says she likes to have tea where she can see the light. ‘A bird might sit still long enough for me to look at it, or it might not. A picture is more gentle on my eyes.’ She makes a little frame with her hands. ‘A small bird can be easy to miss when there's a big one beside it.’"
        "Sue described what she likes to see with her tea."
        :pattern "ask ?thing about the light")

      (Beat "work-talk" "work-talk" beni.id
        "Beni taps the side of his boot. ‘At the boat workshop I have to look at both ends of a piece before I decide how it will sit,’ he says. ‘Today I looked at one end and thought I knew the rest.’ He gives you a quick smile. ‘A box doesn't become wider just because I want it to.’"
        "Beni compared his first guess with his work."
        :after #("test-box")
        :pattern "ask ?thing about his work"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {salma.id street.id
           beni.id street.id
           fia.id street.id
           sue.id road.id}
    :props {cup.id salma.id
            mat street.id
            box street.id
            bench road.id
            tray mat
            paper None}
    :local {mat (Entity "feature" "the wide mat" #("mat")
                  "A mat with room for a wide wooden tray.")
            box (Entity "feature" "the low box" #("box")
                  "A low box with a narrow top.")
            bench (Entity "feature" "the low bench" #("bench")
                    "A low bench with room for the tray.")
            tray (Entity "feature" "the painted tray" #("tray" "gift")
                   "A wide wooden tray with two painted birds on its broad side.")
            paper (Entity "feature" "Fia's paper" #("paper" "drawing")
                    "Two short lines and a little sun mark the broad side of a drawn tray.")}
    :details {cup.id "Salma's green measuring cup is neither large nor small and has a plain surface that does not shine and a steel base."}
    :aliases {salma.id #("salma")
              beni.id #("beni")
              fia.id #("fia")
              sue.id #("sue")
              cup.id #("cup" "measuring cup")}
    :fixtures [cup.id mat box bench tray paper]
    :open-holders {mat "on" box "on" bench "on"}
    :answers {"where is the gift" gift-place
              "where is salmas cup" cup-place
              "where is sue" sue-place
              "what is on the paper" paper-state
              "what happened at the box" box-state
              "who will travel" travel-state}
    :village v))

(setv first-commands #("catch the corner with fia")
      common-tail #("what is on the paper"
                    "fold the paper with fia"
                    "what is on the paper"
                    "test the box with beni"
                    "what happened at the box"
                    "measure the edge with salma"
                    "where is salmas cup"
                    "trace the route with beni")
      common (+ first-commands common-tail))

(setv walkthroughs
  {"sue-end"
    (+ common
       #("choose to invite sue with beni"
         "who will travel"
         "go to leat road"
         "invite sue to kingfisher way"
         "where is sue"
         "go to kingfisher way"
         "settle the tray for sue"
         "where is the gift"
         "offer the gift here to sue"))
   "carry-end"
    (+ common
       #("choose to carry with beni"
         "who will travel"
         "carry the tray with beni"
         "where is the gift"
         "go to leat road"
         "place the tray on the bench with beni"
         "where is the gift"
         "offer the gift there to sue"))})

(setv optional-walkthroughs
  {"sue-end"
    (+ first-commands
       #("read the marks on paper"
         "ask fia about the birds")
       common-tail
       #("remember the drawing with fia"
         "ask salma about her cup"
         "ask salma about the hook"
         "ask beni about the box"
         "ask beni about his work"
         "choose to invite sue with beni"
         "go to leat road"
         "ask sue about the light"
         "invite sue to kingfisher way"
         "go to kingfisher way"
         "settle the tray for sue"
         "what is on the paper"
         "offer the gift here to sue"))
   "carry-end"
    (+ first-commands
       #("read the marks on paper")
       common-tail
       #("remember the drawing with fia"
         "ask fia about the birds"
         "ask salma about her cup"
         "ask beni about the box"
         "choose to carry with beni"
         "carry the tray with beni"
         "go to leat road"
         "ask beni about his work"
         "ask sue about the light"
         "place the tray on the bench with beni"
         "who will travel"
         "offer the gift there to sue"))})
