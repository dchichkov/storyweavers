"A listening round beside Jem's cream cloth bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "jem-nash-cloth-bag")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      ned (v.fact "ned-lloyd")
      home (v.fact "eastgate-29-east-avenue")
      avenue (v.fact "east-avenue")
      walk (v.fact "market-walk")
      card "jem-sound-card"
      tray "jem-sound-tray"
      stool "jem-sound-stool"
      patch "jem-sound-patch"
      tin "jem-sound-tin")

(assert (and (= (bag.one "owner") jem.id)
             (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" jem.id)))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (= (get ned.fields "pronouns") "he")))
(assert (and (in bina.id (jem.targets "neighbor"))
             (in ned.id (jem.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") avenue.id)
             (= (bag.one "kept-at") home.id)))
(assert (and (= (avenue.attribute "access") "open")
             (in walk.id (avenue.targets "joins"))))

(setv entry-room avenue.id
      anchor-facts #("jem-nash-cloth-bag" "jem-nash" "bina-gray"
                     "ned-lloyd" "eastgate-29-east-avenue"
                     "east-avenue" "market-walk"))

(defn bag-place [w]
  (at-item w bag.id))

(defn card-place [w]
  (if (and (in "tray-move" w.story)
           (not (in "tray-card" w.story)))
    "The card is under Jem's bag on the tray; you can't see it now."
    (at-item w card)))

(defn listener [w]
  (cond
    (in "switch" w.story)
      "Jem took the listening turn after Ned's guess. Jem faces away while Ned makes the sounds."
    (in "ready" w.story)
      "Ned is taking the listening turn. He faces away from the sounds."
    True
      "Nobody has started the listening turn yet."))

(defn bag-event [w]
  (cond
    (in "tray-card" w.story)
      "Jem found water under the bag on the tray. The bag needs time to dry."
    (in "tray-move" w.story)
      "Jem put the bag across the card on the tray. Its underside hasn't been checked."
    (in "stool-move" w.story)
      "Jem put the bag on the dry stool. The card blew off the tray."
    (in "choose-tray" w.story)
      "Jem has agreed to use the tray, but hasn't moved the bag there."
    (in "choose-stool" w.story)
      "Jem has agreed to use the stool, but hasn't moved the bag there."
    (in "mistake" w.story)
      "The bag slipped onto the clear patch when Jem tried to show Ned the brushing sound."
    True
      "Jem brought the bag out for the sound game."))

(defn card-event [w]
  (cond
    (in "stool-end" w.story)
      "You gave Bina the card after catching it from the ground."
    (in "stool-catch" w.story)
      "You recovered the card from the ground and are carrying it."
    (in "stool-move" w.story)
      "The card blew from the tray onto the clear patch."
    (in "tray-card" w.story)
      "Bina pulled the card out from under the bag and has it."
    (in "tray-move" w.story)
      "The bag covers the card on the tray."
    (in "set-card" w.story)
      "You set the card on the tray."
    (in "catch-card" w.story)
      "You caught the card and are carrying it."
    True
      "The card is on the tray, with one corner lifting in the breeze."))

(defn first-guess [w]
  (cond
    (in "mistake" w.story)
      "Ned guessed that the single tap came from the bag. Bina told him it came from her tin."
    (in "hear" w.story)
      "Ned has heard your account of the tap and the two brushes, but hasn't guessed yet."
    (in "ready" w.story)
      "Ned is ready to listen; the sounds haven't been made yet."
    True
      "The first listening turn hasn't begun."))

(defn turn-result [w]
  (cond
    (in "echo" w.story)
      "Jem heard Ned brush the bag twice, then tap the tin once, and named both sounds."
    (in "switch" w.story)
      "Jem is ready to listen; Ned hasn't made his sounds yet."
    (in "mistake" w.story)
      "Ned's guess is finished. The listening role hasn't changed yet."
    True
      "The second listening turn hasn't begun."))

(setv story-type
 (connected-story
  "Jem's Bag and the Backward Turn"
  avenue.id
  "A card jumps at the edge of a tray on East Avenue. Bina catches at it and misses. ‘Quick, before it goes!’ Jem reaches out with their cream cloth bag still in their hand; Ned is standing with his back to them, waiting for a sound game to begin. The breeze lifts the card again. There's a clear patch of pavement beside a low tray and a small stool."
  "Save Bina's card, help the three neighbors change roles in their sound game, and deal with Jem's bag."
  {"tray-end" #("bag-on-tray"
                "Jem leaves the bag on the tray to dry. Bina has her card, and Ned offers to wait with them.")
   "stool-end" #("bag-on-stool"
                 "Jem's bag rests on the dry stool. Bina has her card again, and the three neighbors can try another sound.")}

  #((Beat "catch-card" "catch-card" bina.id
     "You catch the card by its lifting corner before the breeze can take it. Bina lets out a breath and laughs. ‘I thought I had that.’ The card is stiff enough to stay flat in your hand, with a few large words on one side. Jem keeps hold of their bag while Ned turns to hear what the sudden noise was."
     "You caught Bina's card." :reveal #(#(card "pack"))
     :pattern "catch the card with ?thing")

    (Beat "set-card" "set-card" bina.id
     "You lay the card flat on the low tray, with its long edge away from the breeze. Bina presses the corners once. ‘That will do while we start. It has the sound ideas I wrote down, not the answers to a test.’ Ned turns his back again. Jem gives their bag a little brush, then stops before the round begins."
     "You set the card on the tray." :after #("catch-card") :carry #(card)
     :reveal #(#(card tray)) :pattern "set the card with ?thing")

    (Beat "ready" "ready" ned.id
     "Ned faces the hedge, with the tray and the others behind him. ‘I only get the sounds,’ he says. ‘Don't let me turn round for a clue.’ Bina holds a small closed tin; Jem has their cloth bag. You can hear both the traffic farther along the street and Ned's quiet breathing as everyone waits for the first sound."
     "Ned began a listening turn facing away." :after #("set-card")
     :pattern "start the listening round with ?thing")

    (Beat "hear" "hear" ned.id
     "Bina taps her tin once with a fingernail. Jem brushes the bag twice: a soft swish, then another. You tell Ned, ‘One tap, then two brushes.’ He holds up a hand. ‘I heard the order. Give me a moment for the things.’ Bina holds back a laugh and waits; she doesn't give him another sound as a clue."
     "You told Ned the order of the sounds." :after #("ready")
     :pattern "report the sounds to ?thing")

    (Beat "mistake" "mistake" ned.id
     "‘The tap was the bag,’ Ned says. Bina taps the tin again, and he turns with a surprised smile. Jem tries to show him the brushing movement, but the bag slips from their hand and lands on the clear patch. ‘That was my fault,’ Jem says. Ned bends to help, then waits for Jem to decide what to do."
     "Ned guessed the tap wrong; Jem dropped the bag." :after #("hear")
     :reveal #(#(bag.id patch)) :pattern "hear the guess from ?thing")

    (Beat "switch" "switch" ned.id
     "‘My turn to make a noise,’ Ned says. Bina passes him the closed tin, and Jem turns to face the hedge. Jem agrees that Ned can brush the bag where it lies, without moving it. ‘No looking until I've guessed,’ they say. Ned gives you a quick smile. Bina stands beside you, ready to hear what happens."
     "Ned took the tin and Jem became the listener." :after #("mistake")
     :reveal #(#(tin ned.id)) :pattern "switch roles with ?thing")

    (Beat "echo" "echo" jem.id
     "Ned brushes the bag twice, gently enough to leave it on the patch, then taps the tin once. You call, ‘Two brushes, one tap.’ Jem waits, still facing away. ‘Bag first, tin second!’ Ned taps his knee, pleased. Jem turns back just as the card lifts at one edge again. Bina reaches for it, but the breeze stops."
     "Jem named Ned's sounds in their new order." :after #("switch")
     :pattern "call the new sounds to ?thing")

    (Beat "choose-tray" "choose-tray" jem.id
     "You suggest using the bag to hold the card on the tray. Jem looks at the lifting corner. ‘All right. I'll move my bag; Bina can get the card out when she wants it.’ Bina likes having her hands free for the tin. Jem points to the middle of the card, but the bag is still on the patch."
     "Jem chose to use the bag on the tray." :after #("echo")
     :group "bag-place-choice" :pattern "choose the tray with ?thing")

    (Beat "tray-move" "tray-move" jem.id
     "Jem picks up their bag and lays it across the card on the tray. The corner stops lifting, and the bag stays where they set it. Ned gives the tin a tiny tap. ‘A good quiet sound,’ he says. Bina reaches toward the covered card, then lets Jem settle the bag before she tries to pull the card free."
     "Jem moved the bag onto the card on the tray." :after #("choose-tray")
     :reveal #(#(bag.id tray)) :pattern "anchor the card with ?thing")

    (Beat "tray-card" "tray-card" bina.id
     "Bina eases the card from under the bag. A dark wet patch shows on the card's corner. Jem lifts the edge of their bag and finds water under it, hidden by the tray's low lip. ‘Oh. I thought that part was dry.’ Bina keeps the card; Jem leaves the bag open to the air. Shopping will have to wait while it dries."
     "Bina recovered the card; Jem found the bag wet underneath." :after #("tray-move")
     :reveal #(#(card bina.id)) :pattern "ease the card out with ?thing")

    (Beat "tray-end" "tray-end" jem.id
     "Jem touches the damp edge with one finger and leaves the bag on the tray. ‘No flour in that yet,’ they say with a smile at Bina. Ned offers a tap on the tin to mark the end of the round, and Jem answers with two quiet taps on the tray. Bina holds her card by its dry edge while the breeze moves past."
     "Jem left the damp bag on the tray." :after #("tray-card")
     :pattern "finish the tray round with ?thing")

    (Beat "choose-stool" "choose-stool" jem.id
     "You suggest the small stool for the bag, away from the tray. Jem tests the stool top with their fingers. ‘Dry here. I'll use that.’ Bina glances at her card and thinks its long edge will keep it on the tray. Ned waits with the tin. Jem has chosen the stool, but the bag is still on the patch."
     "Jem chose the dry stool for the bag." :after #("echo")
     :group "bag-place-choice" :pattern "choose the stool with ?thing")

    (Beat "stool-move" "stool-move" jem.id
     "Jem lifts the bag from the patch and sets it on the dry stool. At that moment the breeze catches the card, slides it off the tray, and sends it down onto the clear patch. ‘Not as flat as I thought,’ Bina says. The bag stays on the stool. Ned keeps the tin still so nobody mistakes its sound for the card."
     "Jem moved the bag to the stool; the card fell onto the patch." :after #("choose-stool")
     :reveal #(#(bag.id stool) #(card patch)) :pattern "rest the bag with ?thing")

    (Beat "stool-catch" "stool-catch" bina.id
     "You step to the patch and pick up the card before another breeze can turn it over. Bina points to a little mark at the corner. ‘That's from my pencil, not the street. I was trying to make a picture of a tin.’ Ned leans to hear the card give a dry crackle between your fingers. Jem's bag stays on the stool."
     "You recovered the card from the patch." :after #("stool-move")
     :reveal #(#(card "pack")) :pattern "recover the card with ?thing")

    (Beat "stool-end" "stool-end" bina.id
     "You hand the card to Bina. She holds it against her coat and shows Ned the pencil mark she mentioned. ‘A tin with a very long lid,’ he says, and she laughs. Jem leaves the bag on the stool for the moment. They ask Ned whether he wants to make another sound, and he lifts the little tin in reply."
     "You returned the card to Bina; the bag remains on the stool."
     :after #("stool-catch") :carry #(card) :reveal #(#(card bina.id))
     :pattern "finish the stool round with ?thing")

    (Beat "cloth-detail" "cloth-detail" jem.id
     "‘It's my shop bag,’ Jem says. ‘Cream cloth, plain on both sides. I can find the handles by feel, but I still like to see what I'm putting in it.’ They tell you that they brought it from the hook at home. ‘It doesn't make much noise by itself. A brush of the seam is better than a shake.’"
     "Jem described their cloth shop bag." :after #("catch-card")
     :pattern "ask ?thing about the cloth")

    (Beat "sound-detail" "sound-detail" bina.id
     "Bina holds up a finger. ‘A tap is short. A brush goes on a little longer. That was my idea for the round, anyway.’ She makes the words short and long sound quite different, then smiles at her own voice. ‘I paint most days. It's nice to make something without having to wait for the color to dry.’"
     "Bina described the sounds she chose." :after #("ready")
     :pattern "ask ?thing about the sounds")

    (Beat "listen-detail" "listen-detail" ned.id
     "‘I wanted to try it without watching,’ Ned says. ‘Not because I know I'll get it right. I want to hear what I miss when everyone else can see.’ He says the hedge is a useful thing to face: there's nothing on it that will tell him which sound comes from which object. His voice is low, but his words are clear."
     "Ned explained why he wanted a listening turn." :after #("ready")
     :pattern "ask ?thing about listening")

    (Beat "mistake-detail" "mistake-detail" bina.id
     "Bina remembers Ned's first guess. ‘I saw Jem brush the cloth, and I knew I had tapped the tin. Ned didn't see either of us, so I could tell him what he missed.’ She doesn't laugh at the guess. ‘I missed the card myself when it first lifted. It's easier to notice what someone else has in hand.’"
     "Bina recalled what she saw during Ned's first guess." :after #("mistake")
     :pattern "ask ?thing about the guess")

    (Beat "turn-detail" "turn-detail" jem.id
     "‘Ned wanted to make a noise after he listened,’ Jem says. ‘That sounded fair to me, and it gave me a turn facing the hedge.’ They admit that the soft brush was harder to place without looking. ‘I could tell it wasn't the tap, but I had to think about which thing would make that little swish.’"
     "Jem described changing places in the game." :after #("echo")
     :pattern "ask ?thing about changing roles")

    (Beat "card-detail" "card-detail" ned.id
     "Ned recalls the card lifting before the first round. ‘I heard Bina call out, but I couldn't tell what had moved until I turned.’ He says he likes the crackle of stiff paper, though he doesn't think every sound needs a name straight away. ‘Sometimes I want another go before anyone tells me what it was.’"
     "Ned recalled hearing Bina call about the card." :after #("echo")
     :pattern "ask ?thing about the card"))
  :rooms [avenue.id walk.id home.id]
  :closed [home.id]
  :cast {jem.id avenue.id bina.id avenue.id ned.id avenue.id}
  :props {bag.id jem.id card tray tray avenue.id stool avenue.id
          patch avenue.id tin bina.id}
  :local {card (Entity "item" "the sound card" #("card" "sound card")
                       "A stiff card with Bina's large words and a little pencil mark.")
          tray (Entity "feature" "the low tray" #("tray" "low tray")
                       "A low tray with a shallow lip, beside the public path.")
          stool (Entity "feature" "the small stool" #("stool" "small stool")
                        "A small stool with a flat top.")
          patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                        "A clear patch of pavement beside the tray.")
          tin (Entity "feature" "the closed tin" #("tin" "closed tin")
                      "A small tin that gives a clear tap.")}
  :fixtures [bag.id tray stool patch tin]
  :open-holders {tray "on" stool "on" patch "on"}
  :holder-covers {tray bag.id}
  :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned")
            bag.id #("bag" "cloth bag")}
  :answers {"where is the bag" bag-place
            "where is the card" card-place
            "who is listening" listener
            "what happened to the bag" bag-event
            "what happened to the card" card-event
            "what did ned guess" first-guess
            "what did jem hear" turn-result}
  :village v))

(setv common
 #("catch the card with bina"
   "where is the card"
   "set the card with bina"
   "start the listening round with ned"
   "who is listening"
   "report the sounds to ned"
   "hear the guess from ned"
   "what did ned guess"
   "where is the bag"
   "switch roles with ned"
   "who is listening"
   "call the new sounds to jem"
   "what did jem hear"))

(setv tray-route
 #("choose the tray with jem"
   "what happened to the bag"
   "anchor the card with jem"
   "where is the card"
   "what happened to the bag"
   "ease the card out with bina"
   "what happened to the bag"
   "where is the card"
   "finish the tray round with jem"))

(setv stool-route
 #("choose the stool with jem"
   "what happened to the bag"
   "rest the bag with jem"
   "where is the bag"
   "what happened to the card"
   "recover the card with bina"
   "where is the card"
   "finish the stool round with bina"))

(setv walkthroughs
 {"tray-end" (+ common tray-route)
  "stool-end" (+ common stool-route)})

(setv optional-common
 #("catch the card with bina"
   "ask jem about the cloth"
   "set the card with bina"
   "start the listening round with ned"
   "ask bina about the sounds"
   "ask ned about listening"
   "report the sounds to ned"
   "hear the guess from ned"
   "ask bina about the guess"
   "switch roles with ned"
   "call the new sounds to jem"
   "ask jem about changing roles"
   "ask ned about the card"))

(setv optional-walkthroughs
 {"tray-end" (+ optional-common tray-route)
  "stool-end" (+ optional-common stool-route)})
