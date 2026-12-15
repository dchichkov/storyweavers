"An interrupted listening game on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "oona-bell-water-bottle")
      oona (v.fact "oona-bell")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      screen "bottle-round-screen"
      tray "bottle-round-tray"
      ledge "bottle-round-ledge")

(assert (= (bottle.one "owner") oona.id))
(assert (bottle.allowed? "shift" oona.id))
(assert (= (bottle.attribute "base") "steel"))
(assert (and (= (get oona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (in street.id (home.targets "street"))))

(setv entry-room street.id
      anchor-facts #("oona-bell-water-bottle" "oona-bell" "lee-bell"
                     "birchfield-21-birch-walk" "birch-walk"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn round-roles [w]
  (if (in "swap" w.story)
    "Lee is making the sounds, and Oona is listening from the other side of the screen."
    "Oona is making the sounds, and Lee is listening from the other side of the screen."))

(defn first-guess [w]
  (cond
    (in "correct-guess" w.story)
      "Lee first guessed that the bottle fell onto the ground. Oona said it landed on the tray, and Lee heard the tray again."
    (in "guess" w.story)
      "Lee guessed that the bottle fell onto the ground. They have not yet heard Oona's account."
    (in "listen" w.story)
      "Lee heard a knock and a clatter, but has not yet said what they think happened."
    True
      "Lee has not yet heard the next sound."))

(defn bottle-plan [w]
  (cond
    (in "ledge-end" w.story)
      "Oona's bottle is on the ledge; she can collect it after the game."
    (in "hand-end" w.story)
      "Oona has her bottle in her hand for the rest of the game."
    (in "ledge-place" w.story)
      "The bottle is on the ledge, where Lee can make the next sound beside it."
    (in "hand-place" w.story)
      "Oona has her bottle again. She can hold it against the tray for the next sound."
    (in "ledge-choice" w.story)
      "Oona chose the ledge. The bottle has not been moved there yet."
    (in "hand-choice" w.story)
      "Oona chose to hold her bottle. It has not been handed back yet."
    (in "offer" w.story)
      "Oona is deciding whether to hold her bottle or leave it on the ledge for the next sound."
    True
      "Oona has not yet chosen where the bottle will go for the next sound."))

(defn last-sound [w]
  (cond
    (in "ledge-sound" w.story)
      "Lee tapped the ledge beside the bottle. Oona heard a low wooden knock."
    (in "hand-sound" w.story)
      "Lee tapped the tray while Oona held her bottle against it. Oona heard a small clack."
    (in "lee-sound" w.story)
      "Lee tapped the tray twice with their fingers. Oona heard two soft taps."
    (in "tap-tray" w.story)
      "You tapped the tray. Lee heard a wooden knock, not a bottle falling onto the ground."
    (in "listen" w.story)
      "Oona's bottle struck the tray after her first knock."
    True
      "A knock has come from the tray, but the next sound has not happened yet."))

(setv story-type
 (connected-story
  "Oona's Bottle and the Second Knock"
  street.id
  "Knock! Oona jumps. Lee, on the far side of a wooden screen on Birch Walk, calls, ‘Was that the bottle?’ Oona has her small green bottle in her hand and a wooden tray in front of her. They are halfway through a listening game: Lee can hear the sounds but cannot see the tray. Oona wants a sound that Lee can guess. Lee wants a turn making one."
  "Help the two players finish their listening round, with Oona's bottle where she chooses."
  {"hand-end" #("bottle-in-hand" "Oona keeps her bottle in her hand as the game ends.")
   "ledge-end" #("bottle-on-ledge" "Oona leaves her bottle on the ledge as the game ends.")}
  #(
    (Beat "listen" "hear-fall" lee.id
      "Oona tries to make one more knock on the tray. Her sleeve catches the bottle, and it slips from her hand with a clatter onto the wood. ‘Oh!’ she says. Lee cannot see around the screen from their place. They hold up a hand for quiet, then listen to the little sound of the bottle settling."
      "Oona's bottle slipped onto the tray."
      :reveal #(#(bottle.id tray))
      :pattern "listen for the knock with ?thing")
    (Beat "guess" "guess-ground" lee.id
      "‘It fell on the ground,’ Lee says. ‘I heard two sounds: the knock, then the bottle landing.’ They sound pleased with the guess, but Oona gives a small laugh on the other side of the screen. Lee cannot see her or the tray from here. They ask you to find out whether they are right before the next sound."
      "Lee guessed that the bottle landed on the ground."
      :after #("listen")
      :pattern "hear the first guess from ?thing")
    (Beat "report" "hear-report" oona.id
      "Oona points to the bottle on the tray. ‘The first sound was my hand. The second was my bottle. It didn't reach the ground.’ She had meant to make a single knock and is surprised by the clatter herself. She asks you to tell Lee what you can see, but first she wants them to hear the tray once more."
      "Oona saw the bottle land on the tray."
      :after #("guess")
      :pattern "hear what happened from ?thing")
    (Beat "tap-tray" "tap-wood" tray
      "You tap the clear edge of the wooden tray with one finger. The sound is short and hollow. Oona keeps her hands away so Lee hears just that one tap. ‘That sounds like the first one,’ Lee calls from behind the screen. The bottle stays on the tray; the small tap has not shifted it."
      "You made a wooden tap without moving the bottle."
      :after #("report")
      :pattern "tap the clear edge of ?thing")
    (Beat "correct-guess" "tell-lee" lee.id
      "You tell Lee that the bottle landed on the tray, not the ground. ‘Then the first sound was the tray as well!’ they say. ‘I thought I knew where it fell just from the clatter.’ Oona calls, ‘I didn't mean to drop it at all.’ Lee asks for another round rather than a point for the guess."
      "Lee learned where the bottle landed."
      :after #("tap-tray")
      :pattern "tell ?thing about the landing")
    (Beat "call-screen" "test-screen" screen
      "You call across the screen in an ordinary voice. Lee answers from the far side, and Oona hears them without moving the screen. The wood blocks their view of the tray, not the sound of a voice. ‘Good,’ Lee says. ‘Now I want to make a sound that Oona has to work out.’ Oona agrees to change places."
      "You tested that voices carry across the screen."
      :after #("correct-guess")
      :pattern "call across ?thing")
    (Beat "swap" "swap-roles" lee.id
      "Lee goes around the screen while Oona goes to the listening side. Now Lee can see the tray and the bottle; Oona can hear but cannot see them from her place. ‘No looking yet,’ Lee says, her voice full of excitement. Oona laughs. The bottle stays on the tray during the change. Neither player has made the next sound."
      "Lee became the sound maker and Oona the listener."
      :after #("call-screen")
      :pattern "change the listening turn with ?thing")
    (Beat "lee-sound" "make-two-taps" lee.id
      "Lee bends over the tray and taps its clear edge twice with two fingers. The taps are softer than Oona's first knock. Across the screen, Oona says, ‘I heard two little sounds.’ Lee holds still so that she has time to think. The bottle remains on the tray, a little way from their fingers."
      "Lee made two soft taps on the tray."
      :after #("swap")
      :pattern "invite two taps from ?thing")
    (Beat "oona-guess" "hear-oona-guess" oona.id
      "‘Fingers on wood?’ Oona asks. Lee gives an excited ‘Yes!’ from the other side. Oona says the sounds were smaller than the clatter of the bottle, though she cannot tell exactly where Lee's fingers touched. She wants to keep playing, but she also wants her bottle close enough to take with her when they are done."
      "Oona recognized Lee's finger taps as wood."
      :after #("lee-sound")
      :pattern "hear the second guess from ?thing")
    (Beat "offer" "offer-places" oona.id
      "Oona considers two places for her bottle. She could hold it against the tray while Lee taps, or leave it on the little ledge for a different wooden sound. ‘You can move it for me once I choose,’ she tells you. ‘Don't move it just because I'm thinking.’ Lee wants to hear how each place might sound."
      "Oona offered two places and permission to move her bottle after her choice."
      :after #("oona-guess")
      :pattern "discuss the next sound with ?thing")

    (Beat "hand-choice" "choose-hand" oona.id
      "‘I'll hold it,’ Oona says. ‘I want to feel the tap as well as hear it.’ Lee asks her to wait on the listening side until you bring it around the screen. The bottle is still on the tray. Oona has chosen a place for it, but nobody has moved it yet."
      "Oona chose to hold the bottle; it remains on the tray."
      :after #("offer") :group "bottle-place-choice"
      :pattern "choose the hand sound with ?thing")
    (Beat "hand-place" "return-bottle" oona.id
      "With Oona's permission, you lift her bottle from the tray and carry it around the screen to her. She takes it in her left hand. ‘It's light,’ she says, closing her fingers around the firm green sides. The tray is clear where the bottle had been. Lee can still speak to her across the screen."
      "You transferred the bottle from the tray to Oona."
      :after #("hand-choice") :reveal #(#(bottle.id oona.id))
      :pattern "bring the bottle to ?thing")
    (Beat "hand-sound" "tap-held" lee.id
      "Oona reaches around the edge of the screen and holds the bottle against the tray without letting go. Lee taps the wood beside its steel base. A small clack reaches Oona, and she feels the tap in her hand. ‘That was much sharper,’ she says. Lee draws their fingers back; Oona keeps hold of her bottle."
      "Lee tapped the tray beside the bottle held by Oona."
      :after #("hand-place")
      :pattern "try the held bottle with ?thing")
    (Beat "hand-answer" "compare-held" oona.id
      "Oona says she heard a clack as well as the wooden tap. ‘I felt it too, so that gave me a clue.’ Lee had hoped to make a sound without giving her a clue, but they smile and ask whether she liked it. ‘Yes. Make me guess without my hand next time,’ she says."
      "Oona compared the sound with what she felt."
      :after #("hand-sound")
      :pattern "compare the held sound with ?thing")
    (Beat "hand-end" "finish-held" lee.id
      "Lee comes around the screen and offers Oona a turn making sounds again. She lifts her bottle, still in her hand, and says, ‘After a drink, perhaps.’ It is empty for now, and she wants to take it with her. Lee gives the tray one last gentle tap, then leaves space for her to pass."
      "Oona kept the bottle in her hand."
      :after #("hand-answer")
      :pattern "finish the hand round with ?thing")

    (Beat "ledge-choice" "choose-ledge" oona.id
      "‘The ledge, please,’ Oona says. ‘I won't touch it while I listen.’ Lee points out the low wooden ledge beside the tray, although Oona cannot see the gesture through the screen. You tell her where it is. The bottle remains on the tray while she decides what sound Lee should try."
      "Oona chose the ledge; the bottle remains on the tray."
      :after #("offer") :group "bottle-place-choice"
      :pattern "choose the ledge sound with ?thing")
    (Beat "ledge-place" "shift-ledge" ledge
      "With Oona's permission, you lift her bottle from the tray and set it upright on the low wooden ledge. Lee watches its round base settle. ‘There, I have room to tap beside it,’ they say. Oona hears you tell her where it is. From behind the screen she cannot see the bottle yet."
      "You transferred the bottle from the tray to the ledge."
      :after #("ledge-choice") :reveal #(#(bottle.id ledge))
      :pattern "set the bottle on ?thing")
    (Beat "ledge-sound" "tap-ledge" lee.id
      "Lee taps the ledge with one finger, close to the bottle but not against it. The low knock sounds different from the hollow tray. Oona waits for a second tap, but Lee keeps their hand still. ‘Only one this time,’ they call. The green bottle stands on the ledge without moving."
      "Lee made one low knock beside the bottle."
      :after #("ledge-place")
      :pattern "try the ledge sound with ?thing")
    (Beat "ledge-answer" "compare-ledge" oona.id
      "‘Wood again, but not the tray,’ Oona says. Lee asks how she knew. ‘The tray sounded hollow. That one was lower.’ Lee smiles, then admits that they nearly tapped the bottle instead. Oona asks them to leave it standing for a moment so she can come around the screen and see where the sound was made."
      "Oona distinguished the ledge knock from the tray taps."
      :after #("ledge-sound")
      :pattern "compare the ledge sound with ?thing")
    (Beat "ledge-end" "finish-ledge" oona.id
      "Oona comes around the screen and sees her bottle standing on the ledge. She leaves it there for the moment and taps the wood herself. ‘That was the sound,’ she says. Lee makes a hollow tap on the tray in answer. Oona points to her bottle: she will take it with her after they finish playing."
      "Oona left her bottle on the ledge for the moment."
      :after #("ledge-answer")
      :pattern "finish the ledge round with ?thing")

    (Beat "lee-memory" "ask-listener" lee.id
      "Lee remembers hearing Oona's bottle fall when they were on the listening side. ‘I was sure it had reached the ground. I couldn't see it, and I didn't ask first.’ They rub a finger along the edge of the screen. ‘I like making the sounds too. You get to know something the other person doesn't yet.’"
      "Lee described their earlier listening turn."
      :after #("swap")
      :pattern "ask ?thing about listening")
    (Beat "oona-bottle" "ask-owner" oona.id
      "‘It's my bottle,’ Oona says. ‘I brought it out because I want it with me when we go on.’ She likes its small size and the way her hand fits around it. ‘I don't mind you helping me move it when I ask.’ Lee says the steel base makes a good little clack against wood."
      "Oona explained why she brought her bottle."
      :pattern "ask ?thing about her bottle")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {oona.id street.id lee.id street.id}
  :props {bottle.id oona.id screen street.id tray street.id ledge street.id}
  :local {screen (Entity "feature" "the wooden screen" #("screen")
                   "A wooden screen stands between the two sides of the listening game.")
          tray (Entity "feature" "the wooden tray" #("tray")
                 "A shallow wooden tray has a clear edge that can be tapped.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                  "A low wooden ledge stands beside the tray.")}
  :fixtures [bottle.id screen tray ledge]
  :open-holders {tray "on" ledge "on"}
  :aliases {oona.id #("oona") lee.id #("lee") bottle.id #("bottle")}
  :answers {"where is oonas bottle" bottle-place
            "who is listening" round-roles
            "what did lee guess" first-guess
            "what is oonas plan" bottle-plan
            "what was the last sound" last-sound}
  :village v))

(setv common
  #("listen for the knock with lee"
    "where is oonas bottle"
    "hear the first guess from lee"
    "hear what happened from oona"
    "tap the clear edge of tray"
    "tell lee about the landing"
    "call across screen"
    "who is listening"
    "change the listening turn with lee"
    "who is listening"
    "invite two taps from lee"
    "hear the second guess from oona"
    "discuss the next sound with oona"))

(setv walkthroughs
  {"hand-end"
    (+ common #("choose the hand sound with oona"
                "where is oonas bottle"
                "bring the bottle to oona"
                "where is oonas bottle"
                "try the held bottle with lee"
                "compare the held sound with oona"
                "finish the hand round with lee"))
   "ledge-end"
    (+ common #("choose the ledge sound with oona"
                "where is oonas bottle"
                "set the bottle on ledge"
                "where is oonas bottle"
                "try the ledge sound with lee"
                "compare the ledge sound with oona"
                "finish the ledge round with oona"))})

(setv optional-walkthroughs
  {"hand-end"
    (+ common #("ask lee about listening"
                "ask oona about her bottle"
                "choose the hand sound with oona"
                "bring the bottle to oona"
                "try the held bottle with lee"
                "what was the last sound"
                "compare the held sound with oona"
                "finish the hand round with lee"))
   "ledge-end"
    (+ common #("ask lee about listening"
                "choose the ledge sound with oona"
                "set the bottle on ledge"
                "ask oona about her bottle"
                "try the ledge sound with lee"
                "what was the last sound"
                "compare the ledge sound with oona"
                "finish the ledge round with oona"))})
