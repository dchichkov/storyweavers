"An unexpected dark ring interrupts Nipkin's feed."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "northmere-nipkin-feed-scoop")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      nipkin (v.fact "northmere-nipkin")
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      crate "nipkin-ring-crate"
      cloth "nipkin-ring-cloth"
      tray "nipkin-ring-tray"
      grain "nipkin-ring-grain"
      ring "nipkin-ring-mark")

(assert (and (= (scoop.one "owner") orla.id)
             (scoop.allowed? "shift" orla.id)))
(assert (and (= (scoop.one "used-with") nipkin.id)
             (= (get nipkin.fields "species") "hen")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in asha.id (orla.targets "child"))
             (< (get asha.fields "age") (get orla.fields "age"))
             (= (get asha.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (= (scoop.attribute "base") "tin")
             (= (get scoop.fields "slot") "shelf")))

(setv entry-room street.id
      anchor-facts #("northmere-nipkin-feed-scoop" "orla-finn" "asha-finn"
                     "northmere-nipkin" "northmere-25-dock-leaf" "dock-leaf"))

(defn grain-place [w]
  (cond
    (in "fold-cloth" w.story) "The grain is folded in the cloth, which Orla has."
    (in "slide-grain" w.story) "The grain is spread on the tray."
    (in "tip-grain" w.story) "The grain is on the cloth."
    True "The grain is in the scoop Orla holds."))

(defn cloth-place [w] (at-item w cloth))
(defn scoop-place [w] (at-item w scoop.id))

(defn ring-state [w]
  (cond
    (in "test-damp" w.story)
      "Asha touched the ring and found damp on her finger."
    (in "sweep-grain" w.story)
      "A dark ring has come through the cloth; it has not yet been tested."
    (in "spot-edge" w.story)
      "Asha has noticed a dark edge among the grain, but no ring has come through."
    True "There is no dark ring showing on the cloth."))

(defn plan-state [w]
  (cond
    (in "fold-cloth" w.story)
      "Orla has the folded cloth and grain to take inside later."
    (in "slide-grain" w.story)
      "The grain is spread on the tray to air; it has not been fed to Nipkin."
    (in "choose-fold" w.story)
      "Orla chose the fold, but the cloth and grain have not moved yet."
    (in "choose-tray" w.story)
      "Orla chose the tray, but the grain has not moved yet."
    (in "compare-places" w.story)
      "Orla has offered the tray for airing or the cloth for carrying inside."
    True "Orla has not yet chosen what to do with the grain."))

(defn hen-state [w]
  (cond
    (in "tip-grain" w.story)
      "Nipkin heard the scoop, but the grain has not been fed to it."
    True "Nipkin is beside Asha, waiting while Orla holds the scoop."))

(defn tray-state [w]
  (if (in "slide-grain" w.story)
    "The grain is spread on the tray, which rests on the crate."
    "The tray rests on the crate without the grain."))

(setv story-type
  (connected-story
    "Nipkin and the Dark Ring"
    street.id
    "Asha catches the corner of a cloth as a breeze lifts it. Orla stands beside a small crate on Dock Leaf, with Nipkin's red feed scoop in her hand. Nipkin gives a low cluck. Orla has brought a little grain outside for the hen, but a dark edge on the cloth is about to make the familiar feed a less familiar job."
    "Help Orla and Asha find out what is wrong, then deal with the grain."
    {"tray-end" #("grain-airing" "The grain stays spread on the tray while Orla watches Nipkin.")
     "fold-end" #("grain-folded" "Orla holds the folded cloth and plans to carry it inside.")}
    #((Beat "steady-cloth" "steady-cloth" asha.id
       "Asha catches the cloth with her left hand and asks you to hold the other corner for a moment. The breeze gives it one more little tug. Orla waits with the red scoop held level, and Nipkin stretches its neck toward the familiar tin. ‘There,’ Asha says, letting out a breath. ‘Now it won't fly into the street.’"
       "Asha and the visitor steadied the cloth."
       :pattern "steady the cloth with ?thing")
      (Beat "tip-grain" "tip-grain" orla.id
       "Orla tips the scoop. Grain falls with a patter onto the cloth in a small pale pile, and Nipkin answers with a cluck. ‘That's the sound it knows,’ Orla says softly. She keeps the empty scoop in her hand. Asha holds her corner a little longer; the pile is not quite in the middle, but it has stayed on the cloth."
       "Orla tipped the grain onto the cloth."
       :after #("steady-cloth") :reveal #(#(grain cloth))
       :pattern "tip the grain with ?thing")
      (Beat "spot-edge" "spot-edge" asha.id
       "Asha bends close to the cloth. ‘Wait. That bit is darker than the rest.’ She points to the edge of the pile, not quite touching it. Orla leans over her shoulder and says it may only be the shade of the scoop. Asha isn't sure, but she keeps looking at the same small patch as Orla raises her hand."
       "Asha noticed a dark edge in the grain."
       :after #("tip-grain") :pattern "watch the dark edge with ?thing")
      (Beat "sweep-grain" "sweep-grain" orla.id
       "Orla uses the round edge of her scoop to make the pile narrower, as she often does before feeding Nipkin. The cloth presses against the crate. A dark ring spreads through the fabric beside the grain. ‘Oh,’ she says, stopping at once. She had taken the dark edge for a shadow. Asha pulls her hand back so the ring can be seen."
       "Orla swept the grain and a dark ring came into view."
       :after #("spot-edge") :reveal #(#(ring cloth))
       :pattern "follow the usual sweep with ?thing")
      (Beat "point-ring" "point-ring" orla.id
       "You point to the ring and ask Orla to stop before giving the grain to Nipkin. She lifts the scoop clear and holds it still. ‘Yes. I was too quick to call that a shadow,’ she says. Nipkin takes a step toward the crate, and Asha stands beside it, giving the hen something else to look at."
       "The visitor stopped the feed so the ring could be checked."
       :after #("sweep-grain") :pattern "point out the ring to ?thing")
      (Beat "test-damp" "test-damp" asha.id
       "Asha touches the dark ring with one fingertip, then holds it up. It shines with water. ‘Not a shadow, Mum. The cloth is damp.’ Orla touches the dry corner and then the ring. ‘You're right,’ she says. Asha gives a quick smile, pleased to have been heard. The grain stays where it is; neither of them offers it to Nipkin."
       "Asha found damp in the ring and corrected Orla."
       :after #("point-ring") :pattern "test the ring with ?thing")
      (Beat "compare-places" "compare-places" orla.id
       "Orla looks at the shallow tray on the crate. ‘We could spread the grain there and let it air. Or we could fold the cloth around it and I'll take it inside to sort later.’ Asha likes the tray because she can see the grain. Orla likes the fold because it keeps everything together. She asks you to choose and says you may handle either."
       "Orla offered a tray or a folded cloth for the grain."
       :after #("test-damp") :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" orla.id
       "You choose the tray. Orla turns it so its broad side is beside the cloth and asks you to slide the grain across gently. ‘I want to see what happens to the damp before I decide about feeding it,’ she says. Asha makes room beside the crate. The grain is still on the cloth; the choice alone has not moved it."
       "Orla agreed to the tray; the grain remains on the cloth."
       :after #("compare-places") :group "grain-choice"
       :pattern "choose the tray with ?thing")
      (Beat "slide-grain" "slide-grain" asha.id
       "You lift the near edge of the cloth while Asha holds the tray steady. The grain slides across with a dry little rattle, then spreads in a thin, uneven layer. A few darker grains remain easy to pick out. Orla keeps her scoop in hand and watches Nipkin. ‘We can see them now,’ Asha says, setting the tray flat on the crate."
       "The visitor moved the grain from the cloth onto the tray."
       :after #("choose-tray") :reveal #(#(grain tray))
       :pattern "slide the grain with ?thing")
      (Beat "check-air" "check-air" asha.id
       "Asha looks along the tray rather than pushing the grain together again. Air reaches the spaces between the grains, and the dark ones are still visible. ‘I thought they'd all look alike once they moved,’ she says. Orla doesn't call them dry yet. Nipkin gives another cluck; Asha answers it in a low voice and stays by the crate."
       "Asha checked the spread grain without claiming it was dry."
       :after #("slide-grain") :pattern "check the air with ?thing")
      (Beat "tray-end" "tray-end" orla.id
       "Orla leaves the tray on the crate, where the grain can air. She keeps the scoop and says she'll decide what to do with the grain when she can check it again. ‘Nipkin will have to wait for this bit,’ she tells Asha. The hen turns its head at Orla's voice. Asha grins and keeps the tray in view."
       "The grain remains visible on the tray."
       :after #("check-air") :pattern "leave the tray with ?thing")

      (Beat "choose-fold" "choose-fold" orla.id
       "You choose the fold. Orla nods and puts out a free hand. ‘I'll take the whole lot inside to sort later. It won't be much to carry.’ Asha points out which corner will reach across the pile. The cloth and grain are still on the crate; Orla waits for you to make the fold and hand it to her."
       "Orla agreed to carry the folded cloth; it has not moved yet."
       :after #("compare-places") :group "grain-choice"
       :pattern "choose the fold with ?thing")
      (Beat "fold-cloth" "fold-cloth" asha.id
       "You draw the corners of the cloth over the grain. Asha holds one edge while you bring the other across, then helps you settle the bundle in Orla's free hand. The dark ring folds out of sight with the grain. Orla keeps the scoop in her other hand. ‘That will stay together for the short walk inside,’ she says."
       "The visitor folded the grain in the cloth and gave it to Orla."
       :after #("choose-fold") :reveal #(#(cloth orla.id))
       :pattern "fold the cloth with ?thing")
      (Beat "check-fold" "check-fold" asha.id
       "Asha watches Orla hold the bundle level. One corner begins to slip, so Asha shows her where to grip the folded edge. Orla adjusts her hand without opening it. ‘I like being able to see the grain,’ Asha says, ‘but I can wait until you're inside.’ Nipkin noses toward the crate and finds no grain there."
       "Asha helped Orla keep the folded edge together."
       :after #("fold-cloth") :pattern "check the fold with ?thing")
      (Beat "fold-end" "fold-end" orla.id
       "Orla holds the bundle close and looks toward her front path. She'll take it inside and sort the grain there, rather than feed it now. ‘Thank you for catching that dark bit, Asha,’ she says. Asha gives her a sideways smile. The empty tray stays on the crate, and the hen follows the sound of Orla's voice."
       "Orla holds the folded grain to sort inside later."
       :after #("check-fold") :pattern "finish the fold with ?thing")

      (Beat "hen-talk" "hen-talk" asha.id
       "Asha crouches a little so Nipkin can see her face. ‘It knows the scoop's rattle,’ she says. ‘Sometimes it comes before Mum has even tipped anything.’ She makes a small cluck and laughs when Nipkin turns its head. Orla says the hen is not shy. Asha says that is a good way to describe a bird that always wants to be first."
       "Asha described Nipkin's attention to the scoop."
       :pattern "ask ?thing about nipkin")
      (Beat "scoop-talk" "scoop-talk" orla.id
       "Orla shows you the red scoop without passing it over. Its tin is light, its edge round, and its face plain. ‘It's mine, and I use it for Nipkin's feed,’ she says. She likes the firm grip because she can carry a small amount without letting it spill. When she has finished with it, she can wipe it and return it to its shelf."
       "Orla described her scoop and its usual shelf."
       :pattern "ask ?thing about the scoop")
      (Beat "sound-talk" "sound-talk" asha.id
       "Asha makes a soft rattling noise with her mouth, then shakes her head at her own attempt. ‘The grain sounded much better than that when Mum tipped it.’ Nipkin's head turns anyway. Orla laughs. Asha says the sound is useful when they want the hen's attention, though it doesn't tell them anything about whether the grain is damp."
       "Asha recalled the sound of the grain leaving the scoop."
       :after #("tip-grain") :pattern "ask ?thing about the rattle")
      (Beat "edge-talk" "edge-talk" asha.id
       "‘I nearly said nothing,’ Asha admits. ‘It was only a little dark edge, and I thought Mum might be right about the shade.’ She shows you how she leaned to see it from the side. She isn't claiming that she knew what made it dark at first. She only knew that the patch looked different from the rest."
       "Asha explained what she noticed before knowing the cause."
       :after #("spot-edge") :pattern "ask ?thing about the dark edge")
      (Beat "mistake-talk" "mistake-talk" orla.id
       "Orla runs a thumb along the scoop's firm grip. ‘I thought I knew what I was seeing, so I went on with my usual sweep. Then the ring came through.’ She gives Asha a quick smile. ‘You asked me to wait, and I should have listened sooner.’ Asha says she is glad they had time to look again."
       "Orla acknowledged that she swept before checking."
       :after #("test-damp") :pattern "ask ?thing about the sweep")
      (Beat "places-talk" "places-talk" asha.id
       "Asha says she liked the idea of the tray because a thin layer would let her see the darker grains. ‘Mum's fold makes sense too. She can carry the whole lot without leaving a trail.’ She traces a little line in the air, then stops. She is talking about the two ideas they considered, not asking anyone to move the grain again."
       "Asha explained why she and Orla liked the two places."
       :after #("compare-places") :pattern "ask ?thing about the two places"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {orla.id street.id asha.id street.id nipkin.id street.id}
    :props {scoop.id orla.id crate street.id cloth crate tray crate grain scoop.id ring None}
    :local {crate (Entity "feature" "the small crate" #("crate")
                         "A low crate brought out beside the public path.")
            cloth (Entity "feature" "the cloth" #("cloth")
                         "A square of cloth with corners that can be folded.")
            tray (Entity "feature" "the shallow tray" #("tray")
                        "A shallow tray with a broad, plain surface.")
            grain (Entity "feature" "the grain" #("grain")
                         "A small amount of grain for Nipkin.")
            ring (Entity "feature" "the dark ring" #("ring")
                        "A dark ring where damp has come through the cloth.")}
    :details {street.id "The paved street runs past the front path. A low crate stands beside it."
              home.id "Orla and Asha's home stands beyond its front path."
              nipkin.id "Nipkin is a small hen with a gray front and a tan back."}
    :aliases {orla.id #("orla") asha.id #("asha") nipkin.id #("nipkin")
              scoop.id #("scoop" "feed scoop")}
    :fixtures [scoop.id nipkin.id crate cloth tray grain ring]
    :open-holders {crate "on" cloth "on" tray "on" scoop.id "in"}
    :answers {"where is the grain" grain-place
              "where is the cloth" cloth-place
              "where is the scoop" scoop-place
              "what is the dark ring" ring-state
              "what is the plan" plan-state
              "what is nipkin doing" hen-state
              "what is on the tray" tray-state}
    :village v))

(setv common
  #("steady the cloth with asha"
    "where is the grain"
    "tip the grain with orla"
    "where is the grain"
    "watch the dark edge with asha"
    "follow the usual sweep with orla"
    "what is the dark ring"
    "point out the ring to orla"
    "test the ring with asha"
    "what is the dark ring"
    "compare the places with orla"
    "where is the grain"))

(setv tray-route
  #("choose the tray with orla"
    "what is the plan"
    "where is the grain"
    "slide the grain with asha"
    "where is the grain"
    "what is on the tray"
    "check the air with asha"
    "leave the tray with orla"))

(setv fold-route
  #("choose the fold with orla"
    "what is the plan"
    "where is the grain"
    "fold the cloth with asha"
    "where is the grain"
    "where is the cloth"
    "check the fold with asha"
    "finish the fold with orla"))

(setv optional-talk
  #("ask asha about nipkin"
    "ask orla about the scoop"
    "ask asha about the rattle"
    "ask asha about the dark edge"
    "ask orla about the sweep"
    "ask asha about the two places"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common optional-talk tray-route)
   "fold-end" (+ common optional-talk fold-route)})
