"Rosa's tin and the missing word."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "rosa-dale-pocket-tin")
      rosa (v.fact "rosa-dale")
      inez (v.fact "inez-vega")
      femi (v.fact "femi-blake")
      home (v.fact "hazelcross-31-clock-lane")
      lane (v.fact "clock-lane")
      crescent (v.fact "hazel-crescent"))

(assert (and (= (tin.one "owner") rosa.id)
             (= (tin.one "kept-at") home.id)
             (= (get tin.fields "slot") "shelf")
             (= (tin.attribute "base") "tin")))
(assert (and (tin.allowed? "take" rosa.id)
             (tin.allowed? "lend" rosa.id)
             (tin.allowed? "shift" rosa.id)))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")))
(assert (and (= (lane.attribute "access") "open")
             (in crescent.id (lane.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (in inez.id (rosa.targets "neighbor"))
             (in femi.id (rosa.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("rosa-dale-pocket-tin" "rosa-dale" "inez-vega"
                     "femi-blake" "hazelcross-31-clock-lane"
                     "clock-lane" "hazel-crescent")
      table "dale-game-table"
      mat "dale-game-mat"
      red "dale-game-red-counter"
      blue "dale-game-blue-counter"
      scrap "dale-game-scrap")

(defn red-place [w] (at-item w red))
(defn blue-place [w] (at-item w blue))
(defn tin-place [w] (at-item w tin.id))

(defn remembered [w]
  (if (in "remember-ends" w.story)
    "Inez remembers saying ready at the start and home at the end. She could not remember the word between them."
    "Inez has stopped in the middle of the words. She has not yet told you which parts she remembers."))

(defn guess-state [w]
  (if (in "try-guess" w.story)
    "Femi guessed that the middle word was stop and slid the red counter to the table. Inez said that was not the word she remembered."
    "Femi has not yet tried his guess."))

(defn game-choice [w]
  (cond
    (in "choose-old" w.story) "Inez chose to look for the old words. Choosing did not itself move a counter."
    (in "choose-new" w.story) "Inez chose to make a new game. Choosing did not itself move a counter."
    True "Inez has not chosen between looking for the old words and making new ones."))

(defn scrap-words [w]
  (if (in "open-tin" w.story)
    "Rosa's scrap says ready, pass, home. Inez recognizes pass as the word she was trying to find."
    "You have not seen the words on Rosa's scrap."))

(setv story-type
  (connected-story
    "Rosa's Tin and the Missing Word"
    lane.id
    "‘Ready, and then—’ Inez stops. A red counter is sliding toward the edge of a little table on Clock Lane. Rosa has her oval pocket tin in her hand; Femi reaches out, then stops himself. The table is theirs for this street game, and there is room to pass it. Inez frowns at the counter. ‘I knew the end a moment ago. Where did the middle go?’"
    "Help Inez either find the missing word or make a game with a new middle."
    {"old-end" #("old-word-found" "The old word is back in Inez's game, and Rosa holds the tin with the red counter inside.")
     "new-end" #("new-game-made" "The new game has its own moves: the red counter rests on the table and the blue one on the mat.")}
    #(
      (Beat "listen-middle" "listen-middle" inez.id
        "Inez lifts a finger as if the word might land on it. ‘Ready ... ready ...’ Her voice goes soft. She tries again, but the middle will not come, and the counter keeps sliding. ‘Don't say it for me yet,’ she tells Femi. ‘I want a chance to find it.’ He draws his hand back and watches the red counter."
        "Inez tried to remember the middle and could not."
        :pattern "listen for the middle with ?thing")

      (Beat "catch-counter" "catch-counter" red
        "You catch the red counter just before it drops and set it on the small cloth mat. Its edge makes a dry little click. Inez lets out her breath. ‘Thank you. I was watching my hand instead of the table.’ The blue counter is already on the mat. Rosa keeps her tin in her hand and smiles at the two bright pieces."
        "The visitor caught the red counter and placed it on the mat."
        :after #("listen-middle")
        :reveal #(#(red mat))
        :pattern "catch ?thing before it falls")

      (Beat "try-guess" "try-guess" femi.id
        "‘Could the word be stop?’ Femi asks. Before Inez can answer, he slides the red counter off the mat onto the bare table, where he thinks it ought to stop. Inez shakes her head. ‘That's a good word for a different game, but it isn't mine.’ Femi looks at the counter, then at her. ‘I was too quick,’ he says."
        "Femi guessed stop and moved red to the table; Inez rejected his guess."
        :after #("catch-counter")
        :reveal #(#(red table))
        :pattern "try the middle word with ?thing")

      (Beat "hear-mistake" "hear-mistake" inez.id
        "Inez taps the table beside the counter. ‘I can hear stop in my head, but it doesn't fit. The old word was something you do between ready and home.’ She pauses, then gives Femi a quick smile. ‘You didn't break the game. You did make me notice what I don't know.’ Femi grins. ‘That's a start, anyway.’"
        "Inez explained why Femi's word did not fit her memory."
        :after #("try-guess")
        :pattern "hear the difference from ?thing")

      (Beat "restore-counter" "restore-counter" red
        "At Inez's nod, you slide the red counter back onto the mat beside the blue one. The cloth holds it where the smooth table did not. Femi puts his hands behind his back. ‘I'll keep my next idea in my mouth until someone asks,’ he says. Inez laughs. ‘Please don't. Just let me finish telling you what I remember.’"
        "The visitor returned red to the mat."
        :after #("hear-mistake")
        :reveal #(#(red mat))
        :pattern "return ?thing to the mat")

      (Beat "remember-ends" "remember-ends" inez.id
        "‘Ready was first. Home was last,’ Inez says. She touches the cloth near each counter without moving either one. ‘I liked the sound of them together. But there was another word, and the little move that went with it.’ Rosa looks down at her tin. Femi says nothing this time, though you can see him working on an idea."
        "Inez recalled ready and home, but not the middle word."
        :after #("restore-counter")
        :pattern "invite ?thing to recall the ends")

      (Beat "compare-plans" "compare-plans" rosa.id
        "Rosa turns the tin in her hand. ‘I tucked a scrap in here after we played. It might have the words.’ Inez looks at Femi. ‘Or we could stop searching and make a new middle.’ Femi likes that idea; Rosa wants to see whether her scrap helps. Inez asks you to help her choose. Both counters stay where they are."
        "Rosa offered the scrap, and Inez considered an old or a new game."
        :after #("remember-ends")
        :pattern "weigh the two games with ?thing")

      (Beat "femi-hands" "femi-hands" femi.id
        "Femi holds up his hands. ‘I'm used to making a mark and seeing whether it fits. Words are less easy to measure.’ He smiles at Inez. ‘I saw that red counter move when I tried stop. I didn't see a missing word appear.’ Inez tells him he may offer another idea when she asks. He gives a small, careful bow."
        "Femi described his failed guess and offered to wait."
        :after #("hear-mistake")
        :pattern "ask ?thing about his quick guess")

      (Beat "rosa-tin" "rosa-tin" rosa.id
        "Rosa runs her thumb along the round edge of her tin. ‘It's mine, and I keep it on my shelf at home. Today I brought it out with me. Please ask before moving it; I'm happy to handle it myself.’ She says the scrap was written after a game, though she cannot remember whether it has all the words."
        "Rosa explained where she keeps her tin and how she brought it out."
        :pattern "ask ?thing about her pocket tin")

      (Beat "inez-sounds" "inez-sounds" inez.id
        "‘Ready sounds like a door opening,’ Inez says. ‘Home sounds like the door closing again. I liked having a word in the middle that made us do something.’ She rubs her finger over a fold in the cloth. ‘I don't mind if a new game sounds different. I'd just like to know which game we're playing.’"
        "Inez described what she likes about the words."
        :after #("remember-ends")
        :pattern "ask ?thing about the sounds")

      (Beat "femi-table" "femi-table" femi.id
        "Femi bends to sight along the table. ‘The cloth makes the counters easier to stop. On the bare wood they slide much farther.’ He keeps his hands off both pieces. ‘That was true when I made my guess, and it may be useful for a new game too.’ Rosa asks whether he is making a table for tiny animals. He says the tiny animals would need smaller counters."
        "Femi compared the cloth with the smooth table."
        :after #("catch-counter")
        :pattern "ask ?thing about the table")

      (Beat "choose-old" "choose-old" inez.id
        "‘Let's see Rosa's scrap,’ Inez says. ‘I'd like the old word if it's there. If it isn't, we can still make something up another day.’ Rosa nods and loosens her grip on the tin, ready to set it down herself. Neither counter moves while you make the choice. Femi leans closer, trying not to cast a shadow over the table."
        "Inez chose to look for the old word."
        :after #("compare-plans")
        :group "game-choice"
        :pattern "choose the old game with ?thing")

      (Beat "place-tin" "place-tin" rosa.id
        "Rosa sets her pocket tin on the clear part of the table. The tan oval sits beside the mat, its round edge catching the soft light. ‘There,’ she says. ‘I can open it from this side.’ She leaves the cover in place for the moment. Inez watches Rosa's hands; Femi moves back enough to give her room."
        "Rosa placed her tin on the table."
        :after #("choose-old")
        :reveal #(#(tin.id table))
        :pattern "invite ?thing to set out the tin")

      (Beat "open-tin" "open-tin" rosa.id
        "Rosa parts the cover and takes out a small folded scrap, laying it on the table. You open it enough for everyone to see. In Rosa's hand are three words: ready, pass, home. Inez says ‘Pass!’ so loudly that Femi jumps. ‘That was it. We passed the red counter into the tin before we said home.’"
        "Rosa revealed the scrap; Inez recognized pass."
        :after #("place-tin")
        :reveal #(#(scrap table))
        :pattern "invite ?thing to open the tin")

      (Beat "old-pass" "old-pass" red
        "‘Ready,’ says Inez. At her invitation you slide the red counter off the mat and into Rosa's open tin. It makes a small clink against the metal. ‘Pass,’ she says, and points to the blue counter still on the mat. She smiles at Rosa. ‘Now I can hear the whole thing.’ Rosa leaves the tin on the table for the last word."
        "The visitor passed red from the mat into Rosa's tin."
        :after #("open-tin")
        :reveal #(#(red tin.id))
        :pattern "send ?thing into the tin")

      (Beat "old-end" "old-end" rosa.id
        "‘Home,’ says Inez. Rosa closes her hand around the tin and lifts it from the table, with the red counter inside. The blue counter and the written scrap remain where everyone can see them. Inez touches the word pass on the paper. ‘There you are,’ she says, as if it had been hiding on purpose. Femi laughs, this time without offering a replacement."
        "Rosa took up the tin with red inside; blue and the scrap remain visible."
        :after #("old-pass")
        :reveal #(#(tin.id rosa.id))
        :pattern "finish the old game with ?thing")

      (Beat "choose-new" "choose-new" inez.id
        "Inez looks from the mat to the bare table. ‘Let's make a new game. We know it won't be the old one, and that doesn't matter today.’ Femi's face looks brighter. Rosa keeps the tin in her hand, leaving the scrap for another time. Inez has chosen a direction, not a move: the red and blue counters are still on the mat."
        "Inez chose to make a new game."
        :after #("compare-plans")
        :group "game-choice"
        :pattern "choose a new game with ?thing")

      (Beat "new-blue" "new-blue" blue
        "Femi suggests a race between the two colors, but Inez shakes her head. ‘Not a race. Let's give each one a turn.’ At her request you slide the blue counter from the cloth onto the bare table. It travels farther than you expected. Femi catches it with one finger before it reaches the edge, leaving it on the wood."
        "The visitor moved blue from the mat to the table."
        :after #("choose-new")
        :reveal #(#(blue table))
        :pattern "slide ?thing to the table")

      (Beat "new-red" "new-red" red
        "‘Now red can visit blue,’ Inez says. You slide the red counter onto the table beside it. The two colors meet with a light click. Femi tries out a word for the move: ‘Together?’ Inez repeats it, then nods. Rosa likes how the word takes its time. The tin stays in her hand; the new game does not need it."
        "The visitor moved red beside blue on the table."
        :after #("new-blue")
        :reveal #(#(red table))
        :pattern "slide ?thing beside blue")

      (Beat "new-home" "new-home" blue
        "Inez points to the cloth. ‘And now blue goes home, while red stays to keep watch.’ You draw the blue counter back onto the mat. Its sound changes from a scrape to a soft brush. Femi says the new middle word once more: ‘Together.’ Inez answers, ‘Home.’ She looks pleased, though she still cannot name the old middle."
        "The visitor returned blue to the mat, leaving red on the table."
        :after #("new-red")
        :reveal #(#(blue mat))
        :pattern "send ?thing home to the mat")

      (Beat "new-end" "new-end" inez.id
        "Inez says the new words at her own pace: ‘Ready, together, home.’ Femi joins in on together, and Rosa gives the tin a little tap in time. Inez points to the red counter on the wood and the blue one on the cloth. ‘We'll start from there next time,’ she says. ‘And if we want the old game, we'll have to look for it.’"
        "Inez finished the new game with red on the table and blue on the mat."
        :after #("new-home")
        :pattern "finish the new game with ?thing")
      )
    :rooms [lane.id crescent.id home.id]
    :closed [home.id]
    :cast {rosa.id lane.id inez.id lane.id femi.id lane.id}
    :props {tin.id rosa.id table lane.id mat table red table blue mat scrap None}
    :local {
      table (Entity "feature" "the game table" #("table")
                    "A small table brought out for the game. Its top is smooth.")
      mat (Entity "feature" "the game mat" #("mat" "cloth")
                  "A small cloth mat on the table.")
      red (Entity "feature" "the red counter" #("red counter" "red")
                  "A small round red counter.")
      blue (Entity "feature" "the blue counter" #("blue counter" "blue")
                   "A small round blue counter.")
      scrap (Entity "feature" "the folded scrap" #("scrap" "paper")
                    "A small folded piece of paper with words in Rosa's hand.")}
    :details {tin.id "Rosa's small oval tin is tan and dull, with a round edge and a plain face."}
    :aliases {rosa.id #("rosa") inez.id #("inez") femi.id #("femi")
              tin.id #("pocket tin" "tin")}
    :fixtures [tin.id table mat red blue scrap]
    :open-holders {table "on" mat "on" tin.id "in"}
    :answers {"where is the red counter" red-place
              "where is the blue counter" blue-place
              "where is rosas pocket tin" tin-place
              "what has inez remembered" remembered
              "what happened to femis guess" guess-state
              "which game did inez choose" game-choice
              "what does the scrap say" scrap-words}
    :village v))

(setv common
  #("listen for the middle with inez"
    "where is the red counter"
    "catch red counter before it falls"
    "where is the red counter"
    "try the middle word with femi"
    "where is the red counter"
    "hear the difference from inez"
    "where is the red counter"
    "return red counter to the mat"
    "where is the red counter"
    "invite inez to recall the ends"
    "weigh the two games with rosa"))

(setv old-route
  #("which game did inez choose"
    "choose the old game with inez"
    "which game did inez choose"
    "where is the red counter"
    "invite rosa to set out the tin"
    "where is the red counter"
    "where is rosas pocket tin"
    "invite rosa to open the tin"
    "what does the scrap say"
    "where is the red counter"
    "send red counter into the tin"
    "where is the red counter"
    "finish the old game with rosa"
    "where is the red counter"))

(setv new-route
  #("which game did inez choose"
    "choose a new game with inez"
    "which game did inez choose"
    "where is the red counter"
    "slide blue counter to the table"
    "where is the red counter"
    "where is the blue counter"
    "slide red counter beside blue"
    "where is the red counter"
    "send blue counter home to the mat"
    "where is the red counter"
    "where is the blue counter"
    "finish the new game with inez"
    "where is the red counter"))

(setv extra
  #("ask femi about his quick guess"
    "ask rosa about her pocket tin"
    "ask inez about the sounds"
    "ask femi about the table"
    "what happened to femis guess"
    "what has inez remembered"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-walkthroughs
  {"old-end" (+ common extra old-route)
   "new-end" (+ common extra new-route)})
