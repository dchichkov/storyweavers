"Tom's paper lead comes back in two unexpected shapes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "fernwick-dice-lead")
      mara (v.fact "mara-gill")
      tom (v.fact "tom-gill")
      dice (v.fact "fernwick-dice")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      road (v.fact "bracken-hill")
      patch "dice-trick-patch"
      board "dice-trick-board"
      tin "dice-trick-tin"
      strip "dice-trick-strip")

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.attribute "hue") "green")
             (lead.allowed? "shift" mara.id)))
(assert (and (= (lead.one "owner") mara.id)
             (= (lead.one "used-with") dice.id)
             (= (dice.one "owner") mara.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get dice.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("fernwick-dice-lead" "mara-gill" "tom-gill"
                     "fernwick-dice" "fernwick-25-school-brae"
                     "school-brae" "bracken-hill"))

(defn lead-place [w]
  (at-item w lead.id))

(defn strip-place [w]
  (at-item w strip))

(defn mara-thought [w]
  (cond
    (in "mara-saw" w.story)
    "Mara says she thought the green paper on the ground was Dice's lead. When she checked, the real lead was still in her hand and attached to Dice."
    (in "point-strip" w.story)
    "Mara has noticed the green strip, but she hasn't yet told you what she thought she saw."
    True
    "Mara called out that Dice had lost its lead. She hasn't yet explained what made her think so."))

(defn tom-intent [w]
  (cond
    (in "tom-intent" w.story)
    "Tom meant the paper lead to fool the visitor, not Mara. He knows now that she saw it first."
    True
    "Tom hasn't yet explained why he left the green paper there."))

(defn return-plan [w]
  (cond
    (in "tin-end" w.story)
    "Mara's paper spring gave Tom a surprise from the tin. He knows what it is now."
    (in "fold-end" w.story)
    "Mara's paper dog gave Tom a surprise from the board. He knows what it is now."
    (in "spring-tom" w.story)
    "Tom has seen the paper spring rise from the tin."
    (in "show-dog" w.story)
    "Tom has seen the paper dog on the board."
    (in "choose-tin" w.story)
    "Mara chose a paper spring in the tin. Tom knows a return trick is coming, but not its shape."
    (in "choose-fold" w.story)
    "Mara chose a folded paper dog on the board. Tom knows a return trick is coming, but not its shape."
    (in "tom-agrees" w.story)
    "Tom is willing to be surprised. Mara hasn't settled on a shape yet."
    (in "return-idea" w.story)
    "Mara wants to make Tom a return trick and has two ideas for the paper."
    True
    "Mara hasn't offered a return trick yet."))

(defn strip-shape [w]
  (cond
    (in "spring-tom" w.story)
    "The paper has snapped open in the tin."
    (in "roll-paper" w.story)
    "The paper is rolled into a spring."
    (in "fold-paper" w.story)
    "The paper is folded into a small dog with two ears."
    True
    "The green paper is a long, flat strip with a gray edge."))

(setv story-type
 (connected-story
  "Dice and the Paper That Barked"
  street.id
  "‘Dice has lost its lead!’ Mara calls. A green strip lies on the paving beside the little dog, and Tom's quick smile has suddenly gone. Then Dice turns, and Mara feels a familiar pull in her hand. The real lead is still attached. Tom looks at the paper, then at Mara. ‘Oh,’ he says. ‘That was for the visitor.’"
  "Help Mara and Tom turn the mistaken paper lead into a return trick."
  {"fold-end" #("paper-dog" "The folded paper dog stays on the board, where Tom can see it.")
   "tin-end" #("paper-spring" "The opened paper spring stays in the tin, where Tom can see it.")}
  #(
    (Beat "point-strip" "point-strip" mara.id
     "You point out the green strip beside Dice. Mara follows your finger and lets out a breath. ‘That gave me a turn. I thought the other end had come away.’ Dice stands by her boot, its long tail moving slowly. Tom presses his lips together. The strip lies across a clear patch of paving, just where a foot might land."
     "Mara noticed the strip and the visitor saw her surprise."
     :pattern "point out the strip to ?thing")

    (Beat "slide-strip" "slide-strip" mara.id
     "You slide the strip off the paving and onto Tom's little board. It is paper, not a strap; its gray edge bends under your finger. The board gives it a flat place in the light. ‘There,’ Mara says. ‘Now I can see what caught my eye.’ Tom watches the paper move and looks rather less pleased with his bright idea."
     "The visitor moved the paper from the patch to the board."
     :after #("point-strip") :reveal #(#(strip board))
     :pattern "slide the strip with ?thing")

    (Beat "mara-saw" "mara-saw" mara.id
     "‘I saw green beside Dice and thought its lead was on the ground,’ Mara says. She lifts the end she is holding just enough to show you. The real lead is green too, but it is nylon, not paper. Dice is still attached. ‘I looked at the paper before I looked at my hand. That's how you caught me, Tom.’"
     "Mara explained why she thought the paper was the lead."
     :after #("slide-strip")
     :pattern "ask ?thing what she saw")

    (Beat "tom-intent" "tom-intent" tom.id
     "Tom rubs a gray mark from his finger. ‘I made it for you,’ he tells you. ‘I thought you'd see it and ask why there were two leads.’ He had left the strip on the paving before Mara came along. He meant to enjoy your face, not make her think Dice had come loose. ‘Sorry, Mara. I didn't think you'd see it first.’"
     "Tom explained his intended trick and said sorry."
     :after #("mara-saw")
     :pattern "ask ?thing who the trick was for")

    (Beat "lead-check" "lead-check" mara.id
     "Mara gives Dice a little room and keeps the lead in her own hand. ‘I brought this out for our walk,’ she says. ‘It belongs to me, and I haven't lent it.’ Dice noses near her boot, then looks up at her. Mara smiles at Tom. ‘Your paper had the color right. It was the pull in my hand that gave it away.’"
     "Mara confirmed that she holds Dice's real lead."
     :after #("tom-intent")
     :pattern "ask ?thing about the real lead")

    (Beat "return-idea" "return-idea" mara.id
     "Mara tilts her head at the board. ‘May I have a return trick, Tom? I won't pretend Dice is loose.’ She points to the paper and then to the little open tin beside it. ‘We could fold a dog for the board, or roll a spring for the tin. You can help me make either one while Tom looks the other way.’"
     "Mara proposed two ways to play a trick in return using Tom's paper."
     :after #("lead-check")
     :pattern "invite ?thing to design a return trick")

    (Beat "tom-agrees" "tom-agrees" tom.id
     "Tom considers the tin and the board. ‘All right. I know you're going to do something, but don't tell me which.’ He turns toward Bracken Hill and covers his eyes with one hand, leaving the other free at his side. ‘Tell me when to look.’ Mara's bright smile returns. She waits for you to help her choose a shape."
     "Tom agreed to a surprise without knowing which shape Mara will make."
     :after #("return-idea")
     :pattern "ask ?thing to play along")

    (Beat "choose-fold" "choose-fold" mara.id
     "Mara points to the board and makes two small ears with her fingers. ‘A paper dog. When Tom turns, we'll let him think for a moment that it's just his strip again.’ She lowers her hands and glances at him; he is still facing away. The paper remains flat on the board. You haven't folded or moved it yet."
     "Mara chose a folded dog; the paper is still flat on the board."
     :after #("tom-agrees") :group "return-choice"
     :pattern "choose the paper dog with ?thing")

    (Beat "fold-paper" "fold-paper" mara.id
     "You lift the strip from the board and fold it while Mara quietly points out where the ears should go. One end makes a nose; the gray edge becomes a pair of feet. It is a very narrow dog, but it stands for a moment in your palm. You keep the folded paper in your pack while Mara makes room on the board."
     "The visitor folded the paper dog and carries it."
     :after #("choose-fold") :reveal #(#(strip "pack"))
     :pattern "fold the paper dog with ?thing")

    (Beat "place-dog" "place-dog" mara.id
     "You take the folded dog from your pack and set it on the board, facing Tom. Its ears stand up, though one is rather longer than the other. Mara looks from it to Dice and holds back a laugh. Dice is busy sniffing by her boot. ‘That's the face,’ she whispers. ‘Now let's see if Tom notices the ears.’"
     "The visitor placed the folded paper dog on the board."
     :after #("fold-paper") :carry #(strip) :reveal #(#(strip board))
     :pattern "set the paper dog beside ?thing")

    (Beat "show-dog" "show-dog" tom.id
     "‘You can look now,’ you tell Tom. He turns and sees the green paper on the board. ‘You haven't done any—’ He stops. The little dog is facing him, one ear high and the other bent. Tom crouches for a closer look, then laughs into his hand. Mara doesn't touch the paper; the dog stays where you set it."
     "Tom saw the folded dog and gave a laugh."
     :after #("place-dog")
     :pattern "show the board to ?thing")

    (Beat "fold-end" "fold-end" tom.id
     "Tom puts his face close to the board without touching the dog. ‘It looks as if it's waiting for me to apologize again.’ Mara laughs, and Dice turns its head at the sound. Tom straightens and gives the paper dog a small nod. ‘I already said sorry,’ he tells it. ‘You don't have to look quite so pleased.’"
     "Tom answered Mara's paper dog."
     :after #("show-dog")
     :pattern "finish the dog trick with ?thing")

    (Beat "choose-tin" "choose-tin" mara.id
     "Mara points to the open tin. ‘A spring. We'll let Tom see a little green inside, and when he comes close, it can open up at him.’ She makes a small circle with her free hand. Tom is still facing away. The strip remains flat on the board; you haven't rolled it or put it in the tin yet."
     "Mara chose a paper spring; the paper is still flat on the board."
     :after #("tom-agrees") :group "return-choice"
     :pattern "choose the paper spring with ?thing")

    (Beat "roll-paper" "roll-paper" mara.id
     "You lift the strip from the board and wind it round your finger. Mara shows you how to leave one end loose, so the paper wants to open again. It makes a soft, dry sound as you let it go. You keep the little roll in your pack for a moment while Mara turns the tin toward Tom's side of the board."
     "The visitor rolled the paper into a spring and carries it."
     :after #("choose-tin") :reveal #(#(strip "pack"))
     :pattern "roll the paper spring with ?thing")

    (Beat "place-spring" "place-spring" mara.id
     "You take the rolled strip from your pack and set it inside the open tin. A green edge peeps above the rim. Mara steadies the tin with one finger while you leave the loose end ready to open. ‘Don't tell him to put his face right in,’ she whispers. ‘He'll see enough from beside it.’ The roll stays in the tin."
     "The visitor placed the rolled paper inside the tin."
     :after #("roll-paper") :carry #(strip) :reveal #(#(strip tin))
     :pattern "set the spring beside ?thing")

    (Beat "spring-tom" "spring-tom" tom.id
     "You ask Tom to turn and look into the tin from beside the board. He sees the green edge and leans a little closer. Mara taps the tin, and the loose paper pops open with a dry little snap. It stays inside, but Tom jumps back a step. Then he laughs. ‘I thought you'd put the lead in there!’"
     "The paper spring opened in the tin and surprised Tom."
     :after #("place-spring")
     :pattern "show the tin to ?thing")

    (Beat "tin-end" "tin-end" tom.id
     "Tom peers at the open paper from a comfortable distance. Mara lifts her hand from the tin, and Dice watches the movement before turning back to her boot. ‘I knew a trick was coming,’ Tom says, still with a smile. He studies the spring for another moment. ‘I didn't know the tin was going to have something to say.’"
     "Tom answered Mara's paper spring."
     :after #("spring-tom")
     :pattern "finish the spring trick with ?thing")

    (Beat "paper-story" "paper-story" tom.id
     "Tom says he made the gray edge with chalk, rubbing it along the paper until his fingers went gray too. ‘I thought that would make it look more like the lead from a little way off.’ He holds up a fingertip to show you the last pale mark. ‘Close up, it doesn't fool anyone. That was the part I liked.’"
     "Tom described how he made the paper's gray edge."
     :after #("tom-intent")
     :pattern "ask ?thing how he made the edge")

    (Beat "mara-voice" "mara-voice" mara.id
     "‘I was loud, wasn't I?’ Mara asks. She gives a little laugh at herself. ‘I only saw the green for a moment. Next time I'll look at the hand I'm holding out before I announce it to the street.’ Her voice drops to a whisper. ‘Though I can't promise the street won't hear me laugh instead.’"
     "Mara made light of her own loud surprise."
     :after #("mara-saw")
     :pattern "ask ?thing about her shout")

    (Beat "dice-watch" "dice-watch" mara.id
     "Dice lifts its nose toward Mara's hand. She lets it sniff her fingers, then waits as it looks along the pavement. ‘It knows this lead,’ she says. ‘I brought it because we're going for a walk, not because Tom's paper asked for one.’ Her bright voice grows softer for the dog, and its tail gives one slow sweep beside her boot."
     "Mara spent a quiet moment with Dice."
     :after #("lead-check")
     :pattern "watch dice with ?thing")

    (Beat "tom-listens" "tom-listens" tom.id
     "Tom listens to a step on the road, then grins. ‘I thought I could tell who was coming without looking. I was wrong about that too.’ He taps his ear. ‘A return trick is better if I don't know the shape, though. You can tell me when to look; I'll try not to guess everything out loud before then.’"
     "Tom made a joke about guessing and listening."
     :after #("tom-agrees")
     :pattern "listen for footsteps with ?thing")

    (Beat "mara-shapes" "mara-shapes" mara.id
     "Mara holds her free hand flat, then curls her fingers into a loose circle. ‘Paper can be a line or a spring, and a pair of folds can make ears. It's a good thing Tom didn't draw a face on his lead. I'd have looked twice at that.’ Dice watches her moving fingers. She lets her hand rest again beside the real lead."
     "Mara considered the shapes a strip of paper can make."
     :after #("return-idea")
     :pattern "talk about paper shapes with ?thing")
   )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {mara.id street.id tom.id street.id dice.id street.id}
  :props {lead.id mara.id
          patch street.id board street.id tin board strip patch}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                       "A clear patch of paving beside the public path.")
          board (Entity "feature" "the small board" #("board")
                       "Tom's small, flat board has room for a strip of paper and a tin.")
          tin (Entity "feature" "the open tin" #("tin")
                     "A little open tin stands on the board.")
          strip (Entity "item" "the paper strip" #("strip" "paper")
                       "Green paper with a gray edge.")}
  :details {dice.id "Dice is a small dog with a short tan and black coat and a long tail."
            lead.id "Dice's lead is a small, green nylon strap with gray trim."}
  :aliases {mara.id #("mara") tom.id #("tom") dice.id #("dice")
            lead.id #("lead" "dice lead")}
  :fixtures [lead.id dice.id patch board tin strip]
  :open-holders {patch "on" board "on" tin "in"}
  :answers {"where is dices lead" lead-place
            "where is the paper strip" strip-place
            "what did mara think" mara-thought
            "what did tom intend" tom-intent
            "what is the return trick" return-plan
            "what shape is the paper" strip-shape}
  :village v))

(setv common
 #("point out the strip to mara"
   "where is the paper strip"
   "slide the strip with mara"
   "where is the paper strip"
   "ask mara what she saw"
   "ask tom who the trick was for"
   "ask mara about the real lead"
   "invite mara to design a return trick"
   "ask tom to play along"))

(setv dog-route
 #("choose the paper dog with mara"
   "where is the paper strip"
   "fold the paper dog with mara"
   "where is the paper strip"
   "set the paper dog beside mara"
   "where is the paper strip"
   "show the board to tom"
   "finish the dog trick with tom"))

(setv spring-route
 #("choose the paper spring with mara"
   "where is the paper strip"
   "roll the paper spring with mara"
   "where is the paper strip"
   "set the spring beside mara"
   "where is the paper strip"
   "show the tin to tom"
   "finish the spring trick with tom"))

(setv walkthroughs
 {"fold-end" (+ common dog-route)
  "tin-end" (+ common spring-route)})

(setv optional-walkthroughs
 {"fold-end"
  (+ common
     #("ask tom how he made the edge"
       "ask mara about her shout"
       "watch dice with mara"
       "listen for footsteps with tom"
       "talk about paper shapes with mara"
       "go to bracken hill"
       "go to school brae")
     dog-route)
  "tin-end"
  (+ common
     #("what did mara think"
       "what did tom intend"
       "where is dices lead"
       "what is the return trick"
       "ask tom how he made the edge"
       "watch dice with mara"
       "talk about paper shapes with mara")
     spring-route)})
