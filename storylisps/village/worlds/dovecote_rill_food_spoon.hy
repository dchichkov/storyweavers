"A spoon, a crease, and two ways to draw a fish."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spoon (v.fact "dovecote-rill-food-spoon")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      rill (v.fact "dovecote-rill")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch")
      billy-pronouns (get billy.fields "pronouns")
      tim-pronouns (get tim.fields "pronouns")
      rill-pronouns (get rill.fields "pronouns")
      home-access (get home.fields "access")
      street-access (street.attribute "access")
      ground "rill-oval-ground"
      table "rill-oval-table"
      paper "rill-oval-paper"
      chalk "rill-oval-chalk"
      paper-line "rill-oval-paper-line"
      ground-line "rill-oval-ground-line")

(assert (and (= (spoon.one "owner") billy.id)
             (= (spoon.one "used-with") rill.id)))
(assert (and (spoon.allowed? "lend" billy.id)
             (spoon.allowed? "shift" billy.id)
             (= (spoon.attribute "base") "wood")))
(assert (and (= home-access "family")
             (= (home.one "street") street.id)
             (= (spoon.one "kept-at") home.id)))
(assert (and (= billy-pronouns "he") (= tim-pronouns "he")
             (= rill-pronouns "it")))
(assert (and (= street-access "open")
             (in "dove-street" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("dovecote-rill-food-spoon" "billy-dean" "tim-dean"
                     "dovecote-rill" "dovecote-27-stone-arch" "stone-arch"))

(defn spoon-place [w]
  (at-item w spoon.id))

(defn paper-place [w]
  (at-item w paper))

(defn rill-meal [w]
  (if (in "feed-rill" w.story)
    "Billy fed Rill inside. He came back out after the meal."
    "Billy has not yet gone in to feed Rill."))

(defn crease-story [w]
  (cond
    (in "fold-test" w.story)
      "Tim tried to draw an oval across a fold. The paper slid off the table, and the line went crooked."
    (in "catch-paper" w.story)
      "Tim has seen his paper fall, but he has not yet tested the fold."
    True
      "Tim has not yet tested the fold."))

(defn oval-state [w]
  (cond
    (in "draw-ground" w.story)
      "There is a chalk oval on the pavement. Tim can add a tail where everyone can see it."
    (in "draw-paper" w.story)
      "Tim drew an oval on his paper. It can go with him, but the crease still shows."
    (in "choose-ground" w.story)
      "Tim chose the pavement. He has not drawn the oval yet."
    (in "choose-paper" w.story)
      "Tim chose the paper. He has not drawn the oval yet."
    True
      "Tim has not chosen where to draw an oval."))

(defn promise-state [w]
  (cond
    (in "lend-spoon" w.story)
      "You asked Billy after the meal, and he lent you the spoon for Tim's drawing."
    (in "feed-rill" w.story)
      "Rill has been fed. You still need to ask Billy to lend the spoon."
    (in "tell-billy" w.story)
      "Billy knows Tim wants the spoon later. Billy needs it first for Rill's meal."
    (in "hear-tim" w.story)
      "You promised Tim you would ask Billy about the spoon."
    True
      "Tim has not yet asked you to speak to Billy about the spoon."))

(setv story-type
  (connected-story
    "Tim's Crooked Fish"
    street.id
    "A sheet of paper slips from Tim's fingers on Stone Arch. He makes a grab for it, misses, and gives a small, surprised laugh. Billy is nearby, on his way to feed Rill. Tim wants to make a fish with a good round body, but the wind has other ideas. A small table stands beside them on the pavement."
    "Help Billy and Tim use the same spoon at different times, then help Tim make his fish."
    {"paper-end" #("fish-on-paper" "Tim has a fish to carry, and the spoon rests on the table.")
     "ground-end" #("fish-on-pavement" "A large fish takes shape on the pavement, and Billy has his spoon.")}
    #(
      (Beat "catch-paper" "catch-paper" tim.id
        "The paper lands flat, then lifts at one corner. You press that corner down before it can slide into the street. Tim crouches beside you, his hair, woven together, falling forward. ‘I nearly caught it,’ he says, and grins at his own hand. Billy watches from the pavement, holding the small table steady with one boot."
        "You stopped Tim's paper from blowing away."
        :reveal #(#(paper ground))
        :pattern "catch the paper with ?thing")

      (Beat "steady-paper" "steady-paper" tim.id
        "Tim takes the other corner, and together you lift the sheet onto the table. There is a sharp fold across the middle. He smooths it with his palm, but it pops up again. ‘I can still use it,’ he says. Billy lets go of the table and gives the crease a doubtful look."
        "You and Tim moved the paper onto the table."
        :after #("catch-paper")
        :reveal #(#(paper table))
        :pattern "steady the paper with ?thing")

      (Beat "fold-test" "fold-test" tim.id
        "Tim draws a quick oval with his finger, sure the fold won't matter. Halfway across, the paper slips under his hand and falls to the pavement. ‘Oh,’ he says. ‘My fish was going to have a very crooked middle.’ He picks up the chalk before it can follow. The sheet is still down by his boot."
        "Tim's first test failed and the sheet fell off the table."
        :after #("steady-paper")
        :reveal #(#(paper ground))
        :pattern "test the fold with ?thing")

      (Beat "hear-tim" "hear-tim" tim.id
        "Tim points toward the blue trim of his home. ‘Billy's food spoon has a lovely oval end. Could you ask him if I can draw around it later? I want to make him a fish.’ He lowers his voice for the last part, though Billy is close enough to hear. You promise to ask rather than fetch the spoon yourself."
        "You promised Tim to ask Billy about the spoon."
        :after #("fold-test")
        :pattern "hear the fish idea from ?thing")

      (Beat "tell-billy" "tell-billy" billy.id
        "Billy's quick smile gives away how much he heard. ‘A fish for me? Well, I won't ask what it looks like.’ His voice turns low. He needs the spoon first to feed Rill, his fish, and the spoon is on its shelf inside. He asks you to wait outside and to remind him about Tim's drawing afterward."
        "Billy needs his spoon for Rill before Tim uses it."
        :after #("hear-tim")
        :pattern "tell ?thing about the oval")

      (Beat "fetch-spoon" "fetch-spoon" billy.id
        "Billy goes up the front path and comes back with the spoon in his hand. The wood is tan, with a gray trim, and the end is round and smooth. Tim holds out his chalk, then stops himself. ‘After Rill,’ he says. Billy nods and turns the spoon so Tim can see its oval shape."
        "Billy brought his spoon out to show Tim."
        :after #("tell-billy")
        :reveal #(#(spoon.id billy.id))
        :pattern "invite ?thing to show the spoon")

      (Beat "feed-rill" "feed-rill" billy.id
        "Billy takes the spoon inside. You and Tim wait on Stone Arch while he feeds Rill its flakes. When he comes back, he says, ‘Rill came up to the surface. It took its food, and I put the spoon back on the shelf.’ Tim smiles. ‘Now the fish on my paper can have a body too.’"
        "Billy fed Rill and left the spoon on its shelf."
        :after #("fetch-spoon")
        :reveal #(#(spoon.id home.id))
        :pattern "give ?thing time to feed rill")

      (Beat "lend-spoon" "lend-spoon" billy.id
        "You remind Billy of Tim's request. ‘Yes, you may borrow it for the drawing,’ he says. He goes inside again, returns with the spoon, and gives it to you. The wooden handle is light in your hand. ‘I'd like it back when you're done. Rill will need it again.’ Tim makes room beside the table for you."
        "Billy lent you his spoon for Tim's drawing."
        :after #("feed-rill")
        :reveal #(#(spoon.id "pack"))
        :pattern "ask ?thing to lend the spoon")

      (Beat "return-paper" "return-paper" tim.id
        "With the spoon in your hand, you help Tim lift the sheet from the pavement. A little grit falls away as he spreads it on the table again. He presses both sides of the crease, this time without trying to draw. ‘I thought a finger would be enough to test it,’ he admits. ‘It wasn't much like holding a spoon.’"
        "You and Tim put the paper back on the table."
        :after #("lend-spoon")
        :carry #(spoon.id)
        :reveal #(#(paper table))
        :pattern "lift the sheet with ?thing")

      (Beat "compare-plans" "compare-plans" tim.id
        "Tim studies the sheet, then the broad pavement. ‘The paper can go home with me, but that fold will show. The pavement is flatter and I can make a much bigger fish around the little oval.’ Billy likes the idea of a picture he can carry, but he also wants to see what Tim can make here."
        "Tim compared a portable paper fish with a larger pavement fish."
        :after #("return-paper")
        :pattern "compare the fish plans with ?thing")

      (Beat "choose-paper" "choose-paper" tim.id
        "‘Let's use the paper,’ Tim says when you point to the table. He wants Billy to be able to carry the picture inside later. The crease may cross the fish, but Tim thinks he can turn it into a line on the body. He reaches for the chalk, not the spoon. You still have the spoon."
        "Tim chose to draw on paper."
        :after #("compare-plans")
        :group "drawing-place"
        :pattern "choose the paper fish with ?thing")

      (Beat "draw-paper" "draw-paper" tim.id
        "You lend Tim the spoon from your hand. He holds its oval end against the paper and draws around it with the chalk, slowly crossing the fold. The line wobbles there, but it meets itself. ‘A rather bent fish,’ he says. He keeps the spoon in his hand while he looks at the small chalk body."
        "Tim drew an oval on the paper and holds the spoon."
        :after #("choose-paper")
        :carry #(spoon.id)
        :reveal #(#(spoon.id tim.id) #(paper-line paper))
        :pattern "trace the paper with ?thing")

      (Beat "finish-paper" "finish-paper" tim.id
        "Tim adds a tail and an eye, using the crease as a line across the fish. Then he lays the spoon on the table and picks up the paper by two corners. ‘It isn't flat,’ he says, ‘but I can take it with me.’ He holds it up for Billy, keeping the chalk side away from his coat."
        "Tim holds the picture and left the spoon on the table."
        :after #("draw-paper")
        :reveal #(#(spoon.id table) #(paper tim.id))
        :pattern "finish the paper fish with ?thing")

      (Beat "paper-end" "paper-end" billy.id
        "Billy bends to see the little fish. ‘That line makes it look as if it's turning,’ he says. Tim tilts the paper and laughs; he hadn't meant it that way. Billy is happy to leave the spoon on the table for the moment while Tim shows him the tail. Its handle points toward the clear side."
        "Billy saw Tim's paper fish; the spoon remains on the table."
        :after #("finish-paper")
        :pattern "show the paper fish to ?thing")

      (Beat "choose-ground" "choose-ground" tim.id
        "You point to a clear patch of pavement. Tim looks at the creased sheet, then nods. ‘The rain might wash it away, but I could give this fish a really big tail.’ Billy smiles at the patch. Tim sets the chalk beside his knee; he has not yet taken the spoon or started drawing."
        "Tim chose to draw on the pavement."
        :after #("compare-plans")
        :group "drawing-place"
        :pattern "choose the pavement fish with ?thing")

      (Beat "draw-ground" "draw-ground" tim.id
        "You set the spoon on the pavement for Tim. He draws around its oval end, then lifts the chalk and looks at the little shape in all that space. ‘It's only the start,’ he says. He draws two long lines out from it for a tail. Billy crouches beside him and keeps his boot clear of the chalk."
        "Tim drew around the spoon on the pavement."
        :after #("choose-ground")
        :carry #(spoon.id)
        :reveal #(#(spoon.id ground) #(ground-line ground))
        :pattern "trace the pavement with ?thing")

      (Beat "return-spoon" "return-spoon" tim.id
        "Tim lifts the spoon by its handle and offers it back to Billy. Billy takes it, careful not to step across the chalk lines. Tim adds a long fin while Billy holds the spoon. ‘I thought a picture I could carry would be best,’ Billy says, ‘but I can see this one from all the way over there.’"
        "Tim returned the spoon to Billy."
        :after #("draw-ground")
        :reveal #(#(spoon.id billy.id))
        :pattern "return the spoon with ?thing")

      (Beat "ground-end" "ground-end" billy.id
        "Billy steps back with the spoon in his hand. Tim adds a wide eye and a second fin, then stands beside him. The fish stretches across the clear patch, much larger than the spoon that began it. ‘It won't last in rain,’ Tim says. ‘No,’ Billy replies, ‘but we have the whole street to look at it from now.’"
        "Billy holds the spoon beside Tim's pavement fish."
        :after #("return-spoon")
        :pattern "view the pavement fish with ?thing")

      (Beat "ask-crease" "ask-crease" tim.id
        "‘I thought the fold would stay down if I pressed it,’ Tim says. He shows you how he pushed his finger across the air, just as he did on the paper earlier. ‘Then the sheet slipped instead.’ He laughs at the sudden fall. ‘A spoon has a proper edge to follow. My finger just went wherever the paper went.’"
        "Tim explained his mistaken test of the fold."
        :after #("fold-test")
        :pattern "ask ?thing about the crease")

      (Beat "ask-rill" "ask-rill" billy.id
        "Billy describes Rill's long tail moving through the water. ‘It's a small fish, but it sees me coming,’ he says. ‘I use that spoon for its food.’ He spreads his hands to show you about how small Rill is, then smiles at Tim. ‘I wonder how large your fish will be when you draw it.’"
        "Billy described Rill and the use of the spoon."
        :after #("tell-billy")
        :pattern "ask ?thing about rill")

      (Beat "ask-drawing" "ask-drawing" tim.id
        "Tim rubs a chalk mark from his thumb. ‘I like fish with big tails,’ he says. ‘I can make one from an oval even if it doesn't look just like Rill.’ He makes a wide shape in the air with both hands, then a tiny one. ‘A small fish can still have a tail that takes up lots of room.’"
        "Tim described the fish he likes to draw."
        :after #("hear-tim")
        :pattern "ask ?thing about drawing")

      (Beat "ask-spoon" "ask-spoon" billy.id
        "‘The spoon is wood,’ Billy says. ‘The end is round, and the handle sits well in my hand.’ He remembers wiping it after a meal and setting it on the shelf. ‘It belongs with Rill's things. I don't mind lending it for a little while when you ask me first.’ Tim traces an oval in the air."
        "Billy described his spoon and said he was willing to lend it."
        :after #("tell-billy")
        :pattern "ask ?thing about the wooden spoon")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {billy.id street.id tim.id street.id}
    :props {spoon.id home.id
            ground street.id table street.id paper tim.id chalk tim.id
            paper-line None ground-line None}
    :local {ground (Entity "feature" "the clear patch" #("patch" "pavement")
                          "A clear patch of pavement beside the small table.")
            table (Entity "feature" "the small table" #("table")
                         "A small table with a flat top.")
            paper (Entity "feature" "Tim's paper" #("paper" "sheet")
                         "A sheet of paper with a fold across its middle.")
            chalk (Entity "feature" "Tim's chalk" #("chalk")
                         "A short piece of chalk for drawing.")
            paper-line (Entity "feature" "the paper fish" #("paper fish")
                              "Chalk lines make a fish on the paper.")
            ground-line (Entity "feature" "the pavement fish" #("pavement fish")
                               "Chalk lines make a fish on the pavement.")}
    :fixtures [ground table paper chalk paper-line ground-line]
    :open-holders {ground "on" table "on" paper "on"}
    :aliases {billy.id #("billy") tim.id #("tim")
              spoon.id #("spoon" "food spoon")}
    :answers {"where is rills food spoon" spoon-place
              "where is tims paper" paper-place
              "what happened to rills meal" rill-meal
              "what went wrong with the fold" crease-story
              "where is the fish drawing" oval-state
              "what was promised" promise-state}
    :village v))

(setv common
  #("catch the paper with tim"
    "where is tims paper"
    "steady the paper with tim"
    "where is tims paper"
    "test the fold with tim"
    "where is tims paper"
    "hear the fish idea from tim"
    "tell billy about the oval"
    "where is rills food spoon"
    "invite billy to show the spoon"
    "where is rills food spoon"
    "give billy time to feed rill"
    "where is rills food spoon"
    "ask billy to lend the spoon"
    "where is rills food spoon"
    "where is tims paper"
    "lift the sheet with tim"
    "where is tims paper"
    "compare the fish plans with tim"))

(setv walkthroughs
  {"paper-end"
   (+ common
      #("choose the paper fish with tim"
        "where is rills food spoon"
        "trace the paper with tim"
        "where is rills food spoon"
        "where is tims paper"
        "finish the paper fish with tim"
        "where is tims paper"
        "where is rills food spoon"
        "show the paper fish to billy"))
   "ground-end"
   (+ common
      #("choose the pavement fish with tim"
        "where is rills food spoon"
        "trace the pavement with tim"
        "where is rills food spoon"
        "return the spoon with tim"
        "where is rills food spoon"
        "view the pavement fish with billy"))})

(setv optional-walkthroughs
  {"paper-end"
   (+ common
      #("ask tim about the crease"
        "ask billy about rill"
        "ask tim about drawing"
        "ask billy about the wooden spoon"
        "what went wrong with the fold"
        "choose the paper fish with tim"
        "where is rills food spoon"
        "trace the paper with tim"
        "where is rills food spoon"
        "where is tims paper"
        "finish the paper fish with tim"
        "where is tims paper"
        "show the paper fish to billy"))
   "ground-end"
   (+ common
      #("ask tim about the crease"
        "ask billy about rill"
        "ask tim about drawing"
        "ask billy about the wooden spoon"
        "what was promised"
        "choose the pavement fish with tim"
        "where is rills food spoon"
        "trace the pavement with tim"
        "where is rills food spoon"
        "return the spoon with tim"
        "where is rills food spoon"
        "view the pavement fish with billy"))})
