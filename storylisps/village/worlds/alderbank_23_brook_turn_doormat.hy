"Rafi's Quiet Step"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "alderbank-23-brook-turn-doormat")
      home (v.fact "alderbank-23-brook-turn")
      street (v.fact "brook-turn")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      ada (v.fact "ada-firth"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" jules.id))))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")))
(assert (and (in rafi.id (jules.targets "child"))
             (in ada.id (jules.targets "neighbor"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("alderbank-23-brook-turn-doormat"
                     "alderbank-23-brook-turn" "brook-turn"
                     "jules-penn" "rafi-penn" "ada-firth")
      tin "quiet-step-tin"
      ledge "quiet-step-ledge"
      rail "quiet-step-rail"
      cloth "quiet-step-cloth"
      stick "quiet-step-stick")

(defn tin-place [w] (at-item w tin))
(defn cloth-place [w] (at-item w cloth))
(defn stick-place [w] (at-item w stick))

(defn mat-place [w]
  "The green coir mat is on the floor at 23 Brook Turn. Jules says Rafi wiped his boots on it inside; the mat has not been moved.")

(defn choice-state [w]
  (cond
    (in "choose-sight" w.story)
      "Rafi chose the yellow cloth as a cue to see."
    (in "choose-sound" w.story)
      "Rafi chose the tin as a cue to hear."
    (in "prepare" w.story)
      "The cloth and stick are available, but Rafi has not chosen a cue."
    True
      "Rafi has not chosen a new cue."))

(defn test-state [w]
  (cond
    (in "sound-test" w.story)
      "Rafi gave the tin a second, softer tap. Jules heard that tap from where he stood."
    (in "strike-tin" w.story)
      "You tapped the tin once. Jules heard it; Rafi has not tried his own tap yet."
    (in "sight-test" w.story)
      "Jules turned and saw the cloth on the rail. Rafi had raised it before he turned."
    (in "raise-cloth" w.story)
      "The cloth is on the rail. Jules has not yet turned to test it."
    True
      "Neither new cue has been tested."))

(defn missed-state [w]
  (cond
    (in "fall" w.story)
      "Earlier, Rafi's boots made no familiar scraping sound on the mat. Jules was surprised, and the tin fell when he tried to catch it."
    (in "greet" w.story)
      "Rafi says his boots made no familiar scraping sound on the mat. Jules has not yet caught the moving tin."
    True
      "Rafi has just surprised Jules. They have not yet explained the missing sound."))

(setv story-type
  (connected-story
    "Rafi's Quiet Step"
    street.id
    "‘Boo!’ Rafi is at Jules's elbow, with a big smile. Jules starts, and a little tin rocks on a low ledge beside them. Ada, their neighbour, reaches out but is too far away. Rafi's boots made no sound Jules noticed as he came out of 23 Brook Turn. The three of them are on Brook Turn, with room to try something different."
    "Help Rafi and Jules find a cue for Rafi's arrival, and try the cue they choose."
    {"sight-end" #("cloth-cue" "The yellow cloth remains on the rail for Rafi and Jules to see.")
     "sound-end" #("tin-cue" "The tin and stick remain on the ledge for Rafi and Jules to use.")}

    #((Beat "greet" "hear-surprise" rafi.id
        "Rafi puts both hands over his mouth, but his laugh gets out. ‘I got you! I wiped my boots and came right up behind you.’ Jules gives him a quick smile, then looks at the rocking tin. ‘You did. I thought I'd hear your feet.’ Ada points at the ledge. ‘That tin is going to go.’"
        "Rafi explained his surprise." :pattern "hear the surprise from ?thing")

      (Beat "fall" "catch-wobble" jules.id
        "You point at the tin. Jules reaches for it, but his sleeve brushes the rim before his hand closes. The tin falls onto the paving with a sharp clatter. He blinks at it, then laughs at himself. ‘That was louder than your boots.’ Rafi falls quiet for a moment and looks at the little dent in the tin."
        "Jules missed the tin; it fell onto the paving."
        :after #("greet") :reveal #(#(tin street.id))
        :pattern "warn ?thing about the tin")

      (Beat "rafi-plan" "hear-rafi" rafi.id
        "‘I only wanted a joke,’ Rafi says. He taps one boot against the other and looks at the tin. ‘I didn't want it to fall.’ He still wants to come out and join Jules without having to shout every time. You ask what Jules could notice instead. Rafi considers his hands, then his boots, as if either might have an answer."
        "Rafi wants a way to make his arrival known."
        :after #("fall") :pattern "talk about arriving with ?thing")

      (Beat "ada-plan" "hear-ada" ada.id
        "Ada bends to look at the dent without picking up the tin. ‘It still has a good rim,’ she says. ‘A little tap might do. Or a bright thing Jules can see when he turns.’ She likes a clear signal, but she won't pick one for Rafi. ‘Let's find out what he and Jules can actually notice here.’"
        "Ada suggested a sound or a sight."
        :after #("fall") :pattern "consider a cue with ?thing")

      (Beat "old-sound" "recall-scrape" jules.id
        "Jules moves one boot across the paving to show the sort of scrape he expected. The sound is rough and brief. ‘I usually hear him before he gets to me,’ he says. This time Rafi wiped his boots on the coir mat inside, and Jules didn't notice that sound. ‘I was looking the other way, too.’ He turns back toward Rafi."
        "Jules recalled the sound he expected."
        :after #("rafi-plan") :pattern "recall the boot sound with ?thing")

      (Beat "prepare" "offer-tools" ada.id
        "Ada brings a yellow cloth and a short wooden stick from her bag and lays them on the low ledge. The cloth is bright against the dull surface; the stick makes a small dry click as she sets it down. ‘Either is fine by me,’ she says. ‘The rail can hold the cloth, or the ledge can hold the tin.’"
        "Ada placed a cloth and a stick on the ledge."
        :after #("ada-plan" "old-sound")
        :reveal #(#(cloth ledge) #(stick ledge))
        :pattern "set out the tools with ?thing")

      (Beat "mat-detail" "remember-mat" jules.id
        "‘The mat is green, with a grey edge,’ Jules says. ‘It's coir, and it stays on the floor inside.’ Rafi says he wiped both boots on it before his joke. Jules nods. ‘I didn't see him do that. I only found out after he came up behind me.’ He rubs his own boot on the paving again."
        "Jules described the mat and what Rafi told him."
        :after #("fall") :pattern "ask ?thing about the mat")

      (Beat "witness" "remember-joke" rafi.id
        "Rafi shows you how close he stood by holding a hand beside his elbow. ‘I said boo right here.’ His eyes go round behind his glasses. ‘Then the tin went clatter.’ He saw Jules reach for it, though he couldn't tell from his side exactly what touched the rim. He is pleased you ask rather than telling the story for him."
        "Rafi described what he saw during the joke."
        :after #("fall") :pattern "ask ?thing what he saw")

      (Beat "jules-wish" "hear-wish" jules.id
        "Jules smiles at Rafi. ‘I like a surprise, but I'd rather know you're there before I turn with something in my hands.’ Rafi offers a very small ‘boo’ as an alternative, and Jules has to hide a laugh. ‘That might work if I hear it. Let's give your voice a rest while we try these other ideas.’"
        "Jules wants a cue before he turns."
        :after #("rafi-plan") :pattern "ask ?thing what he wants")

      (Beat "sight-limit" "discuss-sight" ada.id
        "Ada holds up her hand and waits until Jules looks at it. ‘A bright cue helps when you turn toward it,’ she says. ‘It doesn't call you while you're looking away.’ Rafi tries to make his own hand look brighter by spreading his fingers. Ada spreads hers in reply. ‘The cloth has rather more yellow than either of us.’"
        "Ada explained when a visible cue can help."
        :after #("prepare") :pattern "ask ?thing about seeing")

      (Beat "sound-limit" "discuss-sound" jules.id
        "Jules taps two fingers together. The sound is so soft that Rafi leans in to hear it. ‘A tin would be clearer than that,’ Jules says. ‘I'd still want Rafi to see whether I heard him, rather than think one tap always works.’ Rafi answers with a much louder clap. Ada jumps, and all three of them laugh."
        "Jules explained what he would listen for."
        :after #("prepare") :pattern "ask ?thing about hearing")

      (Beat "joke-again" "discuss-joke" rafi.id
        "‘Can I still say boo sometimes?’ Rafi asks. Jules tells him that a joke is best when both people want to play. Rafi thinks about that, then puts on a wide, stern face. It lasts until Ada makes the same face back at him. He says he wants to try a cue first, before he makes up another surprise."
        "Rafi considered another joke."
        :after #("rafi-plan") :pattern "ask ?thing about another joke")

      (Beat "choose-sight" "choose-cloth" rafi.id
        "Rafi points to the yellow cloth. ‘That one. I can show it to you, and you can look.’ Jules agrees to turn toward the rail when Rafi is ready. Ada asks you to help set the cloth where both of them can see it. Rafi has chosen the cloth, but nobody has moved it to the rail yet."
        "Rafi chose a visible cue."
        :after #("prepare") :group "cue-choice"
        :pattern "choose the cloth with ?thing")

      (Beat "raise-cloth" "raise-yellow" rafi.id
        "You lift the yellow cloth from the ledge and lay it over the rail. Rafi smooths one end so the bright side hangs toward the street. A little breeze lifts the edge and lets it fall again. Jules keeps his back turned for the moment. ‘Tell me when you're ready,’ he says, and Rafi gives you a quick nod."
        "The cloth moved from the ledge to the rail."
        :after #("choose-sight") :reveal #(#(cloth rail))
        :pattern "raise the cloth with ?thing")

      (Beat "sight-test" "try-yellow" jules.id
        "At Rafi's word, Jules turns. His eyes go straight to the yellow cloth against the rail. ‘There you are,’ he says, and Rafi steps out from beside it and smiles. Jules points out that he had to turn before he could see the cloth. Rafi turns his own back to the rail, then looks over his shoulder and finds it too."
        "Jules turned and saw the cloth."
        :after #("raise-cloth") :pattern "try the yellow cue with ?thing")

      (Beat "sight-end" "finish-yellow" rafi.id
        "Rafi leaves the cloth hanging where you put it. He stands beside Jules and makes a slow turn toward the rail, waiting until Jules looks too. ‘We can look together,’ he says. Jules answers, ‘And if I'm facing away, you can call me first.’ Ada lets the bright edge settle after the breeze, and Rafi gives her a pleased nod."
        "Rafi and Jules finished with the cloth on the rail."
        :after #("sight-test") :pattern "finish the cloth cue with ?thing")

      (Beat "choose-sound" "choose-tin" rafi.id
        "Rafi points at the tin on the paving. ‘That made a big noise. Could we make a little one?’ Jules likes the idea of a sound he can hear while facing away. Ada suggests setting the tin on the ledge before tapping it. Rafi agrees. The tin is still where it fell; choosing it has not moved it."
        "Rafi chose a sound cue."
        :after #("prepare") :group "cue-choice"
        :pattern "choose the tin with ?thing")

      (Beat "lift-tin" "lift-rim" rafi.id
        "You pick up the dented tin and set it on the low ledge. It rocks once, then settles with its rim clear of the edge. Rafi follows the movement with one finger in the air. ‘Not as big a noise as before,’ he says. Jules turns away, ready to listen, while Ada points out the wooden stick on the ledge."
        "The tin moved from the paving to the ledge."
        :after #("choose-sound") :reveal #(#(tin ledge))
        :pattern "lift the tin with ?thing")

      (Beat "strike-tin" "tap-rim" jules.id
        "You pick up the stick, tap the rim once, and lay the stick back on the ledge. A clear little ring hangs in the air. Jules turns at once. ‘I heard that.’ Rafi puts his hands over his ears for a moment, then lowers them. ‘Smaller than the fall,’ he says, ‘but I want to try it softer.’"
        "The visitor tapped the tin and returned the stick."
        :after #("lift-tin") :pattern "tap the rim for ?thing")

      (Beat "sound-test" "try-soft-tap" rafi.id
        "Rafi picks up the stick and touches it lightly to the rim. This time the sound is a short, thin note. Jules waits a moment, then turns and raises his hand. ‘I heard you.’ Rafi sets the stick back beside the tin. He tries raising his own hand in reply, pleased that he didn't have to shout or make a clatter."
        "Rafi made a softer tap that Jules heard."
        :after #("strike-tin") :pattern "try a softer tap with ?thing")

      (Beat "sound-end" "finish-ringing" jules.id
        "Jules leaves the tin and stick on the ledge. ‘That little tap did it for me just now,’ he says. Rafi stands by the ledge and waits until Jules looks back at him. ‘I'll watch for your hand,’ he says. Ada smiles at the dent. ‘The tin has had quite a morning, and it can still sing.’"
        "Jules and Rafi finished with the tin and stick on the ledge."
        :after #("sound-test") :pattern "finish the tin cue with ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {jules.id street.id rafi.id street.id ada.id street.id}
    :props {mat.id home.id ledge street.id rail street.id tin ledge
            cloth None stick None}
    :local {ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge beside the public path, with room for the little tin.")
            rail (Entity "feature" "the street rail" #("rail")
                   "A rail beside the path, where a cloth can hang toward the street.")
            tin (Entity "feature" "the little tin" #("tin")
                  "A small tin with a rim that can make a clear sound.")
            cloth (Entity "feature" "the yellow cloth" #("cloth")
                    "A bright yellow cloth, light enough to hang over the rail.")
            stick (Entity "feature" "the wooden stick" #("stick")
                    "A short wooden stick, good for a light tap.")}
    :details {mat.id "The green coir mat has a grey trim and an oval edge. It rests on the floor at 23 Brook Turn."}
    :aliases {jules.id #("jules") rafi.id #("rafi") ada.id #("ada")
              mat.id #("doormat" "mat")}
    :fixtures [mat.id ledge rail tin cloth stick]
    :open-holders {ledge "on" rail "on"}
    :answers {"where is the tin" tin-place
              "where is the cloth" cloth-place
              "where is the stick" stick-place
              "where is the mat" mat-place
              "which cue did rafi choose" choice-state
              "what has been tested" test-state
              "what sound did jules miss" missed-state}
    :village v))

(setv qtin "where is the tin"
      qcloth "where is the cloth"
      qstick "where is the stick"
      common #("hear the surprise from rafi"
               "where is the tin"
               "warn jules about the tin"
               "where is the tin"
               "talk about arriving with rafi"
               "consider a cue with ada"
               "recall the boot sound with jules"
               "where is the cloth"
               "where is the stick"
               "set out the tools with ada"
               "where is the cloth"
               "where is the stick"))

(setv walkthroughs
  {"sight-end"
    (+ common #("choose the cloth with rafi"
                "where is the cloth"
                "raise the cloth with rafi"
                "where is the cloth"
                "try the yellow cue with jules"
                "finish the cloth cue with rafi"))
   "sound-end"
    (+ common #("choose the tin with rafi"
                "where is the tin"
                "lift the tin with rafi"
                "where is the tin"
                "tap the rim for jules"
                "try a softer tap with rafi"
                "finish the tin cue with jules"))})

(setv optional-walkthroughs
  {"sight-end"
    (+ common #("ask jules about the mat"
                "ask rafi what he saw"
                "ask jules what he wants"
                "ask ada about seeing"
                "ask jules about hearing"
                "ask rafi about another joke"
                "which cue did rafi choose"
                "choose the cloth with rafi"
                "where is the cloth"
                "raise the cloth with rafi"
                "where is the cloth"
                "what has been tested"
                "try the yellow cue with jules"
                "what has been tested"
                "finish the cloth cue with rafi"))
   "sound-end"
    (+ common #("ask rafi what he saw"
                "ask jules about the mat"
                "ask jules what he wants"
                "ask ada about seeing"
                "ask jules about hearing"
                "ask rafi about another joke"
                "which cue did rafi choose"
                "choose the tin with rafi"
                "where is the tin"
                "lift the tin with rafi"
                "where is the tin"
                "what has been tested"
                "tap the rim for jules"
                "what has been tested"
                "try a softer tap with rafi"
                "finish the tin cue with jules"))})
