"A rain hat, a drawing, and a place to dry."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "faris-moss-rain-hat")
      faris (v.fact "faris-moss")
      reem (v.fact "reem-moss")
      rana (v.fact "rana-moss")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      ledge "rain-hat-scene-ledge"
      tray "rain-hat-scene-tray"
      hook "rain-hat-scene-hook"
      drawing "rain-hat-scene-drawing"
      cloth "rain-hat-scene-cloth"
      water "rain-hat-scene-water"
      damp "rain-hat-scene-damp"
      patch "rain-hat-scene-patch")

(assert (= (hat.one "owner") faris.id))
(assert (and (hat.allowed? "shift" faris.id)
             (hat.allowed? "lend" faris.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "store") "hook")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (in faris.id (reem.targets "child"))
             (in rana.id (faris.targets "sibling"))))
(assert (and (= (street.attribute "access") "open")
             (= (get faris.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")
             (= (get rana.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("faris-moss-rain-hat" "faris-moss" "reem-moss"
                     "rana-moss" "eastgate-21-east-avenue" "east-avenue"))

(defn hat-place [w]
  (at-item w hat.id))

(defn water-place [w]
  (if (in "spill-cloth" w.story)
    (at-item w water)
    "No water from Reem's cloth has fallen on the hat."))

(defn drawing-place [w]
  (+ (at-item w drawing)
     (if (in "blot-hat" w.story)
       " The water made the colors run."
       " Its colors have not run.")))

(defn hat-condition [w]
  (cond
    (in "blot-hat" w.story)
      "Faris's hat is dry where the paper touched it. The drawing took up the damp."
    (in "air-hat" w.story)
      "Faris's hat has dried on the little hook."
    (in "spill-cloth" w.story)
      (if (in "tip-hat" w.story)
        "Faris tipped out the beads, but the inside of his hat is still damp."
        "Water from Reem's cloth is inside Faris's hat.")
    True "Faris's hat was ready and dry before Reem shook the cloth."))

(defn faris-plan [w]
  (cond
    (in "wear-hat" w.story)
      "Faris is wearing his hat. The colors of the drawing ran when it was used to dry it."
    (in "hang-hat" w.story)
      "Faris put his hat on the little hook to dry. He is waiting without it."
    (in "choose-paper" w.story)
      "Faris chose the paper, but choosing it did not dry his hat."
    (in "choose-air" w.story)
      "Faris chose to let the hat dry on the hook, but he has not hung it there yet."
    (in "weigh-options" w.story)
      "Faris has two ways to deal with the damp and has not chosen either."
    True "Faris wants his hat ready for his walk."))

(defn reem-memory [w]
  (cond
    (in "test-cloth" w.story)
      "Reem found that her cloth was still wet. Earlier she shook it, and water fell into the hat."
    (in "spill-cloth" w.story)
      "Reem shook her wet cloth. Water fell into Faris's hat."
    True "Reem has a wet cloth. She has not given it a shake over the hat."))

(setv story-type
 (connected-story
  "Faris and the Rain Hat on the Hook"
  street.id
  "A little stand rocks on East Avenue, and Faris catches it with his elbow. His gray rain hat is in his hand. Reem has a wet cloth, and Rana has a drawing on the tray of the stand. They were getting ready for a walk; now a bead of water hangs from the cloth, directly above the place Faris was about to use."
  "Help Faris deal with his hat and Rana's drawing."
  {"paper-end" #("hat-worn-drawing-wet"
                  "Faris has his hat for the walk; Rana's drawing is on the tray with its colors run.")
   "air-end" #("hat-on-hook-drawing-dry"
                "Faris's hat is dry on the little hook, and Rana's drawing is on the ledge.")}

  #((Beat "greet-faris" "greet-faris" faris.id
     "Faris holds the small gray hat close to his coat and looks at the rocking stand. ‘It nearly went over,’ he says. ‘I was going to put my hat down while I helped Rana with her drawing.’ Reem steadies the stand with one hand. Rana points to the tray and says, ‘Mine!’ Faris gives her a quick smile but keeps hold of his hat."
     "Faris wants a place for his hat while he helps Rana."
     :pattern "steady the stand with ?thing")

    (Beat "set-hat" "set-hat" faris.id
     "At your suggestion Faris sets his hat, open side up, on the low ledge of the stand. Its round edge rocks once and settles. The light gray nylon looks smooth in the soft light. ‘There,’ he says, reaching toward Rana's tray. Reem still has her cloth raised in one hand; she is looking at the stand rather than at the hat."
     "Faris placed his hat on the ledge."
     :after #("greet-faris")
     :reveal #(#(hat.id ledge))
     :pattern "set the hat on the ledge with ?thing")

    (Beat "spill-cloth" "spill-cloth" reem.id
     "Reem gives the cloth a quick shake, meaning to clear the edge of the stand. A little shower falls instead, with a soft patter inside the hat, which is upside down. ‘Oh! I thought I'd squeezed it out,’ she says. Faris turns back before she can reach for it. The cloth is still in her hand, and the hat has not left the ledge."
     "Reem shook her wet cloth and water fell into the hat."
     :after #("set-hat")
     :reveal #(#(water hat.id) #(damp hat.id))
     :pattern "watch the cloth with ?thing")

    (Beat "spot-water" "spot-water" faris.id
     "You point to the bright beads inside the hat. Faris leans close. ‘I thought it was only on the edge,’ he says. He does not put it on. Reem lowers the cloth and looks too; the little beads have gathered at the bottom. Rana reaches up on her toes to see, while Faris holds the ledge steady for her."
     "The visitor showed Faris where the water had gathered."
     :after #("spill-cloth")
     :pattern "point out the water to ?thing")

    (Beat "tip-hat" "tip-hat" faris.id
     "Faris lifts one edge and tips the water onto a clear patch beside the stand. The beads join and darken the ground. He sets the hat back on the ledge, open side up, and touches the inside with one finger. ‘Still damp,’ he says. Reem offers him the cloth, then feels it herself and stops short of putting it in the hat."
     "Faris tipped out the water; the hat remains damp."
     :after #("spot-water")
     :reveal #(#(water patch))
     :pattern "tip the water out with ?thing")

    (Beat "notice-drawing" "notice-drawing" rana.id
     "Rana turns her drawing around on the tray. There is a blue boat, a green line, and a very large yellow sun. ‘Boat goes here,’ she says, putting her finger on the green. The other side of the paper is plain. Faris likes the boat and wants to take it on the walk. Rana turns the plain side up again."
     "Rana showed the drawing on one side of her paper."
     :after #("tip-hat")
     :pattern "see the boat with ?thing")

    (Beat "test-cloth" "test-cloth" reem.id
     "Reem presses the cloth between her hands. A drop lands on her boot. ‘That won't dry anything,’ she says, with a little laugh at herself. She points to the small hook on the stand. A hat could hang there in the air, though Faris would have to wait for it. Faris looks from the hook to the plain side of Rana's paper."
     "Reem found her cloth too wet and noticed the little hook."
     :after #("notice-drawing")
     :pattern "test the cloth with ?thing")

    (Beat "weigh-options" "weigh-options" faris.id
     "Faris touches the damp inside of his hat again. ‘Could the paper drink it up?’ he asks. Rana says she wants her boat to come too. Reem suggests turning the hat on the hook instead, but Faris would have to wait without it while it dries. The plain side of the paper faces up on the tray. Neither the paper nor the hat moves."
     "Faris considered paper or air without moving either object."
     :after #("test-cloth")
     :pattern "weigh the two ways with ?thing")

    (Beat "choose-paper" "choose-paper" faris.id
     "Faris points to the plain side of the paper. ‘I'd like my hat now,’ he says. Rana holds up her boat for him to see once more, then puts it back on the tray with the plain side up. Reem asks her if they may use that side. Rana nods. Faris has made his choice, but the paper is still on the tray."
     "Faris chose to use the paper; it has not moved from the tray."
     :after #("weigh-options") :group "drying-choice"
     :pattern "choose the paper with ?thing")

    (Beat "blot-hat" "blot-hat" faris.id
     "With Rana beside you, you press the plain side of the paper into the hat. It drinks up the damp. When you lift one corner, blue runs across the boat on the other side. ‘My boat!’ Rana says. Faris goes very still. Reem looks under the paper and says softly, ‘I didn't think the water would reach the colors.’"
     "The paper dried the hat, but water made the colors of the drawing run."
     :after #("choose-paper")
     :reveal #(#(drawing hat.id) #(damp drawing))
     :pattern "press the paper with ?thing")

    (Beat "rescue-drawing" "rescue-drawing" rana.id
     "You and Rana lift the wet paper by its edges and lay it on the tray, boat side up. The blue has spread over part of the green line. Rana touches the dry corner, then pulls her finger back from the wet color. ‘It's a big sea now,’ she says, a smile almost on her face. Reem leaves room for her to look."
     "The wet drawing is on the tray, with its colors run."
     :after #("blot-hat")
     :reveal #(#(drawing tray))
     :pattern "lift the drawing with ?thing")

    (Beat "wear-hat" "wear-hat" faris.id
     "Faris feels inside his hat. The place that was damp feels dry now. He lifts the hat from the ledge and puts it on, pressing the round edge down with both hands. Then he looks at Rana's drawing. ‘I'm sorry about your boat,’ he says. Rana points at the blue and tells him where the boat is still showing."
     "Faris put on his hat after the paper dried it."
     :after #("rescue-drawing")
     :reveal #(#(hat.id faris.id))
     :pattern "try the dry hat with ?thing")

    (Beat "paper-end" "paper-end" faris.id
     "Faris stands beside Rana with the gray hat on his head. He offers to hold the tray while she looks at the boat, and she points to the yellow sun, still clear above the blue. ‘That bit stayed,’ she says. Reem smiles at her and lets Faris take the tray's edge without moving the drawing. Their walk can start when Rana is ready."
     "Faris has his hat, and Rana can see her changed drawing."
     :after #("wear-hat")
     :pattern "finish beside the boat with ?thing")

    (Beat "choose-air" "choose-air" faris.id
     "Faris points at the little hook. ‘I'll wait,’ he says. ‘Rana can keep her boat dry.’ Rana puts a hand over the yellow sun without touching the paper. Reem says the air can reach the inside if the hat hangs open. Faris has only chosen the hook so far; his hat is still on the ledge, with damp inside."
     "Faris chose to air the hat; it is still on the ledge."
     :after #("weigh-options") :group "drying-choice"
     :pattern "choose the hook with ?thing")

    (Beat "hang-hat" "hang-hat" faris.id
     "Faris lifts his hat by its edge and hangs it on the little hook, with the inside open to the air. It swings once beside the stand. ‘Now I have to wait,’ he says, looking up at the wide gray sky. Reem offers to stand with him. Rana keeps her drawing on the tray, away from the damp hat."
     "Faris moved his hat from the ledge to the hook."
     :after #("choose-air")
     :reveal #(#(hat.id hook))
     :pattern "hang the hat with ?thing")

    (Beat "air-hat" "air-hat" faris.id
     "You and Faris watch the hat move a little in the air. Rana makes the sound of a boat on water while Reem holds the stand steady. After a while Faris touches the inside. ‘Dry!’ he says. He leaves it on the hook for the moment, pleased that the paper stayed clear. His hair has fallen into his eyes while he waited."
     "The hat dried on the hook."
     :after #("hang-hat")
     :reveal #(#(damp None))
     :pattern "wait for the air with ?thing")

    (Beat "slide-drawing" "slide-drawing" rana.id
     "Rana wants her boat where Faris can see it without bending over the tray. With her hand beside yours, you slide the drawing onto the empty ledge. The blue boat and yellow sun are still clear. ‘There!’ she says. Faris moves his hair out of his eyes and looks. The hat stays on the hook above the stand."
     "The dry drawing moved from the tray to the ledge."
     :after #("air-hat")
     :reveal #(#(drawing ledge))
     :pattern "slide the boat with ?thing")

    (Beat "air-end" "air-end" faris.id
     "Faris studies the boat on the ledge. ‘It can go faster than mine,’ he says, and Rana makes a loud rushing sound. His dry hat hangs on the hook, ready for him when they set off. Reem tips her head toward the sky, then joins in Rana's boat sound. Faris laughs and makes an even louder one."
     "The hat remains on the hook and the drawing remains dry."
     :after #("slide-drawing")
     :pattern "finish beside the hook with ?thing")

    (Beat "ask-about-water" "ask-about-water" faris.id
     "Faris shows you with his hands how the beads gathered at the bottom of his hat when Reem shook the cloth. ‘At first I only looked at the edge,’ he says. ‘Then you pointed inside.’ He holds his hands apart to make the shape of the hat, then makes a little tipping movement with one wrist."
     "Faris described what he saw when the water fell."
     :after #("spot-water")
     :pattern "ask ?thing what he noticed")

    (Beat "ask-about-boat" "ask-about-boat" rana.id
     "Rana points with one finger and tells you about the boat she drew. ‘Blue boat. Big sun. Go!’ She moves her finger through the air instead of touching the paper. Faris says she made the sun bigger than the boat on purpose. Rana nods and holds her arms wide to show just how big she wanted it."
     "Rana described the boat and the large sun."
     :after #("notice-drawing")
     :pattern "ask ?thing about her boat")

    (Beat "ask-about-hook" "ask-about-hook" reem.id
     "Reem points to the little hook on the stand, then toward home. ‘Faris keeps his rain hat on a hook at home too,’ she says. ‘He knows just where to find it.’ She turns her wet cloth over in her hands. ‘This little hook is handy outside, but I should have looked before shaking the cloth.’"
     "Reem remembered the hat's home hook and her mistake."
     :after #("test-cloth")
     :pattern "ask ?thing about hooks"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {faris.id street.id reem.id street.id rana.id street.id}
  :props {hat.id faris.id
          ledge street.id tray street.id hook street.id patch street.id
          drawing tray cloth reem.id water None damp None}
  :local {ledge (Entity "feature" "the low ledge" #("ledge")
                        "A low ledge on the little stand.")
          tray (Entity "feature" "the stand tray" #("tray")
                       "A flat tray on the little stand.")
          hook (Entity "feature" "the little hook" #("hook")
                       "A little hook on the stand, with air around it.")
          patch (Entity "feature" "the clear patch" #("patch")
                        "A clear patch of ground beside the stand.")
          drawing (Entity "feature" "the boat drawing" #("drawing")
                          "Rana's paper has a boat and a large sun on one side.")
          cloth (Entity "feature" "the wet cloth" #("cloth")
                        "Reem's cloth is wet.")
          water (Entity "feature" "the water" #("water")
                        "A little water from Reem's cloth.")
          damp (Entity "feature" "the damp patch" #("damp")
                       "A small damp patch.")}
  :fixtures [hat.id ledge tray hook patch drawing cloth water damp]
  :open-holders {ledge "on" tray "on" hook "on" patch "on"
                 hat.id "in" drawing "on"}
  :aliases {faris.id #("faris") reem.id #("reem") rana.id #("rana")
            hat.id #("hat" "rain hat")}
  :answers {"where is the hat" hat-place
            "where is the water" water-place
            "where is the drawing" drawing-place
            "how is the hat" hat-condition
            "what is faris planning" faris-plan
            "what did reem do" reem-memory}
  :village v))

(setv common
 #("steady the stand with faris"
   "where is the hat"
   "set the hat on the ledge with faris"
   "where is the hat"
   "where is the water"
   "watch the cloth with reem"
   "where is the water"
   "point out the water to faris"
   "where is the water"
   "tip the water out with faris"
   "where is the water"
   "see the boat with rana"
   "test the cloth with reem"
   "weigh the two ways with faris"))

(setv walkthroughs
 {"paper-end"
  (+ common
     #("choose the paper with faris"
       "where is the drawing"
       "press the paper with faris"
       "where is the drawing"
       "lift the drawing with rana"
       "where is the drawing"
       "where is the hat"
       "try the dry hat with faris"
       "where is the hat"
       "finish beside the boat with faris"))
  "air-end"
  (+ common
     #("choose the hook with faris"
       "where is the hat"
       "hang the hat with faris"
       "where is the hat"
       "wait for the air with faris"
       "where is the drawing"
       "slide the boat with rana"
       "where is the drawing"
       "finish beside the hook with faris"))})

(setv optional-walkthroughs
 {"air-end"
  (+ common
     #("ask faris what he noticed"
       "ask rana about her boat"
       "ask reem about hooks"
       "choose the hook with faris"
       "where is the hat"
       "hang the hat with faris"
       "where is the hat"
       "wait for the air with faris"
       "where is the drawing"
       "slide the boat with rana"
       "where is the drawing"
       "finish beside the hook with faris"))})
