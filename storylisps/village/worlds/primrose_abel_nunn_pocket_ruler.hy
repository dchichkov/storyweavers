"A count that grows when the ruler goes back over its own steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "abel-nunn-pocket-ruler")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      road (v.fact "primrose-road")
      meadow (v.fact "low-meadow")
      home (v.fact "primrose-29-primrose-road"))

(assert (= (ruler.attribute "base") "wood"))
(assert (and (= (ruler.one "owner") abel.id)
             (ruler.allowed? "lend" abel.id)))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (and (in blythe.id (abel.targets "neighbor"))
             (in tari.id (abel.targets "neighbor"))))
(assert (and (in meadow.id (road.targets "joins"))
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("abel-nunn-pocket-ruler" "abel-nunn" "tari-day"
                     "blythe-pope" "primrose-road" "low-meadow"
                     "primrose-29-primrose-road")
      strip "ruler-count-cream-strip"
      road-table "ruler-count-road-table"
      meadow-table "ruler-count-meadow-table"
      slip "ruler-count-counting-slip"
      offcut "ruler-count-offcut")

(defn ruler-place [w]
  (+ (at-item w ruler.id)
     (cond
       (in "return-rule" w.story)
       " Abel has his own ruler again. The earlier loan was for the counting, not a gift."
       (in "lend-rule" w.story)
       " Abel lent it for this work; the whole ruler is the unit, not a set of printed numbers."
       True
       " Abel has not yet lent it for the count.")))

(defn strip-place [w]
  (+ (at-item w strip)
     (cond
       (in "trim-bookmark" w.story)
       " The long piece is now a bookmark; its small offcut is separate."
       (in "fold-band" w.story)
       " The same piece is now folded into a band. No paper was cut away."
       (in "lift-strip" w.story)
       " It is still the uncut, unfolded piece used for the count."
       True
       " It is the uncut, unfolded piece Tari brought for the count.")))

(defn count-answer [w]
  (cond
    (in "correct-count" w.story)
    "The whole strip takes two ruler lengths, placed end to end. The earlier count was three because the ruler in the second and third positions covered paper already counted. The ruler is plain; the count used its whole length, not numbers printed on its face."
    (in "find-overlap" w.story)
    "The three positions reached the far end, but their covered portions overlapped. Finding the repeated paper explains why three is too many; the end-to-end count has not yet been made."
    (in "repeat-count" w.story)
    "The repeated count reached three by starting each new position halfway along the last one. Reaching the end did not show that three separate ruler lengths fit on the strip."
    True
    "Tari reported three ruler lengths for a strip he expected to be two. Nobody has yet repeated his ruler positions here, so the cause is still a question."))

(defn made-answer [w]
  (cond
    (in "trim-bookmark" w.story)
    "The strip has been trimmed into a long bookmark. A small offcut lies separately on Blythe's table. The bookmark uses the same paper that was measured; the choice alone did not change it."
    (in "fold-band" w.story)
    "The strip has been folded into a paper band, with its ends tucked together. It is the same piece that was measured, and there is no offcut. Choosing the band did not fold it; the later work did."
    (in "choose-bookmark" w.story)
    "Blythe chose a bookmark, but the strip is still uncut. She has pointed out the part she wants kept long; the visitor still has to make it."
    (in "choose-band" w.story)
    "Tari's band has been chosen, but the strip is still flat. Blythe has not yet tucked its ends together, and no paper has been cut."
    True
    "No finished thing has been made from the strip. Blythe would like a bookmark; Tari has suggested a band to keep a small bundle together."))

(defn wishes-answer [w]
  (+ "Abel wants to know why a familiar unit gave an odd result. Tari wants the paper to do a job, and likes the idea of a band. Blythe would rather have a long bookmark she can find between pages. "
     (cond
       (in "trim-bookmark" w.story)
       "Blythe's bookmark has been made; Tari's band was not."
       (in "fold-band" w.story)
       "The band has been made; Blythe's bookmark was not."
       (in "choose-bookmark" w.story)
       "The bookmark was chosen, but has not yet been made."
       (in "choose-band" w.story)
       "The band was chosen, but has not yet been made."
       True
       "They have not yet chosen which thing to make.")))

(defn offcut-answer [w]
  (if (in "trim-bookmark" w.story)
    (+ (at-item w offcut)
       " It came from the measured strip when the bookmark was trimmed.")
    (if (in "fold-band" w.story)
      "There is no offcut: the strip was folded, not cut."
      "There is no offcut yet. The strip has not been trimmed.")))

(setv story-type
  (connected-story
    "Three Lengths on a Two-Length Strip"
    road.id
    "‘Three!’ Tari says, and nearly drops the cream paper. ‘I cut it to two.’ On Primrose Road, Abel holds his small gray pocket ruler beside the strip on a table. Tari has counted with the whole ruler as his unit, but his answer seems very odd. The plain face of the ruler has no numbered marks to read. Blythe is on Low Meadow, where she has a small table and a wish for a bookmark. Find out what Tari counted, then carry the paper to her and decide what it should become."
    "Repeat the surprising count, find its cause, and make one useful thing from the measured strip."
    {"bookmark-end" #("paper-bookmark" "Blythe has a long bookmark on her table, with its offcut beside it.")
     "band-end" #("paper-band" "A folded paper band rests on Blythe's table; the strip has not been cut.")}
    #((Beat "ask-tari" "hear-count" tari.id
        "Tari holds up three fingers, then looks at the paper again. ‘I set the ruler down three times. I know what I saw!’ His bright voice drops a little. He explains that he started each new position at a crease left by the middle of the last one. Abel looks surprised. ‘Let us do exactly that again.’"
        "Tari described the three positions he counted."
        :pattern "ask ?thing about the count")
      (Beat "lend-rule" "borrow-rule" abel.id
        "Abel turns the small wooden ruler in his hand. Its gray face is plain, and its rounded edge feels smooth. ‘Use the whole length,’ he says quietly. ‘I will lend it to you for this. Please give it back when we have finished counting.’ He sets his ruler on the road table beside the cream strip."
        "Abel lent his ruler and placed it on the table."
        :after #("ask-tari")
        :reveal #(#(ruler.id road-table))
        :pattern "ask ?thing to lend the ruler")
      (Beat "repeat-count" "repeat-count" strip
        "You lay the ruler along the strip, then place it halfway along the first position, and a third time halfway along the second. The far end meets the end of the paper: three positions. Tari laughs once. ‘There! Three!’ You put the ruler back in your pack and write a large three on the counting slip."
        "Three overlapping positions reached the far end."
        :after #("lend-rule") :carry #(ruler.id)
        :reveal #(#(slip road-table))
        :pattern "repeat the count on ?thing")
      (Beat "find-overlap" "find-overlap" strip
        "Abel points to the little creases. ‘That part was under the ruler twice.’ You lay it down again and follow each position with a finger. Two stretches of paper belong to two positions each. Tari leans close, then pulls a face. ‘I counted a visit, not a fresh length.’ The ruler returns to your pack."
        "The repeated positions covered some paper twice."
        :after #("repeat-count") :carry #(ruler.id)
        :pattern "trace the overlap on ?thing")
      (Beat "correct-count" "correct-count" strip
        "This time you start the second placement at the end of the first. The ruler reaches the far edge in two whole lengths. You put it back in your pack and add a two beside the three on the slip. Tari compares the figures. ‘Both counts happened,’ he says, ‘but only one counted without going back.’"
        "Two end-to-end ruler lengths cover the strip."
        :after #("find-overlap") :carry #(ruler.id)
        :pattern "measure end to end on ?thing")
      (Beat "return-rule" "return-rule" abel.id
        "You offer the ruler back. Abel takes it by its rounded end and slips it into his pocket. ‘Thank you. I would have liked to blame the wood,’ he says, with a quick smile. The paper and the slip remain on the table. Tari says Blythe has been waiting for something to use as a bookmark."
        "Abel took back his own ruler."
        :after #("correct-count") :carry #(ruler.id)
        :reveal #(#(ruler.id abel.id))
        :pattern "return the ruler to ?thing")
      (Beat "lift-strip" "lift-strip" tari.id
        "Tari smooths the strip once, leaving its counting creases visible. ‘Take it to Blythe on Low Meadow,’ he says. ‘She asked for a bookmark, but a band for a small bundle would be handy too. Let her see it before you decide.’ You lift the uncut paper from the road table and carry it in your pack."
        "The visitor took the measured strip to carry to Blythe."
        :after #("return-rule")
        :reveal #(#(strip "pack"))
        :pattern "collect the strip from ?thing")
      (Beat "choose-bookmark" "choose-bookmark" blythe.id
        "Blythe looks along the paper you have brought. ‘A long bookmark, please. I can find the end without opening every page.’ You tell her Tari's idea for a band; she smiles at it but points to the narrow edge she would trim. The strip remains flat in your pack. Choosing has not cut anything."
        "Blythe chose a bookmark; the strip is still uncut."
        :after #("lift-strip") :carry #(strip) :group "paper-choice"
        :pattern "choose a bookmark with ?thing")
      (Beat "trim-bookmark" "trim-bookmark" blythe.id
        "Blythe lends you her scissors and holds the far end of the paper steady. You trim a narrow piece from one side, then lay both pieces on her table. The long piece will reach well above the pages of a book. The small offcut curls beside it. Blythe takes her scissors back and tests the straight edge with a fingertip."
        "The strip became a bookmark and a separate offcut."
        :after #("choose-bookmark") :carry #(strip)
        :reveal #(#(strip meadow-table) #(offcut meadow-table))
        :pattern "trim the bookmark with ?thing")
      (Beat "show-bookmark" "show-bookmark" blythe.id
        "Blythe holds a book beside the table and slides the long paper between two pages, then returns it to the tabletop. ‘There. I can see it at once.’ The offcut is still beside the bookmark. She asks you to tell Tari that his band was a good idea, even though this time she wanted the long piece."
        "Blythe tested the bookmark and left it on the table."
        :after #("trim-bookmark")
        :pattern "test the bookmark with ?thing")
      (Beat "bookmark-end" "finish-bookmark" blythe.id
        "Blythe closes her book and leaves the bookmark and offcut side by side for the moment. ‘Two lengths before we trimmed it,’ she says, tapping the long piece, ‘and three visits from the ruler.’ Her warm laugh carries toward the road. You can still see the result of the cut, rather than having to take anyone's word for it."
        "The bookmark and its offcut remain on Blythe's table."
        :after #("show-bookmark")
        :pattern "finish the bookmark with ?thing")
      (Beat "choose-band" "choose-band" blythe.id
        "You describe Tari's idea, and Blythe turns the strip over in her fingers without taking it from your pack. ‘A band for a bundle? I could use one too. Let us try his idea.’ She shows you where the ends could meet. The paper is still flat and whole; agreeing to the band has not folded it."
        "Blythe chose a band; the strip is still flat."
        :after #("lift-strip") :carry #(strip) :group "paper-choice"
        :pattern "choose a band with ?thing")
      (Beat "fold-band" "fold-band" blythe.id
        "You bring the ends of the strip together over Blythe's table. She holds one end while you fold and tuck the other through it. The paper stays in a loose band when you let go. You set it on the table; none has been cut away. ‘Tari will like that,’ Blythe says, turning the band to see the join."
        "The whole strip became a folded band."
        :after #("choose-band") :carry #(strip)
        :reveal #(#(strip meadow-table))
        :pattern "fold the band with ?thing")
      (Beat "show-band" "show-band" blythe.id
        "Blythe gathers a few loose papers and slips the band around them. It holds for the short lift she gives the bundle. She removes it again and returns the band to the table. ‘Not a bookmark,’ she says, ‘but I can find a use for it.’ The tucked ends stay together, and there is no offcut beside it."
        "Blythe tested the band and left it on the table."
        :after #("fold-band")
        :pattern "test the band with ?thing")
      (Beat "band-end" "finish-band" blythe.id
        "Blythe leaves the folded band on her table and puts the loose papers beside it. ‘Tell Tari his three visits made me a band from two lengths,’ she says. She smiles at the odd sound of it, then points to the tucked ends. The whole measured strip is still there, bent into its new shape rather than cut."
        "The folded band remains whole on Blythe's table."
        :after #("show-band")
        :pattern "finish the band with ?thing")
      (Beat "tari-witness" "hear-witness" tari.id
        "Tari describes what he saw during the first count: the end of the third placement met the end of the strip, and he called out three. ‘I was so pleased that the ends met that I did not look behind the ruler,’ he admits. He laughs at himself, not at the paper. ‘I can watch the starts as well as the ends next time.’"
        "Tari recalled seeing the third placement reach the end."
        :after #("repeat-count")
        :pattern "ask ?thing what he saw")
      (Beat "abel-loan" "hear-loan" abel.id
        "Abel explains why he lent his pocket ruler rather than giving a number from memory. ‘I wanted you to see every placement. My ruler is just one whole length here; its plain face does not tell you where to start again.’ He speaks of the loan as something he agreed for the count, not as a promise to lend it on another day."
        "Abel explained the purpose of his loan."
        :after #("lend-rule")
        :pattern "ask ?thing about his loan"))
    :rooms [road.id meadow.id home.id]
    :closed [home.id]
    :cast {abel.id road.id tari.id road.id blythe.id meadow.id}
    :props {ruler.id abel.id
            strip road-table
            road-table road.id
            meadow-table meadow.id
            slip None
            offcut None}
    :local {strip (Entity "item" "the cream strip" #("strip" "paper")
                         "A long piece of cream paper, with little creases from the ruler positions.")
            road-table (Entity "feature" "the road table" #("road table" "table")
                              "A small table on Primrose Road, with room for the paper and ruler.")
            meadow-table (Entity "feature" "Blythe's table" #("blythes table" "table")
                                "Blythe's small table on Low Meadow has a clear top.")
            slip (Entity "feature" "the counting slip" #("counting slip" "slip")
                         "A separate slip for the results of the counts.")
            offcut (Entity "feature" "the narrow offcut" #("offcut")
                           "A narrow piece trimmed from the cream paper.")}
    :fixtures [strip road-table meadow-table slip offcut]
    :open-holders {road-table "on" meadow-table "on"}
    :aliases {abel.id #("abel") tari.id #("tari") blythe.id #("blythe")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the ruler" ruler-place
              "where is the strip" strip-place
              "what was wrong with the count" count-answer
              "what has been made" made-answer
              "what do they want" wishes-answer
              "where is the offcut" offcut-answer}
    :village v))

(setv common #("ask tari about the count"
               "ask abel to lend the ruler"
               "take ruler"
               "repeat the count on strip"
               "trace the overlap on strip"
               "measure end to end on strip"
               "return the ruler to abel"
               "collect the strip from tari"
               "go low meadow")
      bookmark-route #("choose a bookmark with blythe"
                       "trim the bookmark with blythe"
                       "test the bookmark with blythe"
                       "finish the bookmark with blythe")
      band-route #("choose a band with blythe"
                   "fold the band with blythe"
                   "test the band with blythe"
                   "finish the band with blythe")
      longer-common #("ask tari about the count"
                      "ask abel to lend the ruler"
                      "take ruler"
                      "repeat the count on strip"
                      "trace the overlap on strip"
                      "measure end to end on strip"
                      "return the ruler to abel"
                      "collect the strip from tari"
                      "ask tari what he saw"
                      "ask abel about his loan"
                      "go low meadow"))

(setv walkthroughs
  {"bookmark-end" (+ common bookmark-route)
   "band-end" (+ common band-route)}
  optional-walkthroughs
  {"bookmark-end" (+ longer-common bookmark-route)
   "band-end" (+ longer-common band-route)})
