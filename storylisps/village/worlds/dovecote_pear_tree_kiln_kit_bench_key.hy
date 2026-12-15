"Jo's Red Key and the Runaway Card."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "pear-tree-kiln-kit-bench-key")
      kiln (v.fact "pear-tree-kiln")
      road (v.fact "church-spinney")
      hamid (v.fact "hamid-reed")
      tari (v.fact "tari-okoro")
      jo (v.fact "jo-reed"))

(assert (and (= (key.attribute "base") "steel")
             (= (key.one "owner") kiln.id)))
(assert (key.allowed? "shift" hamid.id))
(assert (= (get kiln.fields "access") "staff"))
(assert (and (= (road.attribute "access") "open")
             (in road.id (kiln.targets "street"))))
(assert (and (= (get jo.fields "pronouns") "they")
             (= (get hamid.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("pear-tree-kiln-kit-bench-key" "pear-tree-kiln"
                     "church-spinney" "hamid-reed" "tari-okoro" "jo-reed")
      card "red-key-game-card"
      ramp "red-key-game-ramp"
      block "red-key-game-block"
      patch "red-key-game-patch"
      tray "red-key-game-tray"
      arch "red-key-game-arch"
      mark "red-key-game-chalk-mark")

(defn card-place [w]
  (at-item w card))

(defn key-place [w]
  (at-item w key.id))

(defn first-slide [w]
  (if (in "try-slide" w.story)
    "Jo sent the card down the ramp. It missed the tray and landed on the paving."
    "Jo has not tried the slide yet."))

(defn jo-ability [w]
  (cond
    (in "send-again" w.story)
    "Jo recovered the card and sent it to the tray after the ramp was raised. They did both moves themselves."
    (in "recover-card" w.story)
    "Jo recovered the card and put it back on the ramp. They have not tried the raised ramp yet."
    (in "try-slide" w.story)
    "Jo sent the card down the ramp by themselves, but it missed the tray."
    True "Jo wants to play without someone moving the card for them. They have not tried the slide yet."))

(defn game-choice [w]
  (cond
    (in "arch-end" w.story) "Jo chose the arch game and left the card standing in the arch."
    (in "send-arch" w.story) "Jo chose the arch game and set the card in the arch."
    (in "choose-arch" w.story) "Jo chose the arch game. That choice did not move the card."
    (in "sail-end" w.story) "Jo chose the sail game; the folded card landed on the patch."
    (in "launch-sail" w.story) "Jo chose the sail game and sent the folded card to the patch."
    (in "choose-sail" w.story) "Jo chose the sail game. That choice did not move the card."
    True "Jo has not chosen the next game."))

(defn chalk-state [w]
  (if (in "mark-runway" w.story)
    "The visitor drew a chalk line on the patch. Jo can use it as a starting line."
    "The visitor has not drawn a chalk line."))

(setv story-type
  (connected-story
    "Jo's Red Key and the Runaway Card"
    road.id
    "A red key is sliding down a little ramp on Church Spinney. Hamid makes a grab for it, then stops: it is only card. Jo grins. ‘Got you!’ Tari catches the ramp before it tips. Jo wants to make a game of the card and play it without anyone moving it for them. The tray they are trying to reach is waiting on the paving."
    "Help Jo find out what they can do with the card, then help them set up the game they choose."
    {"arch-end" #("card-in-arch" "The red card stands in the little arch, where Jo left it.")
     "sail-end" #("card-on-patch" "The folded red card rests on the patch after Jo's flight.")}
    #(
      (Beat "spot-joke" "spot-joke" jo.id
        "Jo taps the red card with one finger. Its oval end looks rather like a key from a distance. ‘I thought Dad would say the bench key had run away,’ they say. Hamid lets out a breath and smiles despite himself. Tari steadies the ramp. ‘A fine joke,’ she says, ‘but can your key find the tray?’ Jo asks to try it alone."
        "Jo's card key made Hamid think it was a real key and became the start of a game."
        :pattern "notice the joke with ?thing")

      (Beat "try-slide" "try-slide" jo.id
        "Jo lets the card go. It slides down the low ramp, misses the tray by a hand, and lands flat on the paving. ‘Oh. I thought it would go straight,’ they say. Tari looks along the ramp and sees its low end points beside the tray. Jo bends to see the card but does not pick it up yet. The joke has turned into a real test."
        "Jo's first slide missed the tray."
        :after #("spot-joke")
        :reveal #(#(card patch))
        :pattern "try the slide with ?thing")

      (Beat "recover-card" "recover-card" jo.id
        "Jo walks around the tray, picks up the card and sets it back at the top of the ramp. No one moves it for them. They rub a little dust from its red face and sight along the edge. ‘I can get it back,’ they say. ‘I just can't make that end point at the tray from here.’ Tari reaches for the small block."
        "Jo recovered the card and put it on the ramp."
        :after #("try-slide")
        :reveal #(#(card ramp))
        :pattern "recover the card with ?thing")

      (Beat "raise-ramp" "raise-ramp" tari.id
        "You help Tari lift the ramp onto the block and turn its low end toward the tray. The card moves up with the ramp; Jo keeps a finger near it until the wood is steady. Tari steps back. ‘There. I changed the ramp, not your slide.’ Jo looks down the new line, then waits for you both to move your hands away."
        "The visitor and Tari raised and turned the ramp."
        :after #("recover-card")
        :reveal #(#(ramp block))
        :pattern "raise the ramp with ?thing")

      (Beat "send-again" "send-again" jo.id
        "Jo releases the card. It slides with a dry hiss and lands in the tray with a small tap. Jo's smile returns, slower this time. ‘That was mine,’ they say. ‘And the ramp was yours.’ Tari laughs and gives a little bow. Jo takes no help for the slide itself; the red card stays in the tray while they think of another game."
        "Jo sent the card to the tray without anyone moving it for them."
        :after #("raise-ramp")
        :reveal #(#(card tray))
        :pattern "send the card with ?thing")

      (Beat "show-key" "show-key" hamid.id
        "Hamid says the joke gave him a moment of doubt. He goes into the kiln and comes back outside with the actual bench key in his hand: small, red and steel, not card. ‘This is the one for adjusting the kit bench,’ he says. He turns it so Jo can see its plain face. He keeps hold of it; Jo does not need it for the game."
        "Hamid brought the actual bench key outside and holds it."
        :after #("send-again")
        :reveal #(#(key.id hamid.id))
        :pattern "see the bench key with ?thing")

      (Beat "return-key" "return-key" hamid.id
        "Hamid takes the steel key back into the kiln and puts it on its hook. He comes out with empty hands. ‘Now I know which red key is which,’ he says. Jo points at the tray. ‘Mine doesn't adjust a bench. It can still do something good.’ Tari sets a little card arch beside the block and asks what Jo would like to try next."
        "Hamid returned the bench key to its hook inside the kiln."
        :after #("show-key")
        :reveal #(#(key.id kiln.id))
        :pattern "return the bench key with ?thing")

      (Beat "choose-arch" "choose-arch" jo.id
        "Jo points to the little arch. ‘I want my key to stand in a doorway,’ they say. Tari suggests putting the arch up on the block, where Jo can reach both sides. Jo likes that better than holding it in the air. The card remains in the tray; choosing the arch has not moved it. Jo asks you to set the arch in place."
        "Jo chose the arch game; the card remains in the tray."
        :after #("return-key") :group "game-choice"
        :pattern "choose the arch with ?thing")

      (Beat "stand-arch" "stand-arch" tari.id
        "You lift the little arch from the paving and stand it on the block beside the ramp. Tari holds the block while you settle the arch, then lets go. Its opening faces Jo. A breeze moves the top a little, but it stays up. ‘That's a doorway,’ Jo says. The card is still in the tray, ready for them to fetch."
        "The visitor stood the arch on the block."
        :after #("choose-arch")
        :reveal #(#(arch block))
        :pattern "stand the arch with ?thing")

      (Beat "send-arch" "send-arch" jo.id
        "Jo lifts the card from the tray, walks to the block and slides its narrow end into the arch. It leans to one side. They turn it around and try again; this time the wide red end stands above the opening. ‘A key coming through a door backwards,’ Jo says. Tari makes a low bow to the card, and Jo laughs."
        "Jo placed the card standing in the arch."
        :after #("stand-arch")
        :reveal #(#(card arch))
        :pattern "fit the card with ?thing")

      (Beat "arch-end" "arch-end" jo.id
        "Jo leaves the card standing in the arch and steps back to see it from the path. The red oval shows above the little doorway. ‘Don't rescue it yet,’ they say. ‘I want to see how long it stays.’ Hamid stands beside them, his hands empty, and Tari watches the arch move a little in the breeze without falling."
        "Jo left the card standing in the arch."
        :after #("send-arch")
        :pattern "leave the doorway with ?thing")

      (Beat "choose-sail" "choose-sail" jo.id
        "Jo looks at the open patch instead. ‘Can we make it fly, just a little?’ they ask. Tari suggests a fold down the card's middle so it can catch some air. Jo wants you to make the first fold and leave the flight to them. The card remains flat in the tray while they point out where they want the crease."
        "Jo chose the sail game; the card remains in the tray."
        :after #("return-key") :group "game-choice"
        :pattern "choose the sail with ?thing")

      (Beat "fold-sail" "fold-sail" jo.id
        "You fold the red card along the line Jo shows you, pressing the crease with a thumb while it rests in the tray. Jo asks for the sides to stay a little apart, and you ease them open. ‘Like that,’ they say. The card has not been in the air yet. Tari moves her hands behind her back and leaves Jo room at the tray."
        "The visitor folded the card in the tray for Jo's sail."
        :after #("choose-sail")
        :pattern "fold the sail for ?thing")

      (Beat "launch-sail" "launch-sail" jo.id
        "Jo takes the folded card from the tray and sends it toward the patch. It turns once in the air, then lands with one red side up. ‘It flew!’ they call. ‘Not far, but it flew.’ Hamid starts to step after it; Jo lifts a hand and he stops. The card stays on the paving where Jo's throw put it."
        "Jo sent the folded card onto the patch."
        :after #("fold-sail")
        :reveal #(#(card patch))
        :pattern "launch the sail with ?thing")

      (Beat "sail-end" "sail-end" jo.id
        "Jo crouches near the card without touching it. ‘The fold is still there,’ they say, looking along its edge. A small breeze lifts one side and lets it down again. Tari asks whether Jo wants another flight. ‘In a minute. I want to see this one first.’ Hamid waits beside the tray, and the red card remains on the patch."
        "Jo left the folded card on the patch after its flight."
        :after #("launch-sail")
        :pattern "watch the landing with ?thing")

      (Beat "joke-detail" "joke-detail" jo.id
        "‘I cut the oval first,’ Jo says, holding up a finger and thumb to show its size. ‘Then I made the narrow bit. From far away it looked enough like the real one to fool Dad.’ Hamid gives them a look. ‘For a moment,’ he says. Jo smiles. They are pleased with the joke, even though the card's first slide went where they had not intended."
        "Jo explained how they made the card look like a key."
        :after #("try-slide")
        :pattern "ask ?thing about the joke")

      (Beat "key-detail" "key-detail" hamid.id
        "Hamid says the bench key belongs to the kiln. It is steel, though its red colour made Jo think of the card. ‘I can shift it, and if someone wants to borrow it, they can ask me,’ he says. Jo says a card key would be a bad tool for a bench. ‘A very bad one,’ Hamid agrees, with a quick smile."
        "Hamid explained the bench key and who can shift it."
        :after #("spot-joke")
        :pattern "ask ?thing about the steel key")

      (Beat "slope-detail" "slope-detail" tari.id
        "Tari points along the line the first slide took. ‘I saw the card go beside the tray. I had thought the ramp was pointing straight, too.’ She puts one eye near the height of the block to show how she checked. ‘From above, a small turn is easy to miss.’ Jo says the dry hiss of the card was their favorite part."
        "Tari described what she saw during the first slide."
        :after #("try-slide")
        :pattern "ask ?thing about the first slide")

      (Beat "play-detail" "play-detail" jo.id
        "Jo says the best part of the successful slide was letting go at just the right moment. ‘I like help with the heavy setup,’ they say. ‘I don't want someone to do every little move for me.’ Tari says Jo's first try showed where the ramp pointed; Jo says it also showed how quickly a card can miss a tray."
        "Jo described the help they like and the moves they want to make."
        :after #("send-again")
        :pattern "ask ?thing about playing alone")

      (Beat "work-detail" "work-detail" tari.id
        "Tari says she works at the kiln and likes the sound of a clean tap when something lands where she meant it to. ‘The card in the tray made that sound,’ she says. Jo taps a finger against their palm to copy it. Hamid tries a louder tap, and Jo shakes their head. ‘Too big. Mine was only a little tap.’"
        "Tari described the sound of Jo's successful slide."
        :after #("send-again")
        :pattern "ask ?thing about the tap")

      (Beat "mark-runway" "mark-runway" tari.id
        "Tari offers you a bit of chalk. You draw a short white line on the patch, away from the tray. Jo looks at it from both ends. ‘That could be a starting line, or a place to aim for,’ they say. Tari takes the chalk back, leaving the line on the paving. Nobody has to move the card to make the mark."
        "The visitor drew a chalk line on the patch."
        :after #("try-slide")
        :reveal #(#(mark patch))
        :pattern "mark the patch with ?thing")
    )
    :rooms [road.id kiln.id]
    :closed [kiln.id]
    :cast {jo.id road.id hamid.id road.id tari.id road.id}
    :props {key.id kiln.id
            card ramp
            ramp road.id
            block road.id
            patch road.id
            tray road.id
            arch patch
            mark None}
    :local {card (Entity "feature" "the red card" #("card" "card key")
                   "A red piece of card cut to look a little like an oval key.")
            ramp (Entity "feature" "the little ramp" #("ramp")
                   "A small wooden ramp for sliding the card.")
            block (Entity "feature" "the wooden block" #("block")
                    "A low block with room for the ramp and the little arch.")
            patch (Entity "feature" "the paving patch" #("patch")
                    "A clear patch of paving beside the game.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray set on the paving.")
            arch (Entity "feature" "the little arch" #("arch" "doorway")
                   "A small card arch with an opening for Jo's card.")
            mark (Entity "feature" "the chalk line" #("line" "chalk line")
                   "A short white line on the paving.")}
    :fixtures [key.id card ramp block patch tray arch mark]
    :open-holders {ramp "on" block "on" patch "on" tray "in" arch "in"}
    :aliases {jo.id #("jo") hamid.id #("hamid") tari.id #("tari")
              key.id #("bench key" "steel key")}
    :answers {"where is the red card" card-place
              "where is the bench key" key-place
              "what happened on the first slide" first-slide
              "what can jo do" jo-ability
              "what game did jo choose" game-choice
              "what did the visitor mark" chalk-state}
    :village v))

(setv common
  #("notice the joke with jo"
    "where is the red card?"
    "try the slide with jo"
    "where is the red card?"
    "recover the card with jo"
    "where is the red card?"
    "raise the ramp with tari"
    "where is the red card?"
    "send the card with jo"
    "where is the red card?"
    "see the bench key with hamid"
    "where is the bench key?"
    "return the bench key with hamid"
    "where is the bench key?"))

(setv arch-route
  #("choose the arch with jo"
    "where is the red card?"
    "stand the arch with tari"
    "where is the red card?"
    "fit the card with jo"
    "where is the red card?"
    "leave the doorway with jo"))

(setv sail-route
  #("choose the sail with jo"
    "where is the red card?"
    "fold the sail for jo"
    "where is the red card?"
    "launch the sail with jo"
    "where is the red card?"
    "watch the landing with jo"))

(setv walkthroughs
  {"arch-end" (+ common arch-route)
   "sail-end" (+ common sail-route)})

(setv optional-common
  #("notice the joke with jo"
    "ask hamid about the steel key"
    "where is the red card?"
    "try the slide with jo"
    "where is the red card?"
    "ask jo about the joke"
    "ask tari about the first slide"
    "mark the patch with tari"
    "what did the visitor mark?"
    "recover the card with jo"
    "where is the red card?"
    "raise the ramp with tari"
    "where is the red card?"
    "send the card with jo"
    "where is the red card?"
    "ask jo about playing alone"
    "ask tari about the tap"
    "see the bench key with hamid"
    "where is the bench key?"
    "return the bench key with hamid"
    "where is the bench key?"))

(setv optional-walkthroughs
  {"arch-end" (+ optional-common arch-route)
   "sail-end" (+ optional-common sail-route)})
