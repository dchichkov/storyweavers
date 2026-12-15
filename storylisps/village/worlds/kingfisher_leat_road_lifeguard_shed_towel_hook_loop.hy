"An interrupted game outside the lifeguard shed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      towel-loop (v.fact "leat-road-lifeguard-shed-towel-hook-loop")
      shed (v.fact "leat-road-lifeguard-shed")
      road (v.fact "kingfisher-way")
      step (v.fact "leat-road-lifeguard-shed-practice-step")
      zora (v.fact "zora-fay")
      niall (v.fact "niall-price")
      eli (v.fact "eli-fay"))

(assert (and (= (towel-loop.attribute "base") "cotton")
             (= (towel-loop.attribute "shape") "oval")))
(assert (and (= (towel-loop.one "owner") shed.id)
             (towel-loop.allowed? "shift" zora.id)
             (in zora.id (shed.targets "stewards"))))
(assert (and (= (get step.fields "access") "public")
             (= (get step.fields "setting") "outside")
             (= (step.one "street") road.id)))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (> (get niall.fields "age") (get zora.fields "age"))))
(assert (and (= (road.attribute "access") "open")
             (in "dock-end" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("leat-road-lifeguard-shed-towel-hook-loop"
                     "leat-road-lifeguard-shed"
                     "kingfisher-way"
                     "leat-road-lifeguard-shed-practice-step"
                     "zora-fay" "niall-price" "eli-fay")
      card "loop-game-card"
      tray "loop-game-tray"
      stone "loop-game-stone"
      patch "loop-game-patch"
      ledge "loop-game-ledge")

(defn loop-place [w] (at-item w towel-loop.id))
(defn card-place [w] (at-item w card))

(defn first-idea [w]
  (if (in "suggest-skip" w.story)
    "You suggested leaving out the middle. Zora wanted to try it before deciding."
    "You haven't suggested leaving out the middle."))

(defn picture-state [w]
  (cond
    (in "turn-card" w.story)
      "Eli turned the card. Its other side has a hand and a short line; the picture doesn't say what the hand does."
    (in "try-middle" w.story)
      "The card fell before anyone looked at its other side."
    True
      "The side of the card you can see has an oval and two marks."))

(defn game-state [w]
  (cond
    (in "remember-end" w.story)
      "Niall has played the remembered middle. The loop is on the patch."
    (in "new-end" w.story)
      "Eli has played the new middle. The loop is on the ledge."
    (in "remember-test" w.story)
      "Niall has tried the remembered middle; the game hasn't ended yet."
    (in "new-test" w.story)
      "Eli has tried the new middle; the game hasn't ended yet."
    (in "remember-move" w.story)
      "The loop is on the patch for Niall's remembered middle."
    (in "new-move" w.story)
      "The loop is on the ledge for Eli's new middle."
    (in "choose-memory" w.story)
      "Niall chose to try the old middle. The choice alone didn't move the loop."
    (in "choose-new" w.story)
      "Eli chose to make a new middle. The choice alone didn't move the loop."
    (in "compare" w.story)
      "The old middle and a new middle are both waiting to be tried."
    True
      "The middle of Niall's game hasn't been settled."))

(defn memory-state [w]
  (cond
    (in "remember-test" w.story)
      "Niall remembered tracing the oval and waiting for the next hand."
    (in "remember-move" w.story)
      "Niall thinks the loop may help him remember, but he hasn't tried the middle yet."
    (in "try-middle" w.story)
      "Niall's first guess was to tap the card twice. It sent the card off the tray, and he wasn't sure it was right."
    (in "listen-niall" w.story)
      "Niall remembers the beginning and the end, but not the middle."
    True
      "Niall has called a stop; you haven't heard what he remembers."))

(defn loan-state [w]
  (cond
    (in "display-loop" w.story)
      (+ "Zora brought the loop outside for this game and placed it on the tray. "
         (loop-place w))
    (in "borrow-loop" w.story)
      (+ "Zora agreed to use the loop for this game and brought it outside. "
         (loop-place w))
    True
      "Zora hasn't brought the loop outside for the game."))

(setv story-type
  (connected-story
    "The Hand on Niall's Card"
    road.id
    "‘Stop! That's not the middle!’ Niall calls, just as Eli reaches for a card. Then Niall goes quiet. ‘Or is it? I've lost the middle myself.’

The card rests on a small tray outside the lifeguard shed. Zora, Niall's younger neighbor, waits by the public practice step. Eli holds his hand in the air. On the card are an oval and two little marks."
    "Help Niall and Eli find a middle for their game."
    {"remember-end" #("old-middle" "The old game has a middle again, and the loop rests on the patch.")
     "new-end" #("new-middle" "The new game has a middle of its own, and the loop rests on the ledge.")}
    #(
      (Beat "listen-niall" "listen-niall" niall.id
        "Niall lowers his hand and gives Eli a smile as if to apologize. ‘We start by pointing at the oval. At the end, the next person says a word. But between those two things there's something with a hand, and I can't get it back.’ Eli looks at his own hand. ‘Mine was ready,’ he says. Niall laughs. ‘That's more than I can say for mine.’"
        "Niall remembers the beginning and end, but not the middle."
        :pattern "listen to ?thing")

      (Beat "suggest-skip" "suggest-skip" zora.id
        "You suggest skipping the missing middle and going straight to the word. Zora shakes her head. ‘That would be quick, but Eli hasn't had a turn with his hand. Can we try something before we leave that part out?’

Eli puts his hand on his head. ‘It's getting tired up here.’ Even Niall smiles. Zora points at the card, not yet touching it."
        "Zora didn't agree with skipping the middle before trying it."
        :after #("listen-niall") :pattern "suggest skipping the middle to ?thing")

      (Beat "try-middle" "try-middle" niall.id
        "‘Perhaps it was two taps,’ Niall says. He taps the card once, then gives it a second, quicker tap. The edge catches his finger. The card slides off the tray and lands on a flat stone, with a dry little clap. Eli bends to see it. Niall looks at the tray. ‘I don't remember that bit at all. I think I guessed too fast.’"
        "Niall's guess sent the card from the tray onto the stone."
        :after #("suggest-skip") :reveal #(#(card stone))
        :pattern "try two taps with ?thing")

      (Beat "turn-card" "turn-card" eli.id
        "You ask Eli to turn the fallen card. He crouches and flips it over on the stone. There is a hand on this side, drawn with a short line beside it.

‘A hand and a line,’ he says. ‘Is that my hand going away?’ Niall crouches beside him. ‘It might be waiting. I wish I'd drawn a better picture.’ The card stays on the stone."
        "Eli turned the card and found a hand and a short line."
        :after #("try-middle") :pattern "turn the card with ?thing")

      (Beat "borrow-loop" "borrow-loop" zora.id
        "Zora looks at the oval on the card. ‘There's a small cotton loop at the towel hook. I can bring it out for a little while. It might give a hand something to follow.’

She goes into the shed and comes back with the cream loop in her hand. ‘It's for hanging,’ she says. ‘Let's keep it clean and bring it back afterward.’"
        "Zora brought the shed's loop outside for the game."
        :after #("turn-card") :reveal #(#(towel-loop.id zora.id))
        :pattern "ask ?thing for the loop")

      (Beat "display-loop" "display-loop" zora.id
        "At your request, Zora lays the loop on the empty tray. Its gray trim makes a narrow edge around the cream cotton. Niall puts a finger near it without moving it.

‘An oval you can follow,’ he says. Eli leans close. ‘And a hole you can see the tray through.’ Zora steps back to give them room. The card remains on the stone."
        "Zora placed the loop on the tray."
        :after #("borrow-loop") :reveal #(#(towel-loop.id tray))
        :pattern "invite ?thing to show the loop")

      (Beat "compare" "compare" niall.id
        "Niall studies the loop and the hand on the card. ‘I could try to remember what the hand did. Or Eli could make up a middle, and we could play that instead.’

‘A new one can have a long wait,’ Eli says. ‘Or a very short one.’ Zora looks from one to the other. ‘Let's choose one and give it a proper turn.’"
        "Niall offered a remembered middle or a new one."
        :after #("display-loop") :pattern "weigh the two middles with ?thing")

      (Beat "choose-memory" "choose-memory" niall.id
        "You ask Niall to try the old middle. He looks pleased, though he doesn't reach for the loop. ‘I want to see if my hand knows something my head has lost. Could we set it on that clear patch where everyone can reach?’

Eli agrees to watch closely. The loop remains on the tray while Niall points out the patch."
        "Niall chose to try remembering; the loop stayed on the tray."
        :after #("compare") :group "middle-choice"
        :pattern "choose the old middle with ?thing")

      (Beat "remember-move" "remember-move" niall.id
        "You lift the loop from the tray and lay it flat on the clear patch. The cotton settles into an oval. Niall holds his hand above it, then puts a finger at one end.

‘That feels a little familiar,’ he says. Eli puts his own finger beside Niall's, but waits. Zora watches from the edge of the patch; the card is still on the stone."
        "The visitor moved the loop from the tray to the patch."
        :after #("choose-memory") :reveal #(#(towel-loop.id patch))
        :pattern "lay the loop on the patch with ?thing")

      (Beat "remember-test" "remember-test" niall.id
        "Niall follows the oval with his finger and stops at the place where he began. He looks at the card, then at Eli. ‘Wait! The next hand comes in while the first hand waits. Then the first person says the word.’

Eli slips his finger into the oval. Niall keeps his own still. ‘Yes,’ Niall says softly. ‘That's the middle I was trying to find.’"
        "Niall remembered tracing the oval and waiting for the next hand."
        :after #("remember-move") :pattern "trace the old middle with ?thing")

      (Beat "remember-end" "remember-end" niall.id
        "Niall says, ‘Kingfisher,’ and lifts his finger. Eli keeps his in place and chooses ‘apple’ for his own word. Zora tries the turn after him, waiting until his hand is still before she speaks.

‘We can do it without the loop next time,’ Niall says. For now the cream oval lies on the patch, and Eli wants another turn before Zora takes it back."
        "The old middle was played, with the loop left on the patch."
        :after #("remember-test") :pattern "finish the old game with ?thing")

      (Beat "choose-new" "choose-new" eli.id
        "You ask Eli to make a new middle. His hand comes down from his head at last. ‘The loop can be an island. I want it up there, and the card can be the boat.’

Niall nods. ‘I don't have to remember an island to play one.’ Eli points to the low ledge, but the loop is still on the tray."
        "Eli chose to invent a middle; the loop stayed on the tray."
        :after #("compare") :group "middle-choice"
        :pattern "choose a new middle with ?thing")

      (Beat "new-move" "new-move" eli.id
        "You carry the loop from the tray to the low ledge and lay it flat. Eli looks through its center. ‘That's the island. The boat has to stop where everyone can see it.’ Niall starts to point at the oval, then lets Eli lead. Zora checks that the loop is sitting clear of the edge of the ledge. The card is still on the stone."
        "The visitor moved the loop from the tray to the ledge."
        :after #("choose-new") :reveal #(#(towel-loop.id ledge))
        :pattern "lay the loop on the ledge with ?thing")

      (Beat "new-test" "new-test" eli.id
        "Eli picks up the card from the stone and slides it onto the tray. ‘The boat stops here. Now everybody has to say one thing they'd bring to the island.’ ‘A book,’ says Niall. Zora says, ‘A big hat.’ Eli thinks hard. ‘A second island, in case the first one feels alone.’ The card stays on the tray, apart from the loop."
        "Eli moved the card to the tray and tried his island middle."
        :after #("new-move") :reveal #(#(card tray))
        :pattern "sail the card with ?thing")

      (Beat "new-end" "new-end" zora.id
        "Zora points at the loop. ‘My word is shade. Your turn, Niall.’

‘Apple,’ he says, and Eli laughs because an apple can go on either island. Niall admits that he still doesn't know the old middle, but he wants to play Eli's again. The card is on the tray and the loop is on the ledge; Zora will take it back after their next turn."
        "The new island middle was played, with the loop left on the ledge."
        :after #("new-test") :pattern "finish the island game with ?thing")

      (Beat "beginning-detail" "beginning-detail" niall.id
        "‘At the start I used to point at the oval and say, “Here we are,”’ Niall tells you. ‘I remember that because I always said it in a voice that sounded very important.’ He tries the voice now, deep and slow. Eli answers in an even deeper one. Niall's straight face lasts only a moment. ‘The end has a word, too, but not the same word every time.’"
        "Niall described the beginning he remembered."
        :after #("listen-niall") :pattern "ask ?thing about the beginning")

      (Beat "idea-detail" "idea-detail" zora.id
        "Zora smiles at you. ‘I wasn't against a quick game. I just saw Eli waiting with his hand up and thought we might lose his turn if we went straight to the end.’

Eli lifts his hand again, then changes his mind and waves it instead. ‘That was a very long wait,’ he says. Zora gives him a small bow."
        "Zora explained why she questioned the first suggestion."
        :after #("suggest-skip") :pattern "ask ?thing about the first idea")

      (Beat "fall-detail" "fall-detail" eli.id
        "‘I saw Niall's finger catch the card,’ Eli says. He shows you with two fingers, one sliding past the other. ‘The first tap was tiny. The second one went like that.’

Niall makes a face. ‘My hand was more certain than I was.’ Eli grins. ‘Your hand was wrong, then.’ Niall agrees that, on this occasion, it was."
        "Eli described what he saw when the card fell."
        :after #("try-middle") :pattern "ask ?thing about the fall")

      (Beat "loop-detail" "loop-detail" zora.id
        "‘It's cotton, with gray trim,’ Zora says. ‘The shape is what made me think of the picture. It belongs at the towel hook, but I can shift it for a little while.’

She rubs her thumb against a sleeve. ‘A loop can show a path for a finger. It can't tell us on its own what Niall's old game was.’"
        "Zora explained why she brought the loop out."
        :after #("borrow-loop") :pattern "ask ?thing about the cotton")

      (Beat "picture-detail" "picture-detail" niall.id
        "Niall looks at his fingers. ‘When Eli first showed me the other side, I thought the little line might mean wait. It might just as well have been part of my drawing.’

He holds up one finger, then folds it down. ‘I drew the card to help me, but I didn't write the words. I didn't expect the middle to go missing.’"
        "Niall described his first uncertain reading of the picture."
        :after #("turn-card") :pattern "ask ?thing about the picture")

      (Beat "game-detail" "game-detail" eli.id
        "‘I like a game where you can see whose turn it is,’ Eli says. He spreads his fingers, then curls them into a fist. ‘If everyone's hand is moving, I don't know when to say my word.’ He considers this. ‘Unless everybody says a word at once. That might be good too.’ Niall tries it with him, and their two words come out in a happy mess."
        "Eli described the kind of turn he likes."
        :after #("compare") :pattern "ask ?thing about taking turns")
     )
    :rooms [road.id shed.id]
    :closed [shed.id]
    :cast {niall.id road.id zora.id road.id eli.id road.id}
    :props {towel-loop.id shed.id card tray tray road.id stone road.id
            patch road.id ledge road.id}
    :local {card (Entity "feature" "the game card" #("card")
                   "A small card with a picture on each side.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small, flat tray set outside for the game.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the public path.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch where several hands can reach.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge outside, with a flat top.")}
    :fixtures [towel-loop.id card tray stone patch ledge]
    :open-holders {tray "on" stone "on" patch "on" ledge "on"}
    :aliases {niall.id #("niall") zora.id #("zora") eli.id #("eli")
              towel-loop.id #("loop" "towel loop")}
    :answers {"where is the loop" loop-place
              "where is the card" card-place
              "what was the first idea" first-idea
              "what is on the card" picture-state
              "what is happening in the game" game-state
              "what does niall remember" memory-state
              "what did zora agree" loan-state}
    :village v))

(setv common
  #("listen to niall"
    "suggest skipping the middle to zora"
    "try two taps with niall"
    "turn the card with eli"
    "ask zora for the loop"
    "invite zora to show the loop"
    "weigh the two middles with niall"))

(setv old-path
  #("choose the old middle with niall"
    "lay the loop on the patch with niall"
    "trace the old middle with niall"
    "finish the old game with niall"))

(setv new-path
  #("choose a new middle with eli"
    "lay the loop on the ledge with eli"
    "sail the card with eli"
    "finish the island game with zora"))

(setv extra
  #("ask niall about the beginning"
    "ask zora about the first idea"
    "ask eli about the fall"
    "ask zora about the cotton"
    "ask niall about the picture"
    "ask eli about taking turns"))

(setv walkthroughs
  {"remember-end" (+ common old-path)
   "new-end" (+ common new-path)})

(setv optional-walkthroughs
  {"remember-end" (+ common extra old-path)
   "new-end" (+ common extra new-path)})
