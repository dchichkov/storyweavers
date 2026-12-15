"An early invitation and a game on Lime Fold."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "naji-hess-water-bottle")
      naji (v.fact "naji-hess")
      erin (v.fact "erin-cole")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      road (v.fact "lime-fold")
      card "early-sounds-game-card"
      box "early-sounds-low-box"
      patch "early-sounds-paved-patch")

(assert (= (bottle.one "owner") naji.id))
(assert (and (bottle.allowed? "shift" naji.id)
             (= (bottle.attribute "base") "steel")
             (= (get bottle.fields "state") "ready")))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (< (get erin.fields "age") (get naji.fields "age")
                (get mae.fields "age"))))
(assert (and (= (road.attribute "access") "open")
             (in "orchard-bank" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("naji-hess-water-bottle" "naji-hess" "erin-cole"
                     "mae-cole" "birchfield-25-lime-fold" "lime-fold"))

(defn card-place [w]
  (at-item w card))

(defn bottle-place [w]
  (if (= (.get w.positions bottle.id) home.id)
    "Naji's water bottle is on its shelf at 25 Lime Fold."
    (at-item w bottle.id)))

(defn invitation-state [w]
  (cond
    (in "correct-mae" w.story)
    "Erin explained that her invitation meant Naji could join in early, not that he should wait apart."
    (in "begin" w.story)
    "Mae thought Naji came early to watch from the side. Erin has not corrected her yet."
    True
    "Erin invited Naji to come before the game. Mae has not said what she understood."))

(defn choice-state [w]
  (cond
    (in "choose-box" w.story)
    "The group chose to read the game card together on the box."
    (in "choose-caller" w.story)
    "The group chose to let Naji hold the card and call the game."
    (in "steady-card" w.story)
    "The card is back on the box. The group has not chosen how to use it."
    True
    "The group has not chosen how to use the game card."))

(defn early-state [w]
  (if (in "hear-naji" w.story)
    "Naji said he came early because Erin invited him to help start the game."
    "Naji arrived before the game. He has not yet explained what he heard in the invitation."))

(defn game-state [w]
  (cond
    (in "box-end" w.story)
    "Naji made the first sound while everyone could read the card on the box."
    (in "caller-end" w.story)
    "Naji held the card and called the first round; the visitor made the first sound."
    (in "box-listen" w.story)
    "Erin read the first line aloud. The first sound has not been made."
    (in "caller-listen" w.story)
    "Erin offered a sound for a later round. The first sound has not been made."
    True
    "The first round has not started."))

(setv story-type
 (connected-story
  "The Invitation Before the Sound"
  road.id
  "On Lime Fold, a card begins to lift from a low box as Mae reaches for it. Naji is already here, early for Erin's sound game. Mae looks at him and opens her mouth to speak, but the card is slipping toward the edge. Erin taps her boot on the pavement, waiting to see what Mae will say."
  "Find out what Erin's invitation meant, then help the group start its sound game."
  {"box-end" #("card-on-box" "The game starts with the card and Naji's bottle visible on the box.")
   "caller-end" #("card-with-caller" "The game starts with Naji holding the card and his bottle on the paved patch.")}

  #((Beat "game-idea" "hear-game-idea" erin.id
     "Erin taps her boot against the pavement: click, click. ‘That's not my sound yet,’ she says. ‘It's only an example. One person makes a sound and the rest of us guess what made it.’ She wants everyone to have a turn, including the person who begins. ‘A tiny sound can be hard to guess,’ she adds, and smiles."
     "Erin explained the sound game."
     :pattern "ask ?thing about the game")

    (Beat "begin" "start-sounds" mae.id
     "‘We'll begin in a moment,’ Mae says. ‘Naji came early, so he can watch over there until we're ready.’ She reaches for the card. A little breeze lifts one corner; her fingers miss, and the card slides off the box onto the paved patch. The writing is still visible. Naji steps forward, then stops when Mae points to the side."
     "Mae did not understand Naji's early arrival; the card slid onto the patch."
     :reveal #(#(card patch))
     :pattern "invite ?thing to begin")

    (Beat "correct-mae" "correct-invitation" erin.id
     "‘No, Mum,’ Erin says. ‘I asked him to come early so he could help us start. I didn't ask him to stand away from us.’ Mae's hand stays in the air for a moment. Then she lowers it. ‘I thought he wanted to watch. I'm sorry, Naji.’ Erin looks at him, waiting for his answer rather than speaking it for him."
     "Erin corrected Mae's mistake about the invitation."
     :after #("begin")
     :pattern "listen to ?thing correct mae")

    (Beat "hear-naji" "hear-early-arrival" naji.id
     "Naji's voice is low. ‘Erin said, “Come before we start.” I thought that meant I could help. Then Mae said to watch, and I wasn't sure.’ He gives Erin a quick smile. ‘I like the guessing part, but I'd like a turn making a sound too.’ Mae nods. The card remains where it fell; nobody has chosen a place for the game yet."
     "Naji explained why he arrived early and what he wants."
     :after #("correct-mae")
     :pattern "ask ?thing what he heard")

    (Beat "fetch-bottle" "invite-bottle" naji.id
     "Naji touches his empty hand. ‘I left my bottle on the shelf. May I bring it out before we start?’ Mae says they'll wait. He goes to 25 Lime Fold and returns with his small tan bottle in his own hand. Its gray trim catches the soft light. He sets no water out for anyone else; he simply wants his drink nearby."
     "Naji brought his own water bottle outside and holds it."
     :after #("hear-naji")
     :reveal #(#(bottle.id naji.id))
     :pattern "ask ?thing for his bottle")

    (Beat "steady-card" "steady-game-card" card
     "You lift the card from the paved patch and steady it on the low box. One edge is bent, but the words can still be read. Erin presses the edge flat with a finger, then takes her hand away. ‘We could all read it here,’ she says. Naji turns the bottle in his hand. ‘Or I could hold the card and call the turns.’"
     "The visitor moved the game card from the patch onto the box."
     :after #("fetch-bottle")
     :reveal #(#(card box))
     :pattern "steady ?thing against the breeze")

    (Beat "choose-box" "choose-shared-card" naji.id
     "‘Let's use the box,’ you suggest. Naji looks at Erin, and she gives an eager nod. He likes being able to see the words along with everyone else, and he wants to make the first sound himself. The choice does not move anything: the card is still on the box, and Naji still has his bottle. Mae waits for him to get ready."
     "The group chose a shared card and Naji's first sound."
     :after #("steady-card") :group "game-choice"
     :pattern "suggest the shared card to ?thing")

    (Beat "box-bottle" "place-shared-bottle" naji.id
     "Naji sets his bottle upright on the box, beside the card. Its round edge does not touch the paper. ‘Now my hands are free,’ he says, lifting them for Erin to see. The bottle is still his; he has not offered it as part of the game. Mae moves a little to one side so she can read without hiding the words from him."
     "Naji placed his bottle on the box beside the card."
     :after #("choose-box")
     :reveal #(#(bottle.id box))
     :pattern "make room for the card with ?thing")

    (Beat "box-listen" "read-shared-card" erin.id
     "Erin bends close enough to read. ‘One sound. Everyone else guesses.’ She traces the first line in the air rather than putting a finger on the card. ‘And then we change who makes it,’ she adds. Naji tests a small click with his tongue, too quietly to count. Mae hears it and grins, but Erin says the first round has not started."
     "Erin read the shared card before the first round."
     :after #("box-bottle")
     :pattern "hear the first line from ?thing")

    (Beat "box-invite" "invite-first-sound" naji.id
     "You give Naji the first turn with a small wave. He studies the pavement, then the sleeves of his light coat. ‘Don't guess until I say ready,’ he tells Mae. She puts her hands over her mouth, and Erin laughs. Naji has an idea now; he keeps it to himself while the others turn toward him. The bottle and card stay on the box."
     "The visitor invited Naji to make the first sound."
     :after #("box-listen")
     :pattern "offer the first sound to ?thing")

    (Beat "box-end" "finish-shared-sound" naji.id
     "Naji rubs his sleeves together: a soft swish, then another. ‘Ready.’ Erin guesses leaves; Mae guesses a brush. Naji lifts his arms and shows them the cotton. ‘Coat,’ Erin says, and laughs at herself. He points to her for the next turn. His bottle stands beside the card on the box, where all three can see the words while they play."
     "Naji made the first sound with the card and bottle on the box."
     :after #("box-invite")
     :pattern "start the shared round with ?thing")

    (Beat "choose-caller" "choose-card-caller" erin.id
     "‘What if Naji calls the turns?’ you ask. Erin likes the idea at once. Naji says he would like to hold the card, read the words and choose who makes the first sound. He has not taken it yet, and he still holds his bottle. Mae asks him to tell them when he is ready, instead of deciding that part for him."
     "The group chose Naji as caller, without moving the card."
     :after #("steady-card") :group "game-choice"
     :pattern "suggest a caller to ?thing")

    (Beat "caller-card" "pass-caller-card" naji.id
     "You hold the card steady while Naji takes it from the box with his free hand. He reads it close to his face, then lowers it so he can see Erin and Mae. ‘One sound, and everyone else guesses,’ he says. The card is in his hand now, not on the box. He looks down at the bottle in his other hand."
     "Naji took the actual game card from the box."
     :after #("choose-caller")
     :reveal #(#(card naji.id))
     :pattern "pass the card to ?thing")

    (Beat "caller-bottle" "place-caller-bottle" naji.id
     "Naji sets his bottle upright on the paved patch, clear of his boots. He keeps the card in his hand. ‘I can point to the next person now,’ he says, and points at Mae for practice. Mae starts to make a sound, then catches his smile. ‘Not yet?’ ‘Not yet,’ he says. Erin stands beside the bottle without touching it."
     "Naji placed his bottle on the paved patch and kept the card."
     :after #("caller-card")
     :reveal #(#(bottle.id patch))
     :pattern "make room for the caller with ?thing")

    (Beat "caller-listen" "hear-later-sound" erin.id
     "Erin offers a secret to the caller. She rubs one boot lightly against the pavement and asks Naji whether that would be a good sound for a later turn. ‘Only if we can't see your feet,’ he says. She turns her back to them and tries again. Mae guesses at once, and Erin shakes her head. This is still practice, not the first round."
     "Erin tried a sound for a later round with Naji."
     :after #("caller-bottle")
     :pattern "try a later sound with ?thing")

    (Beat "caller-invite" "receive-caller-turn" naji.id
     "Naji looks at the card, then points to you. ‘You can make the first one. We'll guess, and I'll call the next person.’ Mae closes her eyes. Erin does too, though she leaves one eye open until Naji notices. ‘Both,’ he says. She shuts it with a smile. You have room to make a sound without moving the bottle from the patch."
     "Naji chose the visitor to make the first sound."
     :after #("caller-listen")
     :pattern "receive the first turn from ?thing")

    (Beat "caller-end" "finish-called-sound" naji.id
     "You tap a boot twice on the pavement. Mae says ‘hands’; Erin says ‘boot’ before the second sound has quite ended. Naji calls her answer right and points to Mae for the next turn. He keeps the card in his hand, ready to call again. His bottle stands on the patch beside Erin, and the box is clear."
     "Naji called the first round while holding the card."
     :after #("caller-invite")
     :pattern "start the called round with ?thing")

    (Beat "erin-invitation" "hear-invitation-words" erin.id
     "Erin remembers the words she used. ‘I said, “Come before we start, Naji. You can help.” I meant before anyone made a sound, not before he was allowed to join us.’ She lifts her shoulders a little. ‘I could have said the second bit louder.’ She is pleased that he came, and she wants him to tell them what he likes doing."
     "Erin recalled the words of her invitation."
     :after #("correct-mae")
     :pattern "ask ?thing about her invitation")

    (Beat "mae-mistake" "hear-mae-mistake" mae.id
     "Mae looks toward Naji. ‘When I saw him standing quietly, I thought he wanted to watch. I didn't ask him.’ She smiles at Erin. ‘You heard what you said to him, and I didn't.’ Mae remembers pointing to the side earlier; she does not claim that Naji is standing there now. ‘I'd rather hear his answer than make another guess.’"
     "Mae explained how she made her mistake."
     :after #("correct-mae")
     :pattern "ask ?thing about her mistake")

    (Beat "naji-early" "hear-naji-early" naji.id
     "‘I came along as soon as I was ready,’ Naji says. ‘I thought there might be something to help with before the others began.’ He smiles quickly. ‘I don't always know when to speak in a group. Erin asked me herself, so I thought this time I did.’ He likes the idea of a game where a quiet sound can be worth listening to."
     "Naji explained what he liked about coming early."
     :after #("hear-naji")
     :pattern "ask ?thing about arriving early")

    (Beat "bottle-detail" "hear-bottle-detail" naji.id
     "‘It's mine,’ Naji says of the bottle. ‘I keep it on the shelf at home. I brought it because I might want a drink while we play.’ He describes its plain tan face and the gray trim, then makes an oval with his fingers. He does not offer it to the group. ‘I can move it myself when I need my hands.’"
     "Naji described his own bottle and why he brought it."
     :after #("fetch-bottle")
     :pattern "ask ?thing about his bottle")

    (Beat "card-words" "hear-card-words" erin.id
     "Erin says the words she put on the game card: ‘One sound. Everyone else guesses. Then change turns.’ She likes that the words are short enough to remember. ‘The sound can be quiet,’ she says, and makes a tiny click with her tongue. Mae leans closer to hear it. Erin laughs and refuses to say whether she will use that sound in the game."
     "Erin recalled the short words on the card."
     :pattern "ask ?thing about the card words"))

  :rooms [road.id home.id]
  :closed [home.id]
  :cast {naji.id road.id erin.id road.id mae.id road.id}
  :props {bottle.id home.id card box box road.id patch road.id}
  :local {card (Entity "feature" "the game card" #("game card" "card")
                "A card with a few short lines for Erin's sound game.")
          box (Entity "feature" "the low box" #("low box" "box")
               "A low box with a flat top, beside the public path.")
          patch (Entity "feature" "the paved patch" #("paved patch" "patch")
                 "A clear patch of pavement beside the box.")}
  :fixtures [bottle.id card box patch]
  :open-holders {box "on" patch "on"}
  :aliases {naji.id #("naji") erin.id #("erin") mae.id #("mae")
            bottle.id #("naji bottle" "water bottle" "bottle")}
  :answers {"where is the game card" card-place
            "where is najis water bottle" bottle-place
            "what did mae understand" invitation-state
            "what did the group choose" choice-state
            "why did naji arrive early" early-state
            "what happened in the game" game-state}
  :village v))

(setv common
 #("ask erin about the game"
   "where is the game card"
   "where is najis water bottle"
   "invite mae to begin"
   "where is the game card"
   "where is najis water bottle"
   "listen to erin correct mae"
   "ask naji what he heard"
   "where is the game card"
   "where is najis water bottle"
   "ask naji for his bottle"
   "where is the game card"
   "where is najis water bottle"
   "steady the game card against the breeze"
   "where is the game card"
   "where is najis water bottle"))

(setv box-route
 #("suggest the shared card to naji"
   "where is the game card"
   "where is najis water bottle"
   "make room for the card with naji"
   "where is the game card"
   "where is najis water bottle"
   "hear the first line from erin"
   "offer the first sound to naji"
   "start the shared round with naji"))

(setv caller-route
 #("suggest a caller to erin"
   "where is the game card"
   "where is najis water bottle"
   "pass the card to naji"
   "where is the game card"
   "where is najis water bottle"
   "make room for the caller with naji"
   "where is the game card"
   "where is najis water bottle"
   "try a later sound with erin"
   "receive the first turn from naji"
   "start the called round with naji"))

(setv walkthroughs
 {"box-end" (+ common box-route)
  "caller-end" (+ common caller-route)})

(setv optional-walkthroughs
 {"box-end"
  (+ common
     #("ask erin about her invitation"
       "ask mae about her mistake"
       "ask naji about arriving early"
       "ask naji about his bottle"
       "ask erin about the card words")
     box-route)
  "caller-end"
  (+ common
     #("ask naji about his bottle"
       "ask erin about her invitation"
       "ask mae about her mistake"
       "ask naji about arriving early"
       "ask erin about the card words")
     caller-route)})
