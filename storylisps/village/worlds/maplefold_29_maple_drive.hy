"Erin, Sami, and the number under a thumb."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "maplefold-29-maple-drive")
      road (v.fact "maple-drive")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay"))

(assert (= (get home.fields "access") "family"))
(assert (in erin.id (home.targets "residents")))
(assert (= (road.attribute "access") "open"))
(assert (= #((get erin.fields "pronouns") (get sami.fields "pronouns")
             (get lise.fields "pronouns")) #("she" "he" "she")))
(assert (and (in erin.id (sami.targets "neighbor"))
             (= (lise.attribute "skill") "measure")))

(setv entry-room road.id
      anchor-facts #("maplefold-29-maple-drive" "maple-drive" "erin-muir"
                     "sami-park" "lise-clay")
      board "maple-number-board"
      strip "maple-number-strip"
      ruler "maple-number-ruler"
      mat "maple-number-mat"
      rail "maple-number-rail"
      clip "maple-number-clip")

(defn strip-place [w]
  (at-item w strip))

(defn strip-shape [w]
  (cond
    (in "fold-strip" w.story)
      (if (in "write-fold" w.story)
        "The strip is folded into a short label with ACORN on its front."
        "The strip is folded into a short label; its front is still blank.")
    (in "lay-strip" w.story)
      (if (in "write-long" w.story)
        "The strip lies open as a long banner with LITTLE ACORN across it."
        "The strip lies open as a long banner; it is still blank.")
    (in "choose-fold" w.story)
      "Erin has chosen a folded label, but the strip is still open."
    (in "choose-long" w.story)
      "Erin has chosen a long banner, but the strip is still open."
    True "The pale paper strip is open and unmarked."))

(defn number-state [w]
  (cond
    (in "uncover" w.story)
      "Sami lifted his thumb. The far end reads 14, not 4; the near end is at zero."
    (in "repeat-reading" w.story)
      "The visitor reproduced the reading of 4 with Sami's thumb over part of the far number."
    (in "read-four" w.story)
      "Sami read 4 at the far end. Nobody has uncovered the whole number yet."
    (in "align-ruler" w.story)
      "The ruler is lined up with the strip, and Sami's thumb is near its far end."
    True "The ruler has not yet been lined up with the strip."))

(defn lise-plan [w]
  (cond
    (in "uncover" w.story)
      "Lise saw the hidden 1. She no longer thinks the paper is too short for a long banner."
    (in "hail-erin" w.story)
      "Lise thinks a long banner may be too much to hope for; she wants to see the measurement."
    True "Lise wants to know whether there is enough paper for a long banner."))

(defn clip-place [w]
  (at-item w clip))

(setv story-type
  (connected-story
    "The Four Under Sami's Thumb"
    road.id
    "Outside 29 Maple Drive, a strip of paper is meant to be fourteen centimeters long. Sami reads the ruler and says, ‘Four.’ Erin nearly drops her pencil. Lise, standing by the little work board, holds out a hand for a closer look. The street is quiet enough to hear the paper brush the wood."
    "Find out where the odd number came from, then help Erin make something with the paper."
    {"fold-end" #("short-label" "A short label rests on the folding mat, clipped at its top.")
     "long-end" #("long-banner" "A long banner rests on the display rail, clipped at its top.")}
    #(
      (Beat "hail-erin" "hear-purpose" erin.id
        "Erin catches her pencil against the board. ‘I wanted a sign for Little Acorn,’ she says. ‘I brought this strip out from home to try a small one.’ Sami points at the ruler and laughs once, not very confidently. Lise wants a long banner instead. ‘If it's really only four centimeters, I don't see how,’ she says."
        "Erin wants a sign, while Lise isn't sure there is enough paper for a banner."
        :pattern "hear the plan from ?thing")

      (Beat "align-ruler" "line-ruler" sami.id
        "You ask Sami to show you exactly where he put the ruler. He sets zero at the left end of the paper and lays the ruler along its edge. His thumb holds the far end steady. The narrow marks are close together, and a little paper curls toward his hand. ‘There,’ he says. ‘I didn't start halfway along.’"
        "Sami aligned zero with the left end and held the far end."
        :after #("hail-erin")
        :pattern "line up the ruler with ?thing")

      (Beat "read-four" "hear-reading" erin.id
        "Erin bends beside you and reads the visible number at the far end. ‘Four? That can't be right. I cut it longer than my hand.’ Sami keeps his thumb still so you can see what he saw. Lise does not take the paper away; she waits for you to try the same reading before anyone changes the arrangement."
        "Erin noticed that the visible four did not match her memory."
        :after #("align-ruler")
        :pattern "hear the number with ?thing")

      (Beat "repeat-reading" "repeat-number" ruler
        "You sight along the ruler from zero to the other end. With Sami's thumb in the same place, you can read a four there too. You say it aloud, and Erin gives a little huff of surprise. Lise points at the space immediately before the number. ‘I can't see that bit at all. Sami, could you lift your thumb?’"
        "The visitor reproduced the reading while part of the number was covered."
        :after #("read-four")
        :pattern "repeat the reading on ?thing")

      (Beat "uncover" "uncover-number" sami.id
        "Sami lifts his thumb. A small one appears just before the four: the far mark reads 14. The left end is still at zero. ‘Oh, I covered half the number,’ he says, and this time his laugh comes easily. Erin reads both numbers aloud. Lise looks from the ruler to the paper in surprise."
        "Sami uncovered the one; the aligned strip measures fourteen centimeters."
        :after #("repeat-reading")
        :pattern "uncover the number with ?thing")

      (Beat "change-mind" "reconsider-banner" lise.id
        "Lise holds her hands apart above the paper, then smiles. ‘I was wrong about the banner. Four centimeters wouldn't give us much, but fourteen will.’ She had wanted the long shape from the start and now thinks it can work. Erin still likes the idea of a small label. ‘Both could fit on this strip,’ she says."
        "Lise changed her mind about whether the long banner was possible."
        :after #("uncover")
        :pattern "reconsider the banner with ?thing")

      (Beat "offer-shapes" "compare-shapes" erin.id
        "Erin points to the folding mat and then to the display rail beside it. ‘We could fold the strip in half for a short label, or leave it open for a long banner.’ She wants the visitor to choose which trial to make. Her pencil is ready, but the paper has not been moved or marked."
        "Erin offered a folded label or an open banner."
        :after #("change-mind")
        :pattern "compare the shapes with ?thing")

      (Beat "choose-fold" "select-fold" erin.id
        "You choose the folded label. Erin nods and holds her pencil above the mat. ‘A short name, then. I can make the letters big enough to see.’ Lise traces a half length in the air; she had hoped for a banner, but wants to see this shape too. The strip remains open on the board."
        "The visitor chose the folded label without moving the strip."
        :after #("offer-shapes") :group "shape-choice"
        :pattern "choose the folded label with ?thing")

      (Beat "fold-strip" "crease-paper" strip
        "You lift the strip from the board to the folding mat, bring its ends together, and press the middle with a finger. The paper gives a soft crackle. Erin holds the mat still, not the paper. When you let go, the two halves stay together as a label about seven centimeters long. Its front is blank."
        "The visitor folded the strip on the mat."
        :after #("choose-fold")
        :reveal #(#(strip mat))
        :pattern "crease the paper on ?thing")

      (Beat "write-fold" "letter-label" erin.id
        "Erin writes ACORN across the front, making the letters as tall as the folded paper allows. The pencil makes a dry, soft sound. Lise asks her to hold the last letter back from the edge, and Erin leaves a little space. ‘That gives the clip somewhere to go,’ Lise says. The label stays on the mat."
        "Erin wrote ACORN on the folded label."
        :after #("fold-strip")
        :pattern "letter the label with ?thing")

      (Beat "clip-fold" "fasten-label" lise.id
        "You hold the label flat while Lise takes the small clip from the board. She opens it and fastens it at the top, away from the letters. The clip catches both parts of the folded paper. Sami leans in to read the word, then steps back and reads it again. The folded label remains on the mat."
        "Lise fastened the clip to the folded label."
        :after #("write-fold")
        :reveal #(#(clip strip))
        :pattern "fasten the label with ?thing")

      (Beat "fold-end" "finish-label" erin.id
        "Erin lifts one edge of the mat to see the label from farther away, then sets the mat level again. ‘That will do for a small sign,’ she says. Sami asks whether there is room for a picture too. Erin smiles. ‘Not on this side. I like the word as it is.’ The clipped label stays on the mat."
        "Erin accepted the short label."
        :after #("clip-fold")
        :pattern "finish the label with ?thing")

      (Beat "choose-long" "select-long" erin.id
        "You choose the long banner. Erin turns her pencil sideways above the open strip. ‘Then I can write more than one word,’ she says. Lise grins at the space she had thought was not there. Sami keeps his hands away from the numbers on the ruler for the moment. The strip is still on the board."
        "The visitor chose the long banner without moving the strip."
        :after #("offer-shapes") :group "shape-choice"
        :pattern "choose the long banner with ?thing")

      (Beat "lay-strip" "spread-paper" strip
        "You lift the open strip from the board and lay it lengthwise on the display rail. Its ends reach well beyond the short mark Lise had first made in the air. Erin presses the curl down with the side of her hand. ‘All fourteen,’ Sami says, looking at the full length. The paper is still blank."
        "The visitor moved the open strip onto the rail."
        :after #("choose-long")
        :reveal #(#(strip rail))
        :pattern "spread the paper on ?thing")

      (Beat "write-long" "letter-banner" erin.id
        "Erin writes LITTLE ACORN along the open strip. She makes the two words fit without pushing them together, then turns the pencil around and uses its clean end to point at the gap. ‘There's room to breathe,’ she says. Lise reads the words from the other side of the board. The paper stays on the rail."
        "Erin wrote LITTLE ACORN on the open banner."
        :after #("lay-strip")
        :pattern "letter the banner with ?thing")

      (Beat "clip-long" "fasten-banner" lise.id
        "Lise takes the small clip from the board and asks you to hold the banner in place. Together you fasten the clip at its top, clear of the words. It holds the open strip against the rail. Sami tries reading from a few steps away and calls the words back to Erin. She gives him a small bow."
        "Lise fastened the clip to the open banner."
        :after #("write-long")
        :reveal #(#(clip strip))
        :pattern "fasten the banner with ?thing")

      (Beat "long-end" "finish-banner" erin.id
        "A breeze lifts the free end of the banner and lets it settle again. Erin watches the words move. ‘I couldn't have written both of them on the folded front,’ she says. Lise is pleased to see the long shape after all. Sami points carefully at both digits on the ruler, and the three of them laugh."
        "Erin accepted the long banner."
        :after #("clip-long")
        :pattern "finish the banner with ?thing")

      (Beat "sami-memory" "hear-memory" sami.id
        "Sami holds his thumb and finger a little way apart. ‘I saw the four, and I thought I'd read the whole number. I didn't see a one before it until I moved my hand.’ He looks at his thumb with a smile. ‘It isn't very big, but the writing on that ruler is smaller still.’"
        "Sami described the reading he made before lifting his thumb."
        :after #("uncover")
        :pattern "hear the earlier reading from ?thing")

      (Beat "lise-marks" "discuss-marks" lise.id
        "Lise points at the close marks on the ruler. ‘The long lines and the little numbers help me keep my place. If I can't see a whole number, I want another look before I use it.’ She lets you sight along the edge yourself. The marks are small but clear where no hand covers them."
        "Lise explained how she reads the small marks."
        :after #("uncover")
        :pattern "discuss the marks with ?thing")

      (Beat "erin-words" "discuss-words" erin.id
        "Erin rolls her pencil between her hands. ‘Little Acorn is a name I like to see written out. Acorn on its own is good too; it leaves space for bigger letters.’ She draws an A in the air, then lets her hand fall. ‘The shape of the paper makes me choose how much to say.’"
        "Erin explained her two ideas for the lettering."
        :after #("offer-shapes")
        :pattern "discuss the words with ?thing")

      (Beat "sami-zero" "check-zero" sami.id
        "You ask Sami about the other end of the ruler. He points to zero and to the left edge of the strip. ‘Those were together when I read it. The trouble was at the far end, where my thumb covered the one.’ He draws his hand back so you can see the full row of numbers."
        "Sami distinguished the aligned zero from the covered far number."
        :after #("uncover")
        :pattern "check the zero with ?thing")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {erin.id road.id sami.id road.id lise.id road.id}
    :props {board road.id strip board ruler board mat road.id rail road.id clip board}
    :local {board (Entity "feature" "work board" #("board")
                    "A small board brought out to the street.")
            strip (Entity "feature" "paper strip" #("strip" "paper")
                    "A pale strip of paper.")
            ruler (Entity "feature" "small ruler" #("ruler")
                    "A ruler with closely spaced centimeter marks.")
            mat (Entity "feature" "folding mat" #("mat")
                    "A flat mat beside the work board.")
            rail (Entity "feature" "display rail" #("rail")
                    "A small rail beside the work board.")
            clip (Entity "feature" "small clip" #("clip")
                    "A small clip for holding paper.")}
    :fixtures [board strip ruler mat rail clip]
    :open-holders {board "on" mat "on" rail "on" strip "on"}
    :aliases {erin.id #("erin") sami.id #("sami") lise.id #("lise")}
    :answers {"where is the paper strip" strip-place
              "what shape is the paper" strip-shape
              "what did the ruler show" number-state
              "what does lise think" lise-plan
              "where is the clip" clip-place}
    :village v))

(setv q "where is the paper strip"
      common #("hear the plan from erin"
               q
               "line up the ruler with sami park"
               q
               "hear the number with erin muir"
               q
               "repeat the reading on ruler"
               q
               "uncover the number with sami"
               q
               "reconsider the banner with lise clay"
               q
               "compare the shapes with erin"
               q)
      fold-route #("choose the folded label with erin"
                   q
                   "crease the paper on strip"
                   q
                   "letter the label with erin"
                   q
                   "fasten the label with lise"
                   q
                   "finish the label with erin"
                   q)
      long-route #("choose the long banner with erin"
                   q
                   "spread the paper on strip"
                   q
                   "letter the banner with erin"
                   q
                   "fasten the banner with lise"
                   q
                   "finish the banner with erin"
                   q)
      extra #("hear the earlier reading from sami"
              "discuss the marks with lise"
              "discuss the words with erin"
              "check the zero with sami")
      walkthroughs {"fold-end" (+ common fold-route)
                    "long-end" (+ common long-route)}
      optional-walkthroughs {"fold-end" (+ common extra fold-route)
                             "long-end" (+ common extra long-route)})
