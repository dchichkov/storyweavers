"A small wooden circle, a pocket tin, and a game Mina can change."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "mara-venn-pocket-tin")
      mara (v.fact "mara-venn")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row")
      close (v.fact "alder-close")
      mat "tin-game-mat"
      crack "tin-game-crack"
      marker "tin-game-marker"
      disc "tin-game-disc"
      chalk "tin-game-chalk"
      ring "tin-game-ring")

(assert (and (= (tin.one "owner") mara.id)
             (= (tin.attribute "base") "tin")))
(assert (and (tin.allowed? "lend" mara.id)
             (tin.allowed? "shift" mara.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get mina.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (and (in salim.id (mina.targets "parent"))
             (in salim.id (mara.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in close.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("mara-venn-pocket-tin" "mara-venn" "mina-dari"
                     "salim-dari" "alderbank-21-miller-row"
                     "miller-row" "alder-close"))

(defn tin-place [w] (at-item w tin.id))

(defn disc-place [w] (at-item w disc))

(defn mina-ability [w]
  (cond
    (in "ring-roll" w.story)
      "Mina rolled the wooden circle into the chalk ring on her own this time."
    (in "tin-roll" w.story)
      "Mina rolled the wooden circle into the open tin on her own this time."
    (in "clear-roll" w.story)
      "Mina rolled the wooden circle across the clear mat by herself. She hasn't claimed she can aim it anywhere she likes."
    (in "stuck-try" w.story)
      "Mina pressed the wooden circle herself, but it stayed caught in the crack."
    True
      "Mina has got the wooden circle as far as the crack. She is trying to free it."))

(defn loan-state [w]
  (cond
    (in "lift-tin" w.story)
      "Mara lent the tin for the game and has now lifted it back into her own hand."
    (in "set-target" w.story)
      "Mara lent the tin for the game. Mina has set it on the end marker."
    (in "lend-tin" w.story)
      "Mara lent the tin for the game and set it open on the mat. Mina may move it for this play."
    True
      "Mara hasn't lent the tin. She has it in her hand."))

(defn game-state [w]
  (cond
    (in "ring-roll" w.story)
      "The wooden circle is in the chalk ring. Mara has the tin."
    (in "tin-roll" w.story)
      "The wooden circle is in the open tin on the end marker."
    (in "lift-tin" w.story)
      "The chalk ring is on the mat, and Mara has the tin. The wooden circle has not yet been rolled into the ring."
    (in "trace-ring" w.story)
      "The chalk ring is on the mat. The tin is still there too."
    (in "set-target" w.story)
      "The open tin is on the end marker. The wooden circle is not in it yet."
    (in "choose-ring" w.story)
      "Mina chose a chalk ring. The choice hasn't moved the tin or the wooden circle."
    (in "choose-tin" w.story)
      "Mina chose the tin as a target. The choice hasn't moved the tin or the wooden circle."
    (in "imagine" w.story)
      "Mina has two ideas: roll into the tin, or make a chalk ring and roll into that."
    True
      "Mina is finding out how the wooden circle moves; she hasn't chosen a target game."))

(defn salim-memory [w]
  (cond
    (in "clear-roll" w.story)
      "Salim saw the wooden circle stay in the crack after Mina pressed it. Later he saw her roll it across the clear mat."
    (in "stuck-try" w.story)
      "Salim saw Mina press the wooden circle in the crack. His idea of pressing harder didn't free it."
    True
      "Salim can see Mina working at the crack. He hasn't yet seen what happens when she tries his idea."))

(setv story-type
  (connected-story
    "Mina and the Oval Target"
    road.id
    "Click. Mina's wooden disc has slipped into a crack beside the paving on Miller Row. She is crouched over it, pressing one edge with a finger. Salim leans close, ready with an idea. Mara has just come outside with her tan pocket tin in her hand. Mina wants a game she can play herself, not a game where the grownups do all the moving."
    "Help Mina free the wooden circle, see what she can do, and make a target for her game."
    {"tin-end" #("disc-in-tin" "The open tin stands on the end marker with Mina's wooden circle inside.")
     "ring-end" #("disc-in-ring" "Mina's wooden circle rests in the chalk ring; Mara has her tin.")}
    #((Beat "stuck-try" "press-again" mina.id
       "‘Push harder,’ Salim says. Mina gives the edge another firm press. The wooden circle tips, clicks against the stone, and stays in the crack. Her finger comes away with a little gray dust. ‘That was harder,’ she says, looking up at him. Salim scratches his head. ‘It was. I thought it would turn. I was wrong.’ Mina tries a fingertip under the other edge, but there isn't room."
       "Mina tried Salim's idea; the wooden circle remained caught."
       :pattern "watch ?thing press again")

      (Beat "free-disc" "ease-free" disc
       "You slide a fingertip along the crack and ease the wooden circle up by its round edge. It comes free with a tiny scrape. Mina points to the cloth mat beside her, and you set the wooden circle there. She reaches for it, then stops. ‘Let me try from there,’ she says. Salim draws his hand back and gives her the clear side of the mat."
       "You freed the wooden circle and set it on the mat."
       :after #("stuck-try") :reveal #(#(disc mat))
       :pattern "ease ?thing free")

      (Beat "clear-roll" "try-clear" mina.id
       "Mina sets the wooden circle on edge and gives it a small push. It rolls across the cloth, tips over, and lands flat at the far end. She laughs at the soft tap it makes. ‘I did that bit. I want to do the next bit too.’ Salim watches her hand rather than reaching for the wooden circle. The clear mat has given her a roll she can actually see."
       "Mina rolled the wooden circle across the clear mat herself."
       :after #("free-disc") :reveal #(#(disc marker))
       :pattern "invite ?thing to roll")

      (Beat "lend-tin" "lend-for-play" mara.id
       "Mara turns her pocket tin in her hand. ‘Would this make a target? It's mine, but I'll lend it for your game.’ She opens it and sets it on the mat. ‘Mina, you may move it while we play. Please give it back when you're done.’ Mina peers at the plain tan oval. Salim asks what she wants to try before he offers another idea."
       "Mara lent her tin for this game and placed it open on the mat."
       :after #("clear-roll") :reveal #(#(tin.id mat))
       :pattern "ask ?thing to lend the tin")

      (Beat "imagine" "imagine-targets" mina.id
       "Mina puts one finger on the mat, short of the tin. ‘I could roll the wooden circle into that. It would make a good sound.’ She takes the chalk stub and points around the oval edge of the tin without marking yet. ‘Or I could draw around it, give it back, and aim for the ring.’ She looks at you. ‘Which one shall I try today?’"
       "Mina offered a tin target or a chalk ring."
       :after #("lend-tin") :pattern "compare targets with ?thing")

      (Beat "choose-tin" "choose-tin-target" mina.id
       "‘The tin,’ you suggest. Mina nods and holds her hands over the mat as if measuring the distance. ‘I want to move it myself, then roll from the other end.’ Mara smiles. The tin is still open on the mat, and the wooden circle is still at the end marker. Mina hasn't shifted either one merely by choosing the game."
       "Mina chose the tin target; neither object moved."
       :after #("imagine") :group "target-choice"
       :pattern "choose the tin target with ?thing")

      (Beat "set-target" "set-tin-target" mina.id
       "Mina lifts the open tin carefully and sets it on the end marker. She leaves room beside it for the wooden circle, then takes the wooden circle back to the near side of the mat. The tin makes a light tap as it meets the marker. ‘There. Don't hold it for me yet,’ she says. Mara keeps her hands at her sides and watches."
       "Mina set the tin on the end marker and brought the wooden circle to the mat."
       :after #("choose-tin") :reveal #(#(tin.id marker) #(disc mat))
       :pattern "help ?thing set the tin target")

      (Beat "tin-roll" "roll-into-tin" mina.id
       "Mina crouches at the near end and sends the wooden circle rolling. It wobbles, meets the low edge of the open tin, and drops inside with a bright little clink. For a moment she just looks at it. Then she turns to Salim. ‘Did you hear that? I didn't need a bigger push.’ He grins. The wooden circle remains visible inside the tin."
       "Mina rolled the wooden circle into the open tin."
       :after #("set-target") :reveal #(#(disc tin.id))
       :pattern "watch ?thing aim for the tin")

      (Beat "tin-end" "finish-tin-game" mara.id
       "Mara bends to hear the last faint rattle fade away. ‘That is a fine sound,’ she says. Mina asks to leave the wooden circle in the tin for a moment so she can show Salim exactly where it landed. Mara agrees; she can take her tin back after that. Mina puts her hands on her knees and looks pleased with the little oval target."
       "Mina's wooden circle remained in Mara's lent tin."
       :after #("tin-roll") :pattern "finish the tin game with ?thing")

      (Beat "choose-ring" "choose-ring-target" mina.id
       "‘The chalk ring,’ you suggest. Mina smiles and picks up the stub. ‘Then the tin can go back to Mara, and the game can stay here.’ Mara says Mina may draw around the tin while it is on the mat. Nothing has moved yet: the tin is still on the mat and the disc is at the marker."
       "Mina chose a chalk ring; neither object moved."
       :after #("imagine") :group "target-choice"
       :pattern "choose the chalk target with ?thing")

      (Beat "trace-ring" "trace-oval" mina.id
       "You steady the mat at one corner while Mina draws around the tin. Her chalk makes a pale, uneven oval on the cloth. She leaves a little gap where her fingers were, then joins the ends herself. ‘It's not quite the same on both sides,’ she says. ‘Good. Now I can tell which way I drew it.’ The tin is still inside the new ring."
       "Mina drew a chalk ring around the tin."
       :after #("choose-ring") :reveal #(#(ring mat))
       :pattern "steady the mat for ?thing")

      (Beat "lift-tin" "return-tin" mara.id
       "Mina points to the ring. ‘You can have it back now.’ Mara lifts her open tin straight up and holds it in her hand. The pale oval remains on the mat, with a small break in the chalk where Mina joined the ends. Mina fetches her wooden circle from the marker and sets it at the near side. The ring is clear for her next roll."
       "Mara took back her tin; Mina set the wooden circle on the mat."
       :after #("trace-ring") :reveal #(#(tin.id mara.id) #(disc mat))
       :pattern "offer the tin back to ?thing")

      (Beat "ring-roll" "roll-into-ring" mina.id
       "Mina rolls the wooden circle toward the chalk. It crosses the line, leans, and falls flat inside the oval. There is only a soft tap this time, not the clink she imagined from the tin. She draws a breath, then says, ‘I can see it better without the tin around it.’ Salim kneels beside the mat, leaving the wooden circle where it came to rest."
       "Mina rolled the wooden circle into the chalk ring."
       :after #("lift-tin") :reveal #(#(disc ring))
       :pattern "watch ?thing aim for the ring")

      (Beat "ring-end" "finish-ring-game" mina.id
       "Mina points out the small break in the chalk and the wooden circle resting just beyond it. ‘Next time I might try the other side,’ she says. Mara holds her tin and asks if the ring needs another line. ‘Not yet,’ Mina says. Salim sits back on his heels. Nobody moves the wooden circle; Mina wants to enjoy where her own roll put it."
       "Mina's wooden circle remained in the chalk ring."
       :after #("ring-roll") :pattern "finish the chalk game with ?thing")

      (Beat "ask-finger" "ask-about-edge" mina.id
       "Mina rubs the gray dust from her fingertip onto her trouser leg. ‘I could touch the edge, but I couldn't get under it,’ she says of the wooden circle in the crack. She curls one finger to show you the space she had. ‘I don't mind help getting it out. I do mind when someone takes the whole game away from me.’"
       "Mina described the caught edge and the help she wanted."
       :after #("stuck-try") :pattern "ask ?thing about the caught edge")

      (Beat "ask-salim" "ask-about-idea" salim.id
       "Salim looks at the crack and gives a short laugh at himself. ‘I saw a round edge and thought a push would turn it. I didn't see how little room was underneath.’ He holds up his broad finger beside Mina's smaller one. ‘Mine wouldn't have fitted either. I can wait for her to ask before I put it anywhere near her game.’"
       "Salim explained why his first idea failed."
       :after #("stuck-try") :pattern "ask ?thing about his idea")

      (Beat "hear-mat" "hear-the-mat" mina.id
       "Mina pats the cloth with her palm. ‘The paving makes the wooden circle go click. This makes it go tap.’ She tries the sounds again with a finger and laughs when Salim gives a much louder tap with his whole hand. ‘That's not the wooden circle,’ she tells him. He lifts his hand at once. ‘No, that's a very large and noisy finger.’"
       "Mina compared the sound of the mat with the paving."
       :after #("free-disc") :pattern "listen to the mat with ?thing")

      (Beat "ask-roll" "ask-about-roll" mina.id
       "‘I started it on its edge,’ Mina says, holding one hand upright to show you. ‘Then it went on without my finger. It fell over at the end, but I still made it go.’ Salim says he noticed the little push. Mina nods. ‘I want to find out where it goes, not have you tell me where it must go.’"
       "Mina described the roll she made on her own."
       :after #("clear-roll") :pattern "ask ?thing about her roll")

      (Beat "ask-tin" "ask-about-tin" mara.id
       "Mara describes the tin she brought out: a light, tan oval with a plain face and a round edge. ‘I keep things in it at home,’ she says. ‘Today it can be part of Mina's play for a little while.’ She smiles at the thought of a quiet tin making a noise. She doesn't say that lending it makes it anyone else's."
       "Mara described her tin and its use in the game."
       :after #("lend-tin") :pattern "ask ?thing about her tin")

      (Beat "ask-sound" "ask-about-sound" salim.id
       "Salim taps one finger against his own boot, then against the paving. The sounds are different, although he uses the same finger. ‘Mina's idea about the tin made me think of that,’ he says. ‘I like a sound that tells me where something has landed.’ He glances at Mina. ‘But she might prefer a mark she can see. I can enjoy either.’"
       "Salim said why he is interested in the sound of a target."
       :after #("imagine") :pattern "ask ?thing about target sounds")

      (Beat "ask-space" "ask-about-space" mina.id
       "Mina spreads her hands to show the length of the mat. ‘This much is enough for one roll,’ she says. ‘If it goes farther, I can fetch it and start again.’ She looks at the crack beside the paving. ‘And if it gets caught there again, I'll ask for a finger that can reach under it.’ Salim offers a small bow instead of an instruction."
       "Mina described the space she wants for another roll."
       :after #("clear-roll") :pattern "ask ?thing about rolling space"))
    :rooms [road.id close.id home.id]
    :closed [home.id]
    :cast {mara.id road.id mina.id road.id salim.id road.id}
    :props {tin.id mara.id
            mat road.id crack road.id marker road.id
            disc crack chalk mat ring None}
    :local {mat (Entity "feature" "the cloth mat" #("mat")
                  "A small cloth mat gives the wooden circle a clear place to roll.")
            crack (Entity "feature" "the paving crack" #("crack")
                    "A narrow crack runs beside the paving.")
            marker (Entity "feature" "the end marker" #("marker")
                     "A flat marker shows the far end of the little game.")
            disc (Entity "feature" "the wooden disc" #("disc")
                   "A small wooden circle has a round edge and two plain faces.")
            chalk (Entity "feature" "the chalk stub" #("chalk")
                    "A short piece of pale chalk.")
            ring (Entity "feature" "the chalk ring" #("ring")
                   "An uneven chalk oval, with a small break where its ends meet.")}
    :fixtures [tin.id mat crack marker disc chalk ring]
    :open-holders {mat "on" crack "in" marker "on" tin.id "in" ring "in"}
    :aliases {mara.id #("mara") mina.id #("mina") salim.id #("salim")
              tin.id #("tin" "pocket tin")}
    :answers {"where is maras tin" tin-place
              "where is the disc" disc-place
              "what can mina do" mina-ability
              "what has mara lent" loan-state
              "what is the game" game-state
              "what did salim see" salim-memory}
    :village v))

(setv common
  #("watch mina press again"
    "what did salim see"
    "where is the disc"
    "ease disc free"
    "where is the disc"
    "invite mina to roll"
    "what can mina do"
    "ask mara to lend the tin"
    "where is maras tin"
    "compare targets with mina"))

(setv walkthroughs
  {"tin-end"
   (+ common
      #("choose the tin target with mina"
        "what is the game"
        "help mina set the tin target"
        "where is maras tin"
        "where is the disc"
        "watch mina aim for the tin"
        "where is the disc"
        "what can mina do"
        "finish the tin game with mara"))
   "ring-end"
   (+ common
      #("choose the chalk target with mina"
        "what is the game"
        "steady the mat for mina"
        "what is the game"
        "offer the tin back to mara"
        "where is maras tin"
        "where is the disc"
        "watch mina aim for the ring"
        "where is the disc"
        "what can mina do"
        "finish the chalk game with mina"))})

(setv optional-walkthroughs
  {"ring-end"
   #("watch mina press again"
     "ask mina about the caught edge"
     "ask salim about his idea"
     "ease disc free"
     "listen to the mat with mina"
     "invite mina to roll"
     "ask mina about her roll"
     "ask mina about rolling space"
     "go to alder close"
     "go to miller row"
     "ask mara to lend the tin"
     "ask mara about her tin"
     "compare targets with mina"
     "ask salim about target sounds"
     "choose the chalk target with mina"
     "steady the mat for mina"
     "offer the tin back to mara"
     "watch mina aim for the ring"
     "finish the chalk game with mina")})
