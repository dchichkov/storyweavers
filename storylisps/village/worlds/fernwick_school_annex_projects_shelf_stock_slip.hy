"A folded sheet interrupts Hal's count on Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "fernwick-school-annex-projects-shelf-stock-slip")
      annex (v.fact "fernwick-school-annex")
      shelf (v.fact "fernwick-school-annex-projects-shelf")
      road (v.fact "fern-road")
      hal (v.fact "hal-amin")
      mara (v.fact "mara-gill")
      lena (v.fact "lena-amin"))

(assert (and (= (get slip.fields "count") 4)
             (= (slip.attribute "base") "paper")))
(assert (and (= (slip.one "owner") annex.id)
             (= (slip.one "kept-at") shelf.id)))
(assert (and (slip.allowed? "take" hal.id)
             (slip.allowed? "shift" hal.id)))
(assert (and (= (get annex.fields "access") "staff")
             (= (get shelf.fields "access") "staff")
             (= (road.attribute "access") "open")
             (= (shelf.one "street") road.id)))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (in mara.id (annex.targets "workers"))
             (= (lena.one "parent") hal.id)))

(setv entry-room road.id
      anchor-facts #("fernwick-school-annex-projects-shelf-stock-slip"
                     "fernwick-school-annex"
                     "fernwick-school-annex-projects-shelf"
                     "fern-road"
                     "hal-amin"
                     "mara-gill"
                     "lena-amin")
      tray "stock-fold-tray"
      board "stock-fold-board"
      sleeve "stock-fold-sleeve"
      sheet "stock-fold-sheet"
      stack "stock-fold-stack"
      weight "stock-fold-weight")

(defn slip-place [w]
  (at-item w slip.id))

(defn sheet-place [w]
  (cond
    (in "sleeve-sheet" w.story)
      "The unfolded sheet is in the paper sleeve on Fern Road."
    (in "display-sheet" w.story)
      "The unfolded sheet is on the board beside the stock slip."
    (in "unfold-sheet" w.story)
      "The unfolded sheet is on the tray. Its crease is still visible."
    True
      "The folded sheet is on the tray, with two corners showing."))

(defn count-state [w]
  (cond
    (in "compare-count" w.story)
      "The four paper pieces match the count of four on the stock slip. Nobody has counted the shelf today."
    (in "unfold-sheet" w.story)
      "There are three pieces in the stack and one unfolded sheet. Lena's first call of five was a mistake."
    (in "notice-fold" w.story)
      "The two corners appear to belong to one folded sheet. The sheet has not been unfolded yet."
    (in "listen-count" w.story)
      "Lena called five, but she counted two showing corners as if they were separate pieces."
    True
      "Lena has called five. The paper on the tray has not been checked."))

(defn promise-state [w]
  (cond
    (in "tell-hal" w.story)
      "Mara gave Hal a reminder of his promise to tell her before he moved the stock slip. He has heard her."
    (in "remember-promise" w.story)
      "Mara remembers that Hal promised to tell her before he moved the stock slip. She has not given him a reminder yet."
    True
      "Mara has not yet told you about Hal's promise."))

(defn plan-state [w]
  (cond
    (in "board-end" w.story)
      "Hal left the slip on the board outside, beside the unfolded sheet."
    (in "shelf-end" w.story)
      "Hal returned the slip to the Projects Shelf. The sheet is in the sleeve outside."
    (in "display-sheet" w.story)
      "The slip and unfolded sheet are on the board outside."
    (in "board-slip" w.story)
      "Hal moved the slip to the board. The unfolded sheet is still on the tray."
    (in "sleeve-sheet" w.story)
      "The slip is back on the shelf, and the unfolded sheet is in the sleeve."
    (in "return-slip" w.story)
      "Hal returned the slip to the shelf. The unfolded sheet is still on the tray."
    (in "choose-board" w.story)
      "Hal chose the board, but the slip has not moved there yet."
    (in "choose-shelf" w.story)
      "Hal chose the shelf, but the slip has not returned there yet."
    True
      "Hal has not chosen where to leave the slip."))

(defn weight-place [w]
  (at-item w weight))

(setv story-type
  (connected-story
    "The Fifth Corner on Fern Road"
    road.id
    "Five, says Lena, and the little paper count goes wrong. Three pieces lie in a stack on a tray; beside them a folded sheet shows two corners. Hal has been using the pieces to show the Projects Shelf count, and Mara has just come out of the annex. The stock slip itself is still inside. Lena wants her count to be right, and Hal was ready to move on."
    "Find out what Lena counted, then help Hal decide where the stock slip should rest."
    {"shelf-end" #("slip-on-shelf" "The stock slip is back at the Projects Shelf; the unfolded paper is in its sleeve outside.")
     "board-end" #("slip-on-board" "The stock slip and unfolded paper remain visible together on the board outside.")}
    #(
      (Beat "listen-count" "listen-count" lena.id
        "Lena points quickly: ‘One, two, three, four, five. That's one too many.’ Hal stops with a hand on the tray. The three pieces in the stack have square edges; the two corners beside them are round and close together. Mara bends to see, but Lena holds out a hand. ‘Wait. I want to know which one I got wrong.’"
        "Lena called five from the showing edges."
        :pattern "listen to ?thing count")

      (Beat "notice-fold" "notice-fold" sheet
        "You follow the edge from one round corner to the other. It runs under a fold rather than ending between them. Lena leans close enough for her hair to fall across the tray. ‘Oh. They might be the same piece.’ She pulls back before touching it. The fold still holds, and from this angle neither of you can see the whole sheet."
        "The two corners appear to belong to one sheet."
        :after #("listen-count")
        :pattern "trace the edge of ?thing")

      (Beat "unfold-sheet" "unfold-sheet" sheet
        "You lift the top corner and open the fold. Paper gives a soft crackle, and a long crease runs across one sheet. Lena touches the two ends of the crease with separate fingers. ‘I counted the ends, not the sheet!’ she says. The three stacked pieces and this one make four. Nothing from the shelf has been counted in the room today."
        "The sheet was unfolded and Lena found her mistake."
        :after #("notice-fold")
        :pattern "unfold ?thing carefully")

      (Beat "remember-promise" "remember-promise" mara.id
        "Mara smiles at Lena. Then she looks toward the annex door. ‘Hal, before we fetch that slip, there's something I want you to remember.’ She tells you he once promised to tell her before moving it from the shelf, so she would know where to find it for her work. ‘I'll ask him, not reach in and move it myself.’"
        "Mara recalled Hal's promise to tell her before moving the slip."
        :after #("unfold-sheet")
        :pattern "ask ?thing about the promise")

      (Beat "tell-hal" "tell-hal" hal.id
        "You pass Mara's words to Hal. He stops at once, then gives her a smile to say sorry. ‘I was so ready to show Lena that I nearly forgot to tell you. I'd like to bring the slip out for a moment.’ Mara nods. ‘Thanks. Now I know where it'll be.’ Lena holds the tray steady while they talk."
        "Hal heard Mara's reminder before moving the slip."
        :after #("remember-promise")
        :pattern "tell ?thing about the promise")

      (Beat "fetch-slip" "fetch-slip" hal.id
        "Hal tells Mara he's going to the Projects Shelf and brings the small green slip out himself. He keeps it in his hand when he returns to the pavement. ‘It's the one for a count of four,’ he says. Lena stretches up to see, but his fingers cover most of it. Mara stays outside with the tray and the paper pieces."
        "Hal brought the stock slip outside and holds it."
        :after #("tell-hal")
        :reveal #(#(slip.id hal.id))
        :pattern "ask ?thing to bring the slip")

      (Beat "show-slip" "show-slip" hal.id
        "Hal opens his hand. The slip is small, green and oval, with a plain face and a plain back. He sets it on the tray beside the paper. ‘The count on the slip is four,’ he says. ‘There aren't any written numbers on these faces to read.’ Lena puts her finger beside it, leaving the green paper where Hal placed it."
        "Hal placed the plain stock slip on the tray."
        :after #("fetch-slip")
        :reveal #(#(slip.id tray))
        :pattern "ask ?thing to show the slip")

      (Beat "compare-count" "compare-count" lena.id
        "You and Lena count the paper pieces again: three in the stack, then the one with the crease. She stops at four and taps the tray, not the slip. ‘That matches what Dad said about it.’ Hal agrees, then adds, ‘These pieces helped us show the count. They don't tell us what is on the shelf right now.’ Mara nods."
        "The four paper pieces match the count on the slip."
        :after #("show-slip")
        :pattern "count the pieces with ?thing")

      (Beat "consider-place" "consider-place" mara.id
        "Mara looks from the green slip to the board beside the tray. ‘I could use it back on the shelf, where I know to find it. But I can wait if Hal wants to leave it out for Lena to see.’ Lena wants the creased sheet beside it. Hal considers both places. The slip remains on the tray while they decide."
        "Mara and Lena offered different places for the slip."
        :after #("compare-count")
        :pattern "discuss the places with ?thing")

      (Beat "choose-shelf" "choose-shelf" hal.id
        "Hal listens to Mara, then looks at Lena. ‘I'll take the slip back to the shelf. You can keep the paper out here and show me the fold again.’ Lena is disappointed for a moment, but reaches for the empty sleeve. Mara holds the annex door for Hal. He has not picked up the green slip yet."
        "Hal chose to return the slip; it is still on the tray."
        :after #("consider-place")
        :group "slip-place-choice"
        :pattern "choose the shelf with ?thing")

      (Beat "return-slip" "return-slip" hal.id
        "Hal lifts the green slip from the tray and carries it inside to the Projects Shelf. He comes back with empty hands. Mara gives him a quick nod; she knows where to find the slip for her work. On the tray, the unfolded sheet lies beside the three stacked pieces. Lena runs a finger along its crease and keeps it outside."
        "Hal returned the stock slip to the Projects Shelf."
        :after #("choose-shelf")
        :reveal #(#(slip.id shelf.id))
        :pattern "ask ?thing to return the slip")

      (Beat "sleeve-sheet" "sleeve-sheet" sheet
        "You slide the unfolded sheet into the paper sleeve. Its crease remains visible through the open end, and the two corners no longer stand up as separate points. Lena holds the sleeve down while you finish. ‘I can take this out and show the fold,’ she says. The three other pieces stay together on the tray beside it."
        "The unfolded sheet is in the sleeve."
        :after #("return-slip")
        :reveal #(#(sheet sleeve))
        :pattern "slide ?thing into the sleeve")

      (Beat "shelf-end" "shelf-end" mara.id
        "Mara holds the sleeve up just enough for Lena to see the crease, then sets it back on the pavement. ‘That's a good way to keep your place,’ she says. Lena asks Hal if she can show him the fold again later. ‘Please do,’ he says. Mara turns toward the annex, knowing the green slip is back inside."
        "Mara saw the sheet in a sleeve and knows the slip is back."
        :after #("sleeve-sheet")
        :pattern "finish the shelf plan with ?thing")

      (Beat "choose-board" "choose-board" hal.id
        "Hal looks at Lena's crease and makes up his mind. ‘I'll leave the slip on the board for a little while, beside your sheet.’ Mara agrees to look there rather than at the shelf when she needs it. Lena grins and clears a place with her hand. Hal has not moved the slip from the tray yet."
        "Hal chose the board; the slip is still on the tray."
        :after #("consider-place")
        :group "slip-place-choice"
        :pattern "choose the board with ?thing")

      (Beat "board-slip" "board-slip" hal.id
        "Hal lifts the slip and lays it on the board beside the tray. Its green edge stands out against the plain board. Mara looks at the place and repeats, ‘On the board for now.’ Hal leaves it there, rather than handing it to Lena. The unfolded sheet remains on the tray, with its long crease facing up."
        "Hal moved the stock slip from the tray to the board."
        :after #("choose-board")
        :reveal #(#(slip.id board))
        :pattern "ask ?thing to set the slip on the board")

      (Beat "display-sheet" "display-sheet" sheet
        "You lift the unfolded sheet by its edges and set it on the board beside the slip. Lena points along the crease. ‘Two corners, one sheet,’ she says, and laughs at her earlier count. The slip is still clear of the paper, so both can be seen. The stack of three pieces stays on the tray."
        "The unfolded sheet is on the board beside the slip."
        :after #("board-slip")
        :reveal #(#(sheet board))
        :pattern "set ?thing beside the slip")

      (Beat "board-end" "board-end" lena.id
        "Lena shows Hal the crease without folding the sheet again. ‘I can see where I went wrong now.’ Hal stands beside her and lets her point out both corners. Mara takes one last look at the board before turning toward the annex. The green slip and the unfolded sheet stay side by side outside for Lena to show."
        "Lena showed Hal the crease beside the displayed slip."
        :after #("display-sheet")
        :pattern "finish the board plan with ?thing")

      (Beat "lena-memory" "lena-memory" lena.id
        "Lena holds up two fingers. ‘I saw two corners and called them two pieces. It was a very quick count.’ She makes the fingers meet at the tips. ‘The paper was folded between them.’ She laughs, then adds, ‘I don't mind making a mistake if I can find the bit that led me to make it.’ Her voice is low, but firm."
        "Lena described the corners that led to her mistake."
        :after #("unfold-sheet")
        :pattern "ask ?thing about her first count")

      (Beat "hal-paper" "hal-paper" hal.id
        "Hal explains that he knows the green slip is for a count of four, though its two faces are plain. ‘I didn't read a number off the paper,’ he says. ‘I knew which slip it was.’ He points toward the stack of paper pieces. ‘Those are for showing the count, not a record of what we found inside today.’"
        "Hal distinguished the count on the slip from writing on its faces."
        :after #("show-slip")
        :pattern "ask ?thing about the plain faces")

      (Beat "mara-work" "mara-work" mara.id
        "‘I work at the annex,’ Mara says. ‘If I need the slip, I don't want to spend my time guessing where it went.’ She remembers Hal offering to tell her before moving it. ‘He did tell me once I gave him a reminder. I can ask him where he plans to leave it, too.’ Her bright voice grows softer as Lena looks up."
        "Mara explained why the promise matters to her work."
        :after #("tell-hal")
        :pattern "ask ?thing why the promise matters")

      (Beat "steady-tray" "steady-tray" weight
        "A breeze lifts one edge of the top paper in the stack. You set the small weight on the tray beside it, and the edge settles. Lena watches the paper instead of trying to catch it with both hands. ‘That gives me time to count,’ she says. The weight is on the tray; it does not cover the slip or the sheet."
        "The small weight now rests on the tray."
        :after #("notice-fold")
        :reveal #(#(weight tray))
        :pattern "rest ?thing on the tray")
      )
    :rooms [road.id annex.id shelf.id]
    :closed [annex.id shelf.id]
    :cast {hal.id road.id mara.id road.id lena.id road.id}
    :props {slip.id shelf.id
            tray road.id
            board road.id
            sleeve road.id
            sheet tray
            stack tray
            weight road.id}
    :local {tray (Entity "feature" "paper tray" #("tray")
                   "A small tray for the paper pieces.")
            board (Entity "feature" "display board" #("board")
                    "A plain board beside the tray.")
            sleeve (Entity "feature" "paper sleeve" #("sleeve")
                     "An open paper sleeve with room for a sheet.")
            sheet (Entity "feature" "folded sheet" #("sheet")
                    "A sheet of paper with a long crease.")
            stack (Entity "feature" "stack of three pieces" #("stack")
                    "Three paper pieces with square edges in a stack.")
            weight (Entity "feature" "small weight" #("weight")
                     "A small smooth weight for the paper.")}
    :fixtures [slip.id tray board sleeve sheet stack weight]
    :open-holders {tray "on" board "on" sleeve "in"}
    :aliases {hal.id #("hal") mara.id #("mara") lena.id #("lena")
              slip.id #("stock slip" "slip")}
    :answers {"where is the stock slip" slip-place
              "where is the folded sheet" sheet-place
              "what did lena count" count-state
              "what was the promise" promise-state
              "what is the plan for the slip" plan-state
              "where is the weight" weight-place}
    :village v))

(setv common
  #("listen to lena count"
    "where is the stock slip"
    "what did lena count"
    "trace the edge of sheet"
    "where is the folded sheet"
    "unfold sheet carefully"
    "where is the folded sheet"
    "what did lena count"
    "ask mara about the promise"
    "what was the promise"
    "tell hal about the promise"
    "what was the promise"
    "where is the stock slip"
    "ask hal to bring the slip"
    "where is the stock slip"
    "ask hal to show the slip"
    "where is the stock slip"
    "count the pieces with lena"
    "what did lena count"
    "discuss the places with mara"))

(setv walkthroughs
  {"shelf-end"
    (+ common
       #("what is the plan for the slip"
         "choose the shelf with hal amin"
         "what is the plan for the slip"
         "where is the stock slip"
         "ask hal to return the slip"
         "where is the stock slip"
         "where is the folded sheet"
         "slide sheet into the sleeve"
         "where is the folded sheet"
         "finish the shelf plan with mara gill"))
   "board-end"
    (+ common
       #("what is the plan for the slip"
         "choose the board with hal"
         "what is the plan for the slip"
         "where is the stock slip"
         "ask hal to set the slip on the board"
         "where is the stock slip"
         "where is the folded sheet"
         "set sheet beside the slip"
         "where is the folded sheet"
         "finish the board plan with lena amin"))})

(setv optional-walkthroughs
  {"board-end"
    #("listen to lena amin count"
      "trace the edge of sheet"
      "where is the weight"
      "rest weight on the tray"
      "where is the weight"
      "unfold sheet carefully"
      "ask lena about her first count"
      "ask mara about the promise"
      "tell hal about the promise"
      "ask mara why the promise matters"
      "ask hal to bring the slip"
      "ask hal to show the slip"
      "ask hal about the plain faces"
      "count the pieces with lena"
      "discuss the places with mara"
      "choose the board with hal"
      "ask hal to set the slip on the board"
      "set sheet beside the slip"
      "finish the board plan with lena")})
