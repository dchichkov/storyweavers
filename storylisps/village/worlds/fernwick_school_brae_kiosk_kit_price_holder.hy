"Two Endings Under a Blue Clip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "school-brae-kiosk-kit-price-holder")
      kiosk (v.fact "school-brae-kiosk")
      lane (v.fact "cress-lane")
      brae (v.fact "school-brae")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      joan (v.fact "joan-fox"))

(assert (= (holder.attribute "base") "steel"))
(assert (= (holder.one "owner") kiosk.id))
(assert (holder.allowed? "shift" ava.id))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")))
(assert (and (= (lane.attribute "access") "open")
             (in brae.id (lane.targets "joins"))
             (= (kiosk.one "street") lane.id)))

(setv entry-room lane.id
      anchor-facts #("school-brae-kiosk-kit-price-holder"
                     "school-brae-kiosk" "cress-lane" "school-brae"
                     "ava-watt" "beth-knox" "joan-fox")
      board "kite-ending-board"
      patch "kite-ending-patch"
      ledge "kite-ending-ledge"
      tray "kite-ending-tray"
      sun "kite-ending-sun"
      rain "kite-ending-rain"
      sheet "kite-ending-sheet"
      slider "kite-ending-slider"
      scrap "kite-ending-scrap")

(defn holder-place [w] (at-item w holder.id))
(defn sheet-place [w] (at-item w sheet))
(defn slider-place [w] (at-item w slider))

(defn chosen-ending [w]
  (cond
    (in "vote-sun" w.story)
      "You chose Beth's flying ending by sliding the marker to the sun square."
    (in "vote-rain" w.story)
      "You chose Joan's falling ending by sliding the marker to the rain square."
    (in "offer-vote" w.story)
      "Ava has offered the two squares, but you haven't chosen an ending."
    True
      "No ending has been chosen. Ava hasn't yet offered the squares for a choice."))

(defn beth-mistake [w]
  (cond
    (in "lift-sheet" w.story)
      "Beth pulled the sheet too quickly and it fell. You lifted it back onto the board."
    (in "slip-sheet" w.story)
      "Beth pulled the sheet too quickly and it fell onto the patch."
    True
      "Beth hasn't yet tried to pull the sheet from the clip."))

(defn clip-plan [w]
  (cond
    (in "clip-sun" w.story)
      "Ava shifted the clip onto the sheet at the sun square."
    (in "clip-rain" w.story)
      "Ava shifted the clip onto the sheet at the rain square."
    (in "shift-clip" w.story)
      "Ava shifted the clip to the ledge so the words could be read."
    True
      "The clip is on the board. Ava can shift it herself."))

(setv story-type
  (connected-story
    "Two Endings Under a Blue Clip"
    lane.id
    "A sheet jumps under a blue clip outside the kiosk. ‘That's not the ending!’ Beth says, reaching for it. Joan catches the board before it tips. Ava, beside them, puts out a hand. The sheet tells a kite story, but Beth and Joan have made two very different endings. A wooden slider waits between a sun square and a rain square. They look at you."
    "Help the three neighbors free the story and choose which ending they will read."
    {"sun-end" #("flying-ending" "The flying kite has its ending on the sun square.")
     "rain-end" #("falling-ending" "The fallen kite has its ending on the rain square.")}
    #(
      (Beat "slip-sheet" "shield-sheet" beth.id
        "You put a hand beside the board as Beth pulls at the sheet. She thinks the clip has let go, but a corner catches. The paper slips from her fingers and lands on a dry patch by her boot. ‘Oh! I made it worse,’ she says. Joan keeps the board steady while the loose edge of the sheet lifts in the air."
        "Beth's quick pull sent the sheet onto the patch."
        :reveal #(#(sheet patch))
        :pattern "shield the sheet with ?thing")

      (Beat "lift-sheet" "lift-sheet" beth.id
        "You lift the sheet from the patch and lay it flat on the board. Beth holds the other edge, this time without pulling. The blue clip is still on the board, and its firm grip covers a word near the end. ‘I thought I could see all of it,’ she says. ‘I couldn't, not with that corner caught there.’"
        "The visitor returned the sheet to the board."
        :after #("slip-sheet")
        :reveal #(#(sheet board))
        :pattern "lift the sheet with ?thing")

      (Beat "shift-clip" "shift-blue-clip" ava.id
        "Ava presses the small steel clip open and shifts it from the board to the ledge. ‘There,’ she says softly. The last word is clear now. The clip belongs to the kiosk, and she offers to handle it while the story is being read. Beth bends over the sheet. Joan stands at her other side, ready to hear what was hidden."
        "Ava shifted the kiosk clip to the ledge."
        :after #("lift-sheet")
        :reveal #(#(holder.id ledge))
        :pattern "ask ?thing to shift the blue clip")

      (Beat "read-start" "hear-kite-start" beth.id
        "Beth reads the first part: ‘A child made a kite with a long blue tail. At the top of the hill, the wind took it higher than the trees.’ She smiles at the word higher. ‘Now it ought to fly right over the hill,’ she says. Joan taps the end of the sheet. ‘That's one way. I've another.’"
        "Beth read the beginning and proposed a high flight."
        :after #("shift-clip")
        :pattern "hear the kite start from ?thing")

      (Beat "hear-joan" "hear-joan-ending" joan.id
        "Joan reads her ending in a warm, low voice. ‘The kite fell in a field and broke. A neighbour came out with string, and the two of them mended it together.’ Beth's smile slips. ‘But the kite loses!’ Joan nods. ‘It does. And the child meets someone who knows a good knot. I like that part.’"
        "Joan proposed a fall that leads to a new friend."
        :after #("read-start")
        :pattern "hear the falling ending from ?thing")

      (Beat "offer-vote" "open-ending-choice" ava.id
        "Ava points to the little slider between the two squares. ‘You heard both. Would you choose which one we read aloud?’ The sun stands for Beth's flying kite; the rain stands for Joan's fallen kite. Beth wants the high flight. Joan wants the meeting in the field. Neither touches the slider. Ava leaves the sheet on the board for now."
        "Ava offered the visitor a physical choice of endings."
        :after #("hear-joan")
        :pattern "open the ending choice with ?thing")

      (Beat "vote-sun" "slide-to-sun" beth.id
        "You slide the wooden marker along its string to the sun square. Beth gives a quick laugh. ‘Over the hill, then!’ Joan watches the marker settle and takes her hand off the edge of the board. The sheet hasn't moved. Ava looks from the sun to Beth and asks where the sheet should go for the reading."
        "The visitor moved the marker to the sun square."
        :after #("offer-vote") :group "ending-choice"
        :reveal #(#(slider sun))
        :pattern "slide to the sun with ?thing")

      (Beat "place-sun-sheet" "spread-flying-sheet" beth.id
        "You carry the sheet the short distance to the sun square and spread it beside the marker. Beth holds a corner while you smooth the paper with your palm. The two endings are still on the same sheet; she points to the flying one rather than covering Joan's words. ‘That way,’ she says, ‘we won't lose the other ending.’"
        "The visitor moved the story sheet to the sun square."
        :after #("vote-sun")
        :reveal #(#(sheet sun))
        :pattern "spread the flying sheet with ?thing")

      (Beat "clip-sun" "secure-sun-sheet" ava.id
        "Ava brings the blue clip from the ledge and fits it over the edge of the sheet on the sun square. She leaves the words clear. Beth gives the paper a small, careful pull; it stays where Ava placed it. ‘That's better than my pull,’ Beth says. Ava smiles. ‘This time I could see what I was doing.’"
        "Ava shifted the actual kiosk clip to the sun square."
        :after #("place-sun-sheet")
        :reveal #(#(holder.id sun))
        :pattern "secure the sun sheet with ?thing")

      (Beat "read-sun" "read-flying-end" beth.id
        "Beth reads: ‘The kite sailed over the hill. Its blue tail was the last thing the child saw before it rose into the bright sky.’ She lets the last word hang. Joan looks up as if following the tail. ‘I still want to know who lives beyond that hill,’ she says. Beth grins. ‘That could be another story.’"
        "Beth read the selected flying ending."
        :after #("clip-sun")
        :pattern "read the flying end with ?thing")

      (Beat "sun-end" "finish-sun-reading" joan.id
        "Joan gives Beth a little bow. ‘Your kite had room to fly.’ She points to the other words on the same sheet. ‘Mine can wait here too, if someone wants to hear it another day.’ Beth agrees and leaves the sheet where Ava clipped it. The sun square holds the marker, the story and the blue clip."
        "The flying ending was read with the sheet on the sun square."
        :after #("read-sun")
        :pattern "finish the sun reading with ?thing")

      (Beat "vote-rain" "slide-to-rain" joan.id
        "You slide the wooden marker along its string to the rain square. Joan's eyes open wider. ‘A fall it is,’ she says. Beth takes a breath, then looks at the marker, thinking. The sheet is still on the board. ‘Let me hear what happens after the break,’ she says, and makes room beside the rain square."
        "The visitor moved the marker to the rain square."
        :after #("offer-vote") :group "ending-choice"
        :reveal #(#(slider rain))
        :pattern "slide to the rain with ?thing")

      (Beat "place-rain-sheet" "spread-falling-sheet" joan.id
        "You lift the sheet and lay it beside the marker on the rain square. Joan holds one corner while you smooth the other. Beth leans in to find the words about the neighbour. Both endings are still there, one above the other. ‘I only heard the kite break before,’ Beth says. ‘I want to hear the rest now.’"
        "The visitor moved the story sheet to the rain square."
        :after #("vote-rain")
        :reveal #(#(sheet rain))
        :pattern "spread the falling sheet with ?thing")

      (Beat "clip-rain" "secure-rain-sheet" ava.id
        "Ava picks up the blue clip from the ledge and fits it to the edge of the sheet on the rain square. The words about the field remain clear. Joan gives the board a gentle tap, and the paper stays in place. Beth watches Ava's hands. ‘You left just enough room to read,’ she says. Ava nods and steps back."
        "Ava shifted the actual kiosk clip to the rain square."
        :after #("place-rain-sheet")
        :reveal #(#(holder.id rain))
        :pattern "secure the rain sheet with ?thing")

      (Beat "read-rain" "read-falling-end" joan.id
        "Joan reads: ‘The kite fell in a field and broke. A neighbour came out with string. Together they mended the kite, and the child learned a knot that held.’ Beth listens to the last line and touches the drawn rain square. ‘The kite didn't get over the hill,’ she says, ‘but the child got a friend.’ Joan's smile grows."
        "Joan read the selected falling ending."
        :after #("clip-rain")
        :pattern "read the falling end with ?thing")

      (Beat "rain-end" "finish-rain-reading" beth.id
        "Beth looks once more at the kite words. ‘I wanted it to fly,’ she says, ‘but I didn't think about what the child might find on the ground.’ Joan offers her the end of a bit of string, and Beth tries a knot in the air. The sheet, marker and blue clip remain together on the rain square."
        "The falling ending was read with the sheet on the rain square."
        :after #("read-rain")
        :pattern "finish the rain reading with ?thing")

      (Beat "beth-account" "hear-beth-account" beth.id
        "Beth rubs her thumb against her finger. ‘I felt the paper move and thought it was free. I didn't look at the bit under the clip.’ She gives a small laugh. ‘I'm a designer; I ought to know a corner can catch.’ Joan says a quick hand can surprise anyone. Beth answers, ‘It really surprised this one.’"
        "Beth described the mistaken pull she made earlier."
        :after #("slip-sheet")
        :pattern "hear the slip from ?thing")

      (Beat "ava-clip" "hear-clip-care" ava.id
        "Ava describes the little blue clip in her soft voice. ‘It's light, but it grips firmly. I pressed it open before I shifted it.’ She holds her fingers apart to show the movement, without touching the clip again. ‘It belongs to the kiosk. I'm happy to shift it for this reading.’ Beth tries the small pressing motion in the air."
        "Ava explained how she shifted the kiosk clip."
        :after #("shift-clip")
        :pattern "hear about the clip from ?thing")

      (Beat "beth-sky" "hear-beth-sky" beth.id
        "‘I drew the hill first,’ Beth says. ‘Then I wanted the kite to go farther than the edge of the page.’ She spreads her hands wide. ‘A child on that hill could watch it until it was just a dot.’ Joan asks whether the child would be disappointed to lose sight of it. Beth pauses. ‘Perhaps a little,’ she admits."
        "Beth explained why she likes the high flight."
        :after #("read-start")
        :pattern "hear about the sky from ?thing")

      (Beat "joan-knot" "hear-joan-knot" joan.id
        "Joan loops an end of string around one finger. ‘The child in my ending can't mend the kite alone. I like the moment when the neighbour comes out and says, “Let's try.”’ She lets the loop fall open. ‘A broken kite isn't a good thing by itself. The meeting is what makes the ending worth telling for me.’"
        "Joan explained the value she finds in the meeting."
        :after #("hear-joan")
        :pattern "hear about the knot from ?thing")

      (Beat "test-scrap" "test-paper-grip" ava.id
        "Ava takes a small scrap of paper from her pocket and sets it on the tray. You press a finger against one edge and give the other a little tug. The scrap turns rather than tearing. ‘A light touch can still hold it,’ Ava says. Beth tries next and makes it turn the other way. Joan says that is a very small kite dancing."
        "Ava offered a scrap for a gentle paper test."
        :after #("shift-clip")
        :reveal #(#(scrap tray))
        :pattern "test the paper grip with ?thing")
     )
    :rooms [lane.id brae.id]
    :cast {ava.id lane.id beth.id lane.id joan.id lane.id}
    :props {holder.id board
            board lane.id patch lane.id ledge lane.id tray lane.id
            sun lane.id rain lane.id sheet board slider tray scrap None}
    :local {board (Entity "feature" "the story board" #("board")
                         "A flat board holds room for a sheet of paper.")
            patch (Entity "feature" "the dry patch" #("patch")
                         "A dry patch beside the board.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                         "A low ledge beside the story board.")
            tray (Entity "feature" "the middle tray" #("tray")
                        "A small tray sits between the two squares.")
            sun (Entity "feature" "the sun square" #("sun square")
                        "A sun is drawn on this square beside the board.")
            rain (Entity "feature" "the rain square" #("rain square")
                         "Rain is drawn on this square beside the board.")
            sheet (Entity "feature" "the story sheet" #("sheet")
                          "A sheet of paper carries a kite story and two endings.")
            slider (Entity "feature" "the wooden slider" #("slider" "marker")
                           "A small wooden slider runs along a string between the squares.")
            scrap (Entity "feature" "the paper scrap" #("scrap")
                          "A small scrap of paper for trying a light grip.")}
    :fixtures [holder.id board patch ledge tray sun rain sheet slider scrap]
    :open-holders {board "on" patch "on" ledge "on" tray "on" sun "on" rain "on"}
    :aliases {ava.id #("ava") beth.id #("beth") joan.id #("joan")
              holder.id #("blue clip" "clip" "price holder")}
    :answers {"where is the blue clip" holder-place
              "where is the story sheet" sheet-place
              "where is the wooden slider" slider-place
              "which ending was chosen" chosen-ending
              "what did beth do" beth-mistake
              "what did ava do with the clip" clip-plan}
    :village v))

(setv common #("shield the sheet with beth"
               "lift the sheet with beth"
               "ask ava to shift the blue clip"
               "hear the kite start from beth"
               "hear the falling ending from joan"
               "open the ending choice with ava"))

(setv walkthroughs
  {"sun-end"
    (+ common #("slide to the sun with beth"
                "spread the flying sheet with beth"
                "secure the sun sheet with ava"
                "read the flying end with beth"
                "finish the sun reading with joan"))
   "rain-end"
    (+ common #("slide to the rain with joan"
                "spread the falling sheet with joan"
                "secure the rain sheet with ava"
                "read the falling end with joan"
                "finish the rain reading with beth"))})

(setv optional-walkthroughs
  {"sun-end"
    (+ common #("hear the slip from beth"
                "hear about the clip from ava"
                "hear about the sky from beth"
                "hear about the knot from joan"
                "test the paper grip with ava"
                "go to school brae"
                "go to cress lane"
                "slide to the sun with beth"
                "spread the flying sheet with beth"
                "secure the sun sheet with ava"
                "read the flying end with beth"
                "finish the sun reading with joan"))
   "rain-end"
    (+ common #("hear about the sky from beth"
                "test the paper grip with ava"
                "slide to the rain with joan"
                "spread the falling sheet with joan"
                "secure the rain sheet with ava"
                "hear the slip from beth"
                "hear about the clip from ava"
                "hear about the knot from joan"
                "read the falling end with joan"
                "finish the rain reading with beth"))})
