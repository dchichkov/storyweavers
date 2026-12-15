"An old game takes a new turn on Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "eastgate-cob-lead")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      cob (v.fact "eastgate-cob")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row")
      road (v.fact "market-walk")
      tray "cob-game-tray"
      blue "cob-game-blue-patch"
      red "cob-game-red-patch"
      piece "cob-game-piece"
      slip "cob-game-clue-slip"
      stone "cob-game-stone"
      edge "cob-game-edge")

(assert (and (= (lead.one "owner") lia.id)
             (= (lead.one "used-with") cob.id)
             (= (lead.attribute "base") "nylon")
             (lead.allowed? "shift" lia.id)))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")
             (= (get cob.fields "pronouns") "it")))
(assert (and (in enzo.id (lia.targets "neighbor"))
             (in mel.id (lia.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("eastgate-cob-lead" "lia-kent" "mel-kent" "enzo-lane"
                     "eastgate-cob" "eastgate-25-milk-row" "milk-row" "market-walk"))

(defn piece-place [w] (at-item w piece))
(defn slip-place [w] (at-item w slip))
(defn lead-place [w] (at-item w lead.id))

(defn game-plan [w]
  (cond
    (in "old-finish" w.story) "Enzo's old middle has been played: blue, then red."
    (in "new-finish" w.story) "Mel's new middle has been played: tray, then blue."
    (in "old-red" w.story) "The old middle has reached red. Enzo hasn't called the finish yet."
    (in "old-blue" w.story) "The old middle has reached blue. Red comes next."
    (in "new-blue" w.story) "The new middle has reached blue. Mel hasn't called the finish yet."
    (in "new-tray" w.story) "The new middle has reached the tray. Blue comes next."
    (in "choose-old" w.story) "Enzo chose the old middle. The piece hasn't moved for that choice."
    (in "choose-new" w.story) "Mel chose a new middle. The piece hasn't moved for that choice."
    True "No middle has been chosen yet."))

(defn clue-knowledge [w]
  (cond
    (in "read-clue" w.story) "The slip says blue first, then red."
    (in "show-clue" w.story) "Enzo found a slip, but you haven't read its words."
    True "Enzo hasn't brought out the slip."))

(defn mistake-state [w]
  (if (in "wrong-turn" w.story)
    "Mel tried red first. Enzo remembered that the first stop was blue."
    "Mel hasn't tried a middle turn."))

(defn memory-state [w]
  (cond
    (in "read-clue" w.story) "Enzo remembered the first stop was blue; the slip supplied the rest."
    (in "show-clue" w.story) "Enzo remembered the first stop was blue and found a slip."
    (in "wrong-turn" w.story) "Enzo remembered the first stop was blue, but not what came next."
    True "Enzo remembers the beginning and end of the game, but not its middle."))

(setv story-type
  (connected-story
    "Enzo's Blue Before Red"
    street.id
    "A wooden game piece darts across the tray on Milk Row and taps Cob's boot. Cob blinks at it. Enzo, Lia's older neighbor, catches the piece before it can roll into the road. ‘I remember how this game starts,’ he says, ‘and how it ends. The middle has gone.’ Mel has an idea already. Lia holds Cob's brown lead and gives the three of you a little time before their walk."
    "Help Enzo and Mel find a middle for the game, then play it."
    {"old-finish" #("old-middle" "The game piece rests on the red patch after the recovered middle.")
     "new-finish" #("new-middle" "The game piece rests on the blue patch after Mel's new middle.")}
    #(
      (Beat "call-enzo" "call-enzo" enzo.id
        "‘Come and see,’ Enzo says, setting the piece on the tray. Two painted patches, blue and red, lie beside it on the pavement. He remembers starting at the tray and ending with a tap on it, but the stops between have slipped away. Mel crouches beside the patches. Lia smiles. ‘Cob and I can wait a little,’ she says, keeping the lead in her hand."
        "Enzo set out the remembered parts of his game."
        :pattern "call ?thing over the game")

      (Beat "wrong-turn" "try-red" mel.id
        "Mel points to red. ‘That one looks like the next stop.’ You slide the piece there for them. Enzo starts to nod, then catches his breath. ‘No, blue was first. I remember because I called it the sky stop.’ Mel's ears go pink. ‘I was looking at the brighter patch, not remembering,’ they admit. The piece stays on red until someone moves it."
        "Mel guessed red first; the piece moved to red."
        :after #("call-enzo")
        :reveal #(#(piece red))
        :pattern "try the red stop with ?thing")

      (Beat "show-clue" "show-clue" enzo.id
        "Enzo pats his pocket and brings out a small folded slip. ‘I wrote something down after our last game. I thought it was a shopping note.’ He unfolds it on the tray, face up. A breeze lifts one corner, and he holds it with a finger. ‘Have a quick read. I don't want the wind to carry it away.’ Mel leans closer without moving the piece."
        "Enzo placed his clue slip face up on the tray."
        :after #("wrong-turn")
        :reveal #(#(slip tray))
        :pattern "ask ?thing to show the note")

      (Beat "read-clue" "read-clue" slip
        "You bend over the slip while Enzo holds its corner. In pale blue pencil it says, ‘Blue first, then red.’ A small tap is drawn after the words. Enzo gives a quick laugh. ‘That's my writing. I was so sure I'd remember without it.’ Mel traces the air above the words, careful not to cover them, and repeats the two stops aloud."
        "The slip gave the middle as blue, then red."
        :after #("show-clue")
        :pattern "read ?thing for the middle")

      (Beat "pocket-clue" "pocket-clue" enzo.id
        "The breeze lifts the slip against Enzo's finger. He folds it and puts it back in his pocket before it can blow across the pavement. ‘There. We can still make a game even if we don't use my old note.’ Mel looks from the piece on red to the empty tray. Lia shifts her feet; Cob stands close to her, watching the movement."
        "Enzo put the clue slip back in his pocket."
        :after #("show-clue")
        :group "put-note-away" :reveal #(#(slip enzo.id))
        :pattern "ask ?thing to pocket the note")

      (Beat "choose-old" "choose-old" enzo.id
        "‘Let's use the middle we found,’ you suggest. Enzo nods. ‘Blue, then red. I want to feel the old game come back under my fingers.’ Mel agrees to call the stops, and Lia offers to give the final tap. Nobody touches the piece yet. It remains on red, where Mel's first guess sent it; the first proper stop will take a move."
        "Enzo chose the recovered middle; the piece stayed on red."
        :after #("read-clue" "pocket-clue")
        :group "middle-choice"
        :pattern "choose the old game with ?thing")

      (Beat "old-blue" "old-blue" piece
        "You slide the wooden piece off red and onto blue. It makes a soft scrape on the painted patch. ‘Sky stop,’ Enzo says, and his voice grows bright. Mel holds up one finger for the first stop. Cob turns its head at the scrape, then looks back at Lia. The tray is still empty, and the piece is plainly on blue."
        "The piece moved from red to blue for the old middle."
        :after #("choose-old")
        :reveal #(#(piece blue))
        :pattern "slide ?thing to the sky stop")

      (Beat "old-red" "old-red" piece
        "‘Now across,’ Mel says. You move the piece from blue to red. Enzo watches its short journey and taps his knee in time. ‘Yes, that's the bit I lost. The red stop came after the sky.’ Mel grins. The piece settles on the red patch, not on the tray; Lia lifts a finger above the tray, ready for the ending."
        "The piece moved from blue to red for the old middle."
        :after #("old-blue")
        :reveal #(#(piece red))
        :pattern "slide ?thing across to red")

      (Beat "old-finish" "finish-old" lia.id
        "Lia taps the empty tray once. Its little wooden sound carries over the pavement. Enzo gives Mel a bow, and they give an even deeper bow from their crouch. ‘I thought the bright one had to be first,’ they say. ‘It was a good wrong guess,’ Enzo replies. Cob noses toward Lia's boot, and she gives it room beside her while the piece remains on red."
        "Lia tapped the finish after the recovered middle."
        :after #("old-red")
        :pattern "invite ?thing to tap the old finish")

      (Beat "choose-new" "choose-new" mel.id
        "‘What if we make a middle of our own?’ you ask. Mel's face clears. ‘Tray, then blue. The tray can be a stop as well as the finish.’ Enzo considers the empty tray and nods. He would like to try their version rather than guess at his. The piece is still on red; choosing the new middle has not moved it."
        "Mel chose a new middle; the piece stayed on red."
        :after #("pocket-clue")
        :group "middle-choice"
        :pattern "choose a new game with ?thing")

      (Beat "new-tray" "new-tray" piece
        "You carry the little piece from red to the tray and set it down with a click. Mel listens to the sound. ‘That can be the first stop,’ they say. Enzo taps his knee once, then stops himself from tapping the tray. ‘Not the finish yet,’ he says. The red patch is clear, and the piece sits in the middle of the tray."
        "The piece moved from red to the tray for the new middle."
        :after #("choose-new")
        :reveal #(#(piece tray))
        :pattern "settle ?thing on the tray")

      (Beat "new-blue" "new-blue" piece
        "Mel points to blue, and you lift the piece from the tray to the patch. ‘A quiet stop after the loud one,’ they say. Enzo looks at the patch, thinking. ‘I like that I can hear where we are in your game.’ Lia and Cob wait together at the side. The piece stays on blue while Mel gets ready to call the finish."
        "The piece moved from the tray to blue for the new middle."
        :after #("new-tray")
        :reveal #(#(piece blue))
        :pattern "carry ?thing to the quiet stop")

      (Beat "new-finish" "finish-new" mel.id
        "Mel taps the empty tray once and then holds up both hands. ‘Finished! The piece doesn't have to come back for the tap.’ Enzo laughs at his own waiting hand. ‘You made me want to move it again.’ Mel shakes their head, pleased. Cob gives a small bark, and Lia laughs too. The piece remains on the blue patch, exactly where Mel left the last stop."
        "Mel tapped the finish after the new middle."
        :after #("new-blue")
        :pattern "invite ?thing to tap the new finish")

      (Beat "lead-talk" "lead-talk" lia.id
        "You ask Lia whether the brown strap could mark a line in the game. She curls her fingers around its firm grip. ‘I'd rather keep Cob's lead for the walk. It belongs to me, and I've brought it out ready for Cob.’ The plain nylon catches a little light. Mel points out that the space between the painted patches already makes a line to cross."
        "Lia kept Cob's lead for the walk."
        :after #("call-enzo")
        :pattern "ask ?thing about the brown lead")

      (Beat "walk-talk" "walk-talk" lia.id
        "Lia rubs a thumb along the lead. ‘I wanted a walk with Cob, but there's no need to rush this minute.’ Her voice is soft, and Cob stands close enough for her to watch it without leaning across the game. ‘Mel likes making things up. Enzo likes getting the old parts right. I want to see what the two of them do with that.’"
        "Lia explained why she is waiting with Cob."
        :after #("call-enzo")
        :pattern "ask ?thing about waiting")

      (Beat "mel-idea" "mel-idea" mel.id
        "Mel presses a fingertip against their knee. ‘I like the sound the piece makes on the tray. A stop doesn't have to look like the others, does it?’ Enzo tilts his head, interested. ‘Not if we're making a new game,’ he says. Mel smiles at the tray but leaves the piece wherever it is. They are offering an idea, not making a move."
        "Mel offered the tray as a possible stop."
        :after #("call-enzo")
        :pattern "ask ?thing for a different stop")

      (Beat "enzo-memory" "enzo-memory" enzo.id
        "Enzo holds out his hands, palms up. ‘I can remember tapping at the end. I can even hear the sound. The middle is harder.’ He laughs at himself, not at Mel. ‘I work with things I can measure, and I still lose a game between one stop and the next.’ He looks at the patches as if giving them another chance to speak."
        "Enzo described how the ending stayed in his memory."
        :after #("call-enzo")
        :pattern "ask ?thing about remembering")

      (Beat "mel-mistake" "mel-mistake" mel.id
        "‘I saw red and wanted to be quick,’ Mel says. They make a small circle in the air over the patch. ‘Enzo remembered blue when I tried it. That doesn't mean I knew what came after blue.’ Enzo nods. ‘It helped me find the part I did remember.’ Mel lets their hand fall back to their knee without touching the game piece."
        "Mel explained the red guess and what it brought back."
        :after #("wrong-turn")
        :pattern "ask ?thing about the red guess")

      (Beat "cob-watch" "cob-watch" lia.id
        "Cob's ears lift when the tray gives a small clack. Lia watches it look toward the sound, then toward her. ‘You heard that, didn't you?’ she says. She keeps hold of the lead and lets Cob stand beside her. Enzo lowers his voice for a moment; Mel answers in a whisper, as if it were a very important matter, and Enzo has to turn away to hide a smile."
        "Lia watched Cob notice the sound of the tray."
        :after #("call-enzo")
        :pattern "watch cob with ?thing")

      (Beat "clear-stone" "clear-stone" stone
        "A small stone rests on the edge of the tray. You lift it away and set it at the edge of the pavement, where it won't make an extra sound during a tap. Enzo had thought the tray was rattling by itself. He taps its bare edge and hears one clear note. ‘Oh! I thought the wood was to blame,’ he says, looking down at the stone."
        "The stone moved from the tray to the pavement edge."
        :after #("call-enzo")
        :reveal #(#(stone edge))
        :pattern "move ?thing to the pavement edge")

      (Beat "tap-tray" "tap-tray" tray
        "You tap the side of the tray with one finger. Mel answers with two light taps on their knee, and Enzo tries to copy them. His second tap comes early. ‘That can be another game,’ Mel says with a laugh. Lia joins the next round with a quiet tap against her boot. The game piece doesn't move; this is only a little tune while everyone thinks."
        "The group tried a short tapping tune."
        :after #("call-enzo")
        :pattern "tap a tune on ?thing")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {lia.id street.id mel.id street.id enzo.id street.id cob.id street.id}
    :props {lead.id lia.id
            tray street.id blue street.id red street.id edge street.id
            piece tray slip None stone tray}
    :local {tray (Entity "feature" "the game tray" #("tray")
                    "A small wooden tray makes a clear sound when tapped.")
            blue (Entity "feature" "the blue patch" #("blue patch")
                    "A blue painted patch on the pavement.")
            red (Entity "feature" "the red patch" #("red patch")
                    "A red painted patch on the pavement.")
            edge (Entity "feature" "the pavement edge" #("edge")
                    "The edge of the pavement beside the game.")
            piece (Entity "feature" "the game piece" #("piece")
                    "A small wooden piece, smooth enough to slide.")
            slip (Entity "feature" "the clue slip" #("slip" "note")
                    "Pale writing says: blue first, then red. A small tap is drawn after the words.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone that can make an extra sound against the tray.")}
    :fixtures [lead.id tray blue red edge piece slip stone]
    :open-holders {tray "on" blue "on" red "on" edge "on"}
    :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")
              cob.id #("cob") lead.id #("lead")}
    :answers {"where is the game piece" piece-place
              "where is the clue slip" slip-place
              "where is cobs lead" lead-place
              "what is the game plan" game-plan
              "what does the clue say" clue-knowledge
              "what happened with the red guess" mistake-state
              "what does enzo remember" memory-state}
    :village v))

(setv common
  #("call enzo over the game"
    "where is the game piece"
    "try the red stop with mel"
    "where is the game piece"
    "where is the clue slip"
    "ask enzo to show the note"
    "where is the clue slip"))

(setv old-route
  #("examine clue slip"
    "read clue slip for the middle"
    "where is the clue slip"
    "ask enzo to pocket the note"
    "where is the clue slip"
    "where is the game piece"
    "choose the old game with enzo"
    "where is the game piece"
    "slide game piece to the sky stop"
    "where is the game piece"
    "slide game piece across to red"
    "where is the game piece"
    "invite lia to tap the old finish"))

(setv new-route
  #("ask enzo to pocket the note"
    "where is the clue slip"
    "where is the game piece"
    "choose a new game with mel"
    "where is the game piece"
    "settle game piece on the tray"
    "where is the game piece"
    "carry game piece to the quiet stop"
    "where is the game piece"
    "invite mel to tap the new finish"))

(setv walkthroughs
  {"old-finish" (+ common old-route)
   "new-finish" (+ common new-route)})

(setv optional-walkthroughs
  {"old-finish"
   (+ common
      #("ask lia about the brown lead"
        "ask lia about waiting"
        "ask mel about the red guess"
        "move small stone to the pavement edge"
        "tap a tune on game tray")
      old-route)
   "new-finish"
   (+ common
      #("ask mel for a different stop"
        "ask enzo about remembering"
        "watch cob with lia"
        "move small stone to the pavement edge"
        "tap a tune on game tray")
      new-route)})
