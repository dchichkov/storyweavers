"A gift too broad for Femi's satchel takes another road."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "femi-blake-satchel")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      rosa (v.fact "rosa-dale")
      crescent (v.fact "hazel-crescent")
      lane (v.fact "clock-lane")
      home (v.fact "hazelcross-29-hazel-crescent")
      planter "femi-gift-planter"
      trestle "femi-gift-trestle"
      bench "femi-gift-bench")

(assert (and (= (satchel.one "owner") femi.id)
             (satchel.allowed? "shift" femi.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "size") "medium")))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (= (get rosa.fields "pronouns") "she")))
(assert (and (= (crescent.attribute "access") "open")
             (in lane.id (crescent.targets "joins"))))
(assert (= (get home.fields "access") "family"))

(setv entry-room crescent.id
      anchor-facts #("femi-blake-satchel" "femi-blake" "deniz-lowe"
                     "rosa-dale" "hazel-crescent"
                     "hazelcross-29-hazel-crescent" "clock-lane"))

(defn planter-place [w] (at-item w planter))
(defn satchel-place [w] (at-item w satchel.id))

(defn fit-answer [w]
  (cond
    (in "turn-planter" w.story)
      "The planter was too broad for the satchel even when turned. The satchel's cloth bent; the wooden sides did not."
    (in "try-fit" w.story)
      "Femi tried the planter at the satchel opening. The broad wooden rim would not go in."
    True
      "Femi has not tried the planter in the satchel yet."))

(defn gift-answer [w]
  (cond
    (in "lane-end" w.story)
      "Femi gave Rosa the planter on Clock Lane. Rosa set it on the bench there."
    (in "handoff-end" w.story)
      "Rosa gave the planter to Deniz on Clock Lane. Deniz is holding it for her."
    (in "lane-hand" w.story)
      "Femi has given the planter to Rosa on Clock Lane."
    (in "rosa-lift" w.story)
      "Femi has given the planter to Rosa. She intends to bring it to Deniz."
    True
      "Femi made the planter for Rosa, but he has not given it to her yet."))

(defn travel-answer [w]
  (cond
    (in "rosa-walk" w.story)
      "Rosa has brought the planter to Clock Lane; Femi stayed on Hazel Crescent."
    (in "femi-walk" w.story)
      "Femi brought the planter to Clock Lane after Rosa went ahead."
    (in "deniz-go" w.story)
      "Deniz has gone ahead to Clock Lane. Femi and Rosa have not followed."
    (in "rosa-go" w.story)
      "Rosa has gone ahead to Clock Lane. Femi has not followed her yet."
    (in "choose-rosa" w.story)
      "Rosa has offered to carry the planter; nobody has set off yet."
    (in "choose-femi" w.story)
      "Femi has offered to carry the planter; nobody has set off yet."
    True
      "They have not chosen who will bring the planter along the road."))

(setv story-type
 (connected-story
  "Femi's Broad-Rimmed Gift" crescent.id
  "A wooden rim catches on the mouth of Femi's satchel. He stops in the middle of a word, holding a broad planter against his coat. ‘I thought it would go in,’ he says. Rosa is beside him on Hazel Crescent, and Deniz has a hand ready beneath the planter. A low trestle stands nearby. The gift is meant for Rosa, who wants it on Clock Lane."
  "Find a way to get Femi's gift to Clock Lane, and decide who will carry it."
  {"lane-end" #("planter-on-bench"
                "The planter stands on the Clock Lane bench, where Rosa can see its broad rim.")
   "handoff-end" #("planter-with-deniz"
                   "Deniz holds the planter on Clock Lane for Rosa.")}
  #(
   (Beat "hear-plan" "hear-plan" femi.id
    "Femi gives a quick, shy smile. ‘I made it for Rosa. I wanted to bring it along without showing her until we got there, but the rim gave me away.’ Rosa runs a finger along the air above the wood without touching it. ‘I like a surprise,’ she says, ‘but I like a planter I can use even better.’ Deniz steadies the other side."
    "Femi offered Rosa a wooden planter." :pattern "hear the plan from ?thing")

   (Beat "try-fit" "try-fit" femi.id
    "You clear the trestle while Femi sets his satchel on it and lowers the planter toward the opening. The cloth gives, but the wooden rim catches on both sides. He tries a little farther and stops. ‘Oh. I measured the bottom, not the top.’ With Deniz, he sets the planter beside the satchel. Both are visible on the trestle; neither has gone inside the other."
    "The first fit failed; planter and satchel are on the trestle."
    :after #("hear-plan")
    :reveal #(#(satchel.id trestle) #(planter trestle))
    :pattern "try the satchel with ?thing")

   (Beat "turn-planter" "turn-planter" deniz.id
    "Deniz suggests turning the planter. You hold one end while they lift the other, and together you bring a corner to the satchel's mouth. The corner enters, but the next side catches before the planter can go any farther. Deniz lowers it again. ‘That was a good try,’ they say, giving Femi a smile, ‘but turning a wide top doesn't make it narrow.’"
    "The turned planter also failed to fit." :after #("try-fit")
    :pattern "turn the planter with ?thing")

   (Beat "compare-ways" "compare-ways" rosa.id
    "Rosa taps the trestle beside the planter. ‘I'd like it on Clock Lane. I can carry it myself, or Femi can bring it while I go ahead.’ Deniz offers to wait on Clock Lane if Rosa carries it, so she can pass it to them there. Femi looks from his satchel to the wide rim. The planter remains on the trestle while you discuss the two ways."
    "Rosa described two ways to get the gift to Clock Lane."
    :after #("turn-planter") :pattern "compare the roads with ?thing")

   (Beat "choose-femi" "choose-femi" femi.id
    "‘I'll bring it,’ Femi says when you suggest that he carry the planter. Rosa can go ahead and make room on the bench. He looks at the satchel beside the wooden box. ‘The strap can go over my shoulder. Then I can use both hands for the planter.’ He has not lifted either thing yet. Deniz steps aside to give him room."
    "Femi chose to carry the planter; it remains on the trestle."
    :after #("compare-ways") :group "carrier-choice"
    :pattern "choose femis road with ?thing")

   (Beat "rosa-go" "rosa-go" rosa.id
    "Rosa heads along the pavement to Clock Lane. Before she turns the corner, she calls back, ‘There's a low bench there. I'll clear a space.’ Femi waits beside the trestle rather than trying to follow with his hands still empty. Deniz watches Rosa go, then looks at the wide rim of the planter. ‘Ready when you are,’ they tell Femi."
    "Rosa went ahead to Clock Lane." :after #("choose-femi")
    :reveal #(#(rosa.id lane.id))
    :pattern "send rosa ahead with ?thing")

   (Beat "femi-lift" "femi-lift" femi.id
    "Femi slips the satchel strap over his shoulder, then grips the planter beneath its two short sides. You steady the rim while he lifts it from the trestle. The wood gives a soft scrape and comes clear. ‘That's much better than pulling at the cloth,’ he says. He holds the planter close, with enough room to see the path ahead."
    "Femi lifted the planter and took his satchel."
    :after #("rosa-go")
    :reveal #(#(satchel.id femi.id) #(planter femi.id))
    :pattern "help femi lift with ?thing")

   (Beat "femi-walk" "femi-walk" femi.id
    "Femi takes the broad planter along Hazel Crescent and around the corner to Clock Lane. He walks slowly enough that the rim stays level. Deniz remains by the trestle, and you can follow Femi along the public road. At the bench, Rosa turns to meet him. ‘It looks even wider from here,’ she says, holding out both hands."
    "Femi carried the planter to Clock Lane." :after #("femi-lift")
    :reveal #(#(femi.id lane.id))
    :pattern "walk the gift with ?thing")

   (Beat "lane-hand" "lane-hand" femi.id
    "Femi brings the planter close to Rosa rather than stretching across the bench. She grips its short sides; he waits until she has it, then lets go. ‘It's yours,’ he says. Rosa looks into the empty wooden box and smiles. ‘Now I can decide what to plant.’ Femi keeps his satchel over his shoulder while Rosa holds her gift."
    "Femi gave the planter to Rosa on Clock Lane."
    :after #("femi-walk") :reveal #(#(planter rosa.id))
    :pattern "offer the gift with ?thing")

   (Beat "lane-end" "lane-end" rosa.id
    "Rosa lowers the planter onto the cleared bench. Its broad bottom sits flat, and the pale rim catches the light. She leans close to look at one of Femi's neat joins. ‘I know just the plants for this,’ she says. Femi's smile comes quickly this time. He rests a hand on his satchel and leaves the choice of plants to her."
    "Rosa placed her planter on the Clock Lane bench."
    :after #("lane-hand") :reveal #(#(planter bench))
    :pattern "settle the gift with ?thing")

   (Beat "choose-rosa" "choose-rosa" rosa.id
    "Rosa considers the rim and nods at your suggestion. ‘I'll carry it. Deniz can meet me on Clock Lane, and Femi can keep his satchel here.’ Deniz is willing to take the planter from her when she arrives. Rosa points to the short sides where she plans to grip it. She has not picked it up, and the satchel is still beside it."
    "Rosa chose to carry the planter; it remains on the trestle."
    :after #("compare-ways") :group "carrier-choice"
    :pattern "choose rosas road with ?thing")

   (Beat "deniz-go" "deniz-go" deniz.id
    "Deniz goes ahead to Clock Lane to wait beside the bench. They give Rosa a small wave before turning the corner. ‘I'll be ready for the other end,’ they call. Femi watches them go, then moves to the side of the trestle. Rosa puts her hands near the planter without lifting it yet, leaving room for him to reach his satchel."
    "Deniz went ahead to wait on Clock Lane."
    :after #("choose-rosa") :reveal #(#(deniz.id lane.id))
    :pattern "send deniz ahead with ?thing")

   (Beat "rosa-lift" "rosa-lift" rosa.id
    "Femi slides the planter toward Rosa, and you steady the trestle while she takes hold beneath the short sides. She lifts it clear. ‘For me?’ she asks, though she has heard the plan. ‘For you,’ Femi says. She laughs and holds it against her coat. The satchel stays on the trestle, its mouth still open from the failed try."
    "Femi gave the planter to Rosa on Hazel Crescent."
    :after #("deniz-go") :reveal #(#(planter rosa.id))
    :pattern "receive the planter with ?thing")

   (Beat "satchel-back" "satchel-back" femi.id
    "Femi gathers his satchel from the trestle and slips its strap over his shoulder. He rubs the cloth where the rim pressed it. ‘No real trouble. I should have looked at both ends before I made that plan.’ Rosa shifts her grip on the planter. Femi offers to walk beside her, but she points toward Deniz and says she can manage the short road."
    "Femi picked up his satchel while Rosa held the planter."
    :after #("rosa-lift") :reveal #(#(satchel.id femi.id))
    :pattern "return the satchel with ?thing")

   (Beat "rosa-walk" "rosa-walk" rosa.id
    "Rosa carries the planter around the bend to Clock Lane. Femi stays on Hazel Crescent with his satchel, while you can follow her on the pavement. At the bench, Deniz comes forward with both hands ready. Rosa pauses before passing the planter across. ‘It's wider than it looks from the side,’ she says. Deniz takes a good look at the rim."
    "Rosa carried the planter to Clock Lane; Femi stayed behind."
    :after #("satchel-back") :reveal #(#(rosa.id lane.id))
    :pattern "walk beside rosa with ?thing")

   (Beat "find-grip" "find-grip" deniz.id
    "Deniz stands close enough to take the planter without reaching across the bench. They point to the short sides. ‘If you keep hold until my hands are under here, I can take the weight.’ Rosa adjusts one hand so there is room for theirs. The planter is still in her hands. You keep the way to the bench clear."
    "Deniz and Rosa found room for the handoff."
    :after #("rosa-walk") :pattern "find a grip with ?thing")

   (Beat "handoff-end" "handoff-end" rosa.id
    "Rosa holds the planter steady until Deniz has both hands underneath. Then she lets go. Deniz takes its weight and smiles over the broad rim. ‘I'll hold it while you choose where you want it.’ Rosa steps back to see the whole box. ‘I want a moment to think,’ she says. The planter stays in Deniz's hands, not on the bench."
    "Rosa passed her planter to Deniz on Clock Lane."
    :after #("find-grip") :reveal #(#(planter deniz.id))
    :pattern "pass the planter with ?thing")

   (Beat "satchel-detail" "satchel-detail" femi.id
    "Femi shows you the gray trim on his tan cloth satchel. ‘It's a good size for the things I usually carry,’ he says. ‘I shouldn't have guessed about a wooden rim.’ The mouth can open and the cloth can bend, but he doesn't want to force a hard corner through it. He decides what to do with his own satchel."
    "Femi described his satchel and the failed guess."
    :after #("try-fit") :pattern "ask ?thing about the satchel")

   (Beat "fit-detail" "fit-detail" deniz.id
    "Deniz holds their hands apart to show the space they saw at the opening. ‘The corner went in when we turned the planter. I thought that might be enough, until the next side caught.’ They lift their shoulders a little, then lower them. ‘It was worth trying gently. Now we know why the first idea didn't work, rather than just guessing again.’"
    "Deniz described the earlier attempt to turn the planter."
    :after #("turn-planter") :pattern "ask ?thing about the corner")

   (Beat "plant-detail" "plant-detail" rosa.id
    "Rosa smiles at the thought of filling the planter. ‘Something green, I think. I want to see the wood as well, so nothing too tall at the edge.’ She has not chosen the plants yet. She likes the wide top because there will be room to work with her hands. ‘Femi made the bottom smaller,’ she adds, ‘but he didn't make the top smaller too.’"
    "Rosa described what she might plant."
    :after #("compare-ways") :pattern "ask ?thing about the plants")

   (Beat "join-detail" "join-detail" femi.id
    "Femi points out the join at one corner of the planter. ‘I wanted a broad top so Rosa could reach the soil. I made the sides firm, and I didn't think about folding them, because they don't fold.’ He smiles at his own mistake. ‘The satchel is soft. The box isn't. Next time I'll compare them before I start walking.’"
    "Femi explained why the planter keeps its shape."
    :after #("try-fit") :pattern "ask ?thing about the join")
  )
  :rooms [crescent.id lane.id home.id]
  :closed [home.id]
  :cast {femi.id crescent.id deniz.id crescent.id rosa.id crescent.id}
  :props {satchel.id femi.id planter femi.id trestle crescent.id bench lane.id}
  :local {planter (Entity "feature" "the wooden planter" #("planter" "gift")
                          "A broad wooden planter with a smaller bottom and firm sides.")
          trestle (Entity "feature" "the low trestle" #("trestle")
                          "A low trestle with a flat top on Hazel Crescent.")
          bench (Entity "feature" "the lane bench" #("bench")
                        "A low bench on Clock Lane with room for the planter.")}
  :fixtures [satchel.id planter trestle bench]
  :open-holders {trestle "on" bench "on"}
  :aliases {femi.id #("femi") deniz.id #("deniz") rosa.id #("rosa")
            satchel.id #("satchel")}
  :answers {"where is the planter" planter-place
            "where is the satchel" satchel-place
            "did the planter fit" fit-answer
            "who has received the gift" gift-answer
            "who has traveled" travel-answer}
  :village v))

(setv common
 #("hear the plan from femi"
   "where is the planter"
   "try the satchel with femi"
   "where is the planter"
   "turn the planter with deniz"
   "compare the roads with rosa"))

(setv walkthroughs
 {"lane-end"
  (+ common
   #("choose femis road with femi"
     "where is the planter"
     "send rosa ahead with rosa"
     "where is the planter"
     "help femi lift with femi"
     "where is the planter"
     "walk the gift with femi"
     "where is the planter"
     "go to clock lane"
     "offer the gift with femi"
     "where is the planter"
     "settle the gift with rosa"
     "where is the planter"))
  "handoff-end"
  (+ common
   #("choose rosas road with rosa"
     "where is the planter"
     "send deniz ahead with deniz"
     "where is the planter"
     "receive the planter with rosa"
     "where is the planter"
     "return the satchel with femi"
     "where is the planter"
     "walk beside rosa with rosa"
     "where is the planter"
     "go to clock lane"
     "find a grip with deniz"
     "pass the planter with rosa"
     "where is the planter"))})

(setv optional-walkthroughs
 {"lane-end"
  (+ common
   #("ask femi about the satchel"
     "ask deniz about the corner"
     "ask rosa about the plants"
     "ask femi about the join"
     "did the planter fit"
     "choose femis road with femi"
     "where is the planter"
     "send rosa ahead with rosa"
     "where is the planter"
     "help femi lift with femi"
     "where is the planter"
     "walk the gift with femi"
     "where is the planter"
     "go to clock lane"
     "offer the gift with femi"
     "where is the planter"
     "settle the gift with rosa"))
  "handoff-end"
  (+ common
   #("ask femi about the satchel"
     "ask deniz about the corner"
     "ask rosa about the plants"
     "ask femi about the join"
     "where is the satchel"
     "choose rosas road with rosa"
     "where is the planter"
     "send deniz ahead with deniz"
     "where is the planter"
     "receive the planter with rosa"
     "where is the planter"
     "return the satchel with femi"
     "where is the planter"
     "walk beside rosa with rosa"
     "where is the planter"
     "go to clock lane"
     "find a grip with deniz"
     "pass the planter with rosa"))})
