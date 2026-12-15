"A small scoop, a large turn, and a little seed."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "gorsewell-dove-seed-scoop")
      jemal (v.fact "jemal-kade")
      dove (v.fact "gorsewell-dove")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      home (v.fact "gorsewell-29-gorse-way")
      road (v.fact "gorse-way")
      steps (v.fact "well-steps")
      stand "dove-turn-stand"
      bowl "dove-turn-bowl"
      cloth "dove-turn-cloth"
      tray "dove-turn-tray"
      card "dove-turn-card"
      puddle "dove-turn-puddle"
      seed "dove-turn-seed"
      strays "dove-turn-strays")

(assert (and (= (scoop.one "owner") jemal.id)
             (= (scoop.one "used-with") dove.id)
             (scoop.allowed? "lend" jemal.id)))
(assert (and (in eva.id (ott.targets "parent"))
             (= (get ott.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (= (get jemal.fields "pronouns") "he")
             (= (get dove.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (scoop.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in steps.id (road.targets "joins"))))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "size") "small")
             (= (get dove.fields "species") "finch")))

(setv entry-room road.id
      anchor-facts #("gorsewell-dove-seed-scoop" "jemal-kade" "gorsewell-dove"
                     "eva-piper" "ott-piper" "gorsewell-29-gorse-way"
                     "gorse-way" "well-steps"))

(defn scoop-place [w] (at-item w scoop.id))
(defn seed-place [w] (at-item w seed))
(defn stray-place [w] (at-item w strays True))
(defn card-place [w] (at-item w card))

(defn ott-attempt [w]
  (cond
    (in "try-scoop" w.story)
      "Ott lifted the scoop himself. He tipped it too soon, and the seed fell on the cloth."
    (in "lend-scoop" w.story)
      "Ott has the scoop, but he hasn't tried the move yet."
    (in "agree-loan" w.story)
      "Jemal agreed to lend Ott the scoop. Ott hasn't taken his turn yet."
    True "Ott wants a turn with the scoop, but he hasn't tried it yet."))

(defn chosen-plan [w]
  (cond
    (in "choose-tray" w.story) "Ott chose the wide tray."
    (in "choose-card" w.story) "Ott chose the folded card."
    (in "compare" w.story) "Ott has two ideas and hasn't chosen one."
    True "Ott hasn't chosen a way to gather the seed."))

(defn dove-place [w]
  "Dove is at Jemal's home. Jemal hasn't brought it outside.")

(setv story-type
 (connected-story
  "Ott and the Green Tin Scoop"
  road.id
  "A little tin scoop gives a bright clink, and Ott's hand darts out after it. Jemal catches it before it falls. On Gorse Way, beside a low stand, Eva watches Ott pull his hand back. ‘I can do it,’ he says. Jemal looks at the scoop, then at a bowl of seed. Dove, his finch, is at home."
  "Help Ott try the scoop and decide what to do with the seed that falls."
  {"tray-end" #("seed-on-tray" "The seed is spread on the tray, with the scoop beside it.")
   "card-end" #("seed-in-bowl" "The seed is back in the bowl, apart from the few wet seeds by the puddle.")}
  #(
   (Beat "steady-bowl" "steady-bowl" ott.id
    "You steady the bowl before it can wobble off the low stand. Ott watches your hand and takes his own away from the scoop. ‘I only wanted to see if I could make it go from there to there,’ he says, pointing from the bowl to the wide tray. Eva bends beside him. ‘Let's see what Jemal says first.’"
    "You steadied the bowl while Ott explained his idea."
    :pattern "steady the bowl with ?thing")

   (Beat "show-scoop" "show-scoop" jemal.id
    "Jemal turns the little scoop so Ott can see its green side and its round edge. ‘It's Dove's seed scoop. I brought it from the shelf to wipe it, and I have some seed here.’ Its tin gives a small clink against his hand. ‘Dove is inside. This isn't a meal for it; we can use this seed to try a move.’"
    "Jemal showed his scoop and explained the seed."
    :after #("steady-bowl") :pattern "invite ?thing to show the scoop")

   (Beat "agree-loan" "agree-loan" jemal.id
    "‘May I try it on my own?’ Ott asks. Jemal's quick smile returns. ‘Yes, I'll lend it to you for this. Keep it here with us, please.’ He still holds the scoop; Ott hasn't taken it yet. Eva looks at the bowl and tray. ‘I can wait,’ she says. ‘You don't have to make it quick.’"
    "Jemal agreed to lend Ott the scoop."
    :after #("show-scoop") :pattern "request a turn from ?thing")

   (Beat "lend-scoop" "lend-scoop" ott.id
    "Jemal offers the handle, and Ott closes his fingers around it. He lifts the empty scoop and feels its weight. ‘It's light,’ he says, surprised. Jemal lets go rather than keeping a hand over his. Eva draws back a little so Ott can see the bowl. The scoop is now in Ott's hand; he hasn't moved any seed."
    "Jemal lent the scoop to Ott."
    :after #("agree-loan") :reveal #(#(scoop.id ott.id))
    :pattern "offer the scoop to ?thing")

   (Beat "spread-cloth" "spread-cloth" eva.id
    "At Eva's suggestion, you spread the cloth from the stand onto the ground below the bowl. One corner wants to curl up, so you smooth it with your palm. ‘There,’ says Eva. ‘Now Ott has somewhere to aim, even if a little goes wide.’ Ott tests his reach but does not scoop yet. The cloth lies open beneath him."
    "You spread the cloth beneath the bowl."
    :after #("lend-scoop") :reveal #(#(cloth road.id))
    :pattern "spread the cloth with ?thing")

   (Beat "try-scoop" "try-scoop" ott.id
    "Ott dips the scoop into the bowl and lifts it all by himself. He turns toward the tray too soon. Seed taps the rim, then falls onto the cloth below. A few grains hit the cloth and jump away from the main pile. ‘Oh,’ he says, looking at his empty scoop. He hasn't reached the tray. Eva waits; Jemal doesn't take the scoop away."
    "Ott's first transfer missed the tray."
    :after #("spread-cloth")
    :reveal #(#(seed cloth) #(strays cloth))
    :pattern "watch the scoop turn with ?thing")

   (Beat "compare" "compare" ott.id
    "Ott crouches to look. ‘I want another go, not you doing it for me.’ He points first to the wide tray, then to the card on the stand. You suggest sliding the seed onto the tray, or folding the card to guide it back into the bowl. Jemal says either is worth trying. The seed is still on the cloth."
    "Ott considered a tray or a folded card."
    :after #("try-scoop") :pattern "compare the two ideas with ?thing")

   (Beat "choose-tray" "choose-tray" ott.id
    "‘The wide one,’ Ott says, holding his hands apart. ‘Then I can see all of it.’ Eva asks whether he wants you to hold the tray while he works. He nods, but keeps the scoop. Jemal makes room beside the stand. Nobody has moved the seed yet; Ott is looking at where the tray will need to go."
    "Ott chose the tray without moving the seed."
    :after #("compare") :group "seed-plan"
    :pattern "choose the wide tray with ?thing")

   (Beat "slide-seed" "slide-seed" ott.id
    "You hold the edge of the tray beside the cloth. Ott uses the scoop to push the main pile across the join. The seed makes a dry hiss on tin, then comes to rest on the tray. He pauses with the scoop still in his hand. A few separate grains remain on the cloth, just beyond where he pushed."
    "Ott moved the main pile onto the tray."
    :after #("choose-tray") :reveal #(#(seed tray))
    :pattern "guide the main pile with ?thing")

   (Beat "gather-strays" "gather-strays" ott.id
    "Ott turns the scoop sideways this time. With its round edge he brings the separate grains toward the tray without sending them over the far side. You keep the tray steady while he moves them across. ‘That was slower,’ he says. Eva smiles. ‘You stopped when you needed to.’ The cloth is clear of the seed."
    "Ott moved the remaining grains onto the tray."
    :after #("slide-seed") :reveal #(#(strays tray))
    :pattern "gather the loose grains with ?thing")

   (Beat "rest-scoop" "rest-scoop" ott.id
    "Ott sets the scoop on the tray beside the seed. The handle points toward him, and he gives it a little push until it lies still. Jemal leans down to see. ‘You found a way to turn the edge,’ he says. Ott grins at the tray. The scoop is no longer in his hand."
    "Ott set the scoop beside the seed on the tray."
    :after #("gather-strays") :reveal #(#(scoop.id tray))
    :pattern "rest the scoop beside ?thing")

   (Beat "tray-end" "tray-end" eva.id
    "Eva lifts one corner of the empty cloth and gives Ott the other. Together they fold it without disturbing the tray. ‘Can I show you the sideways bit again another day?’ he asks Jemal. ‘Ask me when you want to,’ Jemal says. Ott keeps looking at the little green scoop, now resting beside the seed he gathered."
    "Ott finished with the seed and scoop on the tray."
    :after #("rest-scoop") :pattern "fold the clear cloth with ?thing")

   (Beat "choose-card" "choose-card" ott.id
    "‘The card,’ Ott says. ‘I can make it into a little hill for the seed.’ Eva asks him where he wants the seed to finish. He points back to the bowl. Jemal holds his hands behind him and waits for Ott to explain. The card is still on the stand, and all the fallen seed remains on the cloth."
    "Ott chose the card without moving the seed."
    :after #("compare") :group "seed-plan"
    :pattern "choose the folded card with ?thing")

   (Beat "fold-card" "fold-card" ott.id
    "You hold one edge of the card while Ott folds the other up. He presses a line down its middle with his thumb, then lifts the card to see the little channel. ‘A hill with sides,’ he says. He holds it beside the cloth; the seed hasn't moved. Jemal asks him to show where the lower end will go."
    "Ott folded and holds the card."
    :after #("choose-card") :reveal #(#(card ott.id))
    :pattern "fold the card with ?thing")

   (Beat "tip-card" "tip-card" ott.id
    "Ott sets the card's lower end over the bowl, and you lift the cloth enough for the main pile to slide along it. The seed rattles into the bowl. Then Ott reaches for the last grains and tilts the card too far. They roll off the side into the puddle; the card slips there too. ‘I thought the sides were high enough,’ he says."
    "The main pile reached the bowl; the last grains and card fell by the puddle."
    :after #("fold-card")
    :reveal #(#(seed bowl) #(strays puddle) #(card puddle))
    :pattern "tip the card with ?thing")

   (Beat "lift-card" "lift-card" eva.id
    "You lift the damp card from the edge of the puddle and set it on the stand to dry. Ott can see the few wet grains where they landed. ‘Can they go back in?’ he asks. Jemal shakes his head. ‘Not those. We'll leave them out of Dove's seed.’ Ott looks from the wet grains to the bowl."
    "You moved the damp card onto the stand."
    :after #("tip-card") :reveal #(#(card stand))
    :pattern "lift the damp card with ?thing")

   (Beat "card-end" "card-end" jemal.id
    "Ott hands the scoop back to Jemal. ‘I got most of it in, but I lost the little bit,’ he says. Jemal takes the handle. ‘You did, and now we can see which bit is wet.’ Eva gives Ott the cloth to fold. The bowl holds the main pile; the wet grains stay apart beside the puddle."
    "Ott returned the scoop; the wet grains remain apart."
    :after #("lift-card") :reveal #(#(scoop.id jemal.id))
    :pattern "return the scoop to ?thing")

   (Beat "ask-dove" "ask-dove" jemal.id
    "‘Does Dove like the scoop?’ Ott asks. Jemal laughs softly. ‘Dove likes seed. The scoop is for my hand, not a toy for the bird.’ He describes the little finch's brown back and gray front. ‘It's at home now. I won't bring it out just for this; it can be shy when something startles it.’"
    "Jemal described Dove and the scoop."
    :after #("show-scoop") :pattern "ask ?thing about dove")

   (Beat "ask-wish" "ask-wish" ott.id
    "Ott looks at you through his glasses. ‘When someone takes over, I can't feel which way my hand went,’ he says. ‘I don't mind you holding something still. I want to do the turning.’ Eva listens without answering for him. Ott makes a small turning motion with his fingers, then puts his hands at his sides."
    "Ott explained what he wants to do himself."
    :after #("steady-bowl") :pattern "ask ?thing about his turn")

   (Beat "ask-wait" "ask-wait" eva.id
    "Eva watches Ott for a moment. ‘I want him to have time to find out,’ she says in her low voice. ‘I also know how quickly I can reach in when I think something will fall.’ She puts her hands together and smiles at that. ‘You can help me wait. He'll tell us if he wants a hand.’"
    "Eva described why she is waiting."
    :after #("steady-bowl") :pattern "ask ?thing about waiting")

   (Beat "ask-fall" "ask-fall" ott.id
    "‘I saw the tray, and I turned before I was over it,’ Ott says. He shows you the turn with an empty hand. ‘The seed went the other way.’ He doesn't say the scoop was too heavy. Jemal nods at the little motion. ‘That's what I saw too. You got it up from the bowl yourself.’"
    "Ott described the turn he made earlier."
    :after #("try-scoop") :pattern "ask ?thing about the first turn")

   (Beat "ask-seed" "ask-seed" jemal.id
    "Jemal points out that the seed for this little try is separate from Dove's meal. ‘We can see where these grains go,’ he says. ‘If any get wet, they won't go back with the bird's seed.’ Ott asks whether a scoop always has to be full. ‘No,’ Jemal says. ‘A little can be easier to turn.’"
    "Jemal discussed the seed and the amount a scoop can hold."
    :after #("try-scoop") :pattern "ask ?thing about the seed")
   )
  :rooms [road.id steps.id home.id]
  :closed [home.id]
  :cast {jemal.id road.id eva.id road.id ott.id road.id}
  :props {scoop.id jemal.id
          stand road.id bowl stand cloth stand tray stand card stand
          puddle road.id seed bowl strays bowl}
  :local {
    stand (Entity "feature" "the low stand" #("stand")
                  "A low stand beside the path, with room for a bowl and a tray.")
    bowl (Entity "feature" "the seed bowl" #("bowl")
                 "A small bowl for the seed Jemal brought outside.")
    cloth (Entity "feature" "the cloth" #("cloth")
                  "A plain cloth with a corner that curls.")
    tray (Entity "feature" "the wide tray" #("tray")
                 "A wide tin tray with a shallow edge.")
    card (Entity "feature" "the small card" #("card")
                 "A small piece of card, wide enough to fold.")
    puddle (Entity "feature" "the puddle" #("puddle")
                   "A little puddle at the edge of the path.")
    seed (Entity "feature" "the main seed pile" #("main pile" "seed pile")
                 "The larger part of the seed for Ott's try.")
    strays (Entity "feature" "the loose grains" #("loose grains" "grains")
                   "A few grains separate from the main pile.")}
  :fixtures [scoop.id stand bowl cloth tray card puddle seed strays]
  :open-holders {stand "on" bowl "in" cloth "on" tray "on" puddle "in"}
  :aliases {jemal.id #("jemal") eva.id #("eva") ott.id #("ott")
            scoop.id #("scoop" "seed scoop")}
  :answers {"where is the scoop" scoop-place
            "where is the main seed pile" seed-place
            "where are the loose grains" stray-place
            "where is the card" card-place
            "how did ott do" ott-attempt
            "which plan did ott choose" chosen-plan
            "where is dove" dove-place}
  :village v))

(setv common
 #("steady the bowl with ott"
   "invite jemal to show the scoop"
   "request a turn from jemal"
   "offer the scoop to ott"
   "spread the cloth with eva"
   "watch the scoop turn with ott"
   "compare the two ideas with ott"))

(setv walkthroughs
 {"tray-end"
  (+ common #("choose the wide tray with ott"
              "guide the main pile with ott"
              "gather the loose grains with ott"
              "rest the scoop beside ott"
              "fold the clear cloth with eva"))
  "card-end"
  (+ common #("choose the folded card with ott"
              "fold the card with ott"
              "tip the card with ott"
              "lift the damp card with eva"
              "return the scoop to jemal"))})

(setv optional-walkthroughs
 {"tray-end"
  (+ common #("ask jemal about dove"
              "ask ott about his turn"
              "ask eva about waiting"
              "ask ott about the first turn"
              "ask jemal about the seed"
              "choose the wide tray with ott"
              "guide the main pile with ott"
              "gather the loose grains with ott"
              "rest the scoop beside ott"
              "fold the clear cloth with eva"))
  "card-end"
  (+ common #("choose the folded card with ott"
              "fold the card with ott"
              "tip the card with ott"
              "ask jemal about dove"
              "ask ott about his turn"
              "ask eva about waiting"
              "ask ott about the first turn"
              "ask jemal about the seed"
              "lift the damp card with eva"
              "return the scoop to jemal"))})
