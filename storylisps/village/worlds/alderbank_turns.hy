"A turn-taking game on Brook Turn."
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shed (village.fact "brook-cycle-shed")
      street (village.one shed.id "street") jules (village.fact "jules-penn")
      rafi (village.fact "rafi-penn") nora (village.fact "nora-vale")
      kit (village.fact "kit-vale") stand (village.fact "brook-cycle-shed-air-stand")
      marker (village.fact "brook-cycle-shed-air-stand-location-marker")
      chalk "turn-game-chalk" line "turn-game-line" card "turn-game-card")
(assert (shed.allowed? "manage" jules.id))
(assert (in jules.id (rafi.targets "parent")))
(assert (in nora.id (kit.targets "parent")))
(assert (= (get stand.fields "access") "staff"))
(assert (= (marker.one "owner") shed.id))
(setv anchor-facts #("brook-cycle-shed" "brook-cycle-shed-air-stand" "brook-cycle-shed-air-stand-location-marker" "jules-penn" "rafi-penn" "nora-vale" "kit-vale"))
(setv entry-room street.id)
(defn game-answer [w]
 (cond (in "pairs-finished" w.story) "Kit and Rafi play together, taking turns calling the next mark. Nora keeps the count."
       (in "solo-finished" w.story) "Kit plays the quiet round alone first. Rafi waits for his own turn and keeps Kit's place on the card."
       (in "heard-choice" w.story) "The children can play together with shared calls, or take separate quiet rounds."
       True "The children are still finding a game that fits the space."))
(defn space-answer [w]
 (if (in "space-checked" w.story) "The line is on Brook Turn, clear of the shed door. The air stand is inside and for staff." "The play space has not yet been checked."))
(defn turn-answer [w]
 (if (in "traced-return" w.story) "Kit drew a chalk arrow at the far end. It points away from the shed door, so the next player can see where to wait."
  "There is no arrow. Look at the space beyond the last mark to plan a place to turn."))
(setv story-type
 (connected-story "The Turn We Share" street.id
  "Outside Brook Cycle Shed, Rafi has a piece of chalk and a game with four marks. Kit wants to play too, but he is unsure when to move. Jules is working at the shed and Nora has a few minutes to watch. The door must stay clear for people bringing cycles in."
  "Try the game, hear what each child needs, and choose how the first round will work."
  {"pairs-finished" #("shared-round" "The children have made a game they can call together.")
   "solo-finished" #("quiet-round" "Kit has had space to try the game at his own pace.")}
  #((Beat "heard-rules" "ask-rules" rafi.id
      "Rafi draws four short marks in the air. ‘One foot at each mark. The caller says when to stop.’ Kit asks, ‘Who is the caller?’ Rafi points to himself, then looks at Kit. ‘That was only how I played it before. We can change it.’ Nora asks them to show her the space first."
      "Rafi described four marks and a caller, and offered to change the rules." :pattern "ask ?thing about the game")
    (Beat "space-checked" "check-space" jules.id
      "Jules steps outside and points to the shed door. ‘People need to bring wheels through here. The air stand is inside for staff, so let's keep the game out on Brook Turn.’ You walk the short line with him and leave a clear gap by the door. Rafi draws four marks in the space you chose."
      "The game is on the street with a clear route to the shed." :after #("heard-rules") :reveal #(#(line street.id) #(chalk street.id)) :pattern "check the space with ?thing")
    (Beat "first-try" "try-line" line
      "Rafi calls ‘go’ and Kit takes two steps before Rafi calls ‘stop’. Kit stops at the second mark, but his next foot is still in the air. Rafi laughs and then sees Kit's face. ‘Sorry. I called too fast.’ Kit says, ‘I didn't know if I could ask you to wait.’ Nora waits for Rafi to answer."
      "The first call came too fast for Kit to know when to move." :after #("space-checked") :pattern "try ?thing")
    (Beat "heard-kit" "ask-kit" kit.id
      "‘I like the marks,’ Kit says. ‘I just need a moment before the next call. If I can see your hand go up, I know a stop is coming.’ Rafi holds up his hand and waits until Kit nods. ‘Like that?’ ‘Yes. Then I can put my foot down.’"
      "Kit asked for a visible hand and time to put his foot down." :after #("first-try") :pattern "ask ?thing what would help")
    (Beat "heard-story" "ask-story" rafi.id
      "Rafi says he made the game while waiting for Jules to finish work. ‘I used to call for myself, and I always knew when I was going to stop.’ Kit says, ‘That sounds easier.’ Rafi nods. ‘I didn't think how different it sounds from the other end.’"
      "Rafi invented the game while waiting for Jules and used to call for himself." :after #("heard-kit") :pattern "ask ?thing how he made the game")
    (Beat "heard-rafi" "ask-rafi" rafi.id
      "Rafi rubs chalk from his thumb. ‘I wanted it to be a surprise. But I don't want Kit to feel stuck.’ Nora asks, ‘What if the surprise is which mark you call, and the hand tells him when to listen?’ Rafi tries a slow raised hand. Kit nods before Rafi says ‘three’."
      "Rafi wants a surprise but agrees that Kit needs a clear signal." :after #("heard-kit") :pattern "ask ?thing what he wants")
    (Beat "signal-tried" "try-signal" kit.id
      "Rafi raises his hand without calling. Kit sees it and puts his foot beside the mark. Rafi waits until Kit nods, then calls ‘four’. Kit takes his time getting there. ‘I knew that call was for me,’ he says. Rafi tries again with his hand lower, and Kit asks him to lift it a little higher. They find a height both can see."
      "The children tested a raised-hand signal and adjusted its height." :after #("heard-rafi") :pattern "practice the signal with ?thing")
    (Beat "count-tried" "try-count" nora.id
      "Nora counts while they practice. At first she says every number aloud, and Kit stops to listen to her instead of Rafi. ‘I can count on my fingers,’ she says. She holds up one finger after each call. Rafi sees four and stops. ‘That leaves our voices free for the game,’ he says."
      "Nora found a quiet way to count the calls on her fingers." :after #("signal-tried") :pattern "practice counting with ?thing")
    (Beat "heard-choice" "plan-round" nora.id
      "Nora says, ‘You could call the marks for each other. Or Kit could try one quiet round while Rafi keeps his place, then Rafi could have a round of his own.’ Kit looks at the four marks. ‘Either is all right if we know before we start.’ Jules sets a cycle safely inside and comes back to watch."
      "The children can share calls or take separate rounds." :after #("count-tried") :pattern "ask ?thing how to start")
    (Beat "asked-jules" "ask-break" jules.id
      "Jules wipes his hands on a cloth. ‘When Rafi made the first version I was fixing a wheel. He called the numbers for himself, and I could hear where he had got to from inside.’ Rafi says, ‘You called the last one through the door.’ Jules smiles. ‘Only after you asked me to.’ He says the children can use the clear part of the street as long as they keep watching the door."
      "Jules remembers being invited to call the last mark of Rafi's first game." :after #("heard-choice") :pattern "ask ?thing about the first game")
    (Beat "asked-nora" "ask-wait" nora.id
      "Nora watches Kit set both feet down. ‘He likes knowing he can stop before he has to answer,’ she says. Kit adds, ‘I like having a turn to surprise someone too.’ Nora asks which matters more today. Kit looks at Rafi and says he would like either, as long as the rules stay the same through the round. Rafi agrees to ask before changing them."
      "Kit would enjoy either round if the rules stay agreed until it ends." :after #("heard-choice") :pattern "ask ?thing about waiting")
    (Beat "checked-marks" "inspect-marks" line
      "The first mark is close enough to the second for one easy step. The third is farther away. You point this out to the children. Rafi offers to redraw it, but Kit tries the longer step and says it is fine if he can stop before it. They leave the marks as they are. Nora makes sure the last mark still leaves a clear space to turn around."
      "The third mark takes a longer step, and Kit chose to keep it." :after #("heard-choice") :pattern "inspect the spacing of ?thing")
    (Beat "asked-count" "ask-count" nora.id
      "Nora holds up two fingers and asks Rafi what they mean. ‘Two calls, or the second mark?’ he asks. She turns her hand toward herself so the players cannot mistake the count for a signal. Kit says he can ask for the total between calls. Nora agrees. ‘It is your game; I am only keeping the count while you play.’"
      "Nora will keep her count turned toward herself so it cannot be mistaken for a signal." :after #("heard-choice") :pattern "ask ?thing about the count")
    (Beat "asked-turn" "ask-turn" kit.id
      "Kit stands at the first mark and looks back at the fourth. ‘I thought finishing meant running back at once,’ he says. Rafi says the old rule did, but points out the clear space Nora found beyond the last mark. ‘You can stop there and turn when you are ready.’ Kit walks to that space and turns slowly. Jules confirms that the shed door still has room."
      "The children found room to stop and turn beyond the last mark." :after #("heard-choice") :pattern "ask ?thing about the last mark")
    (Beat "asked-end" "ask-end" nora.id
      "Nora asks what should happen at the end of a round. Rafi says he usually starts again at once. Kit suggests asking first, because someone might want a rest or a drink. Rafi agrees and offers to put the chalk down between rounds so nobody thinks a new one has already started. Nora watches him set it beside the first mark, away from the line of feet. ‘That gives us a clear end,’ she says. Kit picks it up and gives it back to Rafi, ready for the next round when they choose it."
      "The group agreed to ask before beginning another round." :after #("heard-choice") :pattern "ask ?thing about ending a round")
    (Beat "asked-pause" "ask-pause" rafi.id
      "Rafi asks what should happen if someone needs a pause in the middle. Kit suggests putting a hand flat across the chest. Nora asks whether a player has to explain why. ‘No,’ says Rafi, ‘we can just wait.’ They try it: Kit makes the sign, Rafi stops with one foot beside a mark, and Nora stops counting. When Kit lowers his hand, Rafi checks that he is ready before continuing. Jules watches from the door and says the sign is easy to see from his side too."
      "The players agreed on a visible pause that needs no explanation." :after #("heard-choice") :pattern "ask ?thing about a pause")
    (Beat "pairs-ready" "agree-pairs" rafi.id
      "You suggest shared calls. Rafi raises his hand, waits for Kit's nod, and calls the first mark. Then Kit raises his own hand for Rafi. ‘I get to surprise you too,’ he says. Nora offers to count their calls so neither child has to count while listening."
      "Both children will call; Nora will count." :after #("heard-choice") :group "round" :pattern "agree shared calls with ?thing")
    (Beat "pairs-rehearsed" "rehearse-pairs" kit.id
      "Kit raises his hand and waits. Rafi nods, and Kit calls the second mark. Rafi starts before Kit has lowered his hand, then stops himself. ‘Can I go as soon as you call?’ he asks. ‘Yes,’ says Kit. They agree that the raised hand means a call is coming, not that the player must freeze until the hand goes down. Nora counts the practice call separately from the round."
      "Kit and Rafi agreed when a player may move after a call." :after #("pairs-ready") :pattern "rehearse shared calls with ?thing")
    (Beat "pairs-finished" "play-pairs" line
      "They take four turns. Kit calls the last mark, and Rafi lands beside it instead of on it. ‘Does that count?’ Rafi asks. Kit studies the chalk. ‘It counts as a very good near miss.’ Nora reports two calls each. They agree to draw a fifth mark for the next round, still clear of the door."
      "Each child called twice in the shared round." :after #("pairs-rehearsed") :pattern "play shared calls on ?thing")
    (Beat "solo-ready" "agree-solo" kit.id
      "You suggest separate rounds. Kit chooses to go first. Rafi draws four boxes on a small card and promises to mark the last one Kit reaches, so he can stop without losing his place. ‘I can wait over here,’ Rafi says. Jules shows him where the door needs room."
      "Kit chose the first quiet round; Rafi will keep his place." :after #("heard-choice") :group "round" :reveal #(#(card rafi.id)) :pattern "agree a quiet round with ?thing")
    (Beat "solo-rehearsed" "rehearse-card" rafi.id
      "Rafi points to the first box on the card. ‘I will mark it only after you put both feet down. If you stop between marks, I'll wait.’ Kit tries the first step and settles both feet. Rafi makes a small cross, then holds the card out so Kit can see it. ‘That is where I am,’ Kit says. They leave that practice cross visible but start the real round at the first mark again."
      "Rafi practiced recording a settled step and showing Kit the card." :after #("solo-ready") :pattern "rehearse the card with ?thing")
    (Beat "solo-finished" "play-solo" line
      "Kit walks the marks without a call. He stops at the third, puts both feet down, then steps to the fourth. Rafi marks the fourth box and shows him the card. ‘Your turn now,’ Kit says. Rafi takes his place at the first mark, and Kit holds the card ready to return the favor."
      "Kit completed his quiet round and offered to keep Rafi's place." :after #("solo-rehearsed") :reveal #(#(card kit.id)) :pattern "play the quiet round on ?thing"))
  :rooms [street.id] :cast {jules.id street.id rafi.id street.id nora.id street.id kit.id street.id}
  :props {line None chalk None card None}
  :local {line (Entity "feature" "the four marks" #("marks" "line") "Four chalk marks with room to stop at each one.") chalk (Entity "item" "the chalk" #("chalk") "Rafi's short piece of chalk.") card (Entity "item" "the place card" #("card") "Four boxes for keeping a player's place.")}
  :fixtures [line chalk card] :aliases {jules.id #("jules") rafi.id #("rafi") nora.id #("nora") kit.id #("kit")}
  :answers {"how is the game being played" game-answer "where is the game" space-answer "where is the card" (fn [w] (at-item w card)) "what does kit need" (fn [w] (if (in "heard-kit" w.story) "Kit wants a raised hand and time to put his foot down before the next call." "Kit has not yet explained what would help."))} :village village))
(defclass SharedTurn [story-type]
  (setv import-views {#("alderbank-boat" "boat-bow-sketch") (ItemView "borrowed-bow-sketch"
    (Entity "item" "Kit's boat sketch" #("boat sketch") "Kit drew the sharp bow beside the curved model."))}
    entities (| story-type.entities {"chalk-return-arrow"
      (Entity "feature" "the chalk arrow" #("arrow") "It points out where the next player can wait, away from the shed door.")})
    beats (+ story-type.beats #((Beat "traced-return" "trace-return" kit.id
      "Kit holds up his drawing. ‘I made the front easy to see at the porch. Could I do that here?’ He draws the same point in chalk past the fourth mark and aims it toward the open side. Rafi stands at the tip to check. A wheel can still go by while the next player waits there. Kit gives your drawing back and keeps the new arrow on the ground."
      "Kit used his boat sketch to mark a safe place for the next player to wait."
      :after #("heard-choice") :carry #("borrowed-bow-sketch") :reveal #(#("chalk-return-arrow" "here"))
      :pattern "show the boat sketch to ?thing")))
    answers (| story-type.answers {"where does the next player wait" turn-answer}))

  (defn planned-turn? [self]
    (or (in "checked-marks" self.story) (in "traced-return" self.story)))

  (defn beat-blocker [self beat]
    (or (.beat-blocker (super) beat)
      (when (and (= beat.id "solo-ready") (not (self.planned-turn?)))
        "Check the spacing of the marks or show Kit his boat sketch first.")))

  (defn toward-beat [self id]
    (if (and (= id "solo-ready") (in "heard-choice" self.story) (not (self.planned-turn?)))
      (self.toward-beat (if (self.carried? "borrowed-bow-sketch") "traced-return" "checked-marks"))
      (.toward-beat (super) id))))

(setv story-type SharedTurn)
(setv walkthroughs {"pairs-finished" #("ask rafi about the game" "check the space with jules" "try marks" "ask kit what would help" "ask rafi what he wants" "practice the signal with kit" "practice counting with nora" "ask nora how to start" "ask rafi about a pause" "agree shared calls with rafi" "rehearse shared calls with kit" "play shared calls on marks")
                    "solo-finished" #("ask rafi about the game" "check the space with jules" "try marks" "ask kit what would help" "ask rafi what he wants" "practice the signal with kit" "practice counting with nora" "ask nora how to start" "inspect the spacing of marks" "agree a quiet round with kit" "rehearse the card with rafi" "play the quiet round on marks")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
