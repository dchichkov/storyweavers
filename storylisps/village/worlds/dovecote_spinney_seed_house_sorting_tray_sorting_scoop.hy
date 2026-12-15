"An intended joke meets the wrong reader on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "spinney-seed-house-sorting-tray-sorting-scoop")
      house (v.fact "spinney-seed-house")
      tray (v.fact "spinney-seed-house-sorting-tray")
      street (v.fact "church-spinney")
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      emmett (v.fact "emmett-reed")
      board "seed-song-board"
      notice "seed-song-notice"
      card "seed-song-card"
      mat "seed-song-mat"
      bowl "seed-song-bowl")

(assert (and (= (scoop.attribute "base") "wood")
             (= (get scoop.fields "state") "ready")
             (= (get scoop.fields "use") "sort")))
(assert (and (= (scoop.one "owner") house.id)
             (= (scoop.one "kept-at") tray.id)))
(assert (and (scoop.allowed? "shift" tari.id)
             (scoop.allowed? "lend" tari.id)))
(assert (and (= (get house.fields "access") "staff")
             (= (get tray.fields "access") "staff")
             (= (tray.one "building") house.id)))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")
             (= (get emmett.fields "pronouns") "he")
             (in billy.id (tari.targets "neighbor"))
             (in emmett.id (tari.targets "neighbor"))
             (in "dove-street" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("spinney-seed-house-sorting-tray-sorting-scoop"
                     "spinney-seed-house"
                     "spinney-seed-house-sorting-tray"
                     "church-spinney"
                     "tari-okoro"
                     "billy-dean"
                     "emmett-reed"))

(defn scoop-place [w]
  (if (= (.get w.positions scoop.id) tray.id)
    "The sorting scoop is inside the Sorting Tray, on its shelf."
    (at-item w scoop.id)))

(defn notice-place [w]
  (at-item w notice))

(defn card-place [w]
  (cond
    (is (.get w.positions card) None)
      "Emmett hasn't brought out the return card yet."
    (and (= (.get w.positions card) mat)
         (= (.get w.positions scoop.id) mat))
      "The sorting scoop covers the return card on the mat."
    True (at-item w card)))

(defn return-plan [w]
  (cond
    (in "song-end" w.story)
      "Tari found the song card. The scoop rests on the mat and the card is on the board."
    (in "title-end" w.story)
      "Tari found her new title. The scoop is back inside and the card is in the bowl."
    (in "stow-scoop" w.story)
      "Tari has taken the scoop back inside. She still has the title card."
    (in "read-title" w.story)
      "Tari has read the title card and holds it."
    (in "lift-scoop" w.story)
      "Tari lifted the scoop and found the song card on the mat."
    (in "song-return" w.story)
      "Tari has come back. The scoop is on the mat, covering the song card."
    (in "title-return" w.story)
      "Tari has come back with the scoop. The title card is in the bowl."
    (in "stage-song" w.story)
      "The song card is on the mat, ready to be covered by the scoop."
    (in "stage-title" w.story)
      "The title card is in the bowl, with its words face down."
    (in "choose-song" w.story)
      "Billy has chosen the song idea, but the card hasn't been moved."
    (in "choose-title" w.story)
      "Billy has chosen the title idea, but the card hasn't been moved."
    (in "design" w.story)
      "Billy has two ideas: a song under the scoop or a title in the bowl."
    True "Billy hasn't designed the return trick yet."))

(defn billy-belief [w]
  (cond
    (in "settle-billy" w.story)
      "Billy knows the notice isn't true. He wants a return trick that won't send anyone away."
    True
      "Billy has read the notice and thinks there may be no seed today."))

(defn tari-place [w]
  (if (= (.get w.positions tari.id) house.id)
    "Tari is inside the seed house, fetching the sorting scoop."
    "Tari is outside on Church Spinney."))

(setv story-type
  (connected-story
    "Billy and the Singing Scoop"
    street.id
    "Tari is halfway through setting a paper notice on a board outside the seed house when Billy reads it. ‘NO SEED TODAY,’ it says. His face falls. Tari had meant Emmett to find the joke; Emmett is only just coming along Church Spinney. A little bowl and a mat sit on the board beside the notice. Tari opens her mouth, but Billy is already turning away."
    "Put the mistaken notice right, then help Billy make a return trick for Tari."
    {"song-end" #("scoop-song" "The scoop and the song card remain outside, where Tari can see them.")
     "title-end" #("bowl-title" "The scoop is back inside; Tari's title rests in the bowl outside.")}
    #(
      (Beat "settle-billy" "settle-billy" billy.id
        "You call Billy back before he reaches the bend. Tari says, softly, ‘There is seed. I wrote that for Emmett, and I was going to tell him straight away.’ Billy looks from her to the notice. ‘I thought I'd come at the wrong time,’ he says. His shoulders drop. Emmett arrives in time to hear the last words and gives Tari a curious look."
        "Billy learned that the notice was a joke."
        :pattern "call ?thing back")

      (Beat "clear-notice" "clear-notice" notice
        "You fold the notice so its large words are inside and hand it to Billy. The board is clear of the message that wasn't true. He holds the folded paper up between two fingers. ‘That was quick enough for me to believe,’ he says. Tari gives a short, awkward laugh. Emmett peers at the blank side and asks what all the trouble was."
        "The folded notice passed from the board to Billy."
        :after #("settle-billy") :reveal #(#(notice billy.id))
        :pattern "fold and hand over ?thing")

      (Beat "enlist-emmett" "enlist-emmett" emmett.id
        "Emmett listens, then takes a small card from his pocket and lays it on the board. ‘You might give Tari a surprise back,’ he says to Billy, ‘but let her see the joke before she starts worrying.’ Billy's quick smile returns. The card is blank, and the bowl beside it is empty. Tari watches them both, trying to guess what they are planning."
        "Emmett offered a card for a more gentle surprise."
        :after #("clear-notice") :reveal #(#(card board))
        :pattern "invite ?thing to help")

      (Beat "fetch-scoop" "fetch-scoop" tari.id
        "Billy asks Tari whether she would bring out the sorting scoop for a moment. ‘I've an idea, but I need to see its shape,’ he says. Tari studies his face, then agrees. She goes into the seed house to fetch it from the Sorting Tray. Emmett waits until the door closes. ‘Now,’ he whispers to Billy, ‘what do you want her to find?’"
        "Tari went inside to fetch the scoop."
        :after #("enlist-emmett") :reveal #(#(tari.id house.id))
        :pattern "ask ?thing to fetch the scoop")

      (Beat "design" "design-return" billy.id
        "Billy leans over the blank card. ‘She meant to make Emmett laugh. I want her to laugh too, not think something has gone wrong.’ He offers two ideas. The card could wait under the scoop, with a little song on it. Or it could go in the bowl, giving Tari a great singing title. Emmett likes both. Billy asks you to choose."
        "Billy designed two ways to return the joke."
        :after #("fetch-scoop") :pattern "design a surprise with ?thing")

      (Beat "choose-song" "choose-song" billy.id
        "You choose the song under the scoop. Billy nods and taps the empty mat. ‘She can set the scoop there when she comes back. Then we ask her to lift it, and the words will be waiting.’ Emmett has a pencil ready, but the card is still on the board. Billy keeps the folded notice in his other hand."
        "The song idea was chosen; nothing was moved."
        :after #("design") :group "return-choice"
        :pattern "choose a song with ?thing")

      (Beat "stage-song" "stage-song" card
        "Emmett writes ‘YOUR SCOOP SAYS CHIRP’ on the card and folds it with the words inside. You place it on the mat. Billy bends to judge the space: the card is small enough for the scoop to cover. ‘I can manage a chirp,’ he says in his low voice. Emmett tries one too, and Billy has to hide a smile."
        "The song card was placed on the mat."
        :after #("choose-song") :reveal #(#(card mat))
        :pattern "set the song with ?thing")

      (Beat "song-return" "song-return" emmett.id
        "Emmett calls Tari back. She comes out holding the gray wooden scoop, its round edge in her hand. Billy asks her to set it on the mat while he explains. She does, and the scoop covers the folded card. ‘It looks just as it did before,’ she says. Billy keeps a straight face, though Emmett's mouth is already beginning to move."
        "Tari brought the scoop outside and set it over the card."
        :after #("stage-song") :reveal #(#(tari.id street.id) #(scoop.id mat))
        :pattern "call back tari with ?thing")

      (Beat "lift-scoop" "lift-scoop" tari.id
        "‘Would you lift it for me?’ you ask Tari. She raises the scoop and finds the folded card underneath. Billy gives a small, low chirp. Tari opens the card with her free hand, reads it, and makes a much louder one. ‘That's a very good scoop,’ she says. The card lies open on the mat; she holds the scoop."
        "Tari lifted the scoop and found the song."
        :after #("song-return") :reveal #(#(scoop.id tari.id))
        :pattern "ask ?thing to lift the scoop")

      (Beat "song-end" "finish-song" tari.id
        "Emmett adds a thin chirp of his own, and Billy answers with a deep one. Tari laughs so hard that her next note comes out as a cough. She sets the scoop back on the mat, while Billy moves the open card onto the board beside it. ‘I think,’ she says, ‘I picked the wrong person for my notice.’"
        "The scoop rests on the mat and the song card is visible on the board."
        :after #("lift-scoop") :reveal #(#(scoop.id mat) #(card board))
        :pattern "finish the song with ?thing")

      (Beat "choose-title" "choose-title" billy.id
        "You choose the title in the bowl. Billy gives a pleased nod. ‘She'll expect me to have a question about the scoop. Instead, she'll find she's been given a very great job.’ Emmett puts his pencil to the blank card, but waits for you to make room. The card remains on the board and the bowl is still empty."
        "The title idea was chosen; nothing was moved."
        :after #("design") :group "return-choice"
        :pattern "choose a title with ?thing")

      (Beat "stage-title" "stage-title" card
        "Emmett writes ‘TARI OKORO, GREAT SINGER OF SEED’ on the card. You turn it face down and slip it into the bowl. Billy looks at the plain back. ‘That will do. She can turn it over herself.’ He keeps his voice low, though Tari is still inside. Emmett puts away his pencil and tries out a very proper bow."
        "The title card was placed face down in the bowl."
        :after #("choose-title") :reveal #(#(card bowl))
        :pattern "set the title with ?thing")

      (Beat "title-return" "title-return" emmett.id
        "Emmett calls Tari back out. She carries the gray wooden scoop by its firm grip and looks at Billy. ‘What did you want to know about its shape?’ Billy points at the bowl. ‘First, would you see what's in there?’ The card's plain back shows inside it. Tari keeps the scoop in her hand and comes closer."
        "Tari came back with the scoop; the card waits in the bowl."
        :after #("stage-title") :reveal #(#(tari.id street.id) #(scoop.id tari.id))
        :pattern "call tari for the title with ?thing")

      (Beat "read-title" "read-title" tari.id
        "Tari takes the card from the bowl and turns it over. For a moment she reads without a sound. Then she gives Billy a low, careful bow. ‘Do I have to sing all the seed, or only the best pieces?’ Emmett makes a great bow in return. Billy says he has not yet decided; he is too busy, and laughs."
        "Tari took and read her new title."
        :after #("title-return") :reveal #(#(card tari.id))
        :pattern "ask ?thing to read the title")

      (Beat "stow-scoop" "stow-scoop" tari.id
        "Tari says she will put the scoop back before she gives her first song. She takes it inside to its shelf at the Sorting Tray, then returns to the street with the title card. Billy watches her come out again. ‘The great singer is very quick,’ he says. Tari holds the card against her coat and takes a breath."
        "Tari returned the scoop to the Sorting Tray."
        :after #("read-title") :reveal #(#(scoop.id tray.id))
        :pattern "ask ?thing to return the scoop")

      (Beat "title-end" "finish-title" tari.id
        "Tari gives one bright, short note. Emmett answers with another, and Billy supplies a deep one that makes her smile. She lays her title card in the bowl, words up this time. ‘I shall keep this job for the afternoon,’ she says. Billy makes his proper bow again, a little less steadily than Emmett, and nearly laughs through it."
        "The title card rests face up in the bowl."
        :after #("stow-scoop") :reveal #(#(card bowl))
        :pattern "finish the title with ?thing")

      (Beat "billy-words" "discuss-notice" billy.id
        "Billy says it was the big, plain words that caught him. ‘I didn't stop to ask why there was a bowl beside them. I thought there was no seed, and I was already working out when to come back.’ He doesn't sound cross now. ‘A smaller bit underneath saying it was a joke would have saved me the walk to the bend.’"
        "Billy explained why he thought the notice was true."
        :after #("settle-billy") :pattern "ask ?thing about the notice")

      (Beat "emmett-joke" "discuss-joke" emmett.id
        "Emmett rubs his chin. ‘I might have believed her too,’ he says. ‘I like a surprise, but I also like knowing when I can laugh.’ He points out that a card with a silly message gives its reader something to discover without sending anyone away. ‘And the reader gets to make the noise, if there is one.’"
        "Emmett explained the sort of surprise he likes."
        :after #("enlist-emmett") :pattern "ask ?thing about the joke")

      (Beat "tari-wood" "discuss-wood" tari.id
        "Tari says the scoop is wooden, with a round edge and a plain gray face. ‘It's made for sorting, not singing,’ she says, then pauses. ‘That's what I thought before today.’ She describes the firm grip with her hand, curling her fingers in the air. Emmett tries to copy the shape and makes his hand much too wide."
        "Tari described the wooden sorting scoop."
        :after #("song-return") :pattern "ask ?thing about the wood")

      (Beat "tari-house" "discuss-house" tari.id
        "Tari points toward the seed house. ‘The Sorting Tray is inside, and that's where the scoop is kept. I can fetch it when it's needed.’ She glances at the board outside. ‘This is a better place for a surprise than the shelf, anyway. There's room for all of us to see it, and nobody has to go looking inside.’"
        "Tari described where the scoop is kept."
        :pattern "ask ?thing about the house")

      (Beat "emmett-bowl" "discuss-bowl" emmett.id
        "Emmett looks at the small bowl and smiles. ‘It makes a good place to find a message. You have to come close and look into it.’ He cups one hand as if it were another bowl. ‘Or it can simply sit there while we make a song. I don't mind which, as long as Billy gets to choose something this time.’"
        "Emmett considered the bowl as a place for a surprise."
        :after #("enlist-emmett") :pattern "ask ?thing about the bowl")

      (Beat "billy-surprise" "discuss-surprise" billy.id
        "Billy rolls the folded notice gently between his fingers. ‘I was ready to turn round and go,’ he says. ‘Tari didn't mean that to happen.’ He looks toward Emmett. ‘I still want to give her a turn at being surprised. Just not with another message that sounds as if somebody's day has gone wrong.’ Emmett gives him a pleased nod."
        "Billy wanted a surprise that would not send Tari away."
        :after #("design") :pattern "ask ?thing about surprises")
      )
    :rooms [street.id house.id tray.id]
    :closed [house.id tray.id]
    :cast {tari.id street.id billy.id street.id emmett.id street.id}
    :props {scoop.id tray.id board street.id notice board card None
            mat board bowl board}
    :local {board (Entity "feature" "the little board" #("board")
                    "A small board set outside the seed house.")
            notice (Entity "feature" "the paper notice" #("notice")
                     "A paper notice with large words on one side.")
            card (Entity "feature" "the return card" #("card")
                   "A small card with two sides.")
            mat (Entity "feature" "the little mat" #("mat")
                  "A small mat with room for the sorting scoop.")
            bowl (Entity "feature" "the little bowl" #("bowl")
                   "A small bowl set on the board.")}
    :details {scoop.id "A light wooden scoop with a firm grip and a round edge."
              street.id "Church Spinney bends past the seed house. The paving is dry and the air is quiet."}
    :aliases {tari.id #("tari") billy.id #("billy") emmett.id #("emmett")
              scoop.id #("scoop" "sorting scoop")}
    :fixtures [scoop.id board notice card mat bowl]
    :open-holders {board "on" mat "on" bowl "in"}
    :holder-covers {mat scoop.id}
    :answers {"where is the sorting scoop" scoop-place
              "where is the notice" notice-place
              "where is the return card" card-place
              "what is the return trick" return-plan
              "what does billy believe" billy-belief
              "where is tari" tari-place}
    :village v))

(setv common
  #("call billy back"
    "where is the notice"
    "fold and hand over notice"
    "where is the notice"
    "where is the return card"
    "invite emmett to help"
    "where is the return card"
    "where is tari"
    "ask tari to fetch the scoop"
    "where is tari"
    "design a surprise with billy"))

(setv song-route
  #("choose a song with billy"
    "where is the return card"
    "set the song with card"
    "where is the return card"
    "where is the sorting scoop"
    "call back tari with emmett"
    "where is the sorting scoop"
    "where is the return card"
    "ask tari to lift the scoop"
    "where is the sorting scoop"
    "where is the return card"
    "finish the song with tari"))

(setv title-route
  #("choose a title with billy"
    "where is the return card"
    "set the title with card"
    "where is the return card"
    "where is the sorting scoop"
    "call tari for the title with emmett"
    "where is the sorting scoop"
    "where is the return card"
    "ask tari to read the title"
    "where is the return card"
    "where is the sorting scoop"
    "ask tari to return the scoop"
    "where is the sorting scoop"
    "finish the title with tari"))

(setv walkthroughs
  {"song-end" (+ common song-route)
   "title-end" (+ common title-route)})

(setv optional-walkthroughs
  {"song-end"
   (+ common
      #("ask billy about the notice"
        "ask emmett about the joke"
        "ask emmett about the bowl"
        "ask billy about surprises"
        "choose a song with billy"
        "where is the return card"
        "set the song with card"
        "where is the return card"
        "where is the sorting scoop"
        "call back tari with emmett"
        "where is the sorting scoop"
        "where is the return card"
        "ask tari about the house"
        "ask tari about the wood"
        "ask tari to lift the scoop"
        "where is the sorting scoop"
        "where is the return card"
        "finish the song with tari"))})
