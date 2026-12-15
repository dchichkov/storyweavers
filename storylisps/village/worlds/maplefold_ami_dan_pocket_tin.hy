"Ami's tin gives a seed and a bead two very different turns."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "ami-dan-pocket-tin")
      ami (v.fact "ami-dan")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      patch "ami-tin-dry-patch"
      curb "ami-tin-curb"
      tray "ami-tin-tray"
      cloth "ami-tin-cloth"
      boat "ami-tin-paper-boat"
      card "ami-tin-card"
      seed "ami-tin-seed"
      bead "ami-tin-bead"
      pot "ami-tin-pot")

(assert (and (= (tin.one "owner") ami.id)
             (= (tin.attribute "base") "tin")
             (tin.allowed? "shift" ami.id)
             (tin.allowed? "lend" ami.id)))
(assert (and (= (get ami.fields "pronouns") "she")
             (= (get ami.fields "age") 2)))
(assert (and (= (get moss.fields "pronouns") "they")
             (in ami.id (moss.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (tin.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in "acorn-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ami-dan-pocket-tin" "ami-dan" "moss-dan"
                     "maplefold-23-red-sill" "red-sill"))

(defn tin-place [w] (at-item w tin.id))
(defn seed-place [w] (at-item w seed))
(defn bead-place [w] (at-item w bead))

(defn promise-state [w]
  (cond
    (in "bead-end" w.story)
      "You helped Moss use the tin for the seed first, then helped Ami use it for her bead."
    (in "seed-end" w.story)
      "You helped Ami use the tin for her bead first, then helped Moss use it for the seed."
    (in "bead-last" w.story)
      "You promised to help both. Moss has had a turn; Ami's turn is next."
    (in "seed-last" w.story)
      "You promised to help both. Ami has had a turn; Moss's turn is next."
    (in "promise" w.story)
      "You promised to help Ami and Moss each use the tin, one after the other."
    True
      "Ami and Moss both want a turn with the tin. You have not made a promise yet."))

(defn seed-story [w]
  (cond
    (in "sow-seed" w.story)
      "You planted the seed in the pot after its turn in the tin."
    (in "seed-load" w.story)
      "The seed has had its turn in the tin; Moss plans to leave it there for now."
    (in "load-first" w.story)
      "The seed is in the tin for Moss's turn."
    (in "gather" w.story)
      "You found the seed at the curb and gathered it into the paper boat."
    (in "slide" w.story)
      "The card sent the seed to the curb. It has not been gathered yet."
    True
      "The seed fell onto the dry patch. Ami's card has not been tried."))

(defn bead-story [w]
  (cond
    (in "bead-load" w.story)
      "Ami has her turn with the bead in the tin."
    (in "lift-bead" w.story)
      "Ami has had her turn. You lifted the bead out onto the cloth."
    (in "show-bead" w.story)
      "Ami showed Moss the bead in the tin."
    (in "bead-first-load" w.story)
      "The bead is in the tin for Ami's turn; she has not shown it to Moss yet."
    True
      "Ami wants to show Moss her bead in the tin. She has not done that yet."))

(setv story-type
  (connected-story
    "Ami's Bead and the Runaway Seed"
    street.id
    "A little seed skips out of Moss's split paper packet and lands on a dry patch of Red Sill. Ami stops beside it, one hand closed around her bead and the other around her small brown tin. She wants to show Moss the bead in the tin. Moss wants the same tin for the seed before planting it. There is only one tin, and both are looking at you."
    "Keep a promise to help Ami and Moss use the tin at different times."
    {"seed-end" #("seed-in-tin" "The seed rests in Ami's tin on the tray; the bead is on the cloth.")
     "bead-end" #("bead-in-tin" "The seed is planted in the pot; Ami's bead rests in her tin on the cloth.")}
    #(
      (Beat "promise" "promise-turns" moss.id
        "Moss crouches by the patch, keeping their hands still. ‘I want to save that seed for my pot. Could the tin hold it for a little while?’ Ami opens her hand just enough to show you a blue bead. ‘My tin. Show Moss,’ she says. You promise to help each of them use the tin, one after the other. Ami closes her hand again."
        "You promised to help both people use the tin."
        :pattern "promise turns to ?thing")

      (Beat "slide" "slide-card" ami.id
        "Ami points to a card beside the tray. ‘Slide!’ she says. You try her idea, easing the card under the seed. The card tips, and the seed rolls off its edge toward the curb. Ami's mouth opens; Moss follows the little brown spot with a finger but doesn't touch it. ‘Oh,’ Ami says. ‘Went away.’ It has stopped beside the curb."
        "The tilted card sent the seed from the patch to the curb."
        :after #("promise")
        :reveal #(#(seed curb))
        :pattern "try the card with ?thing")

      (Beat "gather" "gather-seed" moss.id
        "Moss folds a small paper boat and sets it on the tray. You lower its edge beside the seed and push the seed in with a fingertip. This time the paper stays flat. ‘There you are,’ Moss says, breathing out. Ami bends close enough to see into the boat. The seed is in the boat on the tray, not yet in the tin."
        "You gathered the seed into the paper boat."
        :after #("slide")
        :reveal #(#(seed boat))
        :pattern "gather the seed with ?thing")

      (Beat "permission" "arrange-turns" ami.id
        "Ami holds up her tin. Its brown face is plain and its round edge sits neatly in her hand. ‘Mine,’ she says. Moss nods. Ami agrees that Moss may use it for the seed and that you may help with the little things. She will set her own tin down when it is time. She keeps hold of it for now."
        "Ami agreed to the two uses and will place her own tin."
        :after #("gather")
        :pattern "ask ?thing about sharing her tin")

      (Beat "plans" "compare-turns" moss.id
        "Moss points to the cloth and then to the pot. ‘Ami could show me her bead first. After that, the seed could rest in the tin until I'm ready to plant. Or the seed could go in first, and I could plant it now. Then Ami can keep the bead in her tin.’ Ami says, ‘Blue first? Or seed?’ Nothing has moved yet."
        "Moss offered two orders with different places for the seed and bead."
        :after #("permission")
        :pattern "compare the turns with ?thing")

      (Beat "seed-last" "choose-bead-first" ami.id
        "‘Blue first,’ Ami says when you suggest her turn. She looks at Moss, who nods and keeps the paper boat level. ‘Then the seed can wait in the tin for me,’ they say. Ami taps the cloth with one finger. She is still holding the tin and the bead; choosing the order has not put either one down."
        "Ami's turn will come first, followed by Moss's."
        :after #("plans") :group "tin-order"
        :pattern "choose bead first with ?thing")

      (Beat "cloth-place" "set-cloth-tin" ami.id
        "Ami bends and sets her tin on the folded cloth. The brown tin has no shine and makes a small, dull sound against the fabric. She keeps the bead in her hand and looks at you. ‘There,’ she says. Moss stays by the tray, watching the paper boat so the seed doesn't roll out while you help Ami with her turn."
        "Ami set her tin on the cloth."
        :after #("seed-last")
        :reveal #(#(tin.id cloth))
        :pattern "ask ?thing to set the tin on the cloth")

      (Beat "bead-first-load" "settle-first-bead" ami.id
        "Ami opens her hand and lets you lift the bead between finger and thumb. You place it inside the tin, where its blue surface stands out against the plain metal. Ami leans over without taking the tin from the cloth. ‘See!’ she says, though Moss is still looking after the seed. She waits for you to call them over."
        "You placed Ami's bead in her tin."
        :after #("cloth-place")
        :reveal #(#(bead tin.id))
        :pattern "settle the bead with ?thing")

      (Beat "show-bead" "show-first-bead" moss.id
        "You call Moss to the cloth. Ami points into her tin, her face close beside theirs. ‘Blue,’ she says, and Moss answers, ‘As blue as your eyes.’ Ami laughs and points again. Moss can see the bead against the metal without picking it up. The paper boat and its seed remain on the tray while the two of them look."
        "Ami showed Moss the bead in her tin."
        :after #("bead-first-load")
        :pattern "show the blue bead to ?thing")

      (Beat "lift-bead" "lift-shown-bead" ami.id
        "Ami says, ‘Seed now,’ and points to the tray. With her agreement, you lift the bead from the tin and set it on the cloth beside it. She watches your fingers until the bead is still. Moss brings the paper boat close but leaves it on the tray. The empty tin remains on the cloth, ready for Ami to move."
        "You moved the shown bead from the tin to the cloth."
        :after #("show-bead")
        :reveal #(#(bead cloth))
        :pattern "lift the shown bead with ?thing")

      (Beat "seed-load" "shelter-later-seed" moss.id
        "Ami carries her empty tin the short way to the tray and sets it beside the paper boat. You tip the boat gently, and the seed rolls into the tin instead of over its edge. Moss smiles at the small sound. ‘That can wait while I get the pot ready,’ they say. Ami touches the blue bead on the cloth without moving it."
        "Ami placed the tin on the tray and you put the seed inside."
        :after #("lift-bead")
        :reveal #(#(tin.id tray) #(seed tin.id))
        :pattern "shelter the later seed with ?thing")

      (Beat "seed-end" "finish-seed-turn" moss.id
        "Moss sets the empty paper boat straight on the tray. ‘I'll plant the seed when I've made a little space for it,’ they say. The seed stays in the tin; Ami's bead stays on the cloth where she can see it. Ami puts a finger beside the bead and says, ‘Blue first.’ Moss grins. ‘And seed next. You kept both turns.’"
        "Moss's seed is in the tin on the tray."
        :after #("seed-load")
        :pattern "finish the seed turn with ?thing")

      (Beat "bead-last" "choose-seed-first" moss.id
        "You suggest that Moss use the tin first and plant the seed now. ‘Then Ami can have the tin for her bead,’ they say. Ami looks from the pot to her closed hand. ‘Seed first,’ she agrees. She is still holding her tin and bead; Moss's seed is still in the paper boat. The choice has not moved them."
        "Moss's turn will come first, followed by Ami's."
        :after #("plans") :group "tin-order"
        :pattern "choose seed first with ?thing")

      (Beat "tray-place" "set-tray-tin" ami.id
        "Ami takes her tin to the tray and sets it beside the paper boat. She keeps her bead in her hand, her fingers curled firmly around it. Moss moves the pot close to the tray and points out its dark, soft soil. ‘I'll need only one seed,’ they say. Ami watches the little tin instead of the pot."
        "Ami set her tin on the tray."
        :after #("bead-last")
        :reveal #(#(tin.id tray))
        :pattern "ask ?thing to set the tin on the tray")

      (Beat "load-first" "shelter-first-seed" moss.id
        "You lift the paper boat by both ends and ease its seed into the tin. It makes a faint sound against the metal. Moss holds the boat steady while you set it back on the tray. ‘Good. Now I can see exactly where it is,’ they say. Ami looks inside too, still holding her bead until the tin is free."
        "You moved the seed from the boat into Ami's tin."
        :after #("tray-place")
        :reveal #(#(seed tin.id))
        :pattern "shelter the first seed with ?thing")

      (Beat "sow-seed" "plant-tin-seed" moss.id
        "Moss makes a small hole in the pot's soil with a fingertip. You pick the seed from the tin and lower it into the hole; Moss draws loose soil over it. Ami watches the brown spot disappear. ‘Where?’ she asks. Moss points to the dark spot. ‘Under there. It needs time now.’ The tin is empty on the tray."
        "You planted the seed in the pot."
        :after #("load-first")
        :reveal #(#(seed pot))
        :pattern "plant the tin seed with ?thing")

      (Beat "shift-cloth" "return-cloth-tin" ami.id
        "Ami lifts her empty tin from the tray and sets it on the cloth. Moss pats the soil once, then leaves the pot alone. ‘My blue,’ Ami says, opening her hand a little. You can see the bead in her palm. The tin is ready on the cloth, and the seed has a different place now, under the soil."
        "Ami moved her empty tin from the tray to the cloth."
        :after #("sow-seed")
        :reveal #(#(tin.id cloth))
        :pattern "ask ?thing to return the tin to the cloth")

      (Beat "bead-load" "settle-later-bead" ami.id
        "Ami lets you take the blue bead from her palm. You lower it into her tin, where it shines against the plain metal. She calls, ‘Moss! Blue!’ Moss leans over the cloth to look. ‘I see it,’ they say. Ami keeps the tin on the cloth and points into it, while the planted seed stays under the soil."
        "You placed Ami's bead in her tin and she showed Moss."
        :after #("shift-cloth")
        :reveal #(#(bead tin.id))
        :pattern "settle the later bead with ?thing")

      (Beat "bead-end" "finish-bead-turn" ami.id
        "Ami rests her hand beside the tin, leaving the bead where Moss can see it. ‘Blue stays,’ she says. Moss looks at the pot and then back at her. ‘The seed stays too, but we can't see it now.’ Ami points once at the soil and once at her tin. You kept time for both turns, and neither little thing rolled away again."
        "Ami's bead is in the tin on the cloth; the seed is planted."
        :after #("bead-load")
        :pattern "finish the bead turn with ?thing")

      (Beat "bead-words" "hear-bead-words" ami.id
        "You ask Ami what she likes about the bead. ‘Blue,’ she says at once, then makes a little circle with her finger. Moss smiles. ‘She brought it out to show me, and she thought of her tin too.’ Ami points at Moss, then at you, pleased to have two people listening. She doesn't need to move the bead to answer."
        "Ami told you what she likes about the bead."
        :pattern "hear about the bead from ?thing")

      (Beat "seed-words" "hear-seed-words" moss.id
        "‘I brought one seed for this pot,’ Moss says. They brush a little soil from the rim and rub it between finger and thumb. ‘I wanted to keep track of it before putting it in. A seed this size can be hard to find on the street.’ Ami says, ‘Little!’ Moss agrees, and makes a tiny space between two fingers."
        "Moss explained why the seed needs a place before planting."
        :pattern "hear about the seed from ?thing")

      (Beat "card-words" "remember-card" ami.id
        "Ami holds a hand at an angle, like the card when the seed rolled. ‘Down,’ she says, and lets her finger run along her palm. Moss nods. ‘We saw which way the card was tipped only after the seed moved.’ Ami tries her hand flat instead, then tips it again and laughs. She is showing what happened earlier, not moving the seed now."
        "Ami showed how the tilted card sent the seed toward the curb."
        :after #("slide")
        :pattern "remember the tilted card with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ami.id street.id moss.id street.id}
    :props {tin.id ami.id
            patch street.id curb street.id tray street.id cloth street.id
            boat tray card tray seed patch bead ami.id pot street.id}
    :local {
      patch (Entity "feature" "the dry patch" #("patch")
              "A dry patch beside the paved way.")
      curb (Entity "feature" "the low curb" #("curb")
             "A low curb beside the street.")
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray with space for the paper boat and the tin.")
      cloth (Entity "feature" "the folded cloth" #("cloth")
              "A folded cloth beside the tray.")
      boat (Entity "feature" "the paper boat" #("paper boat" "boat")
             "A little boat folded from paper.")
      card (Entity "feature" "the sliding card" #("card")
             "A plain card with a straight edge.")
      seed (Entity "feature" "the brown seed" #("seed")
             "One small brown seed.")
      bead (Entity "feature" "the blue bead" #("bead")
             "A small round blue bead.")
      pot (Entity "feature" "the soil pot" #("pot")
            "A small pot of dark soil.")}
    :details {tin.id "A small brown oval tin with a plain face and a round edge."}
    :aliases {ami.id #("ami") moss.id #("moss") tin.id #("tin" "pocket tin")}
    :fixtures [tin.id patch curb tray cloth boat card seed bead pot]
    :open-holders {patch "on" curb "on" tray "on" cloth "on"
                   boat "in" tin.id "in" pot "in"}
    :answers {"where is the tin" tin-place
              "where is the seed" seed-place
              "where is the bead" bead-place
              "what did i promise" promise-state
              "what happened to the seed" seed-story
              "what happened to the bead" bead-story}
    :village v))

(setv common
  #("promise turns to moss"
    "what did i promise"
    "where is the seed"
    "try the card with ami"
    "where is the seed"
    "gather the seed with moss"
    "where is the seed"
    "ask ami about sharing her tin"
    "compare the turns with moss"))

(setv walkthroughs
  {"seed-end"
    (+ common
       #("choose bead first with ami"
         "where is the tin"
         "ask ami to set the tin on the cloth"
         "where is the tin"
         "where is the bead"
         "settle the bead with ami"
         "where is the bead"
         "show the blue bead to moss"
         "lift the shown bead with ami"
         "where is the bead"
         "where is the tin"
         "shelter the later seed with moss"
         "where is the tin"
         "where is the seed"
         "finish the seed turn with moss"))
   "bead-end"
    (+ common
       #("choose seed first with moss"
         "where is the tin"
         "ask ami to set the tin on the tray"
         "where is the tin"
         "where is the seed"
         "shelter the first seed with moss"
         "where is the seed"
         "plant the tin seed with moss"
         "where is the seed"
         "where is the tin"
         "ask ami to return the tin to the cloth"
         "where is the tin"
         "where is the bead"
         "settle the later bead with ami"
         "where is the bead"
         "finish the bead turn with ami"))})

(setv optional-walkthroughs
  {"seed-end"
    (+ common
       #("hear about the bead from ami"
         "hear about the seed from moss"
         "remember the tilted card with ami"
         "choose bead first with ami"
         "ask ami to set the tin on the cloth"
         "settle the bead with ami"
         "show the blue bead to moss"
         "lift the shown bead with ami"
         "shelter the later seed with moss"
         "what happened to the seed"
         "what happened to the bead"
         "finish the seed turn with moss"))
   "bead-end"
    (+ common
       #("choose seed first with moss"
         "ask ami to set the tin on the tray"
         "shelter the first seed with moss"
         "plant the tin seed with moss"
         "ask ami to return the tin to the cloth"
         "settle the later bead with ami"
         "hear about the bead from ami"
         "hear about the seed from moss"
         "remember the tilted card with ami"
         "what happened to the seed"
         "what happened to the bead"
         "finish the bead turn with ami"))})
