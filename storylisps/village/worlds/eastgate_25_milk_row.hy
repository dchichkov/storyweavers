"An old hat and a new story on Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      market "market-walk"
      board "hat-rumor-writing-board"
      stand "hat-rumor-notice-stand"
      hat-card "hat-rumor-hat-card"
      correction "hat-rumor-correction")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (in market (street.targets "joins")))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")
             (in enzo.id (lia.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("eastgate-25-milk-row" "milk-row" "lia-kent"
                     "mel-kent" "enzo-lane" "market-walk"))

(defn hat-place [w]
  (at-item w hat-card))

(defn correction-place [w]
  (at-item w correction))

(defn enzo-place [w]
  (at-item w enzo.id))

(defn rumor-state [w]
  (cond
    (in "public-end" w.story)
      "Enzo has said aloud that he guessed about the house. The correction is on the notice stand."
    (in "quiet-end" w.story)
      "Enzo has practiced a correction and taken it toward Market Walk. He has not yet found the neighbor."
    (in "neighbor" w.story)
      "Enzo told a neighbor that Lia's house was for sale. He now admits that he guessed."
    (in "rumor" w.story)
      "Enzo repeated that Lia's house was for sale, but said he had not read the card."
    True
      "Enzo has just said that Lia's house is for sale. You have not yet asked what he knows."))

(defn card-words [w]
  (cond
    (in "source" w.story)
      "Mel says the card offered an old hat for sale, not the house. It says HAT FOR SALE."
    (in "read-card" w.story)
      "You read HAT FOR SALE on the card. That does not by itself show what Enzo could read."
    (in "gust" w.story)
      "The card is in Mel's hand. You did not read it before it blew away."
    True
      "The card is on the writing board. You have not yet read its words."))

(defn view-state [w]
  (cond
    (in "view-test" w.story)
      "At the test, Enzo could make out a pale shape from his place but not small writing. He says his earlier view was like that."
    (in "enzo-view" w.story)
      "Enzo says he saw a white square at the window, not the words on it."
    (in "rumor" w.story)
      "Enzo has admitted that he did not read the card. He has not yet described his view in detail."
    True
      "Enzo has not yet explained what he saw."))

(defn plan-state [w]
  (cond
    (in "public-end" w.story)
      "The correction is displayed on the notice stand; Enzo has also said it aloud."
    (in "quiet-end" w.story)
      "Enzo has the folded correction and plans to find the neighbor he spoke to."
    (in "send-enzo" w.story)
      "Enzo has taken the folded correction toward Market Walk. He has not yet found the neighbor."
    (in "hand-note" w.story)
      "Enzo has the folded correction, but he has not yet set off."
    (in "pin-note" w.story)
      "The correction is on the notice stand."
    (in "choose-quiet" w.story)
      "Mel chose a quiet word with the neighbor. The correction is still on the writing board."
    (in "choose-public" w.story)
      "Mel chose the notice stand. The correction is still on the writing board."
    (in "routes" w.story)
      "Mel has considered a public notice and a quiet word, but has not chosen."
    (in "draft" w.story)
      "Lia has written a correction. Mel has not yet chosen where it should go."
    True
      "There is no correction written yet."))

(setv story-type
  (connected-story
    "Mel's Hat in the Window"
    street.id
    "‘Lia's house is for sale!’ Enzo calls across Milk Row. Lia stops so suddenly that Mel nearly walks into her. A white card flaps on a small writing board beside them; Mel catches the board before it falls. Enzo looks at the window of 25 Milk Row, then at Lia's face. ‘That's what I heard,’ he says, less loudly. Lia holds out a hand. ‘Who heard what?’"
    "Find out what each witness could know, then help Mel choose what happens to a correction."
    {"public-end" #("notice-on-display" "The correction stays on the notice stand, where a passerby can read it.")
     "quiet-end" #("word-on-its-way" "Enzo carries the folded correction toward the neighbor he wants to find.")}
    #(
      (Beat "rumor" "trace-rumor" enzo.id
        "Enzo rubs his hands together. ‘I saw a card in the window and told a neighbor the house was for sale. Just now I heard the same thing back, and I said it to you.’ Lia's mouth falls open. ‘Enzo, did you read the card?’ He shakes his head. ‘No. I thought I knew what it meant.’ Mel's fingers tighten around the board."
        "Enzo repeated a guess that had come back to him as a story."
        :pattern "ask ?thing how the rumor started")

      (Beat "read-card" "read-hat-card" hat-card
        "You bend over the white card before the breeze can turn it. In Mel's careful writing are three words: ‘HAT FOR SALE.’ There is no house price and no address. Mel notices you reading and gives a quick, pleased smile. From here the letters are clear. You cannot tell from your own view whether Enzo could read them from across the street."
        "You read Mel's hat card while it was on the board."
        :after #("rumor")
        :pattern "read the words on ?thing")

      (Beat "gust" "catch-hat-card" mel.id
        "A breeze lifts the card. Mel makes a grab, misses its first turn, and catches it against their coat. ‘That was close,’ they say. They keep the card in their hand, with the writing against their palm. The board rocks but stays upright. Lia watches the card rather than the window. Enzo looks from Mel's hand to the place where the card had been."
        "Mel caught the card and holds it with the writing hidden."
        :after #("rumor")
        :reveal #(#(hat-card mel.id))
        :pattern "catch the blowing card with ?thing")

      (Beat "enzo-view" "retrace-view" enzo.id
        "Enzo points to a place across the paved walk. ‘I was over there. I saw a white square at the window, and Mel was near it. I couldn't make out any words.’ He gives a small laugh, not a happy one. ‘I thought a card in that window must be about the house. I told my neighbor as if I'd read it. I hadn't.’"
        "Enzo described a white square and admitted he could not read it."
        :after #("gust")
        :pattern "retrace the window view with ?thing")

      (Beat "source" "trace-card" mel.id
        "Mel turns the card over in their hand for a moment. ‘I wrote HAT FOR SALE. It's for an old hat, not our house.’ They had held it near the window to see whether the letters were large enough, then brought it outside on the board. ‘I wanted to sell the hat,’ they say quietly. ‘I didn't want people coming to ask about our home.’"
        "Mel explained the words and why the card had been at the window."
        :after #("gust")
        :pattern "ask ?thing about the card in the window")

      (Beat "lia-account" "hear-lia" lia.id
        "Lia lets out a long breath. ‘Our home isn't for sale. I knew Mel was making a card for the hat, but I didn't see Enzo across the walk.’ She touches Mel's shoulder. ‘I thought you had finished the letters inside.’ Mel nods. Lia wants the story stopped, but she doesn't want a crowd at the door asking to see the house."
        "Lia said the home is not for sale and described what she knew."
        :after #("source")
        :pattern "ask ?thing what she knew")

      (Beat "view-test" "test-view" enzo.id
        "You stand with Enzo at the place he pointed out. He holds up two fingers toward the window, leaving a small gap between them. ‘About that much white,’ he says. From here the shape is easy to see, but little writing would be another matter. Mel watches from beside Lia. ‘So you saw my card,’ they say, ‘but you didn't see my words.’ Enzo nods."
        "The view test separated the visible shape from its words, which could not be read."
        :after #("enzo-view" "source" "lia-account")
        :pattern "test the view with ?thing")

      (Beat "hat-wish" "hear-hat-wish" mel.id
        "‘It's a good hat,’ Mel says. ‘It's just too small for me now. I wanted someone else to have it, and I wanted to make the card myself.’ They smile at the thought, then glance toward the house. ‘I can decide about the hat another day. I don't want a line of people outside our door because they think we are moving.’"
        "Mel explained why the hat card mattered to them."
        :after #("source")
        :pattern "ask ?thing about the old hat")

      (Beat "neighbor" "hear-neighbor" enzo.id
        "Enzo speaks more softly. ‘I told one neighbor what I thought the card meant. I didn't say it was only a guess. Later I heard the house was for sale and passed that on too.’ He looks at Lia. ‘I can't say who else heard it. I can tell the neighbor I was wrong, though. I know who I spoke to.’"
        "Enzo distinguished the neighbor he told from people he cannot identify."
        :after #("enzo-view")
        :pattern "ask ?thing about the neighbor")

      (Beat "window" "hear-window" lia.id
        "‘I didn't see the view Enzo had,’ Lia says. ‘I was inside earlier, and I knew what Mel was making. That is not the same as watching him read it.’ She turns toward the wide window. ‘He says he saw a white square. Mel says what was written on it. Those are two different things to have seen.’"
        "Lia separated what she knew from the views of each other witness."
        :after #("lia-account")
        :pattern "ask ?thing about the window")

      (Beat "draft" "write-correction" lia.id
        "Lia takes a fresh piece of paper and writes on the board: ‘THE HOUSE IS NOT FOR SALE. THE CARD WAS FOR A HAT.’ She reads it aloud so Mel and Enzo can hear. Mel asks her to make HOUSE a little larger, and Lia does. She leaves the correction on the writing board. ‘There,’ she says. ‘Now where should it go?’"
        "Lia wrote a correction and left it on the writing board."
        :after #("view-test")
        :reveal #(#(correction board))
        :pattern "write a correction with ?thing")

      (Beat "routes" "weigh-routes" mel.id
        "Mel studies Lia's writing. ‘We could show it on the notice stand. People passing might see it, even if we don't know who heard Enzo.’ Enzo offers another way: he can take the words to the neighbor he spoke to. ‘That would be quieter,’ Mel says, ‘but it might not reach anyone else.’ They ask you to help them choose."
        "Mel compared a public notice with a quiet word."
        :after #("draft")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-public" "choose-public-notice" mel.id
        "Mel points at the notice stand. ‘I want the words where people can see them. No house details, just the correction.’ Lia agrees to leave the writing as it is. Enzo offers to say the same thing aloud if anyone asks him. The paper remains on the writing board while Mel finds the clear space on the stand."
        "Mel chose a public notice without moving the correction."
        :after #("routes")
        :group "correction-choice"
        :pattern "choose the public notice with ?thing")

      (Beat "pin-note" "pin-correction" stand
        "You lift the correction from the writing board and fasten it to the notice stand. The paper gives a little snap in the breeze, then stays flat. Mel steps back to read the larger word. Lia moves beside them, leaving the front path clear. Enzo looks at the notice for a long moment. The writing board is empty; the correction is now on display."
        "You moved the correction from the writing board to the notice stand."
        :after #("choose-public")
        :reveal #(#(correction stand))
        :pattern "pin the correction on ?thing")

      (Beat "read-notice" "review-notice" mel.id
        "Mel reads the notice from a few steps away. ‘I can see HOUSE, and I can see HAT. Good.’ They trace the air beneath each word rather than touching the paper. ‘It doesn't tell anyone where to find the hat. I can make another card for that when I want to.’ Lia smiles. Enzo tries the words once under his breath."
        "Mel checked the displayed correction from the walk."
        :after #("pin-note")
        :pattern "read the notice with ?thing")

      (Beat "public-end" "settle-public" enzo.id
        "Enzo takes a breath. ‘I said the house was for sale. I didn't read the card, and I was wrong. It was a card for a hat.’ Mel gives him a small nod. Lia watches the notice hold against another puff of air. ‘I'll say that to my neighbor too,’ Enzo adds. The paper stays where people on Milk Row can read it."
        "Enzo practiced a correction beside the public notice."
        :after #("read-notice")
        :pattern "say the correction aloud with ?thing")

      (Beat "choose-quiet" "choose-quiet-word" mel.id
        "Mel folds their arms and thinks. ‘I'd rather not have a notice about our home for everyone to read. Enzo knows the neighbor he told. He can start there.’ Enzo agrees, and Lia says he may take the correction to help him remember the words. Nobody moves the paper yet. Mel points to the writing board and waits for you."
        "Mel chose a quiet word without moving the correction."
        :after #("routes")
        :group "correction-choice"
        :pattern "choose the quiet word with ?thing")

      (Beat "hand-note" "hand-correction" enzo.id
        "You lift Lia's correction from the writing board, fold it with the words inside, and hand it to Enzo. He closes his fingers around it. ‘I'll tell my neighbor that I guessed, not that someone gave me bad information.’ Mel's shoulders come down. The board is empty now, and the folded paper is in Enzo's hand rather than on public display."
        "You transferred the folded correction to Enzo."
        :after #("choose-quiet")
        :reveal #(#(correction enzo.id))
        :pattern "hand the folded correction to ?thing")

      (Beat "send-enzo" "accompany-enzo" enzo.id
        "Enzo starts toward Market Walk with the folded paper in his hand. ‘I'll try there first,’ he says. ‘I don't know whether my neighbor is at home, so I may have to find them later.’ Mel waves from Milk Row; Lia stays beside them. You can follow Enzo along the road and help him find the words before he goes on."
        "Enzo walked to Market Walk with the correction."
        :after #("hand-note")
        :reveal #(#(enzo.id market))
        :pattern "walk toward market walk with ?thing")

      (Beat "practice-word" "practice-correction" enzo.id
        "On Market Walk, Enzo opens his hand just enough to check Lia's writing, then folds the paper again. ‘I saw a white card and guessed. It was for a hat, and the house isn't for sale.’ He tries it again without looking. ‘I should have said I didn't know.’ You hear the difference between his first guess and the words he plans to use."
        "Enzo practiced the correction without claiming to have found the neighbor."
        :after #("send-enzo")
        :pattern "practice the quiet correction with ?thing")

      (Beat "quiet-end" "settle-quiet" enzo.id
        "Enzo tucks the folded paper into his hand again. ‘I'll find my neighbor and tell them myself. If I don't see them now, I'll try later.’ He looks back along the road toward Milk Row. There is no public notice; Lia's words travel with him instead. He thanks you for helping him stop and work out what he actually saw."
        "Enzo kept the correction to take to his neighbor."
        :after #("practice-word")
        :pattern "send the quiet word with ?thing")
    )
    :rooms [street.id market home.id]
    :closed [home.id]
    :cast {lia.id street.id mel.id street.id enzo.id street.id}
    :props {board street.id stand street.id hat-card board correction None}
    :local {board (Entity "feature" "writing board" #("board")
                    "A small board with a flat surface for writing.")
            stand (Entity "feature" "notice stand" #("stand")
                    "A stand beside the public walk, with space for a sheet of paper.")
            hat-card (Entity "feature" "hat card" #("card")
                       "The white card says HAT FOR SALE in careful letters.")
            correction (Entity "feature" "correction" #("note")
                         "Lia's correction says the house is not for sale and the card was for a hat.")}
    :fixtures [board stand hat-card correction]
    :open-holders {board "on" stand "on"}
    :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")}
    :answers {"where is the hat card" hat-place
              "where is the correction" correction-place
              "where is enzo" enzo-place
              "what is the rumor" rumor-state
              "what did the card say" card-words
              "what did enzo see" view-state
              "what is the plan" plan-state}
    :village v))

(setv opening-commands
  #("ask enzo how the rumor started"
    "where is the hat card"))

(setv after-gust
  #("where is the hat card"
    "retrace the window view with enzo"
    "ask mel about the card in the window"
    "ask lia what she knew"
    "test the view with enzo"
    "where is the correction"
    "write a correction with lia"
    "where is the correction"
    "weigh the two ways with mel"
    "what is the plan"))

(setv common
  (+ opening-commands
     #("catch the blowing card with mel")
     after-gust))

(setv public-route
  #("choose the public notice with mel"
    "what is the plan"
    "where is the correction"
    "pin the correction on notice stand"
    "where is the correction"
    "read the notice with mel"
    "say the correction aloud with enzo"))

(setv quiet-route
  #("choose the quiet word with mel"
    "what is the plan"
    "where is the correction"
    "hand the folded correction to enzo"
    "where is the correction"
    "where is enzo"
    "walk toward market walk with enzo"
    "where is enzo"
    "go to market walk"
    "practice the quiet correction with enzo"
    "send the quiet word with enzo"))

(setv walkthroughs
  {"public-end" (+ common public-route)
   "quiet-end" (+ common quiet-route)})

(setv longer-common
  (+ opening-commands
     #("read the words on hat card"
       "what did the card say"
       "catch the blowing card with mel")
     after-gust
     #("ask mel about the old hat"
       "ask enzo about the neighbor"
       "ask lia about the window"
       "what did enzo see")))

(setv optional-walkthroughs
  {"public-end" (+ longer-common public-route)
   "quiet-end" (+ longer-common quiet-route)})
