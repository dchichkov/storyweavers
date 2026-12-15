(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cup (v.fact "mina-soto-measuring-cup")
      mina (v.fact "mina-soto")
      tom (v.fact "tom-soto")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-21-maple-drive")
      drive (v.fact "maple-drive")
      sill (v.fact "red-sill")
      table "soto-cup-street-table"
      paper "soto-cup-paper-oval"
      tray "soto-cup-street-tray"
      hook "soto-cup-street-hook"
      dish "soto-cup-seed-dish"
      bowl "soto-cup-seed-bowl"
      seeds "soto-cup-seeds")

(assert (and (= (cup.one "owner") mina.id)
             (= (cup.one "kept-at") home.id)))
(assert (and (cup.allowed? "lend" mina.id)
             (cup.allowed? "shift" mina.id)))
(assert (and (= (cup.attribute "base") "steel")
             (= (cup.attribute "store") "hook")
             (= (cup.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (get mina.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")))
(assert (and (in sill.id (drive.targets "joins"))
             (in drive.id (sill.targets "joins"))
             (= (drive.attribute "access") "open")
             (= (sill.attribute "access") "open")))

(setv entry-room drive.id
      anchor-facts #("mina-soto-measuring-cup" "mina-soto" "tom-soto"
                     "moss-dan" "maplefold-21-maple-drive"
                     "maple-drive" "red-sill"))

(defn cup-place [w] (at-item w cup.id))
(defn paper-place [w] (at-item w paper))
(defn seed-place [w] (at-item w seeds True))

(defn paper-face [w]
  (if (in "turn-oval" w.story)
    "You turned the paper oval over. Its back has Tom's pencil lines."
    "The gray face of the paper oval is up; you haven't turned it over."))

(defn tom-witness [w]
  (if (in "tom-joke" w.story)
    "Tom says he made the paper oval and spoke as a joke. He didn't see Mina's cup leave home."
    "Tom hasn't yet told you what he meant by the words Moss heard."))

(defn moss-witness [w]
  (cond
    (in "tell-moss" w.story)
    "Moss heard Tom say the cup had gone to the woodshop. They didn't see it there. Later, they saw the cup with you and heard what Tom meant."
    (in "moss-source" w.story)
    "Moss heard Tom say the cup had gone to the woodshop. They repeated it to Lise, but didn't see a cup at the woodshop."
    (in "moss-heard" w.story)
    "Moss says Tom spoke about the cup going to the woodshop. They haven't yet told you what they saw there."
    True "Moss hasn't yet told you what they heard."))

(defn mina-witness [w]
  (cond
    (in "fetch-cup" w.story)
    "Mina saw her cup on its home hook before she came outside. Later she fetched it herself."
    (in "mina-saw" w.story)
    "Mina says she saw her cup on its home hook before she came outside. That was earlier, not a view of it now."
    True "Mina hasn't yet told you when she last saw her cup."))

(defn cup-plan [w]
  (cond
    (in "lend-cup" w.story)
    (+ "Mina lent the cup for the seed measure. " (cup-place w))
    (in "hang-cup" w.story)
    (+ "Mina moved the cup to the street hook for the comparison. " (cup-place w))
    (in "choose-loan" w.story)
    (+ "Mina agreed to lend the cup, but hasn't passed it over yet. " (cup-place w))
    (in "choose-hook" w.story)
    (+ "Mina agreed to the street hook, but hasn't moved the cup there yet. " (cup-place w))
    True (+ "No plan for the cup has been chosen. " (cup-place w))))

(setv story-type
  (connected-story
    "Tom's Paper Cup and the Long Story"
    drive.id
    "A gray oval hangs from a little table on Maple Drive. Tom points at it and says, ‘There's Mina's cup!’ It is paper, and Mina gives him a quick look. Across the turn on Red Sill, Moss has been telling Lise that Mina gave her measuring cup to the woodshop. Tom's smile goes still. Mina wants to know how his joke became that story."
    "Follow the words back to what each person heard or saw, then help Mina decide what to do with her cup."
    {"loan-end" #("seeds-measured" "Moss has the measured seeds, and you have Mina's cup on loan.")
     "hook-end" #("cup-on-hook" "The cup hangs on the street hook, and Tom's paper oval rests on the tray.")}
    #(
      (Beat "tom-joke" "hear-joke" tom.id
        "Tom lifts one hand, as if he can catch his words. ‘I made the paper cup for Mina. I said her cup had gone to the woodshop, and I meant to point to this.’ He taps the table beside the oval. ‘Moss heard me before Mina came out. I thought they knew it was a joke.’ He didn't check the real cup."
        "Tom meant his words as a joke; he didn't check the real cup."
        :pattern "ask ?thing about the paper cup")

      (Beat "turn-oval" "turn-oval" paper
        "You turn the gray oval over on the little table. The back is white, with Tom's pencil lines running past the edge of the shape. A thin fold makes it stand away from the table like the side of a cup. Tom grins, then rubs his forehead. ‘It looked better from where I stood. I didn't think about where Moss stood.’"
        "You turned over the paper oval and found Tom's pencil lines."
        :after #("tom-joke") :pattern "turn ?thing over")

      (Beat "mina-saw" "hear-mina" mina.id
        "Mina speaks quietly, but Tom stops rubbing his forehead to listen. ‘My cup was on its hook at home before I came out. I haven't looked since.’ She points to the paper. ‘I can see what he made now. I can't tell you what Moss saw from Red Sill.’ She would rather ask than send another guess along the street."
        "Mina last saw her cup on its home hook before coming outside."
        :after #("tom-joke") :pattern "ask ?thing what she saw")

      (Beat "moss-heard" "hear-moss" moss.id
        "Moss is beside a dish of seeds on Red Sill. ‘Tom said Mina's cup had gone to the woodshop,’ they say. ‘I told Lise it had. She was going in, and I thought she might see it.’ They stop sorting seeds with a fingertip. ‘I said it as if I knew. I heard Tom, but I didn't ask him how he knew.’"
        "Moss heard Tom and repeated the story to Lise."
        :after #("tom-joke") :pattern "ask ?thing what they heard")

      (Beat "moss-source" "trace-source" moss.id
        "‘I was outside the woodshop,’ Moss says. ‘I didn't see a cup go in, and I didn't see one inside. I only heard Tom from the turn.’ Their low voice grows softer. ‘Lise may think I saw it myself.’ Moss wants to tell her what they actually heard, but first asks you to find out what Tom meant."
        "Moss heard Tom but saw no cup at the woodshop."
        :after #("moss-heard") :pattern "ask ?thing about the woodshop")

      (Beat "fetch-cup" "fetch-cup" mina.id
        "Mina goes home while you and Tom wait on the public street. She comes back with her own cup and sets it on the tray. Its gray steel base catches a soft patch of light; it is quite different from Tom's thin paper. ‘It was on my hook,’ she says. ‘You can tell Moss what I found. Please ask before using it.’"
        "Mina fetched her cup from home and set it on the street tray."
        :after #("turn-oval" "mina-saw" "moss-source")
        :reveal #(#(cup.id tray))
        :pattern "ask ?thing to fetch the cup")

      (Beat "choose-loan" "choose-loan" mina.id
        "You tell Mina about Moss's seeds and ask to borrow the cup for a measure. Mina looks toward Red Sill. ‘Yes. Bring it back to me when you've finished.’ Tom offers to carry the paper away, but she shakes her head: it can stay where it is for now. Mina has agreed to the loan; the cup is still on the tray."
        "Mina agreed to lend her cup for the seeds; she hasn't passed it over."
        :after #("fetch-cup") :group "cup-plan"
        :pattern "ask ?thing to lend the cup")

      (Beat "lend-cup" "lend-cup" mina.id
        "Mina lifts the cup from the tray and passes it into your hands. It is light, with a firm grip and a round edge. ‘One measure for Moss, then back to me,’ she says. Tom holds the paper oval up beside it for a moment, but keeps it on the table. The real cup is yours to carry for this errand."
        "Mina passed her cup to you on loan."
        :after #("choose-loan") :reveal #(#(cup.id "pack"))
        :pattern "accept the cup from ?thing")

      (Beat "measure-seeds" "measure-seeds" moss.id
        "Moss brings the empty bowl close. With Mina's cup, you lift one measure of seeds from the dish and tip it into the bowl. The seeds make a dry, small sound against its side. Moss watches the gray cup in your hand. ‘That is a better view than I had at the turn,’ they say. They leave the measured seeds in the bowl."
        "You used Mina's loaned cup to move a measure of seeds into the bowl."
        :after #("lend-cup") :carry #(cup.id)
        :reveal #(#(seeds bowl))
        :pattern "measure the seeds with ?thing")

      (Beat "tell-moss" "tell-moss" moss.id
        "You tell Moss that Tom made a paper cup and meant his words as a joke. Mina then fetched the real cup from its hook at home. Moss looks from the measured seeds to the cup. ‘I'll tell Lise what I heard and what I didn't see,’ they say. ‘I'll tell her about the paper too. I shouldn't have said I knew.’"
        "You told Moss about Tom's joke and Mina's later check."
        :after #("measure-seeds") :pattern "tell ?thing what tom meant")

      (Beat "loan-end" "finish-loan" moss.id
        "Moss takes the bowl of measured seeds in both hands, leaving the dish on the ground. ‘These can go in the garden,’ they say, pleased by the dry rattle. They ask you to thank Mina for the loan. You still have her cup to return to her; Moss has a new account to take to Lise, not a sighting of a cup at the woodshop."
        "Moss has the measured seeds; you still have Mina's cup to return."
        :after #("tell-moss") :carry #(cup.id)
        :reveal #(#(bowl moss.id))
        :pattern "finish the seed errand with ?thing")

      (Beat "choose-hook" "choose-hook" mina.id
        "You suggest hanging the cup on the small street hook, where Tom can compare it with his paper shape. Mina considers the hook and nods. ‘For a little while. Then it comes home with me.’ Tom leans toward the paper, eager to show her his fold. Mina hasn't moved the cup yet; it remains on the tray while they make room."
        "Mina agreed to use the street hook; the cup is still on the tray."
        :after #("fetch-cup") :group "cup-plan"
        :pattern "suggest the street hook to ?thing")

      (Beat "hang-cup" "hang-cup" mina.id
        "Mina takes her cup from the tray and hangs it on the small street hook. It settles with a light metal sound. The gray paper is still at the table, where Tom made his surprise; the steel cup is a few steps away. Mina turns it so the side catches the light. ‘All right, Tom. Show me what you thought Moss could see.’"
        "Mina moved her cup from the tray to the street hook."
        :after #("choose-hook") :reveal #(#(cup.id hook))
        :pattern "hang the cup with ?thing")

      (Beat "compare-shapes" "compare-shapes" tom.id
        "Tom stands at the turn and looks back. The cup has a steel side and an open top; the paper shows only a flat oval from here. ‘I can tell now,’ he says. ‘But I was standing beside the table when I spoke. Moss was farther away, and I never showed them the back.’ Mina lets him take his time with the view."
        "Tom compared the distant view with the one he had beside the table."
        :after #("hang-cup") :pattern "compare the shapes with ?thing")

      (Beat "move-paper" "move-paper" tom.id
        "You slide the paper oval from the table onto the empty tray, with Tom's pencil lines facing up. Tom presses down the fold so the paper will stay there. Now the paper and the cup have separate places, and either can be checked from the street. ‘That back gives my work away,’ he says. Mina smiles. ‘It gives it a name, too.’"
        "You moved the paper oval onto the tray with its pencil lines visible."
        :after #("compare-shapes") :reveal #(#(paper tray))
        :pattern "slide the paper with ?thing")

      (Beat "hook-end" "finish-hook" tom.id
        "Tom looks once more from the paper to the cup. ‘I'll tell Moss I meant a joke, and that Mina found her cup at home. They can tell Lise I didn't see it go to the woodshop.’ Mina leaves the cup on the street hook for the moment. The paper stays on the tray, its pencil lines in the light."
        "The cup remains on the street hook; Tom plans to speak to Moss."
        :after #("move-paper") :pattern "finish the comparison with ?thing")

      (Beat "tom-fold" "ask-fold" tom.id
        "Tom shows you how he folded the edge of the paper. ‘I wanted Mina to look for a cup and find a drawing instead. She makes things for other people all the time. I thought I could make something for her.’ He gives a small laugh. ‘I should have made sure the person hearing me knew where the joke ended.’"
        "Tom explained why he made the paper oval."
        :after #("tom-joke") :pattern "ask ?thing about the fold")

      (Beat "mina-cup" "ask-cup" mina.id
        "‘It's my measuring cup,’ Mina says. ‘The steel is light, and the edge is round. I keep it on a hook at home so I can find it when I'm cooking.’ She runs a finger along the edge of the street tray. ‘If someone wants to borrow it, they can ask me. I don't mind a question before an errand.’"
        "Mina described her cup and how she keeps it."
        :after #("mina-saw") :pattern "ask ?thing about her cup")

      (Beat "moss-lise" "ask-lise" moss.id
        "Moss picks a stray seed from the edge of the dish. ‘I spoke to Lise outside the woodshop. She was going in, and I said Mina's cup had gone there. I didn't go in with her.’ They turn the seed between finger and thumb. ‘I don't know what Lise found inside. I can tell her which part came from Tom.’"
        "Moss described their earlier words to Lise, without claiming to know what she found."
        :after #("moss-heard") :pattern "ask ?thing about lise")

      (Beat "tom-distance" "ask-distance" tom.id
        "Tom points toward the turn. ‘I saw Moss over there when I spoke. I could see the paper from my side, and I thought they could see what I was pointing at.’ He makes a small gap between his hands. ‘That was my guess. I didn't ask them then, and I didn't watch to see what they could make out.’"
        "Tom explained his earlier guess about Moss's view."
        :after #("turn-oval") :pattern "ask ?thing about the turn")

      (Beat "mina-words" "ask-words" mina.id
        "Mina looks toward Red Sill. ‘Moss can tell us what they heard. Tom can tell us what he meant. I can tell you when I saw my cup.’ She smiles at Tom, who has begun to fold one corner of his sleeve. ‘None of us needs to make the other person's part up. Ask them in their own words.’"
        "Mina suggested asking each person about their own part."
        :after #("mina-saw") :pattern "ask ?thing about the story")
      )
    :rooms [drive.id sill.id home.id]
    :closed [home.id]
    :cast {mina.id drive.id tom.id drive.id moss.id sill.id}
    :props {cup.id home.id
            table drive.id paper table tray drive.id hook drive.id
            dish sill.id bowl sill.id seeds dish}
    :local {
      table (Entity "feature" "the little table" #("table")
              "A little table on the public street, with room for a paper shape.")
      paper (Entity "feature" "the paper oval" #("paper" "oval")
              "A gray paper oval with a folded edge and a white back.")
      tray (Entity "feature" "the street tray" #("tray")
             "A shallow tray beside the little table.")
      hook (Entity "feature" "the street hook" #("hook")
             "A small hook beside the street table.")
      dish (Entity "feature" "the seed dish" #("dish")
             "A shallow dish Moss has brought to the street.")
      bowl (Entity "feature" "the seed bowl" #("bowl")
             "A bowl with room for a measure of seeds.")
      seeds (Entity "feature" "the seeds" #("seeds")
              "Small dry seeds for Moss's garden.")}
    :fixtures [cup.id table paper tray hook dish bowl seeds]
    :open-holders {table "on" tray "on" hook "on" dish "in" bowl "in"}
    :aliases {mina.id #("mina") tom.id #("tom") moss.id #("moss")
              cup.id #("measuring cup" "cup")}
    :answers {
      "where is minas measuring cup" cup-place
      "where is the paper oval" paper-place
      "where are the seeds" seed-place
      "which side of the paper is up" paper-face
      "what did tom mean" tom-witness
      "what did moss hear" moss-witness
      "what did mina see" mina-witness
      "what is the plan for the cup" cup-plan}
    :village v))

(setv cup-question "where is minas measuring cup"
      start-commands #("ask tom about the paper cup")
      common (+ start-commands
        #(cup-question
          "turn paper oval over"
          cup-question
          "ask mina what she saw"
          "go to red sill"
          "ask moss what they heard"
          "ask moss about the woodshop"
          "go to maple drive"
          cup-question
          "ask mina to fetch the cup"
          cup-question))
      loan-commands #("ask mina to lend the cup"
                      cup-question
                      "accept the cup from mina"
                      cup-question
                      "go to red sill"
                      cup-question
                      "measure the seeds with moss"
                      cup-question
                      "tell moss what tom meant"
                      "finish the seed errand with moss")
      hook-commands #("suggest the street hook to mina"
                      cup-question
                      "hang the cup with mina"
                      cup-question
                      "compare the shapes with tom"
                      cup-question
                      "slide the paper with tom"
                      cup-question
                      "finish the comparison with tom")
      optional-common (+ start-commands
        #("ask tom about the fold"
          cup-question
          "turn paper oval over"
          cup-question
          "ask tom about the turn"
          "ask mina what she saw"
          "ask mina about her cup"
          "ask mina about the story"
          "go to red sill"
          "ask moss what they heard"
          "ask moss about lise"
          "ask moss about the woodshop"
          "go to maple drive"
          cup-question
          "ask mina to fetch the cup"
          cup-question))
      walkthroughs {"loan-end" (+ common loan-commands)
                    "hook-end" (+ common hook-commands)}
      optional-walkthroughs {"loan-end" (+ optional-common loan-commands)
                             "hook-end" (+ optional-common hook-commands)})
