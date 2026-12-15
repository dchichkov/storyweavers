"An unexpected wave on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "bryn-lake-gloves")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      pavel (v.fact "pavel-cruz")
      home (v.fact "northmere-23-mirror-turn")
      road (v.fact "mirror-turn")
      box "lake-wave-box"
      tray "lake-wave-tray"
      card "lake-wave-card"
      dot "lake-wave-dot"
      arrow "lake-wave-arrow"
      ribbon "lake-wave-ribbon")

(assert (= (gloves.one "owner") bryn.id))
(assert (and (= (gloves.attribute "base") "wool")
             (= (get gloves.fields "slot") "hook")
             (= (gloves.one "kept-at") home.id)))
(assert (gloves.allowed? "shift" bryn.id))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in bryn.id (nell.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("bryn-lake-gloves" "bryn-lake" "nell-lake" "pavel-cruz"
                     "northmere-23-mirror-turn" "mirror-turn"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn card-place [w]
  (at-item w card))

(defn pavel-mistake [w]
  (if (in "pavel-heard" w.story)
    "Pavel thought Bryn was waving to him. Nell had meant the wave for Bryn."
    "Pavel has stopped at the wave, but he hasn't yet said what he thought it meant."))

(defn return-plan [w]
  (cond
    (in "quiet-choice" w.story)
      "Pavel chose an arrow for Nell to follow. The choice itself didn't move the gloves."
    (in "wave-choice" w.story)
      "Pavel chose a glove hello for Nell. The choice itself didn't move the gloves."
    (in "plan" w.story)
      "Pavel has offered two ways to return the surprise, but hasn't chosen either."
    True
      "Pavel hasn't yet offered a return surprise."))

(defn card-marks [w]
  (cond
    (and (in "dot-card" w.story) (in "quiet-arrow" w.story))
      "The card has a dot and Pavel's arrow."
    (in "quiet-arrow" w.story)
      "The card has Pavel's arrow."
    (in "dot-card" w.story)
      "The card has your dot."
    (in "make-card" w.story)
      "The card is plain."
    True
      "There isn't a card in the game yet."))

(defn nell-saw [w]
  (cond
    (in "wave-end" w.story)
      "Nell saw the gloves and card on the tray and answered the little wave."
    (in "quiet-end" w.story)
      "Nell followed the arrow and found Bryn holding the gloves."
    True
      "Nell hasn't yet seen the finished return surprise."))

(defn ribbon-state [w]
  (if (in "ribbon-signal" w.story)
    "The ribbon is on the box. Nell can use it to say she's ready for a surprise."
    "Nell hasn't set a ribbon signal."))

(setv story-type
 (connected-story
  "Bryn's Gloves Wave to Pavel"
  road.id
  "A tan hand waves from a low box on Mirror Turn. Pavel stops and waves back. Then the hand falls flat: it is Bryn's wool gloves, with Nell behind the box and a very surprised look on her face. Bryn brought the gloves outside and let Nell arrange them. The three are on the public street, near a small tray and the box. Nell had been waiting for Bryn to look."
  "Find out who the wave was for, then help Pavel make a return surprise for Nell."
  {"wave-end" #("glove-hello" "The gloves and card remain on the tray.")
   "quiet-end" #("arrow-hello" "Bryn holds the gloves; the arrow card remains on the box.")}

  #((Beat "nell-wave" "hear-nell" nell.id
     "Nell peers over the box. ‘That was for Bryn,’ she says. ‘I thought they'd look when I said hello.’ She had lifted the gloves just enough for their fingers to show, then let them fall. Pavel was the one who looked. Bryn presses their lips together, but a laugh gets out anyway. Nell looks from one grownup to the other."
     "Nell meant the glove wave for Bryn."
     :pattern "hear the wave story from ?thing")

    (Beat "pavel-heard" "hear-pavel" pavel.id
     "Pavel puts his hand down. ‘I thought Bryn wanted me,’ he says. ‘I was trying to see what they needed.’ He bends to look at the pair on the box, then catches sight of Nell. ‘You got me instead.’ Nell gives a little nod. ‘I did.’ Pavel's face goes warm; he starts to laugh with her."
     "Pavel thought Bryn was waving to him."
     :after #("nell-wave")
     :pattern "hear what stopped ?thing")

    (Beat "plan" "invite-plan" pavel.id
     "‘May I have a turn?’ Pavel asks Nell. She says yes, if she gets to look when she is ready. He thinks for a moment. ‘A glove hello, perhaps. Or an arrow that sends you to find the gloves.’ He asks you to help him make one, not both. Nell turns away from the box and counts the paving stones."
     "Pavel offered Nell two possible return surprises."
     :after #("pavel-heard")
     :pattern "invite a return surprise from ?thing")

    (Beat "permission" "settle-gloves" bryn.id
     "Bryn touches the gray trim on their gloves. ‘They're mine, and you may move the pair for this game,’ they tell you. ‘The tray is all right, or you can give them back to me.’ They hold out a hand, then tuck it into a pocket again. ‘Tell me which one Pavel chooses. I won't move them just yet.’"
     "Bryn agreed to the two proposed ways of moving their gloves."
     :after #("plan")
     :pattern "settle the glove question with ?thing")

    (Beat "make-card" "prepare-card" pavel.id
     "Pavel finds a stiff blank card among the bits of paper he has with him. At his suggestion you set it flat on the box beside the gloves. He taps one corner. ‘A little card can say hello, or it can show a way to go. Nell won't need to read it.’ Nell keeps her back turned, counting softly."
     "You set Pavel's blank card on the box."
     :after #("permission")
     :reveal #(#(card box))
     :pattern "prepare the card with ?thing")

    (Beat "wave-choice" "choose-wave" pavel.id
     "‘The glove hello,’ you tell Pavel. He nods and raises his own hand in a slow wave. ‘We'll give the gloves a place to be seen, and put the card beside them. When Nell looks, we can make the hello together.’ Bryn is ready to help. The gloves and card are still where they were; choosing has not moved either one."
     "Pavel chose the glove hello with you."
     :after #("make-card")
     :group "return-surprise"
     :pattern "choose a glove hello with ?thing")

    (Beat "wave-gloves" "place-wave" bryn.id
     "At Bryn's nod, you lift their pair from the box and set it on the small tray, fingers pointing up the street. The wool is soft against your hands. Bryn turns the tray a little so Nell will be able to see the gloves when she looks. ‘They do look ready to say something,’ they say."
     "You moved Bryn's gloves from the box to the tray."
     :after #("wave-choice")
     :reveal #(#(gloves.id tray))
     :pattern "set the gloves on the tray with ?thing")

    (Beat "wave-card" "place-greeting" pavel.id
     "Pavel asks you to bring the card over. You set it on the tray next to the gloves. He holds up his hand behind the tray and bends his fingers in a slow hello, without touching the wool. ‘Like that,’ he says. Bryn tries it too, and their hand appears a little too soon. Nell is still counting."
     "You moved the card to the tray for Pavel's glove hello."
     :after #("wave-gloves")
     :reveal #(#(card tray))
     :pattern "set the greeting beside ?thing")

    (Beat "wave-end" "show-wave" nell.id
     "‘Ready?’ Pavel asks. Nell turns. He and Bryn lift their hands behind the tray, and the gloves seem to give her a little hello. Nell waves back with both hands, then leans close enough to see how it was done. ‘I caught you,’ Pavel says. ‘A little,’ she answers. The gloves and card stay on the tray."
     "Nell saw and answered the glove hello."
     :after #("wave-card")
     :pattern "show the glove hello to ?thing")

    (Beat "quiet-choice" "choose-arrow" pavel.id
     "‘The arrow,’ you tell Pavel. ‘Let Nell find the gloves.’ He smiles. ‘I can make it point to Bryn, and Bryn can hold them. She'll have to look past the box.’ Bryn gives a small, pleased nod. Nobody has moved the pair yet. Nell is still turned away, waiting for the word to look."
     "Pavel chose the arrow surprise with you."
     :after #("make-card")
     :group "return-surprise"
     :pattern "choose an arrow surprise with ?thing")

    (Beat "quiet-gloves" "return-pair" bryn.id
     "You lift the pair from the box and give it to Bryn, just as they offered. They hold the gloves together behind their back and step around to the other side of Nell. The box looks quite bare beside its card. ‘Don't tell her where I am,’ Bryn says, in a voice that is not quite a whisper."
     "You gave Bryn their gloves for the arrow surprise."
     :after #("quiet-choice")
     :reveal #(#(gloves.id bryn.id))
     :pattern "return the gloves to ?thing")

    (Beat "quiet-arrow" "draw-arrow" pavel.id
     "Pavel draws a thick arrow on the card, pointing toward Bryn. He stands the card on the box, where Nell will be able to see it. ‘No words,’ he says. ‘Just follow the point.’ Bryn waits behind Nell with the gloves. Pavel checks the direction once more, then gives you a quick nod."
     "Pavel drew an arrow on the card."
     :after #("quiet-gloves")
     :reveal #(#(arrow card))
     :pattern "draw the pointing arrow with ?thing")

    (Beat "quiet-end" "show-arrow" nell.id
     "Nell turns to the box. ‘Where did they go?’ She follows the arrow with one finger, turns again, and finds Bryn holding the gloves. Bryn gives the pair a tiny wave. Nell laughs and reaches out to touch the gray trim. Pavel looks at the arrow. ‘Good,’ he says softly. ‘I was afraid it might point at me.’"
     "Nell followed the arrow and found Bryn holding the gloves."
     :after #("quiet-arrow")
     :pattern "show the pointing arrow to ?thing")

    (Beat "feel-wool" "notice-wool" gloves.id
     "You look closely at the little pair. The tan wool is plain on both sides, with gray trim at the cuffs. A faint smell of wood comes from it. The fingers have fallen together, which makes Nell's wave seem even more funny: from a little way off, Pavel could easily have seen one hand instead of two gloves."
     "You noticed the wool and the way the pair lies together."
     :after #("nell-wave")
     :pattern "notice the wool of ?thing")

    (Beat "nell-wish" "hear-wish" nell.id
     "‘I wanted Bryn to wave back,’ Nell tells you. ‘Then I was going to show them it was the gloves.’ She makes a little waving motion with her own hand. ‘Pavel did a big wave.’ She spreads her fingers wide to show you. Her low voice becomes very firm for a moment. ‘Mine was only a little one.’"
     "Nell described the wave she had wanted Bryn to see."
     :after #("nell-wave")
     :pattern "hear the first wish from ?thing")

    (Beat "pavel-view" "hear-view" pavel.id
     "Pavel shows you how he saw the first wave, holding his hand low and looking across the street. ‘I saw the fingers, not Nell behind the box. Bryn was near, so I thought it was them.’ He laughs at himself. ‘I was all ready to come and help. Instead I got a hello from a pair of gloves.’"
     "Pavel described what he saw before he understood the wave."
     :after #("pavel-heard")
     :pattern "hear the first view from ?thing")

    (Beat "bryn-wool" "hear-care" bryn.id
     "Bryn rubs a thumb against their sleeve as they talk about the gloves. ‘They're warm wool, and the two are a pair. I usually keep them on a hook at home. I can wipe them if they need it.’ Their quick smile returns. ‘I hadn't thought of them as a person who might wave to Pavel.’"
     "Bryn described their gloves and where they usually keep them."
     :after #("permission")
     :pattern "hear about the wool from ?thing")

    (Beat "dot-card" "mark-dot" pavel.id
     "You add a small dot to the card. Pavel leans over to see it. ‘That's a good place for an eye,’ he says, then turns his head. ‘Or a moon, if you like.’ The little mark stays on the card wherever the card goes. Nell hears the pencil and asks if the surprise is ready; Pavel asks her for another moment."
     "You added a dot to the card."
     :after #("make-card")
     :reveal #(#(dot card))
     :pattern "mark a dot with ?thing")

    (Beat "ribbon-signal" "set-ribbon" nell.id
     "Nell offers a short ribbon from her pocket. You lay it on the box for her. ‘When I'm ready, I'll touch it,’ she says. She reaches out, finds the ribbon with one finger, and gives it a gentle tap. Pavel sees the signal and lifts his thumb. The ribbon stays on the box, a bright line against the plain surface."
     "Nell set a ribbon signal and tapped it."
     :after #("plan")
     :reveal #(#(ribbon box))
     :pattern "set a ready signal with ?thing")

    (Beat "nell-distance" "test-distance" nell.id
     "Nell takes a few small steps along the pavement and looks back at you. ‘I could see your hand from here,’ she says. You wave low, as she did, and she points to the place where she saw it. ‘But I couldn't see your face.’ She comes back, pleased with the test, and turns away again for Pavel's surprise."
     "Nell tested what a low wave looks like from a little way off."
     :after #("plan")
     :pattern "test a low wave with ?thing")

    (Beat "pavel-turn" "hear-turn" pavel.id
     "‘I don't want Nell to think I'm cross,’ Pavel says quietly. ‘I liked being caught. I just want her to get a surprise too.’ He makes a very small wave, then a very large one, and the large one makes him smile. ‘Perhaps I should practise making my hands less easy to see.’"
     "Pavel explained why he wanted a turn."
     :after #("plan")
     :pattern "hear about the return from ?thing"))

  :rooms [road.id home.id]
  :closed [home.id]
  :cast {bryn.id road.id nell.id road.id pavel.id road.id}
  :props {gloves.id box
          box road.id
          tray road.id
          card None
          dot None
          arrow None
          ribbon None}
  :local {box (Entity "feature" "the low box" #("box")
                 "A low box on the pavement, with a flat top.")
          tray (Entity "feature" "the small tray" #("tray")
                  "A small tray with room for the gloves and a card.")
          card (Entity "feature" "the stiff card" #("card")
                  "A small piece of stiff paper.")
          dot (Entity "feature" "the small dot" #("dot")
                 "A little dot on the card.")
          arrow (Entity "feature" "the pointing arrow" #("arrow")
                   "A thick arrow on the card.")
          ribbon (Entity "feature" "the short ribbon" #("ribbon")
                    "Nell's short ribbon.")}
  :fixtures [gloves.id box tray card dot arrow ribbon]
  :open-holders {box "on" tray "on" card "on"}
  :aliases {bryn.id #("bryn")
            nell.id #("nell")
            pavel.id #("pavel")
            gloves.id #("gloves")}
  :answers {"where are bryns gloves" glove-place
            "where is the card" card-place
            "what did pavel think" pavel-mistake
            "what is pavels plan" return-plan
            "what is on the card" card-marks
            "what did nell see" nell-saw
            "what is the ribbon for" ribbon-state}
  :village v))

(setv common
 #("hear the wave story from nell"
   "hear what stopped pavel"
   "invite a return surprise from pavel"
   "settle the glove question with bryn"
   "where are bryns gloves"
   "where is the card"
   "prepare the card with pavel"
   "where are bryns gloves"
   "where is the card"))

(setv wave-route
 #("choose a glove hello with pavel"
   "where are bryns gloves"
   "set the gloves on the tray with bryn"
   "where are bryns gloves"
   "where is the card"
   "set the greeting beside pavel"
   "where is the card"
   "show the glove hello to nell"))

(setv quiet-route
 #("choose an arrow surprise with pavel"
   "where are bryns gloves"
   "return the gloves to bryn"
   "where are bryns gloves"
   "what is on the card"
   "draw the pointing arrow with pavel"
   "what is on the card"
   "show the pointing arrow to nell"))

(setv walkthroughs
 {"wave-end" (+ common wave-route)
  "quiet-end" (+ common quiet-route)})

(setv optional-prefix
 #("hear the wave story from nell"
   "notice the wool of gloves"
   "hear the first wish from nell"
   "hear what stopped pavel"
   "hear the first view from pavel"
   "invite a return surprise from pavel"
   "hear about the return from pavel"
   "test a low wave with nell"
   "what is the ribbon for"
   "set a ready signal with nell"
   "what is the ribbon for"
   "settle the glove question with bryn"
   "hear about the wool from bryn"
   "where is the card"
   "prepare the card with pavel"
   "where is the card"
   "what is on the card"
   "mark a dot with pavel"
   "what is on the card"))

(setv optional-walkthroughs
 {"wave-end" (+ optional-prefix wave-route)
  "quiet-end" (+ optional-prefix quiet-route)})
