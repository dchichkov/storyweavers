"A key ring and a hoop on Rose Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "will-day-key-ring")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      home (v.fact "primrose-27-rose-bend")
      street (v.fact "rose-bend")
      road (v.fact "primrose-road")
      pip "bend-game-pip"
      hoop "bend-game-hoop"
      gutter "bend-game-gutter"
      tray "bend-game-tray"
      beanbag "bend-game-beanbag"
      chalk "bend-game-chalk"
      line "bend-game-line")

(assert (and (= (ring.one "owner") will.id)
             (ring.allowed? "take" will.id)
             (ring.allowed? "lend" will.id)
             (ring.allowed? "shift" will.id)))
(assert (and (= (ring.attribute "base") "steel")
             (= (get ring.fields "slot") "hook")
             (= (ring.one "kept-at") home.id)))
(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (will.one "home") home.id)
             (= (tari.one "home") home.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("will-day-key-ring" "will-day" "tari-day"
                     "primrose-27-rose-bend" "rose-bend" "primrose-road"))

(defn ring-place [w] (at-item w ring.id))
(defn hoop-place [w] (at-item w hoop))
(defn bag-place [w] (at-item w beanbag))
(defn chalk-place [w] (at-item w chalk))

(defn line-place [w]
  (if (in "draw-line" w.story)
    "The chalk line is on Rose Bend."
    "The chalk line has not been drawn yet."))

(defn pip-attempt [w]
  (cond
    (in "roll-lane" w.story)
    "Pip first sent the hoop into the gutter. Later, Pip guided it along the chalk line."
    (in "toss-bag" w.story)
    "Pip first sent the hoop into the gutter. Later, Pip sent the bean bag into the hoop on the tray."
    (in "try-roll" w.story)
    "Pip tried to roll the hoop alone, but it went into the gutter."
    True "Pip has not yet tried the roll you came to watch."))

(defn game-plan [w]
  (cond
    (in "roll-lane" w.story) "Pip has guided the hoop along the chalk line."
    (in "set-hoop" w.story) "The hoop is on the tray for Pip's bean bag game."
    (in "choose-roll" w.story) "Pip chose the chalk line; the hoop has not been rolled along it yet."
    (in "choose-toss" w.story) "Pip chose the tray game; the hoop has not been set on the tray yet."
    (in "compare-games" w.story) "Pip can choose the chalk line or the tray game."
    True "Pip has not yet chosen a new game."))

(defn key-plan [w]
  (cond
    (in "lend-pip" w.story) "Will lent his key ring to Pip to hold, not to use as a toy."
    (in "lend-visitor" w.story) "Will lent you his key ring to hold while his hands are busy."
    (in "key-talk" w.story) "Will will decide whom to lend his key ring to. It is not a play ring."
    True "Will has not yet discussed lending his key ring."))

(setv story-type
 (connected-story
  "Pip's Hoop and Will's Key Ring"
  street.id
  "A wooden hoop skips across Rose Bend and bumps Will's boot. Pip runs after it, stops, and says, ‘I can do it myself!’ Will catches his balance, his small key ring in one hand. Tari comes over with a tray. The hoop is still on the pavement, and Pip is already setting it upright for another try."
  "Help Pip find a game to play independently, and let Will decide who will hold his key ring."
  {"roll-end" #("keys-with-pip" "Pip has the borrowed key ring; the wooden hoop rests on the chalk line.")
   "toss-end" #("keys-with-visitor" "You have the borrowed key ring; the hoop and bean bag remain on the tray.")}
  #((Beat "meet-pip" "meet-pip" pip
     "Pip puts both hands on the hoop and gives it a little wobble. ‘It went nearly all the way to the bend before,’ Pip says. ‘I want to make it go where I mean, without someone holding it for me.’ Will lifts his boot out of the way. Tari sets his tray on the pavement and watches Pip with a small smile."
     "Pip wants to guide the hoop independently."
     :pattern "hear the hoop plan from ?thing")
    (Beat "key-talk" "key-talk" will.id
     "Will opens his hand for a moment. His small steel key ring has a dull shine in the soft light. ‘It came off the hook at home with me,’ he says. ‘It's for opening locks, not for rolling about. I can lend it, but please ask me first.’ He closes his fingers around it again as Pip sets the wooden hoop on edge."
     "Will explained that he decides about lending his key ring."
     :after #("meet-pip") :pattern "ask ?thing about his key ring")
    (Beat "try-roll" "try-roll" pip
     "Pip gives the hoop a firm push. For a few steps it runs straight, then tips toward the low curb and drops into the gutter with a wooden clack. ‘Oh. I thought a harder push would keep it up,’ Pip says. Tari had thought so too. He bends to see the hoop lying flat, with one edge against the drain."
     "Pip's hard push sent the hoop into the gutter."
     :after #("key-talk") :reveal #(#(hoop gutter))
     :pattern "invite ?thing to try a roll")
    (Beat "rescue-hoop" "rescue-hoop" hoop
     "You lift the wooden hoop from the gutter and hand it back to Pip. A little grit falls from its edge onto the pavement. Pip rubs the wood with a thumb and turns it over. ‘It didn't break,’ Pip says, and sounds pleased and a little surprised. Tari looks at the curb again. ‘I was wrong about that hard push,’ he admits."
     "You recovered the hoop and handed it to Pip."
     :after #("try-roll") :reveal #(#(hoop pip))
     :pattern "lift ?thing from the gutter")
    (Beat "borrow-chalk" "borrow-chalk" tari.id
     "Tari takes a short piece of chalk from his pocket and offers it to you. ‘I brought it to mark a place for the tray,’ he says. ‘You can use it to make Pip a line instead.’ Pip holds the hoop close and studies the pavement. Will moves a boot aside so you have a clear patch to draw on."
     "Tari lent you the chalk."
     :after #("rescue-hoop") :reveal #(#(chalk "pack"))
     :pattern "borrow chalk from ?thing")
    (Beat "draw-line" "draw-line" chalk
     "You draw a pale line along the pavement, away from the gutter. The chalk makes a dry, soft scrape. Pip follows it with one finger, then holds the hoop above its near end. ‘I could follow that slowly,’ Pip says. Tari points to the tray. ‘Or lay the hoop flat here and throw the bean bag into it.’ Neither has moved the hoop yet."
     "You drew a line away from the gutter."
     :after #("borrow-chalk") :carry #(chalk) :reveal #(#(line street.id))
     :pattern "draw a lane with ?thing")
    (Beat "compare-games" "compare-games" pip
     "Pip thinks about the two places. The chalk line offers a roll with room to guide the hoop. The tray offers a still target for the little bean bag Pip brought along. ‘I want to do the playing,’ Pip says. ‘You can help me start, but don't do my turn.’ Will nods. ‘Which one would you like to try now?’"
     "Pip compared a guided roll with a bean bag throw."
     :after #("draw-line") :pattern "compare the two games with ?thing")

    (Beat "choose-roll" "choose-roll" pip
     "‘The line,’ Pip says. ‘I want to see if a little push works better.’ Pip also asks whether Will might lend the key ring for a moment afterward. ‘I can hold it while you get your hands free.’ Will says he will consider it after the roll. The hoop stays in Pip's hands; choosing has not sent it anywhere."
     "Pip chose the roll and asked about holding the keys afterward."
     :after #("compare-games") :group "game-choice"
     :pattern "choose the line with ?thing")
    (Beat "roll-lane" "roll-lane" pip
     "Pip sets the hoop at the near end of the line and gives it a gentle push. It leans, so Pip walks beside it and touches the edge once with a fingertip. This time it follows the pale mark before settling flat on the line. ‘I did touch it,’ Pip says. ‘I didn't say it had to roll all by itself.’"
     "Pip guided the hoop along the line."
     :after #("choose-roll") :reveal #(#(hoop line))
     :pattern "watch ?thing guide the hoop")
    (Beat "roll-witness" "roll-witness" tari.id
     "Tari crouches beside the line, leaving the hoop where Pip stopped it. ‘I saw that little touch,’ he says. ‘It turned the edge before the hoop reached the curb.’ Pip grins. ‘I could feel it tipping.’ Will opens his paint-marked hand, then closes it again around the key ring. He listens while Pip asks to hold it for him."
     "Tari noticed how Pip corrected the hoop."
     :after #("roll-lane") :pattern "hear the small turn from ?thing")
    (Beat "lend-pip" "lend-pip" will.id
     "Will holds out the key ring. ‘You may hold it for me while I get the chalk back,’ he tells Pip. ‘It's not part of the game.’ Pip opens a palm, and Will places the small steel ring there. Pip closes a hand around it rather than putting it with the wooden hoop. Will reaches toward you for the chalk."
     "Will lent his key ring to Pip to hold."
     :after #("roll-witness") :reveal #(#(ring.id pip))
     :pattern "ask ?thing to lend the keys to pip")
    (Beat "roll-end" "roll-end" pip
     "Pip holds up a closed hand. ‘I've got your keys, Will. The hoop can stay on the line until you're ready for another turn.’ Will smiles and asks to have the ring back when he needs it. The wooden hoop lies where Pip guided it, not in the gutter. Tari looks from the line to the curb and gives Pip a nod."
     "Pip holds Will's borrowed key ring after the roll."
     :after #("lend-pip") :pattern "finish the rolling game with ?thing")

    (Beat "choose-toss" "choose-toss" pip
     "‘The tray,’ Pip says. ‘Then I can aim the bean bag and fetch it myself.’ Pip would rather keep both hands free for the game than hold Will's keys. You offer to hold the ring if Will agrees, and he says he will decide when the game is ready. Pip still has the wooden hoop; it has not been laid down yet."
     "Pip chose the tray and you offered to hold the keys."
     :after #("compare-games") :group "game-choice"
     :pattern "choose the tray with ?thing")
    (Beat "set-hoop" "set-hoop" pip
     "Pip carries the hoop to Tari's low tray and lays it flat on top. The wooden circle takes up most of the tray, leaving a narrow edge around it. Tari starts to reach out, then lets his hand fall. ‘That's your place to aim at,’ he says. Pip steps back with the bean bag, looking from it to the middle of the hoop."
     "Pip placed the hoop on the tray."
     :after #("choose-toss") :reveal #(#(hoop tray))
     :pattern "set the target with ?thing")
    (Beat "toss-bag" "toss-bag" pip
     "Pip swings one arm and lets the bean bag go. It clips the hoop, hops over the wooden edge, and lands inside the circle on the tray. ‘That counts!’ Pip says. Tari laughs. ‘It does to me.’ Pip walks over to see where it stopped, then leaves it there for Will to see. Neither adult has taken the bean bag."
     "Pip sent the bean bag into the hoop on the tray."
     :after #("set-hoop") :reveal #(#(beanbag tray))
     :pattern "watch ?thing toss the beanbag")
    (Beat "lend-visitor" "lend-visitor" will.id
     "Will looks at the bean bag inside the hoop and smiles. ‘You were right to ask for a turn, Pip.’ He turns to you. ‘Would you hold my key ring while I get the chalk back?’ With your agreement, he places the small steel ring in your hand. Pip keeps both hands free and points out the place where the bean bag clipped the hoop."
     "Will lent his key ring to you to hold."
     :after #("toss-bag") :reveal #(#(ring.id "pack"))
     :pattern "ask ?thing to lend you the keys")
    (Beat "toss-end" "toss-end" pip
     "Pip points to the bean bag, still inside the hoop on Tari's tray. ‘Next time I want to land it without touching the edge.’ Tari says he would like to see that, but he leaves the next throw to Pip. Will asks you to keep the key ring for a moment while he gets the chalk. The little steel ring rests in your hand."
     "You hold Will's borrowed key ring after Pip's throw."
     :after #("lend-visitor") :pattern "finish the tossing game with ?thing")

    (Beat "gutter-memory" "gutter-memory" pip
     "Pip looks toward the curb and makes a small curve in the air with one finger. ‘It went that way after I pushed hard,’ Pip says. ‘I couldn't get around to it before it tipped.’ Pip is not claiming that every roll will go the same way. The sound of the wooden edge against the drain is still easy to remember."
     "Pip described the first roll into the gutter."
     :after #("try-roll") :pattern "ask ?thing about the first roll")
    (Beat "tari-mistake" "tari-mistake" tari.id
     "Tari rubs a finger covered in chalk against his thumb. ‘I told Pip a hard push might help. Then I saw the hoop turn toward the curb.’ He gives a short laugh at himself. ‘A baker can be wrong about a hoop. I like being able to see what it actually did, instead of saying my idea must have been right.’"
     "Tari admitted that his idea about the hard push was wrong."
     :after #("rescue-hoop") :pattern "ask ?thing about his guess")
    (Beat "will-hook" "will-hook" will.id
     "‘At home I keep my key ring on a hook,’ Will says. ‘Today I brought it out with me.’ He makes a small oval with his finger. ‘It's easy to hide in a hand, and it isn't much like that big wooden hoop, even if both have a hole in the middle.’ Pip holds two fingers apart to show the difference in size."
     "Will described where he normally keeps the key ring."
     :after #("key-talk") :pattern "ask ?thing about the hook")
    (Beat "pip-rules" "pip-rules" pip
     "‘A turn can be slow,’ Pip says. ‘It doesn't have to be the same as yours. I want to choose where to aim and see what happens.’ Tari agrees that a line and a target make different games. Will says he likes watching the attempt as much as seeing where a thing ends up. Pip looks at the tray, thinking."
     "Pip explained what an independent turn means to Pip."
     :after #("compare-games") :pattern "ask ?thing about a turn"))
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {will.id street.id tari.id street.id pip street.id}
  :props {ring.id will.id hoop street.id gutter street.id tray street.id
          beanbag pip chalk tari.id line None}
  :local {pip (Entity "person" "Pip" #("pip")
                      "Pip is a child with a quick voice and a wish to play independently.")
          hoop (Entity "feature" "the wooden hoop" #("hoop" "wooden hoop")
                       "A wooden hoop large enough to roll or lay flat.")
          gutter (Entity "feature" "the gutter" #("gutter")
                         "A shallow gutter runs beside the low curb.")
          tray (Entity "feature" "the low tray" #("tray" "low tray")
                       "Tari's low wooden tray has an open top.")
          beanbag (Entity "feature" "the beanbag" #("beanbag")
                          "Pip's small, soft bean bag.")
          chalk (Entity "feature" "the chalk" #("chalk")
                        "A short piece of pale chalk.")
          line (Entity "feature" "the chalk line" #("line" "chalk line")
                       "A pale line on the pavement, away from the gutter.")}
  :details {street.id "Rose Bend has a low curb and a paved walk. A drain sits beside the gutter."
            road.id "Primrose Road joins Rose Bend."
            home.id "The blue-trimmed home at 27 Rose Bend."
            ring.id "A small, dull steel key ring with a round edge."
            will.id "Will Day is a painter with a bright voice."
            tari.id "Tari Day is a baker with a quick smile."}
  :aliases {will.id #("will") tari.id #("tari") ring.id #("key ring" "keys")}
  :fixtures [ring.id hoop gutter tray beanbag chalk line]
  :open-holders {gutter "in" tray "on" line "on"}
  :answers {"where is wills key ring" ring-place
            "where is the wooden hoop" hoop-place
            "where is the beanbag" bag-place
            "where is the chalk" chalk-place
            "where is the chalk line" line-place
            "what did pip try" pip-attempt
            "what is the game plan" game-plan
            "what did will say about the keys" key-plan}
  :village v))

(setv common
  #("hear the hoop plan from pip"
    "ask will about his key ring"
    "where is the wooden hoop"
    "invite pip to try a roll"
    "where is the wooden hoop"
    "what did pip try"
    "where is the wooden hoop"
    "lift hoop from the gutter"
    "where is the wooden hoop"
    "where is the chalk"
    "borrow chalk from tari"
    "where is the chalk"
    "where is the chalk line"
    "draw a lane with chalk"
    "where is the chalk line"
    "compare the two games with pip"))

(setv roll-route
  #("choose the line with pip"
    "what is the game plan"
    "where is the wooden hoop"
    "watch pip guide the hoop"
    "where is the wooden hoop"
    "hear the small turn from tari"
    "where is wills key ring"
    "ask will to lend the keys to pip"
    "where is wills key ring"
    "finish the rolling game with pip"))

(setv toss-route
  #("choose the tray with pip"
    "what is the game plan"
    "where is the wooden hoop"
    "set the target with pip"
    "where is the wooden hoop"
    "where is the beanbag"
    "watch pip toss the beanbag"
    "where is the beanbag"
    "where is wills key ring"
    "ask will to lend you the keys"
    "where is wills key ring"
    "finish the tossing game with pip"))

(setv walkthroughs
  {"roll-end" (+ common roll-route)
   "toss-end" (+ common toss-route)})

(setv optional-walkthroughs
  {"roll-end" (+ common
                  #("ask pip about the first roll"
                    "ask tari about his guess"
                    "ask will about the hook"
                    "ask pip about a turn")
                  roll-route)})
