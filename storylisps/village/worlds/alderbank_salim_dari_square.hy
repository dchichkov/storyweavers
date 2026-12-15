"Salim learns to wait for Mina's line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      square (v.fact "salim-dari-square")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close"))

(assert (= (square.one "owner") salim.id))
(assert (and (= (square.attribute "base") "steel")
             (square.allowed? "shift" salim.id)))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in mina.id (salim.targets "child"))))

(setv entry-room street.id
      anchor-facts #("salim-dari-square" "salim-dari" "mina-dari"
                     "six-alder-close" "alder-close")
      sheet "mina-line-sheet"
      trace "mina-line-trace"
      table "mina-line-table"
      ledge "mina-line-ledge")

(defn square-place [w]
  (at-item w square.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn trace-state [w]
  (cond
    (.get w.story "study-trace")
      "You saw Mina's two chalk lines meet at the edge. The short line had a small dot beside it."
    (.get w.story "smudge-trace")
      "The chalk trace has been rubbed away. You didn't study it while it was visible."
    (.get w.story "spread-sheet")
      "The chalk trace is visible on the sheet for now."
    True
      "Salim is holding the sheet. You can't see a trace on it yet."))

(defn lesson-state [w]
  (cond
    (.get w.story "fold-end")
      "Salim's folded sheet rests on the ledge. He has his square."
    (.get w.story "square-end")
      "Salim's square rests on the sheet on the table."
    (.get w.story "fold-try")
      "Salim has folded the sheet and set it on the ledge."
    (.get w.story "square-try")
      "Salim has set his square on the sheet."
    (.get w.story "choose-fold")
      "Salim will try a fold first. He hasn't folded the sheet yet."
    (.get w.story "choose-square")
      "Salim will try his square first. He hasn't set it on the sheet yet."
    (.get w.story "invite-choice")
      "Mina has offered Salim a fold or his square. He hasn't tried either yet."
    True
      "Mina hasn't offered Salim a choice of ways to try yet."))

(defn pupil-state [w]
  (cond
    (.get w.story "fold-adjust")
      "Salim found that the folded edges didn't meet until he moved one corner."
    (.get w.story "square-adjust")
      "Salim found that the square needed to meet the edge as well as the line."
    (.get w.story "smudge-trace")
      "Salim rubbed away Mina's chalk trace when he slid his hand across the sheet."
    True
      "Salim hasn't rubbed away the chalk trace."))

(defn teacher-state [w]
  (if (.get w.story "listen-mina")
    "Mina is teaching Salim. She wants him to try, then tell her what he sees."
    "Mina has a line in mind, but Salim hasn't heard her idea yet."))

(setv story-type
  (connected-story
    "Mina's Line and Salim's Square"
    street.id
    "A sheet pops open in Salim's hand on Alder Close. A little chalk dust jumps onto his sleeve. Mina reaches for the sheet, but Salim is already turning it over. ‘Wait,’ she says, so quietly that he nearly misses it. He stops. His small steel square is in his other hand. Mina wants to show him something; he wants to get the corner right."
    "Give Mina room to teach Salim, and help him try one of her two ways."
    {"square-end" #("square-on-sheet" "The square is on the sheet, where Salim can see it against Mina's line.")
     "fold-end" #("fold-on-ledge" "The folded sheet is on the ledge, and Salim still has his square.")}

    #((Beat "listen-mina" "listen-mina" mina.id
       "Mina catches the edge of the sheet before it can spring shut again. ‘I drew a corner,’ she says. ‘Dad, you always show me how you do it. Can I show you this time?’ Salim's quick smile stops halfway. ‘Yes. I'll be the learner.’ Mina looks at you. ‘Please make sure he hears the whole thing.’"
       "Mina asked to teach Salim." :pattern "listen to ?thing explain")

      (Beat "spread-sheet" "spread-sheet" mina.id
       "You hold one side while Mina takes the sheet from Salim and spreads it on the small table. Chalk makes a faint dry sound against the paper. Two pale lines and a dot appear near one edge. Salim leans in with his square still in his hand. ‘Don't cover it yet,’ Mina says. ‘That's the bit I want you to see.’"
       "Mina spread the sheet and exposed her chalk trace."
       :after #("listen-mina") :reveal #(#(sheet table) #(trace sheet))
       :pattern "spread the sheet with ?thing")

      (Beat "study-trace" "study-trace" trace
       "You bend close. One chalk line follows the edge of the sheet; the other meets it, with a small dot beside the short line. The dot is not on Salim's square. Mina points without touching. ‘I put that there so I could remember which line I drew second.’ Salim nods, keeping the square clear of the paper."
       "You saw Mina's lines and the dot."
       :after #("spread-sheet") :pattern "study ?thing with mina")

      (Beat "smudge-trace" "smudge-trace" salim.id
       "Salim tries to hold the sheet flat with the side of his hand, but it wants to spring open. It slides. Chalk dust streaks across his fingers, and the two fine lines and dot disappear into a pale blur. ‘Oh,’ he says. ‘I thought I could keep it still.’ Mina draws in a breath. The square hasn't touched the sheet; Salim is still holding it."
       "Salim accidentally rubbed away the trace."
       :after #("spread-sheet") :reveal #(#(trace None))
       :pattern "let ?thing steady the sheet")

      (Beat "notice-smudge" "notice-smudge" mina.id
       "Mina looks at Salim's hand, covered in chalk dust, then at the blur. ‘I can't show you that little dot now.’ Salim starts to say sorry, but she lifts a finger. ‘I can show you how I made the corner. That's better than just seeing mine.’ He puts his free hand beside the table and waits for her to go on."
       "Mina changed the lesson after the trace was rubbed away."
       :after #("smudge-trace") :pattern "hear ?thing after the smudge")

      (Beat "invite-choice" "invite-choice" mina.id
       "Mina points first to Salim's square and then to the sheet. ‘You could use your square against the edge. Or you could fold the paper and see where the edges meet. Which shall he try first?’ Salim looks at you rather than reaching. Mina adds, ‘Tell him one. I want to see what he does before I help.’"
       "Mina offered two different first tries."
       :after #("notice-smudge") :pattern "invite ?thing to offer a choice")

      (Beat "choose-square" "choose-square" salim.id
       "‘Try your square first,’ you tell Salim. He lifts it a little, but keeps it in his hand. Mina watches his fingers rather than moving them for him. ‘All right,’ she says. ‘Show me where you'd start.’ Salim looks from the paper's edge to the faint chalk blur, thinking about where he will place the steel."
       "Salim chose to try his square first."
       :after #("invite-choice") :group "first-try"
       :pattern "suggest the square to ?thing")

      (Beat "square-try" "square-try" salim.id
       "At your signal Salim sets his square on the sheet, close to the chalk blur. He lines it up with a streak and holds it there. Mina crouches to look from the side. ‘Does it meet the edge?’ she asks. Salim sees a narrow gap. ‘No. I was looking at the blur, not the paper.’ He leaves the square where it is."
       "Salim placed his square on the sheet and found a gap."
       :after #("choose-square") :reveal #(#(square.id sheet))
       :pattern "guide ?thing to set the square")

      (Beat "square-adjust" "square-adjust" mina.id
       "Mina asks Salim to slide the square until it meets the paper's edge. You hold the far side of the sheet while he makes the small adjustment. ‘Now draw along here,’ she says, pointing beside the steel. Salim makes a short line with a bit of chalk. It meets the edge. ‘I see why you wanted me to look from there.’"
       "Mina helped Salim line up the square with the edge."
       :after #("square-try") :pattern "follow ?thing along the edge")

      (Beat "square-end" "square-end" salim.id
       "Salim takes his chalk away and leaves the square on the sheet. ‘I wanted to make a line quickly,’ he says. ‘You made me find the edge first.’ Mina smiles. She sets a finger beside his new line without rubbing it. The paper lies flat under the small steel square; the old chalk trace is gone, but his line is there."
       "Salim left the square on the sheet beside his new line."
       :after #("square-adjust") :pattern "finish the square lesson with ?thing")

      (Beat "choose-fold" "choose-fold" salim.id
       "‘Try the fold first,’ you tell Salim. He looks at the sheet but doesn't lift it yet. Mina's face lights up. ‘Good. I want to see where your corners go.’ Salim keeps his square in his hand for the moment and studies the two ends of the paper. He asks Mina not to tell him the answer before he tries."
       "Salim chose to try a fold first."
       :after #("invite-choice") :group "first-try"
       :pattern "suggest the fold to ?thing")

      (Beat "fold-try" "fold-try" salim.id
       "Salim keeps his square in one hand and folds the sheet with the other. You steady the table while he sets the folded paper on the low ledge beside it. One corner sticks out. ‘That looks close,’ he says. Mina bends down. ‘Close enough to see the difference,’ she says. Salim follows her finger and spots the uneven edges."
       "Salim folded the sheet and placed it on the ledge."
       :after #("choose-fold") :reveal #(#(sheet ledge))
       :pattern "watch ?thing make the fold")

      (Beat "fold-adjust" "fold-adjust" mina.id
       "Mina asks Salim to lift the top corner and bring it across until the two edges meet. He does, then presses a fresh crease with his thumb. The paper gives a crisp little crackle. ‘Now look at the fold against the edge,’ she says. He does, and traces the corner in the air. ‘You can see it without my square.’"
       "Mina helped Salim bring the folded edges together."
       :after #("fold-try") :pattern "follow ?thing to the fold")

      (Beat "fold-end" "fold-end" salim.id
       "Salim leaves the folded sheet on the ledge and turns his square over in his hand. ‘I nearly called that first fold good,’ he says. Mina points to the crease. ‘You saw the edge once you looked.’ He laughs softly. ‘I did. Can you show me another one later?’ The folded paper stays where they can both see it."
       "Salim left the folded sheet on the ledge and kept his square."
       :after #("fold-adjust") :pattern "finish the fold lesson with ?thing")

      (Beat "about-work" "about-work" salim.id
       "Salim turns his broad hand palm up. ‘I'm a carpenter. I'm used to reaching for a tool when I want a straight mark.’ He glances at Mina. ‘That doesn't mean I know what she's going to show me.’ Mina says she likes drawing more than she likes being told where every line should go. Salim gives her a small bow."
       "Salim spoke about his work and Mina's drawing."
       :after #("listen-mina") :pattern "ask ?thing about his work")

      (Beat "about-voice" "about-voice" mina.id
       "‘I don't need to say it loud,’ Mina tells you. ‘I just need a little time between the words.’ Salim hears her this time and says, ‘I can do that.’ She tests him by waiting a moment before adding, ‘And I want you to try it yourself.’ He holds his mouth shut, then nods. Mina's smile comes back."
       "Mina asked for time to finish speaking."
       :after #("listen-mina") :pattern "ask ?thing about her voice")

      (Beat "about-chalk" "about-chalk" mina.id
       "Mina rubs a little chalk dust between her fingers. ‘The first lines were only for showing him,’ she says. ‘I made a dot by the second one because I didn't want to forget which way I went.’ She opens her hand and lets the dust fall. ‘I can make another line. It won't be the very same one, though.’"
       "Mina explained why she made the chalk dot."
       :after #("smudge-trace") :pattern "ask ?thing about her chalk")

      (Beat "about-edge" "about-edge" mina.id
       "Mina runs a finger just above the table's long edge. ‘I look for an edge first,’ she says. ‘Then I can see whether another line meets it or runs along it.’ She doesn't touch the paper. Salim looks where she points, and you can see a thin strip of sunlight along the wood. ‘That one's easy to find,’ he says."
       "Mina explained where she starts looking."
       :after #("notice-smudge") :pattern "ask ?thing about an edge")

      (Beat "about-tool" "about-tool" salim.id
       "‘The square is mine,’ Salim says. ‘I brought it out because I thought Mina might want to see me use it.’ He smiles at her. ‘I didn't know she'd have a paper way as well.’ He offers no guess about which way is better. ‘I'll listen to the teacher. She can tell me what she wants me to notice.’"
       "Salim spoke about bringing his square."
       :after #("listen-mina") :pattern "ask ?thing about his tool")

      (Beat "about-pupil" "about-pupil" salim.id
       "Salim looks a little awkward. ‘I can be quick to reach in and do things. It feels good when a job moves along.’ He rubs the back of his hand with his thumb. ‘But Mina can't see what I'm thinking if I do it all before she speaks.’ Mina says, ‘And I can't teach you if you do it for me.’"
       "Salim admitted that he tends to work quickly."
       :after #("notice-smudge") :pattern "ask ?thing about being a pupil")

      (Beat "about-teaching" "about-teaching" mina.id
       "‘When he tries, I can see what he saw,’ Mina says. ‘If I just move his hand, I only know what I saw.’ Salim opens his eyes wider. ‘That sounds like a thing a teacher would say.’ Mina grins. ‘I am the teacher.’ She points at him, then at you. ‘You can both tell me if something doesn't make sense.’"
       "Mina explained why she wants Salim to try for himself."
       :after #("notice-smudge") :pattern "ask ?thing how she teaches"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {salim.id street.id mina.id street.id}
    :props {square.id salim.id
            sheet salim.id
            trace None
            table street.id
            ledge street.id}
    :local {sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                    "A sheet of paper that wants to spring open, large enough for a short line.")
            trace (Entity "feature" "the chalk trace" #("trace")
                    "Two pale chalk lines meet near the edge, with a dot beside the short line.")
            table (Entity "feature" "the small table" #("table")
                    "A small table with a flat wooden top.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low, dry ledge beside the table.")}
    :details {square.id "Salim's small steel square has a plain face and a firm grip."}
    :aliases {salim.id #("salim") mina.id #("mina") square.id #("square")}
    :fixtures [square.id sheet trace table ledge]
    :open-holders {table "on" ledge "on" sheet "on"}
    :answers {"where is the square" square-place
              "where is the sheet" sheet-place
              "what did the trace show" trace-state
              "what is salim trying" lesson-state
              "what did salim notice" pupil-state
              "who is teaching" teacher-state}
    :village v))

(setv common
  #("listen to mina explain"
    "who is teaching"
    "where is the sheet"
    "what did the trace show"
    "spread the sheet with mina"
    "where is the sheet"
    "what did the trace show"
    "let salim steady the sheet"
    "what did the trace show"
    "what did salim notice"
    "hear mina after the smudge"
    "invite mina to offer a choice"
    "what is salim trying"))

(setv walkthroughs
  {"square-end"
   (+ common
      #("suggest the square to salim"
        "what is salim trying"
        "where is the square"
        "guide salim to set the square"
        "where is the square"
        "what is salim trying"
        "follow mina along the edge"
        "what did salim notice"
        "finish the square lesson with salim"))
   "fold-end"
   (+ common
      #("suggest the fold to salim"
        "what is salim trying"
        "where is the sheet"
        "watch salim make the fold"
        "where is the sheet"
        "what is salim trying"
        "follow mina to the fold"
        "what did salim notice"
        "finish the fold lesson with salim"))})

(setv long-common
  #("listen to mina explain"
    "ask salim about his work"
    "ask mina about her voice"
    "ask salim about his tool"
    "spread the sheet with mina"
    "study trace with mina"
    "what did the trace show"
    "let salim steady the sheet"
    "what did the trace show"
    "hear mina after the smudge"
    "ask mina about her chalk"
    "ask mina about an edge"
    "ask salim about being a pupil"
    "ask mina how she teaches"
    "invite mina to offer a choice"))

(setv optional-walkthroughs
  {"square-end"
   (+ long-common
      #("suggest the square to salim"
        "guide salim to set the square"
        "follow mina along the edge"
        "finish the square lesson with salim"))
   "fold-end"
   (+ long-common
      #("suggest the fold to salim"
        "watch salim make the fold"
        "follow mina to the fold"
        "finish the fold lesson with salim"))})
