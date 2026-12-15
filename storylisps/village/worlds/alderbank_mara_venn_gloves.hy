"Elin's blue crossing and Mara's gloves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mara-venn-gloves")
      mara (v.fact "mara-venn")
      mina (v.fact "mina-dari")
      elin (v.fact "elin-venn")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row"))

(assert (= (gloves.one "owner") mara.id))
(assert (and (gloves.allowed? "shift" mara.id)
             (gloves.allowed? "lend" mara.id)))
(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get mina.fields "pronouns") "she")
             (= (get elin.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("mara-venn-gloves" "mara-venn" "mina-dari" "elin-venn"
                     "alderbank-21-miller-row" "miller-row")
      box "blue-crossing-box"
      water "blue-crossing-water"
      pier "blue-crossing-pier"
      arch "blue-crossing-arch"
      mat "blue-crossing-mat"
      boat "blue-crossing-boat"
      slip "blue-crossing-slip")

(defn glove-place [w]
  (at-item w gloves.id))

(defn boat-place [w]
  (at-item w boat))

(defn slip-place [w]
  (at-item w slip))

(defn clue-state [w]
  (cond
    (in "read-slip" w.story)
      (if (= (.get w.positions slip) box)
        "You read Elin's slip: blue is water and gray is shore. It is still open on the box."
        "You read Elin's slip earlier: blue is water and gray is shore. Mina has folded it in her hand.")
    (= (.get w.positions slip) box)
      "Elin's slip is open on the box. You can read it while it is there."
    (in "test-landing" w.story)
      "Mina folded the slip into her hand before you read it. You cannot see its words now."
    True
      "Elin has not put the slip out yet."))

(defn game-plan [w]
  (cond
    (in "roof-end" w.story)
      "The gloves make a roof on the arch; the boat rests on the mat beneath it."
    (in "river-end" w.story)
      "The gloves remain on the blue water; the boat has reached the gray dock."
    (in "choose-roof" w.story)
      "You chose a roof for the boat. Mara and Mina are making that part of the game."
    (in "choose-river" w.story)
      "You chose a crossing. Mara and Mina are making that part of the game."
    (in "compare-plans" w.story)
      "Mina has offered a crossing or a roof. You have not chosen either yet."
    True
      "Mina is making a game, but she has not offered the two plans yet."))

(defn landing-state [w]
  (cond
    (in "notice-jam" w.story)
      "You pointed out the blocked landing. Mara and Mina saw that the gray dock is the shore, not the water."
    (in "test-landing" w.story)
      "Mina called the gray dock water. Mara set the gloves there, and they block the boat's landing."
    True
      "The landing has not been tested."))

(defn glove-agreement [w]
  (if (in "set-gloves" w.story)
    "Mara agreed to use her gloves in the game, and she will move them herself. She has not lent them to you."
    "Mara has not yet agreed to use her gloves in the game."))

(setv story-type
  (connected-story
    "Mina's Blue Crossing"
    road.id
    "A paper arch tips onto Miller Row, and Mina catches it against her boot. ‘The roof has gone on a journey without the shop,’ she says. Elin laughs and holds the little box still. Mara has just come out of 21 Miller Row with her blue wool gloves in her hand. Mina wants a crossing for a boat; Mara wants her gloves back warm and dry. The visitor has been invited to play."
    "Help Mina make the game, then choose what the gloves will do."
    {"river-end" #("blue-crossing" "The boat reaches the dock, with Mara's gloves still on the blue water.")
     "roof-end" #("glove-roof" "The boat rests under the arch, with Mara's gloves making its roof.")}
    #(
      (Beat "try-sailing" "try-sailing" mina.id
        "Mina points at the blue paper. ‘Sail over there, please.’ You make a little boat sound and reach the edge, but there is no boat to move. Mina looks at her empty hands, then at Elin. ‘I made the water first.’ Elin presses the box with one finger so it stays still. ‘A boat would help,’ she says."
        "The first attempt to sail failed because there was no boat."
        :pattern "try sailing with ?thing")

      (Beat "fold-boat" "fold-boat" mina.id
        "Mina folds a square of paper, stops at a crooked corner, and lets you hold the edge while she folds it again. A small boat takes shape between your hands. You set it on the blue paper. Mina gives it a careful tap. ‘It can be a shop boat. It offers things nobody has thought of yet.’ Elin asks whether it offers dry socks."
        "Mina and the visitor made a paper boat."
        :after #("try-sailing")
        :reveal #(#(boat water))
        :pattern "fold a boat with ?thing")

      (Beat "set-gloves" "set-gloves" mara.id
        "Mina asks whether the blue gloves could be part of the shop. Mara rubs one wool thumb with the other. ‘They came from the hook at home, and I want them for my hands later. I can move them for your game, though.’ She sets the pair on the box herself. ‘You can choose what we make. I'll keep the gloves dry.’"
        "Mara agreed to use her gloves and set them on the box."
        :after #("fold-boat")
        :reveal #(#(gloves.id box))
        :pattern "invite ?thing to set out the gloves")

      (Beat "show-slip" "show-slip" elin.id
        "Elin pulls a small folded slip from her pocket. ‘I made a sign for the game while Mina was folding the arch.’ She opens it on the box beside Mara's gloves, with the writing on top. Mina leans close, then turns toward the boat. The paper lifts at one corner in the breeze. Elin keeps a finger near it, ready to catch it."
        "Elin opened her game sign on the box."
        :after #("set-gloves")
        :reveal #(#(slip box))
        :pattern "ask ?thing to show the sign")

      (Beat "read-slip" "read-slip" slip
        "You bend over Elin's slip before the breeze can turn it. In large pencil letters it says, ‘BLUE IS WATER. GRAY IS SHORE.’ A little arrow points from blue to gray. Mina is busy looking at the boat and does not read the words with you. Elin smiles. ‘I thought a sign might help us all use the same sides.’"
        "The visitor read the sign while it was open."
        :after #("show-slip")
        :pattern "read the words on ?thing")

      (Beat "test-landing" "test-landing" mina.id
        "‘Gray is the water,’ Mina says, pointing. Mara follows her direction and shifts the gloves from the box onto the gray dock. Their round wool edges fill the little landing. Mina tries to bring the boat alongside, but its paper point meets the gloves. She catches the lifting slip, folds it, and keeps it in her hand. ‘Oh. There's no room to land.’"
        "Mina mixed up the sides; Mara's gloves now block the dock."
        :after #("show-slip")
        :reveal #(#(gloves.id pier) #(slip mina.id))
        :pattern "test the landing with ?thing")

      (Beat "notice-jam" "notice-jam" mina.id
        "You point to the boat's bent paper tip and the gloves across the dock. Mina follows your finger back to the blue paper. ‘I said gray, but the blue is the water. I had it the wrong way round.’ Mara looks surprised. ‘And I put my gloves just where you pointed.’ Elin keeps the boat from tipping while Mina straightens its tip."
        "The visitor showed Mina and Mara why the landing was blocked."
        :after #("test-landing")
        :pattern "show the blocked landing to ?thing")

      (Beat "compare-plans" "compare-plans" mina.id
        "Mina looks from the blue paper to the little arch. ‘The gloves could be a ferry on the water,’ she says. ‘Or they could be the roof over my boat shop.’ She points to the mat beneath the arch. Mara smiles. ‘I can move them to either place. You choose, and we'll make it happen.’ The gloves remain across the dock."
        "Mina offered a ferry or a roof without moving the gloves."
        :after #("notice-jam")
        :pattern "hear the two plans from ?thing")

      (Beat "choose-river" "choose-river" mina.id
        "‘The ferry,’ you say. Mina makes a low boat sound and holds up both hands as if they were banks. ‘Our shop boat can cross the blue water and land on the gray side.’ Mara nods toward the gloves. ‘I'll set them on the water for you.’ For now the pair still lies across the dock, and the boat waits on the blue paper."
        "The visitor chose the ferry; nothing has moved yet."
        :after #("compare-plans") :group "crossing-choice"
        :pattern "choose the ferry with ?thing")

      (Beat "float-gloves" "float-gloves" mara.id
        "Mara lifts both gloves from the gray dock and lays them together on the blue paper. She smooths a wool finger with her thumb, then takes her hand away. The dock is clear. ‘A very quiet ferry,’ she says. Mina bends down to see whether the paper boat will fit across the pair. ‘It doesn't need an engine,’ she says. ‘We can give it a push.’"
        "Mara moved her gloves from the dock onto the blue water."
        :after #("choose-river")
        :reveal #(#(gloves.id water))
        :pattern "float the gloves with ?thing")

      (Beat "cross-boat" "cross-boat" boat
        "You set the paper boat on the wool ferry for a moment, then guide it across the last bit of blue paper to the gray dock. The gloves stay where Mara placed them. Mina makes the sound of a bell and gives the boat a gentle welcome. ‘What does your shop sell?’ Elin asks. ‘A dry crossing,’ Mina says, ‘and perhaps socks.’"
        "The visitor brought the boat from the water to the dock."
        :after #("float-gloves")
        :reveal #(#(boat pier))
        :pattern "bring across ?thing")

      (Beat "river-end" "finish-ferry" mina.id
        "Mina holds an imaginary coin out to you. ‘One crossing, please. I'll pay when my shop opens.’ Elin accepts a second imaginary coin and gives it back as change. Mara watches the paper boat at the clear gray dock. Her gloves are still together on the blue paper. ‘I'll fetch those when the ferry closes,’ she says, and Mina rings her little bell again."
        "Mina's boat reached the dock in the ferry game."
        :after #("cross-boat")
        :pattern "finish the ferry game with ?thing")

      (Beat "choose-roof" "choose-roof" mina.id
        "‘The roof,’ you say. Mina crouches beside the paper arch and looks through it at the mat. ‘Then my boat shop can stay open when it rains in the game.’ Mara looks at the arch. ‘I'll put the gloves on top. You can bring the boat underneath.’ The pair still lies on the gray dock while they make their plan."
        "The visitor chose the roof; nothing has moved yet."
        :after #("compare-plans") :group "crossing-choice"
        :pattern "choose the roof with ?thing")

      (Beat "roof-gloves" "roof-gloves" mara.id
        "Mara lifts her gloves off the gray dock. She lays the pair across the top of Mina's paper arch, taking a moment to balance the wool. The little arch bends, then stands. Its blue roof hangs over the mat without touching it. ‘There,’ Mara says. ‘A roof I can take back when the shop closes.’ Mina peers through the open end."
        "Mara moved her gloves from the dock onto the arch."
        :after #("choose-roof")
        :reveal #(#(gloves.id arch))
        :pattern "raise the roof with ?thing")

      (Beat "shelter-boat" "shelter-boat" boat
        "You lift the paper boat from the blue water and slide it onto the mat beneath the arch. The wool roof stays above it. Mina crouches to look in from the other end. ‘Now it can be a shop as well as a boat,’ she says. Elin asks for a pair of dry socks. Mina considers. ‘One imaginary coin, please.’"
        "The visitor moved the boat onto the mat under the roof."
        :after #("roof-gloves")
        :reveal #(#(boat mat))
        :pattern "shelter ?thing")

      (Beat "roof-end" "finish-roof" mina.id
        "Mina takes Elin's imaginary coin and sets it carefully on an imaginary shelf. ‘Your socks are ready.’ Elin puts them on with a special wiggle of her boots. Mara laughs softly. Her gloves remain on top of the arch, and the boat rests on the mat below. ‘I like a shop with a roof,’ she says. Mina says that it will open again tomorrow."
        "Mina's boat rests in the shop with a roof."
        :after #("shelter-boat")
        :pattern "finish the roof game with ?thing")

      (Beat "box-story" "ask-box-story" elin.id
        "Elin taps the side of the wooden box. ‘Mina wanted a shop, but she also wanted a journey. We couldn't decide where the shop should be, so we brought the box outside and made a place for both.’ She gives Mina a quick smile. ‘I'm not in charge of the shop. I only get to ask what it offers.’"
        "Elin explained how the shop game began."
        :pattern "ask ?thing about the box")

      (Beat "wool-story" "ask-wool-story" mara.id
        "Mara turns up her bare hands. ‘The gloves are wool, with gray trim. I brought them out because the air felt cold, but Mina had a better use for them for a little while.’ She watches the paper move in the breeze. ‘I'd still like them dry when we finish. A game is more fun when I can find my gloves afterward.’"
        "Mara explained why she brought her wool gloves."
        :pattern "ask ?thing about the wool")

      (Beat "boat-story" "ask-boat-story" mina.id
        "Mina shows you the fold she pressed twice to make the boat stand. ‘At first it was going to be a bread shop. Then Elin asked for socks, so now it can sell anything we can say.’ She gives a small, firm nod. ‘But it has to be small enough to fit in a paper boat. An enormous animal would make a hole.’"
        "Mina described what her paper boat shop can sell."
        :after #("fold-boat")
        :pattern "ask ?thing about the shop")

      (Beat "mixup-story" "ask-mixup-story" elin.id
        "Elin points to the blue paper and then to the gray dock. ‘I heard Mina call the gray side water earlier. I was watching the slip lift, so I didn't say anything before Mara moved the gloves.’ She lifts her shoulders a little. ‘I thought the sign would do the talking for me. Next time I can use my own voice as well.’"
        "Elin described what she noticed during the confusion."
        :after #("notice-jam")
        :pattern "ask ?thing about the mixup")

      (Beat "roof-story" "ask-roof-story" mina.id
        "Mina traces the curve of the arch in the air without touching it. ‘A roof means the boat can be a shop that stays in one place. A ferry means it gets to make a journey.’ She looks up at you. ‘I like both. That's why I asked you to choose.’ Elin says a shop could have a journey another day."
        "Mina explained why she likes both plans."
        :after #("compare-plans")
        :pattern "ask ?thing about the two plans")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mara.id road.id mina.id road.id elin.id road.id}
    :props {gloves.id mara.id
            box road.id water road.id pier road.id arch road.id mat road.id
            boat None slip None}
    :local {
      box (Entity "feature" "the wooden box" #("box")
            "A low wooden box stands on the paving.")
      water (Entity "feature" "the blue water" #("water" "blue paper")
              "A sheet of blue paper makes the water for Mina's game.")
      pier (Entity "feature" "the gray pier" #("pier" "gray paper")
             "A strip of gray paper makes a little dock beside the blue water.")
      arch (Entity "feature" "the paper arch" #("arch")
             "A small paper arch stands over a mat.")
      mat (Entity "feature" "the shop mat" #("mat")
            "A flat mat lies beneath the paper arch.")
      boat (Entity "feature" "the paper boat" #("boat")
             "A small folded paper boat is Mina's shop boat.")
      slip (Entity "feature" "the game slip" #("slip" "sign")
             "In large pencil letters the slip says: BLUE IS WATER. GRAY IS SHORE. An arrow points from blue to gray.")}
    :fixtures [gloves.id box water pier arch mat boat slip]
    :open-holders {box "on" water "on" pier "on" arch "on" mat "on" gloves.id "on"}
    :aliases {mara.id #("mara") mina.id #("mina") elin.id #("elin")
              gloves.id #("gloves")}
    :answers {"where are maras gloves" glove-place
              "where is the paper boat" boat-place
              "where is the game slip" slip-place
              "what does the sign say" clue-state
              "what is the plan" game-plan
              "what happened at the landing" landing-state
              "what did mara agree" glove-agreement}
    :village v))

(setv common
  #("try sailing with mina"
    "where is the paper boat"
    "fold a boat with mina"
    "where is the paper boat"
    "where are maras gloves"
    "invite mara to set out the gloves"
    "where are maras gloves"
    "where is the game slip"
    "ask elin to show the sign"
    "where is the game slip"
    "what does the sign say"))

(setv after-sign
  #("where are maras gloves"
    "where is the game slip"
    "test the landing with mina"
    "where are maras gloves"
    "where is the game slip"
    "what does the sign say"
    "show the blocked landing to mina"
    "hear the two plans from mina"
    "what is the plan"))

(setv ferry-route
  #("choose the ferry with mina"
    "where are maras gloves"
    "float the gloves with mara"
    "where are maras gloves"
    "where is the paper boat"
    "bring across paper boat"
    "where is the paper boat"
    "finish the ferry game with mina"))

(setv roof-route
  #("choose the roof with mina"
    "where are maras gloves"
    "raise the roof with mara"
    "where are maras gloves"
    "where is the paper boat"
    "shelter paper boat"
    "where is the paper boat"
    "finish the roof game with mina"))

(setv walkthroughs
  {"river-end" (+ common after-sign ferry-route)
   "roof-end" (+ common after-sign roof-route)})

(setv optional-walkthroughs
  {"river-end"
    (+ common
       #("ask elin about the box"
         "ask mara about the wool"
         "ask mina about the shop"
         "read the words on game slip"
         "what does the sign say")
       after-sign
       #("ask elin about the mixup"
         "ask mina about the two plans")
       ferry-route)
   "roof-end"
    (+ common
       #("read the words on game slip"
         "ask mara about the wool")
       after-sign
       #("ask elin about the box"
         "ask mina about the shop"
         "ask elin about the mixup"
         "ask mina about the two plans")
       roof-route)})
