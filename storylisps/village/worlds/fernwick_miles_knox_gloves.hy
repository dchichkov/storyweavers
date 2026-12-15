"A paper hand gives Beth an idea on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "miles-knox-gloves")
      miles (v.fact "miles-knox")
      beth (v.fact "beth-knox")
      ewan (v.fact "ewan-knox")
      home (v.fact "fernwick-27-bracken-hill")
      hill (v.fact "bracken-hill")
      road (v.fact "fern-road")
      tray "knox-return-tray"
      easel "knox-return-easel"
      box "knox-return-box"
      lid "knox-return-lid"
      hand "knox-return-paper-hand")

(assert (= (gloves.one "owner") miles.id))
(assert (and (= (gloves.attribute "base") "wool")
             (gloves.allowed? "shift" miles.id)
             (gloves.allowed? "lend" miles.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (in road.id (hill.targets "joins"))
             (= (hill.attribute "access") "open")))
(assert (and (= (get beth.fields "pronouns") "she")
             (= (get ewan.fields "pronouns") "he")
             (= (get miles.fields "pronouns") "he")
             (in ewan.id (beth.targets "child"))
             (in ewan.id (miles.targets "child"))))

(setv entry-room hill.id
      anchor-facts #("miles-knox-gloves" "miles-knox" "beth-knox"
                     "ewan-knox" "fernwick-27-bracken-hill"
                     "bracken-hill" "fern-road"))

(defn gloves-place [w]
  (if (and (= (.get w.positions gloves.id) box)
           (= (.get w.positions lid) box))
    "Miles's gloves are in the box under its lid. You can't see them now."
    (at-item w gloves.id)))

(defn hand-place [w]
  (at-item w hand))

(defn beth-saw [w]
  (if (.get w.story "call-beth")
    "Beth saw a hand wave to call her over and thought a person wanted her. Ewan says he meant the paper hand for Miles."
    "Beth has just seen a hand wave to call her over. She thinks a person wants her."))

(defn beth-plan [w]
  (cond
    (.get w.story "picture-end")
    "Beth's moving paper hand brought Ewan back to the easel. He found Miles's gloves there."
    (.get w.story "voice-end")
    "Beth's question sent Ewan looking for a clock. The gloves were in the box instead."
    (.get w.story "picture-choice")
    "Beth and you chose a moving picture. Ewan hasn't been shown it yet."
    (.get w.story "voice-choice")
    "Beth and you chose a question with a hidden answer. Ewan hasn't been shown it yet."
    (.get w.story "make-plan")
    "Beth has two ideas: a moving hand at the easel, or a question and a closed box. You haven't chosen one."
    (.get w.story "send-ewan")
    "Beth wants to give Ewan a little surprise of his own. She hasn't settled on a way yet."
    True
    "Beth hasn't made a return trick yet."))

(defn box-state [w]
  (cond
    (and (= (.get w.positions gloves.id) box)
         (= (.get w.positions lid) box))
    "The lid is on the box. You saw Miles put his gloves inside, but they aren't visible now."
    (= (.get w.positions gloves.id) box)
    "The box is open, with Miles's gloves inside."
    (= (.get w.positions lid) box)
    "The lid is on the box."
    True
    "The box is open and empty."))

(defn ewan-place [w]
  (at-item w ewan.id))

(defn ewan-surprise [w]
  (cond
    (.get w.story "picture-end")
    "Ewan first took the moving hand for Miles's. He then found the gloves at the easel."
    (.get w.story "picture-call")
    "Ewan has come back and seen the moving hand. He thinks Miles is waving from behind the easel."
    (.get w.story "voice-end")
    "Ewan answered that a clock has hands and a face. He has now seen the gloves in the box."
    (.get w.story "voice-call")
    "Ewan has answered Beth's question, but the box is still closed."
    True
    "Ewan hasn't seen Beth's return trick."))

(setv story-type
  (connected-story
    "Beth's Hand at the Corner"
    hill.id
    "A hand waves from beside a little easel on Bracken Hill, as if calling someone over. Beth calls, ‘I'm coming!’ Then Ewan dips down, and the hand goes with him. It is paper. He was trying to catch Miles, not Beth. Miles, who brought his cream wool gloves out from home, tries not to laugh. Beth looks at the corner, then at you. ‘Well,’ she says, ‘I could have a turn.’"
    "Help Beth make Ewan a return surprise, with a moving picture or a spoken question."
    {"picture-end" #("paper-hand-surprise"
                     "Ewan has the paper hand. Miles's gloves remain on the easel.")
     "voice-end" #("box-answer-surprise"
                   "The box is open, and Miles's gloves are inside it.")}
    #(
      (Beat "call-beth" "call-beth" beth.id
        "‘Beth, wait!’ you call. She stops short of the corner, then sees Ewan's face above the easel. ‘I thought someone needed me,’ she says. Ewan's fingers close around his paper hand. Miles makes a small sound into his sleeve. Beth looks from him to Ewan and starts to smile. ‘Oh, that was a very good hand. It got the wrong person.’"
        "Beth discovered that the hand waving someone over was Ewan's paper trick."
        :pattern "call ?thing back")

      (Beat "hear-ewan" "hear-ewan" ewan.id
        "Ewan lays the paper hand flat on the low tray, where you can see its long fingers. ‘I wanted Dad to think somebody was waving at him,’ he says. ‘Sorry, Beth. I didn't see you come along.’ Beth turns the hand over with one finger. ‘You got me instead. Don't tell me how to do it; I want to make you jump next.’"
        "Ewan explained his intended trick and laid the paper hand on the tray."
        :after #("call-beth")
        :reveal #(#(hand tray))
        :pattern "hear ?thing explain")

      (Beat "tilt-hand" "tilt-hand" tray
        "You lift the paper hand from the tray and lean it against the easel. From a little way off, the fingers stand above the edge. You tilt the easel, and they bob once. ‘That's what I saw,’ Beth says, putting her hand to her chest. Ewan tries to keep a straight face, then lets out a laugh. Miles says, ‘I might have waved back.’"
        "The visitor leaned the paper hand on the easel and tested its movement."
        :after #("hear-ewan")
        :reveal #(#(hand easel))
        :pattern "tilt the hand from ?thing")

      (Beat "send-ewan" "send-ewan" beth.id
        "Beth points toward Fern Road. ‘Ewan, will you wait round the corner while we think? Don't go far. I'll call you back.’ He walks to the adjoining road, looking over his shoulder until Beth waves him on. Miles watches him go. ‘He'll know something is coming,’ he says softly. ‘Yes,’ Beth replies, ‘but he doesn't know what.’"
        "Beth sent Ewan to wait on the adjoining public road."
        :after #("tilt-hand")
        :reveal #(#(ewan.id road.id))
        :pattern "send ewan away with ?thing")

      (Beat "ask-gloves" "ask-gloves" miles.id
        "Miles holds up his cream gloves. The gray trim catches the soft light. ‘I brought these out to keep my hands warm,’ he says. ‘You can use them for the surprise, if I do the moving. I'd like them back afterward.’ Beth rubs a thumb along one plain wool face. ‘A pair of hands that doesn't have to belong to the person you expect.’"
        "Miles agreed to move his gloves for the surprise and wants them back afterward."
        :after #("send-ewan")
        :pattern "ask ?thing about using the gloves")

      (Beat "flatten-hand" "flatten-hand" easel
        "You lift the paper hand off the easel and lay it flat on the tray again. It makes a dry little sound against the wood. Beth watches the fingers settle. ‘Now we can start without that hand giving everything away,’ she says. Miles keeps his gloves together in his own hand. The easel stands empty, and the small box beside it is open."
        "The visitor returned the paper hand to the tray."
        :after #("ask-gloves")
        :reveal #(#(hand tray))
        :pattern "flatten the hand at ?thing")

      (Beat "make-plan" "make-plan" beth.id
        "Beth lowers her voice. ‘We could make him think Miles is waving from the easel. That needs a picture to move at just the right time.’ She taps the open box. ‘Or I could ask him a question about hands and a face, and let him find a different answer in here.’ Miles smiles. ‘I'll help with either. Which one do you want to make?’"
        "Beth offered a moving picture or a spoken question with a hidden answer."
        :after #("flatten-hand")
        :pattern "plan the return with ?thing")

      (Beat "picture-choice" "picture-choice" beth.id
        "‘The moving picture,’ you say. Beth nods toward the easel. ‘He saw me fall for a hand. Let's see whose hand he thinks he sees.’ She asks Miles to wait with his gloves until the paper is ready. Nothing has moved yet. From the next road comes the sound of Ewan's steps; he is keeping his word and staying close."
        "Beth and the visitor chose the moving-picture trick."
        :after #("make-plan")
        :group "return-choice"
        :pattern "choose the moving picture with ?thing")

      (Beat "picture-paper" "picture-paper" tray
        "You pick up the paper hand and set it against the easel again, fingers high. This time you leave enough of the flat edge showing for Beth to catch it between her fingers. She gives it a small tilt. The hand rises and dips as if calling to someone. ‘Not too much,’ Miles says. ‘A little wave will do.’"
        "The visitor set the paper hand on the easel for Beth to move."
        :after #("picture-choice")
        :reveal #(#(hand easel))
        :pattern "set the paper hand from ?thing")

      (Beat "picture-gloves" "picture-gloves" miles.id
        "At your request, Miles lays his gloves on the easel beside the paper hand. Their cream wool stands out against the wood, and the gray trim shows at the edge. Beth finds she can move the paper without pushing the gloves off. ‘Let him see the wave first,’ she says, ‘then he can come close enough to see whose hands these are.’"
        "Miles placed his gloves on the easel beside the paper hand."
        :after #("picture-paper")
        :reveal #(#(gloves.id easel))
        :pattern "ask ?thing to set the gloves by the hand")

      (Beat "picture-call" "picture-call" beth.id
        "Beth calls Ewan back. As he comes from Fern Road, she tips the paper hand above the easel and keeps herself low. ‘Dad?’ Ewan calls. ‘I can see you waving!’ Miles is beside you, not behind the easel, but Ewan is watching the hand. Beth lets it dip out of sight. Ewan comes closer and smiles at what he thinks he has caught."
        "Ewan returned and thought the moving paper hand was a wave from Miles."
        :after #("picture-gloves")
        :reveal #(#(ewan.id hill.id))
        :pattern "call ewan for the picture with ?thing")

      (Beat "picture-end" "picture-end" ewan.id
        "You step aside. Ewan sees Miles beside you, then looks at the easel. ‘Those are your gloves! I thought your hand was behind there.’ Beth lifts the paper hand and gives it to him. He turns it over and laughs. ‘You got the right person this time.’ The cream gloves stay on the easel, where Miles can collect them when he is ready."
        "Ewan received the paper hand; Miles's gloves remained on the easel."
        :after #("picture-call")
        :reveal #(#(hand ewan.id))
        :pattern "show the picture surprise to ?thing")

      (Beat "voice-choice" "voice-choice" beth.id
        "‘The question,’ you say. Beth touches the rim of the box. ‘Good. He likes an answer that comes quickly. We'll see if he stops at the first one.’ Miles listens while she tries a few words under her breath. The paper hand is still on the tray and the box is still empty. Nothing has been hidden yet."
        "Beth and the visitor chose the spoken-question trick."
        :after #("make-plan")
        :group "return-choice"
        :pattern "choose the spoken question with ?thing")

      (Beat "voice-paper" "voice-paper" beth.id
        "You lift the paper hand from the tray and pass it to Beth. She folds it loosely and holds it at her side. ‘No paper fingers to give him a hint,’ she says. Miles tries the question aloud, very softly: ‘What has hands and a face?’ Beth shakes her head. ‘Give him a little more. Ask what can't wave by itself.’"
        "The visitor passed the paper hand to Beth for the spoken trick."
        :after #("voice-choice")
        :reveal #(#(hand beth.id))
        :pattern "pass the paper hand to ?thing")

      (Beat "voice-box" "voice-box" miles.id
        "Miles puts his gloves in the small box, then sets the lid over them. The wool makes almost no sound. You can no longer see the gloves. Beth tests her question once more, leaving a little pause before the last word. Miles guesses a clock. ‘That's the answer he'll give,’ she says. ‘And then we'll let him see what else I was thinking of.’"
        "Miles placed his gloves in the box and covered them with the lid."
        :after #("voice-paper")
        :reveal #(#(gloves.id box) #(lid box))
        :pattern "ask ?thing to close the gloves in the box")

      (Beat "voice-call" "voice-call" beth.id
        "Beth calls Ewan back from Fern Road. When he reaches you, she asks, ‘What has hands and a face, but can't wave by itself?’ He answers at once: ‘A clock.’ Beth nods. ‘That's a good answer. I was thinking of something in this box, though.’ Ewan looks at the lid. ‘A clock in there? It isn't making any sound.’"
        "Ewan returned and answered Beth's question with a clock."
        :after #("voice-box")
        :reveal #(#(ewan.id hill.id))
        :pattern "call ewan for the question with ?thing")

      (Beat "voice-end" "voice-end" lid
        "You lift the lid onto the tray. Ewan peers into the box at Miles's gloves. ‘Those aren't a clock!’ ‘No,’ Beth says. ‘But they have hands and plain faces, and they can't wave by themselves.’ Ewan laughs and points at the wool. ‘That's a very odd answer.’ Miles bends forward in a bow. His gloves remain visible inside the open box."
        "The visitor uncovered the box, revealing Miles's gloves to Ewan."
        :after #("voice-call")
        :reveal #(#(lid tray))
        :pattern "lift the answer from ?thing")

      (Beat "beth-memory" "beth-memory" beth.id
        "‘It was the quick little movement that did it,’ Beth says. ‘I saw fingers at the corner, and I was already answering before I looked for a face.’ She holds up her own hand and gives one short wave. ‘Ewan didn't have to say a word. I supplied the person all by myself.’ She smiles at the memory, still a little surprised."
        "Beth described what made her mistake plausible."
        :after #("hear-ewan")
        :pattern "ask ?thing what caught her eye")

      (Beat "ewan-memory" "ewan-memory" ewan.id
        "Ewan pushes his glasses up. ‘I thought Dad would come round that way first. I made the fingers long so he'd see them above the easel.’ He spreads his own hand, then curls it again. ‘Beth answered before I could call to him. I didn't plan that part, but the look on her face was hard to miss.’ He sounds pleased and a little sorry."
        "Ewan described his original plan and what happened instead."
        :after #("send-ewan")
        :pattern "ask ?thing about the first wave")

      (Beat "miles-wool" "miles-wool" miles.id
        "‘The wool looks less warm than it is,’ Miles says. ‘The gloves are light, so I can keep them together in a pocket when I don't need them.’ He rubs his bare hands once. ‘I brought them from the hook at home. I don't mind them helping with a joke, but I do want the pair back when we're done.’"
        "Miles described his gloves and his wish to have them back."
        :after #("ask-gloves")
        :pattern "ask ?thing about the wool")

      (Beat "beth-ideas" "beth-ideas" beth.id
        "Beth looks between the easel and the box. ‘A picture lets him decide who is waving before he gets a good look. A question lets him hear one answer and find another.’ She taps her chin. ‘I'd like him to laugh, not be worried that someone really needs help, the way I did for a moment.’ Miles says, ‘Then let him find the answer quickly.’"
        "Beth explained the different kinds of skill in her two ideas."
        :after #("make-plan")
        :pattern "ask ?thing how the ideas differ")
    )
    :rooms [hill.id road.id home.id]
    :closed [home.id]
    :cast {miles.id hill.id beth.id hill.id ewan.id hill.id}
    :props {gloves.id miles.id
            tray hill.id
            easel hill.id
            box hill.id
            lid tray
            hand ewan.id}
    :local {tray (Entity "feature" "low tray" #("tray")
                   "A low wooden tray beside the little easel.")
            easel (Entity "feature" "little easel" #("easel")
                    "A little easel that can support a sheet of paper.")
            box (Entity "feature" "small box" #("box")
                  "A small box with room for a light pair of gloves.")
            lid (Entity "feature" "box lid" #("lid")
                  "A lid that fits the small box.")
            hand (Entity "feature" "paper hand" #("hand")
                   "A paper hand with long fingers.")}
    :fixtures [gloves.id tray easel box lid hand]
    :open-holders {tray "on" easel "on" box "in"}
    :holder-covers {box lid}
    :aliases {miles.id #("miles")
              beth.id #("beth")
              ewan.id #("ewan")
              gloves.id #("gloves")}
    :answers {"where are the gloves" gloves-place
              "where is the paper hand" hand-place
              "what did beth see" beth-saw
              "what is beth planning" beth-plan
              "what is in the box" box-state
              "where is ewan" ewan-place
              "what has ewan seen" ewan-surprise}
    :village v))

(setv places #("where are the gloves" "where is the paper hand")
      common
      (+ #("call beth back") places
         #("hear ewan explain") places
         #("tilt the hand from tray") places
         #("send ewan away with beth") places
         #("ask miles about using the gloves"
           "flatten the hand at easel") places
         #("plan the return with beth"))
      picture-route
      (+ #("choose the moving picture with beth") places
         #("set the paper hand from tray") places
         #("ask miles to set the gloves by the hand") places
         #("call ewan for the picture with beth") places
         #("show the picture surprise to ewan"))
      voice-route
      (+ #("choose the spoken question with beth") places
         #("pass the paper hand to beth") places
         #("ask miles to close the gloves in the box") places
         #("call ewan for the question with beth") places
         #("lift the answer from lid")))

(setv walkthroughs
  {"picture-end" (+ common picture-route)
   "voice-end" (+ common voice-route)})

(setv optional-common
  (+ #("call beth back") places
     #("hear ewan explain"
       "ask beth what caught her eye"
       "tilt the hand from tray") places
     #("send ewan away with beth"
       "go to fern road"
       "ask ewan about the first wave"
       "go to bracken hill"
       "ask miles about using the gloves"
       "ask miles about the wool"
       "flatten the hand at easel") places
     #("plan the return with beth"
       "ask beth how the ideas differ")))

(setv optional-walkthroughs
  {"picture-end" (+ optional-common picture-route)
   "voice-end" (+ optional-common voice-route)})
