(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "luka-pond-pencil")
      luka (v.fact "luka-pond")
      aled (v.fact "aled-pond")
      irma (v.fact "irma-pond")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      road (v.fact "northmere-lane"))

(assert (and (= (pencil.one "owner") luka.id)
             (pencil.allowed? "lend" luka.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (= (get luka.fields "pronouns") "he")
             (= (get aled.fields "pronouns") "he")))
(assert (= (get irma.fields "pronouns") "she"))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("luka-pond-pencil" "luka-pond" "aled-pond" "irma-pond"
                     "northmere-27-basin-edge" "basin-edge" "northmere-lane")
      card "pond-song-card"
      board "pond-song-board"
      stand "pond-song-stand"
      strip "pond-song-strip")

(defn pencil-place [w] (at-item w pencil.id))
(defn card-place [w] (at-item w card))

(defn card-words [w]
  (cond
    (in "separate" w.story)
      "The private line is on the separate strip with Luka. The card has the waiting line."
    (in "fold" w.story)
      "The waiting line is outside the fold. Luka's private line is inside."
    (in "write-line" w.story)
      "The waiting line is on one side. Luka's private line is on the other, near one edge."
    True
      "Luka's private line is on the card. The other side has no waiting line yet."))

(defn private-news [w]
  (cond
    (in "hear-irma" w.story)
      "Luka let Irma read that he is nervous about singing. Aled and you knew earlier."
    (in "deliver" w.story)
      "Aled and you know Luka is nervous. Irma has the folded card but has not read it yet."
    (in "listen" w.story)
      "Luka told you and Aled that he is nervous about singing. Irma has not heard that from you."
    True
      "You have not yet heard what Luka wants to keep private."))

(defn call-state [w]
  (if (in "stop-call" w.story)
    "Aled called that Luka had a note. Irma heard that much; he stopped before reading the note."
    "Aled has called that Luka has a note. He is about to read more."))

(defn plan-state [w]
  (cond
    (in "post-card" w.story)
      "The waiting line is on the stand. Luka has the strip with his private line."
    (in "deliver" w.story)
      "Irma has the folded card. Its private line went to her, not onto the stand."
    (in "separate" w.story)
      "Luka has the private strip. The card has not yet been placed on the stand."
    (in "fold" w.story)
      "The card is folded on the board. Irma has not yet received it."
    (in "choose-public" w.story)
      "Luka chose a public waiting line. The card is still together on the board."
    (in "choose-private" w.story)
      "Luka chose to send the folded card to Irma. It is still on the board."
    (in "discuss" w.story)
      "Luka can send the card to Irma or make a public waiting line without his private words."
    True
      "Luka has not chosen how to send his message."))

(setv story-type
  (connected-story
    "Luka's Almost Loud Note"
    street.id
    "Aled's voice carries over Basin Edge: ‘Luka has a note!’ Across the paved street, Irma turns. Aled lifts a folded card and draws breath to read it. Luka catches his sleeve. ‘Wait. Not all of it!’ A little wooden pencil is in Luka's hand. Aled looks from the card to his boy, then toward the people who could hear him."
    "Help Luka decide what Irma and the street should hear, and carry out his choice."
    {"private-end" #("card-for-irma" "Irma keeps the folded card while Luka gets ready to sing.")
     "public-end" #("waiting-line" "The waiting line stays on the stand; Luka keeps the private strip.")}
    #(
      (Beat "stop-call" "stop-call" aled.id
        "You catch Aled's eye and hold up a hand. He closes his mouth before he reads from the card. Irma has heard the first call, though. ‘A note?’ she asks from the other side. Aled's ears go pink. ‘I thought I was helping,’ he says quietly. Luka pulls his sleeve down and looks at the folded card."
        "Aled stopped before reading, but Irma heard that Luka has a note."
        :pattern "catch ?thing before he reads")

      (Beat "listen" "listen-luka" luka.id
        "Luka draws you and Aled close. ‘I want to sing for Irma. But I'm afraid my voice will shake.’ He wrote that on the card for Aled, not for the whole street. He presses his lips together, then adds, ‘Irma can know. I just don't want everyone to hear it in Aled's big voice.’ Aled nods without calling across."
        "Luka shared his wish and said who may hear his private concern."
        :after #("stop-call") :pattern "listen close to ?thing")

      (Beat "settle" "settle-card" aled.id
        "Aled sets the folded card face down on a small board beside them. Its blank outside catches the soft light. ‘I thought the whole note was for calling out,’ he says. ‘I didn't look inside first.’ Irma is still waiting across the street. Aled gives her a little wave, but this time he keeps his voice to himself."
        "Aled put the folded card on the board."
        :after #("listen") :reveal #(#(card board))
        :pattern "settle the card with ?thing")

      (Beat "compare" "compare-sides" luka.id
        "Luka opens the card on the board and shows you the two sides. His private line is close to one edge; the other side is blank. ‘We could write what people do need to know here,’ he says. His finger stays below the words, leaving a clear space. The paper bends at the fold but doesn't tear."
        "Luka showed where the private line and the blank side are."
        :after #("settle") :pattern "compare the sides with ?thing")

      (Beat "lend" "lend-pencil" luka.id
        "‘May I borrow your pencil?’ you ask. Luka turns it in his fingers. The cream wood is smooth and the gray trim catches a little light. ‘Yes, for the card,’ he says, and sets it on the board for you. ‘Please give it back when you've written.’ Aled stands by the board while Luka holds one corner of the card flat."
        "Luka lent his pencil for the card."
        :after #("compare") :reveal #(#(pencil.id board))
        :pattern "ask ?thing to lend his pencil")

      (Beat "write-line" "write-waiting" luka.id
        "You write ‘Please wait here for a song’ on the blank side. Luka reads the line over your shoulder. ‘That says enough for everyone,’ he says. He points to his private words on the other side, close to the edge. ‘Those aren't part of the call.’ Aled tests the public line in a whisper, not a street voice."
        "The card now has a public waiting line as well as Luka's private line."
        :after #("lend") :carry #(pencil.id)
        :pattern "write the waiting line with ?thing")

      (Beat "return-pencil" "return-pencil" luka.id
        "You offer the pencil back. Luka takes it and turns it once in his right hand, looking at the new line. ‘It fits,’ he says. Aled smiles. The card remains open on the board while Luka holds his pencil; giving it back has not sent the note anywhere. Irma waits by the far curb, watching the three of you."
        "Luka has his pencil back."
        :after #("write-line") :carry #(pencil.id)
        :reveal #(#(pencil.id luka.id))
        :pattern "return the pencil to ?thing")

      (Beat "discuss" "weigh-ways" luka.id
        "Luka looks from Irma to the small stand beside the board. ‘We could fold it and give it just to her,’ he says. ‘Or we could tear off my line and put the waiting words on the stand for everyone.’ Aled studies the fold. ‘Either way, I won't read your bit out.’ Luka asks you to help him choose."
        "Luka offered a private card or a public line with the private edge removed."
        :after #("return-pencil") :pattern "weigh the two ways with ?thing")

      (Beat "choose-private" "choose-private" luka.id
        "You suggest sending the folded card to Irma alone. Luka nods. ‘She can read the bit about my voice. She knows what a shaky song sounds like.’ Aled moves his hand away from the stand. The card is still open on the board; Luka has chosen who may read it, but nobody has folded or carried it yet."
        "Luka chose a card for Irma; the card has not moved."
        :after #("discuss") :group "message-choice"
        :pattern "choose the folded card with ?thing")

      (Beat "fold" "fold-for-irma" luka.id
        "You fold the card along its old crease with Luka. The waiting line faces out, and the line about his shaking voice is tucked inside. Luka runs a finger along the edge. ‘She can open it herself,’ he says. The folded card stays on the board for now. Aled holds the board steady, taking care not to cover the writing."
        "The card is folded with the private line inside."
        :after #("choose-private") :pattern "fold the card with ?thing")

      (Beat "deliver" "deliver-card" irma.id
        "You carry the folded card across the street and offer it to Irma. She takes it by the corners. ‘Aled made that sound very important,’ she says, looking at the waiting line outside. You tell her Luka wants her to open it herself. She holds the card closed for a moment and looks across at him."
        "Irma received the folded card but has not read inside."
        :after #("fold") :reveal #(#(card irma.id))
        :pattern "deliver the folded card to ?thing")

      (Beat "hear-irma" "hear-irma" irma.id
        "Irma opens the card and reads the private line without saying it aloud. Her face relaxes. ‘Tell him I'll listen to every shaky bit,’ she says. She folds the card again and holds it close. Across the street Luka sees her smile. He lifts one hand, and Irma lifts hers, but she leaves the words between the two of them."
        "Irma read Luka's private line without calling it out."
        :after #("deliver") :pattern "hear the quiet answer from ?thing")

      (Beat "private-end" "finish-private" luka.id
        "You tell Luka what Irma said. He takes a breath and lets it out slowly. Aled stands beside him, hands at his sides, while Irma waits with the folded card. Luka walks toward her, then turns back with a quick smile. ‘If my voice shakes,’ he says softly, ‘perhaps it can shake in time.’"
        "Luka goes to sing for Irma, who keeps his folded card."
        :after #("hear-irma") :pattern "finish the quiet message with ?thing")

      (Beat "choose-public" "choose-public" luka.id
        "You suggest a public waiting line, with Luka's own words kept apart. Luka taps the edge where his private line sits. ‘We can tear that bit off first. Then the rest can stand where people can read it.’ Aled nods, but neither of them touches the paper yet. The whole card remains open on the board."
        "Luka chose a public line; the card is still whole."
        :after #("discuss") :group "message-choice"
        :pattern "choose the waiting line with ?thing")

      (Beat "separate" "separate-strip" luka.id
        "Luka holds the card flat while you tear slowly along the blank space beside his private line. The paper makes a little rasp. He takes the narrow strip with his words on it; the larger piece, with the waiting line, stays on the board. He checks both pieces. ‘Good. You can't read my bit on that one now.’"
        "The private strip is with Luka; the waiting card remains on the board."
        :after #("choose-public") :reveal #(#(strip luka.id))
        :pattern "separate the private edge with ?thing")

      (Beat "post-card" "post-waiting" aled.id
        "You lift the larger piece from the board and set it on the small stand, with the waiting line facing the street. Aled holds the stand until it sits straight. He leans down to read from the same side as a passerby. ‘Only the waiting words,’ he says. Luka keeps the private strip in his hand."
        "The waiting card is visible on the stand; Luka holds the private strip."
        :after #("separate") :reveal #(#(card stand))
        :pattern "set the waiting card with ?thing")

      (Beat "call-irma" "call-irma" irma.id
        "You call Irma over to see the stand. She crosses and reads the waiting line. ‘A song? Then I can wait,’ she says. Aled opens his mouth, catches Luka's eye and closes it again. Irma notices, but she doesn't ask about the strip in Luka's hand. She finds a place beside the stand where she can see him."
        "Irma read the public waiting line."
        :after #("post-card") :pattern "call ?thing to the waiting line")

      (Beat "public-end" "finish-public" luka.id
        "Luka stands where Irma can see him. The card on the stand asks people to wait for a song; the little strip stays in his hand. Aled takes a breath as if to make another call, then gives a small bow instead. Luka grins at him. ‘Your quiet voice is getting very loud,’ he says softly."
        "The public line stays on the stand and Luka keeps his private strip."
        :after #("call-irma") :pattern "finish the waiting line with ?thing")

      (Beat "distance" "ask-distance" irma.id
        "Irma cups a hand behind her ear and laughs. ‘I heard Aled say there was a note. Then he went as quiet as a closed door.’ She doesn't know what is in it, and she doesn't ask you to tell her. ‘I'll wait until someone is ready,’ she says. A breeze moves a curl across her cheek."
        "Irma heard Aled's first call and agreed to wait."
        :after #("stop-call") :pattern "ask ?thing what carried across")

      (Beat "mistake" "ask-mistake" aled.id
        "Aled rubs the back of his neck. ‘I saw a folded note and thought it was all meant for the street. I should have asked Luka first.’ He glances across at Irma. ‘She heard that there was a note, so I can't make that call go away. Still, I stopped before I read the words inside.’"
        "Aled explained his mistake and the call Irma already heard."
        :after #("stop-call") :pattern "ask ?thing about his first call")

      (Beat "wood" "ask-wood" luka.id
        "Luka says he likes the way the small pencil sits in his hand. ‘It's wood, and it doesn't roll quite like a round one,’ he says. He makes a little oval in the air with his finger. ‘I use it for writing, not for pointing at people.’ Aled moves his own finger out of the way and gives him a small bow."
        "Luka described the pencil he uses for writing."
        :after #("lend") :pattern "ask ?thing about the wooden pencil")

      (Beat "song-memory" "ask-song" irma.id
        "Irma tells you about a song she once heard on this street. ‘The singer forgot a word and sang the same one three times. I liked it better that way.’ She taps a quiet beat against her hand. ‘A song doesn't have to be big to reach me.’ She smiles toward the others without asking what they are making."
        "Irma shared a memory of a song and a missed word."
        :after #("stop-call") :pattern "ask ?thing about a song")
     )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {luka.id street.id aled.id street.id irma.id street.id}
    :props {pencil.id luka.id card aled.id board street.id stand street.id strip None}
    :local {card (Entity "feature" "the song card" #("card")
                   "A small card with two sides and a fold.")
            board (Entity "feature" "the writing board" #("board")
                    "A small board brought outside for writing.")
            stand (Entity "feature" "the card stand" #("stand")
                    "A small stand brought outside to hold a card where people can read it.")
            strip (Entity "feature" "the private strip" #("strip")
                    "A narrow piece of the song card.")}
    :fixtures [card board stand strip]
    :open-holders {board "on" stand "on"}
    :aliases {luka.id #("luka") aled.id #("aled") irma.id #("irma")
              pencil.id #("pencil" "lukas pencil")}
    :answers {"where is lukas pencil" pencil-place
              "where is the card" card-place
              "what is on the card" card-words
              "who knows luka is nervous" private-news
              "what did aled call" call-state
              "what is the plan" plan-state}
    :village v))

(setv common #("catch aled before he reads"
               "listen close to luka"
               "settle the card with aled"
               "compare the sides with luka"
               "ask luka to lend his pencil"
               "take pencil"
               "write the waiting line with luka"
               "return the pencil to luka"
               "weigh the two ways with luka"))

(setv walkthroughs
  {"private-end"
    (+ common #("choose the folded card with luka"
                "fold the card with luka"
                "deliver the folded card to irma"
                "hear the quiet answer from irma"
                "finish the quiet message with luka"))
   "public-end"
    (+ common #("choose the waiting line with luka"
                "separate the private edge with luka"
                "set the waiting card with aled"
                "call irma to the waiting line"
                "finish the waiting line with luka"))})

(setv optional-walkthroughs
  {"private-end"
    (+ #("catch aled before he reads"
         "ask irma what carried across"
         "ask aled about his first call"
         "ask irma about a song"
         "go to northmere lane"
         "go to basin edge"
         "listen close to luka"
         "settle the card with aled"
         "compare the sides with luka"
         "ask luka to lend his pencil"
         "ask luka about the wooden pencil"
         "take pencil"
         "write the waiting line with luka"
         "return the pencil to luka"
         "weigh the two ways with luka")
       #("choose the folded card with luka"
         "fold the card with luka"
         "deliver the folded card to irma"
         "hear the quiet answer from irma"
         "finish the quiet message with luka"))
   "public-end"
    (+ #("catch aled before he reads"
         "ask irma what carried across"
         "ask aled about his first call"
         "ask irma about a song"
         "listen close to luka"
         "settle the card with aled"
         "compare the sides with luka"
         "ask luka to lend his pencil"
         "ask luka about the wooden pencil"
         "take pencil"
         "write the waiting line with luka"
         "return the pencil to luka"
         "weigh the two ways with luka")
       #("choose the waiting line with luka"
         "separate the private edge with luka"
         "set the waiting card with aled"
         "call irma to the waiting line"
         "finish the waiting line with luka"))})
