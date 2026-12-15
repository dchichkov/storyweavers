"A sharp sound changes Sena's rehearsal on Whitepath."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "whitepath-parcel-shed-kit-inventory-board")
      shed (v.fact "whitepath-parcel-shed")
      street (v.fact "whitepath")
      lane (v.fact "haw-lane")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      usha (v.fact "usha-patel")
      tray "rehearsal-street-tray"
      stone "rehearsal-flat-stone"
      tin "rehearsal-small-tin"
      cloth "rehearsal-folded-cloth")

(assert (= (board.one "owner") shed.id))
(assert (and (= (board.attribute "base") "wood")
             (= (board.attribute "use") "list")
             (board.allowed? "lend" osman.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (shed.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get usha.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("whitepath-parcel-shed-kit-inventory-board"
                     "whitepath-parcel-shed" "whitepath" "haw-lane"
                     "osman-yildiz" "sena-yildiz" "usha-patel"))

(defn board-place [w] (at-item w board.id))
(defn tin-place [w] (at-item w tin))
(defn cloth-place [w] (at-item w cloth))

(defn sound-history [w]
  (cond
    (in "test-sound" w.story)
      "Usha first thought the sound was wood. Her test showed that the tin made the sharp snap."
    (in "steady-tin" w.story)
      "The tin snapped while Sena held it. Usha thought she had heard wood, but she has not tested that guess."
    True
      "The tin has just snapped in Sena's hand. Nobody has tested what Usha thought she heard."))

(defn loan-history [w]
  (if (in "borrow-board" w.story)
    "Osman agreed to a short loan and brought the shed's board out for the rehearsal."
    "Osman has not yet been asked to lend the shed's board."))

(defn cue-state [w]
  (cond
    (in "silent-end" w.story)
      "Sena has the board after the silent rehearsal."
    (in "sound-end" w.story)
      "Osman has the board after the timed sound rehearsal."
    (in "silent-line" w.story)
      "Sena has tried her line with a visible cue; the loan has not yet ended."
    (in "sound-line" w.story)
      "Sena has tried her line after the two sounds; the loan has not yet ended."
    (in "choose-silent" w.story)
      "The group chose a visible cue. The choice itself did not move the board."
    (in "choose-sound" w.story)
      "The group chose two timed sounds. The choice itself did not move the board."
    (in "compare-cues" w.story)
      "Usha has offered two ways to begin, but no cue has been chosen."
    True
      "The group has not yet chosen how to begin the line."))

(defn line-state [w]
  (cond
    (in "silent-line" w.story)
      "Sena gave the line after seeing the board rise."
    (in "sound-line" w.story)
      "Sena gave the line after the second sound."
    (in "try-line" w.story)
      "Sena tried the line after the snap and found that she had missed her own start."
    True
      "Sena has not yet tried the interrupted line again."))

(setv story-type
  (connected-story
    "Sena and the Sharp Second Sound"
    street.id
    "SNAP! A small tin closes in Sena's hand just as she starts a line. Usha jumps and misses the first words. Osman looks up from the shed door. Sena wants her little rehearsal to be heard, not simply made louder. The three are outside on Whitepath; the paved street carries the sound farther than Sena expected."
    "Help Sena make a new start, then settle who holds the borrowed board."
    {"silent-end" #("board-with-sena" "Sena holds the board for the next visible cue.")
     "sound-end" #("board-with-osman" "Osman holds the board while Sena keeps the two sounds.")}
    #(
      (Beat "steady-tin" "steady-tin" sena.id
        "Sena's fingers spring apart after the snap. You steady the little tin with her and set it on a tray beside the path. Its lid is shut; the sound has stopped. ‘I only meant to close it,’ she says. Usha lets out a breath. Osman smiles, but waits for Sena to tell him whether she wants to start again."
        "The tin is on the tray after its unexpected snap."
        :reveal #(#(tin tray))
        :pattern "steady the tin with ?thing")

      (Beat "test-sound" "test-sound" usha.id
        "‘I thought that was a board striking wood,’ Usha says. At your suggestion she taps the shut tin with a finger. The bright click carries across the paving. She tries a softer tap and hears the same sharp edge. ‘No, it was the tin. I was looking at Osman when it happened, and I guessed wrong.’ Sena listens without starting her line."
        "Usha tested and corrected her guess about the sound."
        :after #("steady-tin")
        :pattern "test the sound with ?thing")

      (Beat "try-line" "try-line" sena.id
        "You give Sena a quiet moment, then invite her to try the line she lost. ‘When the light comes up, wait for me,’ she says, and stops. She had begun before Usha was ready to listen. ‘I heard the snap again in my head,’ she says. ‘I want a start we can all notice, not a shout over it.’"
        "Sena tried the line and asked for a clear start."
        :after #("test-sound")
        :pattern "try the lost line with ?thing")

      (Beat "borrow-board" "borrow-board" osman.id
        "You ask Osman whether the shed's inventory board could make a visible cue. ‘It's for a list, but I can lend it for a moment,’ he says. He goes into the shed and comes back with the small wooden board. Its plain face catches the soft light. He hands it to you; he asks for it back after Sena has had her turn."
        "Osman lent the shed's board to the visitor for the rehearsal."
        :after #("try-line")
        :reveal #(#(board.id "pack"))
        :pattern "borrow the board from ?thing")

      (Beat "raise-board" "raise-board" sena.id
        "You raise the board where Sena can see it, then lower it again. Its rounded edge fits your hand, and the plain face is easy to see against your coat. Sena starts to speak on the lift, then laughs. ‘I was watching your hand, not listening to Usha. Could we agree on which part means begin?’ Usha raises a finger."
        "The visitor tried a visible movement with the borrowed board."
        :after #("borrow-board") :carry #(board.id)
        :pattern "raise the board for ?thing")

      (Beat "compare-cues" "compare-cues" usha.id
        "Usha holds up two fingers. ‘We could use the board rising as the start. Or I could make two small sounds, and Sena could begin after the second.’ Sena likes the stillness of the first idea but wants to hear the second. Osman says either will leave the board unmarked. You can choose which way they rehearse; nothing has moved yet."
        "Usha offered a visible start and a two-sound start."
        :after #("raise-board") :carry #(board.id)
        :pattern "compare the starts with ?thing")

      (Beat "choose-silent" "choose-silent" sena.id
        "You choose the visible start with Sena. She nods toward Usha. ‘Please watch the board, then watch me. I don't want you to have to guess which way I'm looking.’ Usha agrees to stand where she can see both. The board stays with you and the tin stays where it is. Sena waits for you to set the places."
        "The group chose a visible start without moving the board."
        :after #("compare-cues") :carry #(board.id) :group "start-choice"
        :pattern "choose the silent start with ?thing")

      (Beat "place-cloth" "place-cloth" usha.id
        "You lift the folded cloth from the tray and place it on the flat stone. Usha stands beside it, where she can see the board and Sena without turning her head. ‘That's much better,’ she says. ‘I can watch for the lift and still see your face.’ The tin remains on the tray; you keep hold of the board."
        "The cloth marks Usha's place beside the stone."
        :after #("choose-silent") :carry #(board.id)
        :reveal #(#(cloth stone))
        :pattern "mark the watching place with ?thing")

      (Beat "silent-line" "silent-line" sena.id
        "You lift the board once, slowly. Sena sees it rise and gives Usha her line: ‘When the light comes up, wait for me.’ This time she lets the last word rest in the air. Usha smiles instead of looking for the tin. Sena asks to hold the board for the next turn, so that Usha can try speaking too."
        "Sena spoke after the visible lift and offered Usha a turn."
        :after #("place-cloth") :carry #(board.id)
        :pattern "cue the quiet line for ?thing")

      (Beat "silent-end" "silent-end" sena.id
        "You hand the board to Sena. Osman watches the exchange and says, ‘All right, one more turn, then bring it back to me.’ Sena holds the plain face up for Usha to see. Usha takes a breath and tries the first word, then stops herself with a smile. ‘Not yet. I have to wait for your lift.’"
        "The visitor passed the borrowed board to Sena for one more turn."
        :after #("silent-line") :carry #(board.id)
        :reveal #(#(board.id sena.id))
        :pattern "hand the board to ?thing")

      (Beat "choose-sound" "choose-sound" usha.id
        "You choose the two-sound start with Usha. ‘Not the first sound,’ she says, tapping two fingers against her own palm. ‘The second tells Sena to begin.’ Sena repeats the count under her breath. Osman watches the board in your hands and asks that it not be used as a drum. The choice has not moved the tin or the board."
        "The group chose a two-sound start without moving the board."
        :after #("compare-cues") :carry #(board.id) :group "start-choice"
        :pattern "choose the two sounds with ?thing")

      (Beat "place-tin" "place-tin" usha.id
        "You ask Usha to set the tin on the flat stone, away from the cloth on the tray. She moves it there and gives its lid two light taps: click, click. The stone makes the second sound clear without making it louder. Sena lifts her head on the first and waits through the second. You still hold the borrowed board."
        "Usha moved the tin to the stone and tried two taps."
        :after #("choose-sound") :carry #(board.id)
        :reveal #(#(tin stone))
        :pattern "set the tapping place with ?thing")

      (Beat "sound-line" "sound-line" sena.id
        "Usha taps once, then once more. You hold the board still, and Sena begins after the second sound: ‘When the light comes up, wait for me.’ Usha hears every word. ‘I wanted to jump in after the first click,’ Sena says, ‘but waiting gave me time to breathe.’ Osman offers his hand for the board when you are ready."
        "Sena spoke after the second tap and found time to breathe."
        :after #("place-tin") :carry #(board.id)
        :pattern "follow the second sound with ?thing")

      (Beat "sound-end" "sound-end" osman.id
        "You pass the board back to Osman. He holds it against his coat, ready to return it to its hook in the shed. Usha taps the tin twice more, and Sena waits until the second click before she begins. ‘Now I can hear the space between them,’ Usha says. Osman listens to the line before he turns toward the door."
        "The visitor returned the borrowed board to Osman."
        :after #("sound-line") :carry #(board.id)
        :reveal #(#(board.id osman.id))
        :pattern "return the board to ?thing")

      (Beat "lane-listen" "lane-listen" lane.id
        "A few steps along Haw Lane, the sound of shoes on the road comes through clearly. The sharp snap can no longer be heard. From here the bend toward Whitepath leaves a little space between one set of steps and the next. You listen for that space before turning back. It is not the same as proving where every sound on the street came from."
        "The visitor listened to the spaces between steps on Haw Lane."
        :after #("steady-tin")
        :pattern "listen along ?thing")

      (Beat "ask-sena-line" "ask-sena-line" sena.id
        "‘It's a line I want to say without racing it,’ Sena explains. ‘When the light comes up, wait for me. The person hearing it needs time to want to wait.’ She tries the words softly, more to herself than to the street. ‘If I go too fast, even I can't hear where I meant to stop.’"
        "Sena explained why the space in her line matters."
        :after #("try-line")
        :pattern "ask ?thing why the line matters")

      (Beat "ask-usha-memory" "ask-usha-memory" usha.id
        "Usha points toward the shed door. ‘I was looking that way when I heard the snap. I didn't see what made it, so I filled in the missing part.’ She smiles at Sena. ‘That was my mistake. When I tapped the tin I heard the same sharp sound, and I had to change my mind.’ She does not claim to have seen the lid close."
        "Usha separated what she saw from what she guessed."
        :after #("test-sound")
        :pattern "ask ?thing what she noticed")

      (Beat "ask-osman-board" "ask-osman-board" osman.id
        "‘The board belongs to the shed,’ Osman says. ‘It's normally for the inventory list, and it has a hook there. I can lend it for this little try.’ He rubs his thumb across his own palm. ‘The edge is round and the wood is light. You don't need to write on it to make a clear signal.’"
        "Osman described the board and its ordinary use."
        :after #("borrow-board")
        :pattern "ask ?thing about the board")

      (Beat "ask-sena-listener" "ask-sena-listener" sena.id
        "Sena looks at Usha rather than at the shed. ‘I want the person listening to have a part,’ she says. ‘Not just stand there while I say the words.’ She lifts two fingers, then lets them fall. ‘A look or a sound can give us a shared start. After that, the words still need enough room to be heard.’"
        "Sena explained what she wants from her listener."
        :after #("try-line")
        :pattern "ask ?thing about her listener")

      (Beat "ask-usha-pause" "ask-usha-pause" usha.id
        "‘A pause can be useful,’ Usha says, ‘but I need to know where it ends.’ She holds out one hand, waits, then closes it. ‘That was too long for me to guess. If I can see a lift or hear a second tap, I have something to wait for.’ She keeps her voice low, so Sena can hear the words rather than their volume."
        "Usha described why a clear end to a pause helps her listen."
        :after #("compare-cues")
        :pattern "ask ?thing about the pause")

      (Beat "ask-osman-list" "ask-osman-list" osman.id
        "Osman tells you he uses the board for a list at the shed. ‘A list helps me keep my place. A cue can help Sena keep hers, though it doesn't have to be written down.’ He glances toward her. ‘She'll tell us if the start works for her. I can't decide that just by watching her mouth move.’"
        "Osman compared keeping a place on a list with finding a start."
        :after #("borrow-board")
        :pattern "ask ?thing about keeping a place")
    )
    :rooms [street.id lane.id shed.id]
    :closed [shed.id]
    :cast {osman.id street.id sena.id street.id usha.id street.id}
    :props {board.id shed.id tray street.id stone street.id tin sena.id cloth tray}
    :local {tray (Entity "feature" "the street tray" #("tray")
                   "A small tray beside the paved path.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the path, with room for the tin or cloth.")
            tin (Entity "feature" "the small tin" #("tin")
                  "A small tin with a lid that makes a sharp click.")
            cloth (Entity "feature" "the folded cloth" #("cloth")
                    "A folded cloth, easy to see against the stone.")}
    :fixtures [tray stone tin cloth]
    :open-holders {tray "on" stone "on"}
    :aliases {osman.id #("osman") sena.id #("sena") usha.id #("usha")
              board.id #("board" "inventory board")}
    :answers {"where is the board" board-place
              "where is the tin" tin-place
              "where is the cloth" cloth-place
              "what made the sound" sound-history
              "what did osman agree" loan-history
              "what is the cue" cue-state
              "what happened to the line" line-state}
    :village v))

(setv opening-commands
  #("steady the tin with sena"
    "test the sound with usha"
    "try the lost line with sena"
    "borrow the board from osman"
    "raise the board for sena"
    "compare the starts with usha"))

(setv silent-commands
  #("choose the silent start with sena"
    "mark the watching place with usha"
    "cue the quiet line for sena"
    "hand the board to sena"))

(setv sound-commands
  #("choose the two sounds with usha"
    "set the tapping place with usha"
    "follow the second sound with sena"
    "return the board to osman"))

(setv walkthroughs
  {"silent-end" (+ opening-commands silent-commands)
   "sound-end" (+ opening-commands sound-commands)})

(setv optional-walkthroughs
  {"silent-end"
   (+ #("steady the tin with sena"
        "go to haw lane"
        "listen along haw lane"
        "go to whitepath"
        "test the sound with usha"
        "ask usha what she noticed"
        "try the lost line with sena"
        "ask sena why the line matters"
        "ask sena about her listener"
        "borrow the board from osman"
        "ask osman about the board"
        "ask osman about keeping a place"
        "raise the board for sena"
        "compare the starts with usha"
        "ask usha about the pause")
      silent-commands)})
