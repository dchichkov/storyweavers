"Two endings for Huw's tin on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "huw-lang-pocket-tin")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-23-clock-lane")
      clock-room (v.fact "hazelcross-clock-room")
      street (v.fact "clock-lane")
      paving "tin-ending-paving"
      tray "tin-ending-tray"
      page "tin-ending-page"
      stone "tin-ending-stone"
      blue "tin-ending-blue-square"
      ring "tin-ending-chalk-ring")

(assert (and (= (tin.one "owner") huw.id)
             (tin.allowed? "shift" huw.id)
             (tin.allowed? "lend" huw.id)
             (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")))
(assert (and (in huw.id (ruth.targets "parent"))
             (in inez.id (huw.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (get clock-room.fields "access") "staff")))
(assert (and (= (home.one "street") street.id)
             (= (clock-room.one "street") street.id)
             (in huw.id (clock-room.targets "stewards"))))

(setv entry-room street.id
      anchor-facts #("huw-lang-pocket-tin" "huw-lang" "ruth-lang"
                     "inez-vega" "hazelcross-23-clock-lane"
                     "hazelcross-clock-room" "clock-lane"))

(defn tin-place [w] (at-item w tin.id))
(defn page-place [w] (at-item w page))
(defn stone-place [w] (at-item w stone))

(defn ending-choice [w]
  (cond
    (in "blue-end" w.story)
      "The audience chose Huw's ending, and Huw has told it."
    (in "ring-end" w.story)
      "The audience chose Ruth's ending, and Ruth has told it."
    (in "choose-blue" w.story)
      "The visitor chose Huw's ending. He has not told it yet."
    (in "choose-ring" w.story)
      "The visitor chose Ruth's ending. She has not told it yet."
    True "The visitor has not chosen an ending."))

(defn page-mistake [w]
  (cond
    (in "find-edge" w.story)
      "Huw thought there was no room for another ending. Ruth showed him the blank edge."
    (in "read-page" w.story)
      "Huw has said there is no room for another ending. Ruth has not shown him the edge yet."
    True "Huw has not yet read the page aloud."))

(defn ballot-state [w]
  (cond
    (in "place-ring-stone" w.story)
      "The stone is on the chalk ring. It stands for Ruth's ending."
    (in "place-blue-stone" w.story)
      "The stone is on the blue square. It stands for Huw's ending."
    (in "choose-ring" w.story)
      "The visitor has chosen the chalk ring, but has not moved the stone there."
    (in "choose-blue" w.story)
      "The visitor has chosen the blue square, but has not moved the stone there."
    (in "offer-ballot" w.story)
      "Inez has offered the stone as a way to choose. It is still on the paving."
    True "The stone is on the paving; nobody has offered it as a vote yet."))

(defn boat-state [w]
  (cond
    (in "place-blue-tin" w.story)
      "Huw put his tin on the blue square for the dry ending."
    (in "place-ring-tin" w.story)
      "Huw put his tin on the chalk ring for the wet ending."
    (in "agree-tin" w.story)
      "Huw agreed to set his tin by the chosen stone. He still has it."
    True "Huw has his tin. He has not yet agreed to set it out for the ending."))

(setv story-type
  (connected-story
    "Huw's Tin and the Last Wet Page"
    street.id
    "A gust flips a page out of Ruth's hands, and it lands with a clap on the paving of Clock Lane. Huw catches the tray before it follows. ‘The last page!’ Ruth cries. Their neighbour Inez reaches for her hat, then points at the page. Huw has brought his small blue pocket tin from home for their story. He keeps it in his hand. A blue square and a chalk ring wait beside the tray."
    "Save the page, hear the two endings, and choose which voice gets the last word."
    {"blue-end" #("huws-dry-ending" "The tin rests on the blue square beside the voting stone.")
     "ring-end" #("ruths-wet-ending" "The tin rests inside the chalk ring beside the voting stone.")}
    #(
      (Beat "save-page" "save-page" ruth.id
        "You lift the page by a dry corner and set it on the tray. Ruth holds the tray steady until the paper stops flapping. The edge is bent, but the writing is still there. ‘Good,’ she says. ‘We need that bit before the ending.’ Huw takes a breath and brings the tray closer, keeping his tin in his other hand."
        "The visitor moved the page from the paving to the tray."
        :reveal #(#(page tray))
        :pattern "rescue the page beside ?thing")

      (Beat "read-page" "read-page" huw.id
        "Huw reads in a low voice. A little boat has come down a stream, struck a stone and filled with water. He reaches the last line and turns the page toward Ruth. ‘That's all the room we have,’ he says. ‘One ending, and a short one.’ His finger covers the wide edge while he speaks. Ruth leans sideways to see it."
        "Huw thought the page had room for only one short ending."
        :after #("save-page")
        :pattern "hear the page from ?thing")

      (Beat "find-edge" "find-edge" ruth.id
        "Ruth asks Huw to lift his finger. There is a blank strip along the edge, wide enough for another line. Huw blinks. ‘I thought the writing went all the way across. I was wrong.’ He gives a quick smile. Ruth runs her finger beside the strip without marking it. ‘We could hear both endings first,’ she says, ‘and choose one to tell.’"
        "Ruth showed Huw the blank edge he had missed."
        :after #("read-page")
        :pattern "show the edge to ?thing")

      (Beat "hear-ruth" "hear-ruth" ruth.id
        "Ruth speaks softly, but she doesn't hurry. In her ending the boat stays wet beside the stream. It cannot sail today. Tomorrow, someone may make a new sail for it, and someone else may have a better idea. ‘I like the space after it,’ she says. ‘It isn't a good day for the boat, but we can still make something happen next.’"
        "Ruth offered an unfinished ending with room for another idea."
        :after #("find-edge")
        :pattern "hear the wet ending from ?thing")

      (Beat "hear-huw" "hear-huw" huw.id
        "Huw rests a finger on the tray as he tells his version. A child lifts the boat out, takes it home and sets it by a warm window. By evening it is dry and ready to sail again. ‘I like knowing it gets home,’ he says. Ruth nods, then adds, ‘And I like not knowing who finds it tomorrow.’ Huw laughs."
        "Huw offered an ending in which the boat gets home and dries."
        :after #("hear-ruth")
        :pattern "hear the dry ending from ?thing")

      (Beat "offer-ballot" "offer-ballot" inez.id
        "Inez points to the little stone on the paving. ‘Let the visitor choose. Blue square for Huw, chalk ring for Ruth.’ She looks at each of the two telling the story. ‘I want to hear both voices, but only one can have the last word today.’ Ruth studies the two places. Huw glances at his tin. The stone stays where it is while they consider the idea."
        "Inez offered a stone vote between the two endings."
        :after #("hear-huw")
        :pattern "invite a choice from ?thing")

      (Beat "agree-tin" "agree-tin" huw.id
        "Huw turns the small oval tin in his hand. Its blue face is plain and its edge is round. ‘It can be our boat,’ he says. He will set his own tin beside the stone after the visitor has placed it. ‘I brought it from my shelf. I don't want to lose it in a real stream.’ Ruth smiles. The tin remains with Huw."
        "Huw agreed to place his own tin beside the chosen stone."
        :after #("offer-ballot")
        :pattern "settle the tin plan with ?thing")

      (Beat "choose-blue" "choose-blue" huw.id
        "You tell Huw you want his dry ending. He looks pleased, then checks with Ruth. She gives the blue square a long look and says, ‘All right. Let the boat get warm.’ Inez points out the stone, still on the paving. The choice is made in words; you have not yet moved the stone, and Huw still has his tin."
        "The visitor chose Huw's ending without moving the stone."
        :after #("agree-tin")
        :group "ending-choice"
        :pattern "choose the dry ending with ?thing")

      (Beat "place-blue-stone" "place-blue-stone" inez.id
        "You pick up the voting stone and set it on the blue square. It makes a small click on the cloth. Inez bends to see it and gives Huw a nod. ‘That's a vote I can see,’ she says. Ruth touches the edge of the chalk ring but leaves it empty. Huw has not set down the tin yet."
        "The visitor moved the voting stone onto the blue square."
        :after #("choose-blue")
        :reveal #(#(stone blue))
        :pattern "mark the blue square beside ?thing")

      (Beat "place-blue-tin" "place-blue-tin" huw.id
        "Huw lowers his tin onto the blue square beside the stone. The dull blue of the tin is darker than the cloth. He turns it so the round edge faces Ruth, then takes his hand away. ‘There's our boat, home at last.’ Ruth looks at the empty ring and then at the tin. ‘It does look warm there,’ she admits."
        "Huw moved his tin from his hand to the blue square."
        :after #("place-blue-stone")
        :reveal #(#(tin.id blue))
        :pattern "set the dry boat with ?thing")

      (Beat "blue-end" "blue-end" huw.id
        "Huw tells the last line himself: ‘The boat dried by the window, and the next morning it was ready for the stream.’ Inez lets the words settle. Ruth makes a little motion with her hand, like a boat under sail, then stops it above the tray. ‘Tomorrow it can go somewhere new,’ she says. Huw leaves the tin beside the stone for her to see."
        "Huw told the chosen dry ending."
        :after #("place-blue-tin")
        :pattern "give the last dry line to ?thing")

      (Beat "choose-ring" "choose-ring" ruth.id
        "You tell Ruth you want her wet ending. She looks surprised, then grins at Huw. ‘It has to stay wet,’ she says. Huw answers, ‘I heard you. It doesn't get to sail today.’ Inez points out the stone, still on the paving. The choice is made in words; you have not yet moved the stone, and Huw still has his tin."
        "The visitor chose Ruth's ending without moving the stone."
        :after #("agree-tin")
        :group "ending-choice"
        :pattern "choose the wet ending with ?thing")

      (Beat "place-ring-stone" "place-ring-stone" inez.id
        "You pick up the voting stone and set it inside the chalk ring. A little white dust marks one side of it. Inez bends to see the stone and gives Ruth a nod. ‘That's a vote I can see,’ she says. Huw brushes the edge of the blue square but leaves it empty. He has not set down the tin yet."
        "The visitor moved the voting stone into the chalk ring."
        :after #("choose-ring")
        :reveal #(#(stone ring))
        :pattern "mark the chalk ring beside ?thing")

      (Beat "place-ring-tin" "place-ring-tin" huw.id
        "Huw lowers his tin inside the chalk ring beside the stone. The plain blue face catches the soft light. He takes his hand away, and Ruth draws a short line in the air above it. ‘That's the stream,’ she says. Huw looks at the empty blue square. ‘I wanted it dry. But now I want to know about that new sail.’"
        "Huw moved his tin from his hand into the chalk ring."
        :after #("place-ring-stone")
        :reveal #(#(tin.id ring))
        :pattern "set the wet boat with ?thing")

      (Beat "ring-end" "ring-end" ruth.id
        "Ruth tells the last line herself: ‘The boat was still wet, and tomorrow someone might make it a sail.’ She leaves a pause after might. Inez lifts one finger as if she has an idea, then lowers it with a smile. Huw asks what colour the sail could be. Ruth doesn't answer yet. His tin remains beside the stone inside the ring."
        "Ruth told the chosen wet ending."
        :after #("place-ring-tin")
        :pattern "give the last wet line to ?thing")

      (Beat "listen-inez" "listen-inez" inez.id
        "‘I heard the page go before I saw it,’ Inez says. She makes a soft flapping sound and lifts both hands. ‘For a moment I thought it was a bird with very bad timing.’ Ruth laughs at that. Inez wants to hear the story, but she also wants the two telling it to leave a little room for each other."
        "Inez described hearing the page and said she wanted both voices heard."
        :pattern "listen to ?thing")

      (Beat "tin-memory" "tin-memory" huw.id
        "‘This tin was on my shelf at home,’ Huw says. ‘I brought it out because it fits in my hand, and because the blue made Ruth think of water.’ He turns toward her. She says the round edge made her think of a boat as well. Huw smiles. ‘It doesn't need to look exactly like one for a story.’"
        "Huw explained why he brought his pocket tin."
        :after #("agree-tin")
        :pattern "ask ?thing why the tin")

      (Beat "ruth-space" "ruth-space" ruth.id
        "‘A wet boat isn't much use yet,’ Ruth says. ‘That's the part Huw doesn't like.’ She presses her palms together and opens them slowly. ‘But if it isn't ready, we can think of what it needs. A sail, perhaps, or a person who knows a new way home.’ She wants the next listener to have an idea of their own."
        "Ruth explained what was good about her unfinished ending."
        :after #("hear-ruth")
        :pattern "ask ?thing about tomorrow")

      (Beat "huw-edge" "huw-edge" huw.id
        "Huw holds up one finger, then moves it aside. ‘That was where my hand was. I thought I could see the whole page, and I couldn't.’ He gives Ruth a quick smile. ‘You were right to ask me to move it.’ Ruth says she nearly thought the strip was full too. Neither of them adds any writing to the page."
        "Huw acknowledged that his finger hid the blank edge."
        :after #("find-edge")
        :pattern "ask ?thing about the edge")

      (Beat "inez-voices" "inez-voices" inez.id
        "‘Huw likes to know where a story lands,’ Inez says. ‘Ruth likes to leave a door open.’ She pauses. ‘I like hearing them disagree without either one having to go away.’ She remembers Ruth's quiet voice and Huw's low one as they spoke of the boat. ‘They each made me see a different stream, though there was only one page.’"
        "Inez described what she heard in the two endings."
        :after #("hear-huw")
        :pattern "ask ?thing about the voices")

      (Beat "ruth-boat" "ruth-boat" ruth.id
        "Ruth folds her hands into a little boat and rocks them from side to side. ‘The stone in the story isn't the voting stone,’ she says. ‘That one was in the water, and the boat hit it.’ She tips her hands. ‘We didn't write who put it there. Maybe it was there all along. We could make another story about it.’"
        "Ruth distinguished the story stone from the voting stone."
        :after #("hear-ruth")
        :pattern "ask ?thing about the story stone")
      )
    :rooms [street.id home.id clock-room.id]
    :closed [home.id clock-room.id]
    :cast {huw.id street.id ruth.id street.id inez.id street.id}
    :props {tin.id huw.id
            paving street.id
            tray street.id
            page paving
            stone paving
            blue street.id
            ring street.id}
    :local {paving (Entity "feature" "the paving" #("paving")
                     "A patch of paving beside the tray.")
            tray (Entity "feature" "the story tray" #("tray")
                   "A small tray with room for a page.")
            page (Entity "feature" "the story page" #("page")
                   "A written page with a wide edge.")
            stone (Entity "feature" "the voting stone" #("voting stone" "stone")
                    "A small stone, easy to see against blue cloth or white chalk.")
            blue (Entity "feature" "the blue square" #("blue square" "square")
                   "A square of blue cloth on the paving.")
            ring (Entity "feature" "the chalk ring" #("chalk ring" "ring")
                   "A white chalk ring on the paving.")}
    :fixtures [tin.id paving tray page stone blue ring]
    :open-holders {paving "on" tray "on" blue "on" ring "in"}
    :aliases {huw.id #("huw") ruth.id #("ruth") inez.id #("inez")
              tin.id #("pocket tin" "tin")}
    :answers {"where is huws pocket tin" tin-place
              "where is the story page" page-place
              "where is the voting stone" stone-place
              "who tells the ending" ending-choice
              "what did huw miss" page-mistake
              "what does the stone show" ballot-state
              "what happened to the boat" boat-state}
    :village v))

(setv common
  #("listen to inez"
    "where is the story page"
    "rescue the page beside ruth"
    "where is the story page"
    "hear the page from huw"
    "show the edge to ruth"
    "hear the wet ending from ruth"
    "hear the dry ending from huw"
    "invite a choice from inez"
    "settle the tin plan with huw"))

(setv blue-route
  #("where is the voting stone"
    "choose the dry ending with huw"
    "where is the voting stone"
    "mark the blue square beside inez"
    "where is the voting stone"
    "where is huws pocket tin"
    "set the dry boat with huw"
    "where is huws pocket tin"
    "give the last dry line to huw"))

(setv ring-route
  #("where is the voting stone"
    "choose the wet ending with ruth"
    "where is the voting stone"
    "mark the chalk ring beside inez"
    "where is the voting stone"
    "where is huws pocket tin"
    "set the wet boat with huw"
    "where is huws pocket tin"
    "give the last wet line to ruth"))

(setv walkthroughs
  {"blue-end" (+ common blue-route)
   "ring-end" (+ common ring-route)})

(setv optional-walkthroughs
  {"blue-end"
    (+ common
       #("ask huw why the tin"
         "ask ruth about tomorrow"
         "ask huw about the edge"
         "ask inez about the voices"
         "ask ruth about the story stone")
       blue-route)
   "ring-end"
    (+ common
       #("ask ruth about the story stone"
         "ask inez about the voices"
         "ask huw about the edge"
         "ask ruth about tomorrow"
         "ask huw why the tin")
       ring-route)})
