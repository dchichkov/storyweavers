"On Whitepath, Ott teaches Eva what a sliding bottle can show."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "ott-piper-water-bottle")
      ott (v.fact "ott-piper")
      eva (v.fact "eva-piper")
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath")
      patch "ott-lesson-patch"
      tray "ott-lesson-tray"
      box "ott-lesson-box"
      strip "ott-lesson-strip")

(assert (and (= (bottle.one "owner") ott.id)
             (bottle.allowed? "lend" ott.id)
             (bottle.allowed? "shift" ott.id)))
(assert (= (get ott.fields "pronouns") "he"))
(assert (= (get eva.fields "pronouns") "she"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("ott-piper-water-bottle" "ott-piper" "eva-piper"
                     "gorsewell-27-whitepath" "whitepath"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn strip-place [w]
  (at-item w strip))

(defn first-try [w]
  (if (in "tilt" w.story)
    "Eva tipped the tray. The bottle slid off onto the patch; she set the tray flat again."
    "Eva hasn't tried tipping the tray yet."))

(defn lesson-state [w]
  (cond
    (in "test-box" w.story)
      "Ott showed Eva how the sides of the box stop the bottle sliding across the patch."
    (in "test-tray" w.story)
      "Ott showed Eva how a level tray lets the bottle stay where it was set."
    (in "compare" w.story)
      "Ott has offered Eva a level tray or a box with sides. He wants her to notice what holds the bottle in place."
    (in "notice" w.story)
      "Ott wants Eva to watch the surface before she moves it again."
    (in "tilt" w.story)
      "The slide has given Ott something new to teach: a bottle can move when its support tips."
    (in "invite" w.story)
      "Ott is ready to teach Eva about setting his bottle down."
    True "Ott hasn't begun his lesson yet."))

(defn plan-state [w]
  (cond
    (in "box-choice" w.story)
      "Eva chose the box. Ott's bottle will need to be set inside it."
    (in "tray-choice" w.story)
      "Eva chose the tray. Ott offered to lend you his bottle for the move."
    (in "compare" w.story)
      "Eva can choose the level tray or the box; neither choice has been made."
    True "Eva hasn't chosen a place for the bottle."))

(defn lending-state [w]
  (cond
    (= (.get w.positions bottle.id) "pack")
      "Ott lent you his bottle for this move; you're holding it."
    (in "land-tray" w.story)
      "You returned Ott's bottle to the tray. He lent it to you for the move."
    (in "tray-choice" w.story)
      "Ott offered to lend you his bottle, but you haven't lifted it."
    (in "set-box" w.story)
      "Ott moved his own bottle into the box."
    True "Ott hasn't lent you his bottle."))

(defn mistake-state [w]
  (cond
    (in "tilt" w.story)
      "Eva thought a little tilt would keep the bottle near the middle. She saw it slide off instead."
    True "Eva hasn't tested her idea about the tray."))

(setv story-type
  (connected-story
    "Ott and the Bottle That Slid"
    street.id
    "Ott's brown bottle rocks on a small tray beside the path on Whitepath. Eva has one hand under the tray. ‘Watch this,’ she says, but Ott holds up a finger. He wants to teach her how he sets his bottle down. There is a box and a strip of cloth beside them, and a clear patch of paving under the tray."
    "Give Ott a turn to teach, then help Eva try a place for his bottle."
    {"tray-end" #("bottle-on-tray" "The bottle stays visible on the level tray while Ott and Eva talk.")
     "box-end" #("bottle-in-box" "The bottle stays visible in the open box, beside the strip of cloth.")}
    #(
      (Beat "invite" "invite-ott" ott.id
        "Ott waits until Eva's hand is still. ‘Can I show you?’ he asks, so softly that she bends to hear him. He points at the bottle, then at the tray. Eva smiles. ‘You're the teacher. I'm ready.’ Ott wants her to notice where the bottle goes, not just where she means it to go. He asks you to watch from the other side."
        "Ott began his lesson." :pattern "invite ?thing to teach")

      (Beat "tilt" "try-tilt" eva.id
        "Eva lifts one side of the tray a little. ‘It'll go to the middle,’ she says. Instead, the bottle slides across the smooth tray and drops onto the clear patch with a low clack. Eva sets the tray flat at once. Ott blinks, then crouches beside his bottle. ‘Oh,’ says Eva. ‘That wasn't the middle at all.’"
        "Eva's tilt sent the bottle onto the patch."
        :after #("invite") :reveal #(#(bottle.id patch))
        :pattern "try the tilt with ?thing")

      (Beat "notice" "notice-slide" ott.id
        "Ott puts his finger on the edge of the tray. ‘It went the way the tray went down,’ he says. Eva follows his finger with her eyes. ‘I thought I was making it more secure,’ she admits. Ott asks her not to tip it again yet. His bottle is within sight, and he wants to make a different test from the one he planned."
        "Ott changed the lesson after seeing the slide."
        :after #("tilt") :pattern "listen to ?thing about the slide")

      (Beat "trace" "trace-path" ott.id
        "At Ott's request, you trace the short path of the bottle in the air, from the tray to the patch. Eva traces it too, but starts in the middle. Ott gently points to the edge instead. She tries again and gets the direction right. ‘Down, then off,’ she says. He gives her a quick smile; he doesn't need to touch the bottle to show her."
        "You helped Ott show Eva the path."
        :after #("notice") :pattern "trace the path with ?thing")

      (Beat "compare" "compare-places" eva.id
        "Eva looks from the flat tray to the open box. ‘A level place, or sides,’ she says. Ott nods. The cloth strip could line the box; the tray could stay clear so the base of the bottle can rest on it. He says Eva may choose which to try. Neither of them moves the bottle while she thinks, and you wait for her answer."
        "Eva saw two ways to keep the bottle in place."
        :after #("trace") :pattern "compare the places with ?thing")

      (Beat "tray-choice" "choose-tray" eva.id
        "‘The tray,’ Eva says. ‘I want another try, with it flat this time.’ She puts both hands at its edges without lifting it. Ott offers to lend you his bottle so you can set it there for her. ‘Wait until I'm ready,’ he says. Eva nods and looks at the paving rather than reaching for the bottle herself."
        "Eva chose the tray; the bottle has not moved."
        :after #("compare") :group "place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "lend-lift" "lift-loan" ott.id
        "Ott checks that Eva has the tray level. ‘You can lift my bottle now,’ he says. You pick it up from the patch, feeling its light weight and firm surface. Ott keeps a finger near the tray, ready to point, while Eva watches your hand. The bottle is with you now; it hasn't reached the tray yet."
        "Ott lent the bottle and you lifted it."
        :after #("tray-choice") :reveal #(#(bottle.id "pack"))
        :pattern "lift the lent bottle with ?thing")

      (Beat "land-tray" "settle-tray" ott.id
        "Ott points to a clear place on the tray. You lower his bottle onto its steel base there and let go. Eva keeps the tray flat in both hands. This time the bottle stays where you set it. Ott leans close to see the small space between its base and the edge. ‘There,’ he says, ‘now you can watch it.’"
        "You set Ott's bottle on the level tray."
        :after #("lend-lift") :carry #(bottle.id)
        :reveal #(#(bottle.id tray))
        :pattern "settle the bottle with ?thing")

      (Beat "test-tray" "test-level" eva.id
        "Eva holds the tray still while Ott asks her to count a few breaths. The bottle stays on its base. She looks at him. ‘I wanted to fix it by moving the tray. That made it move more.’ Ott asks her to set the tray down flat, and she does. The bottle remains visible on top, with room around it."
        "Eva tested a level tray without moving the bottle."
        :after #("land-tray") :pattern "test the level tray with ?thing")

      (Beat "tray-end" "finish-tray" ott.id
        "Ott looks at the bottle on the tray, then at Eva. ‘You can be the learner again tomorrow,’ he says. Eva puts a hand on her chest. ‘Will there be more falling things?’ Ott considers the level tray for a long moment. ‘Only if you teach them,’ he says. His voice is quiet, but Eva hears and laughs."
        "Ott ended the lesson with his bottle on the tray."
        :after #("test-tray") :pattern "finish the tray lesson with ?thing")

      (Beat "box-choice" "choose-box" eva.id
        "‘The box,’ Eva says. ‘I want to see what the sides do.’ Ott agrees and points to the strip of cloth by the patch. He would like it in the box before his bottle goes in. Eva asks you to help with the strip, and Ott stays beside his bottle. Choosing the box hasn't moved either thing yet."
        "Eva chose the box; the bottle and strip have not moved."
        :after #("compare") :group "place-choice"
        :pattern "choose the box with ?thing")

      (Beat "line-box" "line-box" eva.id
        "You lift the strip from beside the patch and lay it inside the open box. Eva smooths one end with a finger, leaving the other end loose. ‘A soft place, and sides around it,’ she says. Ott peers into the box, then points to the space beside the cloth. He wants his bottle there, not hidden under the strip."
        "You moved the strip into the box."
        :after #("box-choice") :reveal #(#(strip box))
        :pattern "line the box with ?thing")

      (Beat "set-box" "set-box" ott.id
        "Ott picks up his bottle from the patch himself. He lowers it into the open box beside the cloth and lets go. The bottle rests on its base, and its brown side is easy to see above the cloth. Eva puts her hands beside the box but doesn't lift it. Ott asks her what she thinks the sides will do."
        "Ott moved his bottle from the patch into the box."
        :after #("line-box") :reveal #(#(bottle.id box))
        :pattern "set the bottle in the box with ?thing")

      (Beat "test-box" "test-sides" eva.id
        "Eva presses one finger lightly against the outside of the box, then stops. ‘The sides stay around it,’ she says. Ott points to the gap between the bottle and the nearest side. He asks her to notice that there is still a little room to move. Eva looks into the box again. The bottle and cloth remain where they were set."
        "Eva noticed both the sides and the space inside the box."
        :after #("set-box") :pattern "test the box sides with ?thing")

      (Beat "box-end" "finish-box" ott.id
        "Eva looks into the box and gives Ott a small bow. ‘Thank you, teacher. May I have another lesson?’ Ott looks at his bottle, then at the strip beside it. ‘Yes,’ he says. ‘But the box is a very quiet learner.’ Eva waits a beat, then laughs. The bottle remains in the open box, with the cloth alongside it."
        "Ott ended the lesson with his bottle in the box."
        :after #("test-box") :pattern "finish the box lesson with ?thing")

      (Beat "voice" "hear-voice" eva.id
        "Eva tells you she nearly spoke over Ott when he raised his finger. ‘He had an idea and I had a hand under the tray. I thought my idea had to come first.’ She smiles toward him. ‘He was waiting for a space to speak.’ Ott says he likes having time to find his words. Eva listens without filling the pause."
        "Eva made room to hear Ott."
        :after #("invite") :pattern "ask ?thing about listening")

      (Beat "memory" "recall-slide" eva.id
        "Eva holds one hand flat and tips the other above it. ‘I saw the bottle go down that way,’ she says. ‘I didn't see it go toward the middle like I thought it would.’ She makes the little clack sound with her tongue. Ott laughs. ‘It was louder on the paving,’ he says. They're talking about what happened, not making the bottle fall again."
        "Eva recalled what she saw during her first try."
        :after #("tilt") :pattern "ask ?thing to recall the slide")

      (Beat "base" "discuss-base" ott.id
        "Ott draws an oval in the air with one finger. He says the steel base gives his bottle a place to stand, but the tray beneath it matters too. Eva tries drawing the same shape and makes it very long. ‘That's a boat,’ Ott says. She shortens it, and he nods. Neither drawing needs a pencil or a mark on the bottle."
        "Ott described the base of his bottle."
        :after #("notice") :pattern "ask ?thing about the base")

      (Beat "hands" "discuss-hands" ott.id
        "Ott opens and closes his hand. The bottle fits it well, he says, and its surface is easy for him to grip. Eva holds out her much bigger hand and asks whether that makes hers better. ‘Just bigger,’ Ott says. She tries closing her fingers as slowly as he does. He watches, then gives her a firm little nod."
        "Ott showed Eva how he grips his bottle."
        :after #("notice") :pattern "ask ?thing about his grip")

      (Beat "choice-talk" "discuss-choice" eva.id
        "Eva says she likes having two things to try, even though they won't do the same job. ‘A flat tray gives me room to see the base. A box gives me sides to see.’ Ott adds that he wants to see his bottle either way. Eva looks at him. ‘Then we won't cover it up,’ she says, and he agrees."
        "Eva explained what she could learn from either place."
        :after #("compare") :pattern "ask ?thing about the two places")

      (Beat "teacher" "thank-teacher" ott.id
        "You tell Ott that his pointing helped you see the path the bottle took. He looks down at his boots, then looks up again. ‘Eva watched too,’ he says. Eva answers, ‘I did. I even got something wrong for you to teach me about.’ Ott's smile comes quickly. ‘You were good at that part,’ he says, and she gives him a look."
        "You said thank you to Ott for showing the path."
        :after #("trace") :pattern "thank ?thing for the lesson")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ott.id street.id eva.id street.id}
    :props {bottle.id tray patch street.id tray street.id box street.id strip patch}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the tray.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray with a smooth surface.")
            box (Entity "feature" "the open box" #("box")
                  "An open box with low sides.")
            strip (Entity "feature" "the cloth strip" #("strip" "cloth")
                    "A short strip of cloth.")}
    :details {street.id "The paved path on Whitepath runs past 27 Whitepath. Ott and Eva are outside with a tray and an open box."
              ott.id "Ott has yellow curls, wire glasses and a soft voice."
              eva.id "Eva has gray hair and a quick smile."
              bottle.id "Ott's light brown bottle has a surface that doesn't shine and a steel base."}
    :aliases {ott.id #("ott") eva.id #("eva") bottle.id #("bottle")}
    :fixtures [bottle.id patch tray box strip]
    :open-holders {patch "on" tray "on" box "in"}
    :answers {"where is otts bottle" bottle-place
              "where is the cloth strip" strip-place
              "what did eva try" first-try
              "what is ott teaching" lesson-state
              "what did eva choose" plan-state
              "who has the bottle" lending-state
              "what was evas mistake" mistake-state}
    :village v))

(setv common
  #("invite ott to teach"
    "where is otts bottle"
    "try the tilt with eva"
    "where is otts bottle"
    "listen to ott about the slide"
    "trace the path with ott"
    "compare the places with eva"))

(setv tray-route
  #("choose the tray with eva"
    "where is otts bottle"
    "lift the lent bottle with ott"
    "where is otts bottle"
    "settle the bottle with ott"
    "where is otts bottle"
    "test the level tray with eva"
    "finish the tray lesson with ott"))

(setv box-route
  #("choose the box with eva"
    "where is the cloth strip"
    "line the box with eva"
    "where is the cloth strip"
    "where is otts bottle"
    "set the bottle in the box with ott"
    "where is otts bottle"
    "test the box sides with eva"
    "finish the box lesson with ott"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "box-end" (+ common box-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("ask eva about listening"
        "ask eva to recall the slide"
        "ask ott about the base"
        "ask ott about his grip"
        "ask eva about the two places"
        "thank ott for the lesson")
      tray-route)
   "box-end"
   (+ common
      #("ask eva about listening"
        "ask eva to recall the slide"
        "ask ott about the base"
        "ask ott about his grip"
        "ask eva about the two places"
        "thank ott for the lesson")
      box-route)})
