"A paper ruler gives Nia's hat an unlikely width."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "nia-gray-rain-hat")
      nia (v.fact "nia-gray")
      meg (v.fact "meg-gray")
      home (v.fact "eastgate-27-gravel-cross")
      road (v.fact "gravel-cross")
      board "hat-measure-board"
      ruler "hat-measure-ruler"
      paper "hat-measure-paper"
      tray "hat-measure-tray"
      line "hat-measure-line")

(assert (= (hat.one "owner") nia.id))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "shape") "oval")))
(assert (hat.allowed? "shift" nia.id))
(assert (and (= (get nia.fields "pronouns") "she")
             (= (get meg.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in "east-avenue" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("nia-gray-rain-hat" "nia-gray" "meg-gray"
                     "eastgate-27-gravel-cross" "gravel-cross"))

(defn hat-place [w]
  (at-item w hat.id))

(defn reading-state [w]
  (cond
    (in "find-offset" w.story)
      "The hat reached from sixty to eighty on the paper ruler. Meg subtracted the starting mark and got twenty centimetres."
    (in "read-scale" w.story)
      "Meg read eighty at the far edge. She has not yet worked out the width from both marks."
    True
      "Meg has not yet read the paper ruler against the hat."))

(defn repeat-state [w]
  (if (in "repeat-reading" w.story)
    "The second try reached the same eighty mark, with the near edge at sixty."
    "The first reading has not yet been repeated."))

(defn choice-state [w]
  (cond
    (in "choose-oval" w.story) "Nia chose an oval pattern for her hat."
    (in "choose-strip" w.story) "Nia chose a folded strip to use as a bookmark."
    (in "compare-plans" w.story) "Nia can choose an oval pattern or a folded bookmark."
    True "Nia has not yet chosen what to make."))

(defn paper-state [w]
  (+ (cond
       (in "make-oval" w.story) "The paper is an oval pattern. "
       (in "make-strip" w.story) "The paper is a folded strip. "
       True "The paper is still a sheet. ")
     (at-item w paper)))

(defn mark-state [w]
  (cond
    (in "mark-oval" w.story) "The oval has a small mark at its narrow end."
    (in "mark-strip" w.story) "The folded strip has a small mark at its open end."
    True "The paper has no new end mark yet."))

(setv story-type
  (connected-story
    "Eighty Centimetres of Hat"
    road.id
    "On Gravel Cross, Meg holds a paper ruler beside Nia's small gray rain hat. ‘Eighty centimetres!’ she says. Nia looks from the hat to her own boots and laughs. ‘That's nearly a whole Nia.’ A board, a sheet of paper, a tray and a low line wait beside them. The ruler has an odd set of numbers."
    "Find out why the reading is so large, then help Nia make something from the paper."
    {"oval-end" #("oval-pattern" "The marked oval remains on the tray, ready for Nia to use as a pattern.")
     "strip-end" #("folded-bookmark" "The marked bookmark remains on the line, ready for Nia to use.")}

    #((Beat "set-hat" "settle-hat" nia.id
       "‘Let's see it properly,’ Nia says. She puts her rain hat on the board, with its round edge in view. The gray nylon has a soft, dull shine in the daylight. Meg lays her paper ruler beside it. Nia holds her hands apart to show how wide eighty centimetres would be, and Meg raises an eyebrow."
       "Nia placed her hat on the board."
       :reveal #(#(hat.id board))
       :pattern "settle the hat with ?thing")

      (Beat "read-scale" "read-scale" meg.id
       "Meg lines the near edge of the hat up with the first mark on the paper ruler. The far edge reaches eighty. ‘There it is again,’ she says, and taps the number. Nia sets her boots side by side beneath the board. ‘My hat isn't as wide as both of those!’ Meg looks at the ruler without moving it."
       "Meg found eighty at the far edge."
       :after #("set-hat")
       :pattern "read the scale with ?thing")

      (Beat "offer-wide" "offer-wide" meg.id
       "You suggest making a paper shade eighty centimetres wide. Meg shakes her head. ‘That would be bigger than the hat by a lot. I think I've read something wrong.’ Nia likes the thought of a giant shade, but she wants something she can actually use. Meg asks you to help her repeat the measurement before they cut anything."
       "Meg did not agree to the large shade and asked for another measurement."
       :after #("read-scale")
       :pattern "suggest a wide shade to ?thing")

      (Beat "repeat-reading" "repeat-reading" meg.id
       "You line the paper ruler up again while Meg watches its ends. The near edge of the hat meets the first mark; the far edge still meets eighty. ‘Same answer,’ Nia says. Meg puts a finger beside the first number. ‘Same reading, yes. But look where we began.’ The paper ruler is an offcut, not a whole ruler."
       "The repeated reading reached eighty from the same starting mark."
       :after #("offer-wide")
       :pattern "repeat the reading with ?thing")

      (Beat "find-offset" "find-offset" meg.id
       "The first mark is sixty, not zero. You count the spaces from sixty to eighty with Meg: the hat is twenty centimetres across at this point. Meg laughs softly. ‘I read the end and forgot the beginning.’ Nia closes the gap between her hands. ‘That's more like my hat. Can we make something now?’"
       "Meg and the visitor found a width of twenty centimetres."
       :after #("repeat-reading")
       :pattern "count the spaces with ?thing")

      (Beat "compare-plans" "compare-plans" nia.id
       "Nia looks at the sheet on the board. ‘We could cut an oval pattern, like my hat. Or fold a strip for my book.’ Meg likes the strip: it would leave a narrow end to mark her place. Nia likes the oval too. She asks you to help her choose; the sheet stays where it is while you talk."
       "Nia offered an oval pattern or a folded bookmark."
       :after #("find-offset")
       :pattern "compare the paper plans with ?thing")

      (Beat "choose-oval" "choose-oval" nia.id
       "‘The oval, please,’ Nia says. She wants a paper pattern she can keep beside the hat and draw around another day. Meg moves the tray closer but leaves the sheet on the board. ‘We'll use the hat as a guide, not cut it,’ she says. Nia points to the end of the paper where the curve can begin."
       "Nia chose the oval; the sheet is still on the board."
       :after #("compare-plans") :group "paper-choice"
       :pattern "choose the oval with ?thing")

      (Beat "make-oval" "make-oval" paper
       "You draw a small oval on the paper, using the hat's width as a guide. Nia holds the sheet steady while you cut along the line. The paper gives a crisp little sound. You place the cut oval on the tray; the hat stays on the board. Nia turns the tray so she can see both shapes."
       "The visitor cut an oval and placed it on the tray."
       :after #("choose-oval") :reveal #(#(paper tray))
       :pattern "shape ?thing into an oval")

      (Beat "try-oval" "try-oval" nia.id
       "Nia looks from the hat to the oval on the tray. ‘The ends are different,’ she says, and points out the narrower one on the paper. You turn the tray a little until the shapes face the same way. Meg sees the difference too. Nia decides the narrow end needs a mark she can find later."
       "Nia compared the oval with her hat."
       :after #("make-oval")
       :pattern "compare the oval with ?thing")

      (Beat "mark-oval" "mark-oval" paper
       "You make a small mark at the narrow end of the paper oval. Nia turns the tray again and finds the mark without asking which way the paper was facing. ‘There,’ she says. ‘I can start at that end when I draw around it.’ Meg watches the pencil lift clear; the oval remains on the tray."
       "The visitor marked the narrow end of the oval."
       :after #("try-oval")
       :pattern "mark the narrow end of ?thing")

      (Beat "oval-end" "finish-oval" nia.id
       "Nia sets the tray beside the board and looks at her hat and the paper oval together. ‘The enormous shade would have been funny,’ she says, ‘but I can use this.’ Meg holds her hands eighty centimetres apart once more. Nia ducks under the gap, laughing, while the marked pattern stays where she can see it."
       "Nia kept the marked oval visible on the tray."
       :after #("mark-oval")
       :pattern "finish the oval with ?thing")

      (Beat "choose-strip" "choose-strip" nia.id
       "‘A bookmark,’ Nia decides. ‘I keep losing my place when I stop to look at the pictures.’ Meg smiles at that and points to a long side of the sheet. They discuss folding it into a strip with an open end. No one moves the paper yet; Nia wants you to make the first fold."
       "Nia chose a folded bookmark; the sheet is still on the board."
       :after #("compare-plans") :group "paper-choice"
       :pattern "choose the bookmark with ?thing")

      (Beat "make-strip" "make-strip" paper
       "You fold the paper into a long strip, pressing each crease with your fingertips. Nia checks that the edges meet, then helps you lay the folded strip over the low line. Its two sides hang down together. The board is clear of paper, but her hat and Meg's paper ruler are still there."
       "The visitor folded the sheet and placed the strip over the line."
       :after #("choose-strip") :reveal #(#(paper line))
       :pattern "fold ?thing into a strip")

      (Beat "try-strip" "try-strip" nia.id
       "Nia puts a fingertip between the hanging sides of the strip. ‘This end opens,’ she says. Meg holds an imaginary page between her hands, and Nia shows how the fold could sit over its edge. The strip stays on the line. ‘Let's mark the open end,’ Nia says, ‘so I know which way to hold it.’"
       "Nia tested the fold and found its open end."
       :after #("make-strip")
       :pattern "test the fold with ?thing")

      (Beat "mark-strip" "mark-strip" paper
       "You make a small mark near the open end of the folded strip. Nia looks at it from the other side of the line and finds it again. ‘I won't have to open the whole thing to see,’ she says. Meg touches the crease lightly; the paper stays folded over the line."
       "The visitor marked the open end of the strip."
       :after #("try-strip")
       :pattern "mark the open end of ?thing")

      (Beat "strip-end" "finish-strip" nia.id
       "Nia reaches toward the bookmark, then leaves it on the line while she tells Meg which book she wants it for. ‘The one with the boat,’ she says. Meg asks if there is a hat in the pictures too. ‘There is now,’ Nia says, and makes a small oval in the air above the folded paper."
       "Nia left the marked bookmark visible on the line."
       :after #("mark-strip")
       :pattern "finish the bookmark with ?thing")

      (Beat "hat-detail" "recall-hat" nia.id
       "Nia remembers bringing her hat outside and setting it on the board. ‘I like the round edge,’ she says. ‘It feels different from the straight edge of the paper ruler.’ She traces an oval in the air with one finger. She doesn't need to move the hat to show you what she means."
       "Nia described the edge of her hat."
       :after #("set-hat")
       :pattern "ask ?thing about the hat edge")

      (Beat "scale-detail" "recall-scale" meg.id
       "Meg turns her hands as if she is holding the offcut. ‘I saw eighty at one end and said it aloud before I checked the other end,’ she says. ‘When we tried again, sixty was there at the start.’ Nia says sixty plus twenty is eighty, and Meg gives her a quick smile."
       "Meg recalled the two marks used in the measurement."
       :after #("find-offset")
       :pattern "ask ?thing about the first mark"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {nia.id road.id meg.id road.id}
    :props {hat.id nia.id board road.id ruler board paper board
            tray road.id line road.id}
    :local {board (Entity "feature" "the work board" #("board")
                     "A flat board with room for a hat and a sheet of paper.")
            ruler (Entity "feature" "the paper ruler" #("ruler")
                     "An offcut of a paper ruler, marked from sixty to sixty plus thirty centimetres.")
            paper (Entity "feature" "the paper" #("sheet")
                     "Nia's paper for making something.")
            tray (Entity "feature" "the small tray" #("tray")
                     "A small flat tray beside the board.")
            line (Entity "feature" "the low line" #("line")
                     "A low line beside the board, with room for a folded strip.")}
    :fixtures [hat.id board ruler paper tray line]
    :open-holders {board "on" tray "on" line "on"}
    :aliases {nia.id #("nia") meg.id #("meg") hat.id #("hat" "rain hat")}
    :answers {"where is nias hat" hat-place
              "what did meg measure" reading-state
              "what happened on the second try" repeat-state
              "what did nia choose" choice-state
              "what happened to the paper" paper-state
              "where is the paper" (fn [w] (at-item w paper))
              "what mark is on the paper" mark-state}
    :village v))

(setv common
  #("settle the hat with nia"
    "read the scale with meg"
    "suggest a wide shade to meg"
    "repeat the reading with meg"
    "count the spaces with meg"
    "compare the paper plans with nia"))

(setv oval-route
  #("choose the oval with nia"
    "shape paper into an oval"
    "compare the oval with nia"
    "mark the narrow end of paper"
    "finish the oval with nia"))

(setv strip-route
  #("choose the bookmark with nia"
    "fold paper into a strip"
    "test the fold with nia"
    "mark the open end of paper"
    "finish the bookmark with nia"))

(setv walkthroughs
  {"oval-end" (+ common oval-route)
   "strip-end" (+ common strip-route)})

(setv optional-walkthroughs
  {"oval-end" (+ common
                 #("ask nia about the hat edge"
                   "ask meg about the first mark")
                 oval-route)
   "strip-end" (+ common
                  #("ask nia about the hat edge"
                    "ask meg about the first mark")
                  strip-route)})
