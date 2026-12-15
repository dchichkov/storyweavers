"A folded measure on Haw Lane gives Sena an impossible count."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "gorsewell-pru-lead")
      osman (v.fact "osman-yildiz")
      pru (v.fact "gorsewell-pru")
      sena (v.fact "sena-yildiz")
      home (v.fact "gorsewell-25-haw-lane")
      lane (v.fact "haw-lane")
      whitepath (v.fact "whitepath")
      near "pru-measure-near"
      far "pru-measure-far"
      ledge "pru-measure-ledge"
      screen "pru-measure-screen"
      strip "pru-measure-strip"
      piece "pru-measure-piece")

(assert (and (= (lead.one "owner") osman.id)
             (= (lead.one "used-with") pru.id)
             (lead.allowed? "shift" osman.id)))
(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.attribute "trim") "gray")))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get pru.fields "pronouns") "it")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (lane.attribute "access") "open")
             (in whitepath.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("gorsewell-pru-lead" "osman-yildiz" "gorsewell-pru"
                     "sena-yildiz" "gorsewell-25-haw-lane" "haw-lane"
                     "whitepath"))

(defn count-answer [w]
  (cond
    (in "unfold" w.story)
      "The repeated count was four folded half lengths. The open strip is one lead length, so the gap is two lead lengths."
    (in "repeat-count" w.story)
      "Sena repeated four steps with the folded strip. She has not opened it for the comparison yet."
    (in "far-lead" w.story)
      "Osman has checked the gap with two lengths of the lead. Sena has not yet repeated her count."
    True
      "Sena first called the gap four lead lengths. The count has not yet been checked."))

(defn choice-answer [w]
  (cond
    (in "choose-pair" w.story)
      "Sena chose two half length pieces."
    (in "choose-long" w.story)
      "Sena chose to keep one long strip."
    (in "plans" w.story)
      "Sena can keep the strip whole or make two half length pieces. She has not chosen."
    True
      "Sena has not decided what to make from the paper."))

(defn paper-answer [w]
  (cond
    (in "cut-pair" w.story)
      "The paper has been cut at the fold into two half length pieces."
    (in "draw-long" w.story)
      "The whole strip has a line along it and a mark at the fold."
    (in "unfold" w.story)
      "The strip has been opened at its middle fold."
    True
      "Sena's strip is folded at the middle."))

(defn screen-answer [w]
  (if (in "clear-screen" w.story)
    "Osman moved the screen onto the low ledge. The two ground marks can be seen from the lane."
    "The screen stands over the near mark, and Sena cannot see both marks together."))

(defn lead-answer [w] (at-item w lead.id))
(defn strip-answer [w] (at-item w strip))
(defn piece-answer [w] (at-item w piece))

(setv story-type
  (connected-story
    "Sena's Four Short Steps"
    lane.id
    "Sena points at two chalk marks on Haw Lane. ‘Four leads apart,’ she says, then looks at the little gap again. ‘That can't be right.’ Osman holds Pru's cream lead; Pru stands close to him. A light screen hides the near mark. Sena has a folded paper strip in her hand and wants to know what went wrong before she makes anything from it."
    "Help Sena repeat her count, find the mistake, and make a useful paper measure."
    {"long-end" #("whole-strip" "The whole marked strip rests on the ledge.")
     "pair-end" #("two-pieces" "One half length piece rests by each chalk mark.")}
    #(
      (Beat "hear-count" "hear-count" sena.id
        "Sena holds up the folded paper. ‘I walked it along the gap and counted four. But Dad's lead doesn't look that short.’ She wants a paper measure for the two chalk marks, not a number she has to guess at. Osman peers past the screen. ‘I can't see the first mark from here,’ he says. Pru watches the paper move in Sena's hand."
        "Sena described her surprising count."
        :pattern "hear the count from ?thing")

      (Beat "clear-screen" "clear-screen" osman.id
        "You point out where the screen covers the near mark. Osman lifts it by its sides and sets it on the low ledge, clear of both marks. Its edge makes a soft scrape against the stone. ‘There,’ he says. ‘Now we can see both ends at once.’ The paper stays in Sena's hand, and Osman still holds Pru's lead."
        "Osman moved the screen and uncovered the near mark."
        :after #("hear-count")
        :reveal #(#(screen ledge))
        :pattern "clear the screen with ?thing")

      (Beat "near-lead" "near-lead" osman.id
        "Osman puts his loose lead straight along the near patch, with one end at the first chalk mark. He keeps Pru close beside him while Sena places her folded strip nearby. The cream nylon has gray trim, easy to see against the pavement. ‘Let's use the whole lead as our measure,’ Osman says. ‘No pulling, just the length lying there.’"
        "The lead and folded strip are on the near patch."
        :after #("clear-screen")
        :reveal #(#(lead.id near) #(strip near))
        :pattern "set the first length with ?thing")

      (Beat "far-lead" "far-lead" osman.id
        "You hold a finger at the lead's far end while Osman lifts the lead and lays it down again from that point. Its second length reaches the far chalk mark. Sena crouches to see the join between the two lengths. ‘Two,’ she says. ‘Not four. I did start at the first mark, though. I want to try my count again.’"
        "Osman used two lead lengths to cover the gap."
        :after #("near-lead")
        :reveal #(#(lead.id far))
        :pattern "check the second length with ?thing")

      (Beat "repeat-count" "repeat-count" sena.id
        "Sena takes the still folded strip along the gap, moving it end to end. ‘One, two, three, four.’ The fourth step reaches the far chalk mark, beside the lead. She leaves the strip there. ‘I counted properly,’ she says, then frowns at the paper. ‘But I called each step a lead length. Maybe the step is the wrong size.’"
        "Sena repeated four steps with the folded strip."
        :after #("far-lead")
        :reveal #(#(strip far))
        :pattern "repeat the count with ?thing")

      (Beat "unfold" "unfold" sena.id
        "You ask Sena to open the fold. She spreads the paper beside the lead: the whole strip is one lead length, and each of her steps used only half of it. ‘Oh! Four halves, not four whole leads.’ She laughs at her own count, then runs a finger along the crease. Osman smiles. ‘Your four was useful after all.’"
        "Sena found that each counted step was half a lead length."
        :after #("repeat-count")
        :pattern "open the fold with ?thing")

      (Beat "return-lead" "return-lead" osman.id
        "Osman picks up his lead from the far patch and holds it again. Pru comes close to his boot and looks up at him. ‘I want this ready for our walk,’ he says. ‘The paper can stay out for Sena's work.’ The open strip remains by the far mark. Sena looks from its middle crease to the two chalk marks."
        "Osman recovered his lead; the open strip remains outside."
        :after #("unfold")
        :reveal #(#(lead.id osman.id))
        :pattern "return the lead to ?thing")

      (Beat "plans" "plans" sena.id
        "‘I could keep the long strip and mark its middle,’ Sena says. ‘Then I could show a whole lead and a half together. Or I could cut at the fold and leave a half at each end of the gap.’ Osman likes the single strip because it is easy to carry. Sena likes seeing both ends. She asks you which would be more useful today."
        "Sena offered a whole strip or two half length pieces."
        :after #("return-lead")
        :pattern "compare the paper plans with ?thing")

      (Beat "choose-long" "choose-long" sena.id
        "You suggest keeping the paper whole. Sena holds her fingers apart over the crease. ‘A whole and a half on the same piece, then. I can show someone where my little steps came from without cutting anything.’ Osman nods, but leaves the work to her and you. The strip is still open on the far patch; the choice has not moved it."
        "Sena chose to keep the strip whole."
        :after #("plans") :group "paper-choice"
        :pattern "choose the whole strip with ?thing")

      (Beat "draw-long" "draw-long" sena.id
        "Sena lends you her pencil and steadies one end of the paper. You draw a line along the strip and a short mark across the middle crease. She turns it toward Osman. ‘This is one lead length. Each side of the mark is half.’ The line is a little crooked, and Sena grins. ‘It doesn't have to win a prize.’"
        "The whole strip has a line and a middle mark."
        :after #("choose-long")
        :pattern "mark the whole strip with ?thing")

      (Beat "ledge-strip" "ledge-strip" sena.id
        "You lift the marked strip from the far patch and lay it on the low ledge, beside the screen. Sena presses the paper flat for a moment, then lets go. Both halves of the line can be seen at once. ‘I can pick it up when we go,’ she says. The chalk marks remain on the pavement below."
        "The marked whole strip rests on the ledge."
        :after #("draw-long")
        :reveal #(#(strip ledge))
        :pattern "lay the whole strip with ?thing")

      (Beat "long-end" "long-end" osman.id
        "Osman looks at Sena's line and puts a fingertip beside the middle mark, not on it. ‘That was the size of each step you counted.’ Sena points to the whole line and answers, ‘And this was what I called a step.’ Pru turns toward the open lane. Osman gathers the lead in his hand while the strip stays on the ledge."
        "The whole marked strip remains visible on the ledge."
        :after #("ledge-strip")
        :pattern "finish the long measure with ?thing")

      (Beat "choose-pair" "choose-pair" sena.id
        "You suggest making two half length pieces. Sena smiles at the chalk marks. ‘One at each end! Then I can see the size of my steps from either side.’ Osman asks whether she is sure about cutting the paper. She is. The strip is still open on the far patch; she has made a choice, not a cut."
        "Sena chose to make two half length pieces."
        :after #("plans") :group "paper-choice"
        :pattern "choose the two pieces with ?thing")

      (Beat "cut-pair" "cut-pair" sena.id
        "Sena folds the paper at its middle again and lends you her small scissors. You cut along the crease while she holds the loose end. Two pieces lie on the far patch, each half the length of the lead. Sena sets the scissors aside and puts the pieces end to end. ‘Together they make the size I meant,’ she says."
        "The strip was cut into two half length pieces."
        :after #("choose-pair")
        :reveal #(#(piece far))
        :pattern "cut the fold with ?thing")

      (Beat "place-piece" "place-piece" sena.id
        "You carry one paper piece to the near chalk mark and set it beside the line. The other stays at the far mark. Sena steps back until she can see both. ‘Those are the little steps,’ she says. ‘Four of them would cross the gap, even though there are only two pieces here.’ The screen stays on the ledge."
        "One half length piece rests by each chalk mark."
        :after #("cut-pair")
        :reveal #(#(piece near))
        :pattern "place the near piece with ?thing")

      (Beat "pair-end" "pair-end" osman.id
        "Osman looks from one piece to the other. ‘I liked the idea of one strip,’ he says, ‘but I can see why you wanted two ends.’ Sena points across the gap without moving either piece. ‘I can show you a half from here or from there.’ Pru noses near Osman's boot, and he keeps its lead in his hand."
        "The two pieces remain at different marks."
        :after #("place-piece")
        :pattern "finish the two measures with ?thing")

      (Beat "lead-story" "lead-story" osman.id
        "Osman says the cream lead is his and he uses it for walks with Pru. ‘It feels firm in my hand, but it bends easily when I set it down.’ He likes having a familiar length for this comparison. He does not offer the lead as paper or ask you to take it; Sena's strip is for the marks she wants to make."
        "Osman described his lead and its use."
        :after #("hear-count")
        :pattern "ask ?thing about the lead")

      (Beat "screen-story" "screen-story" sena.id
        "Sena points toward the ledge. ‘From where I stood, the screen hid the near chalk mark. I could see the far one and I thought I knew where I had started.’ She bends to show you her earlier view, then straightens. ‘Being able to see both ends makes it easier to tell someone else what I did.’"
        "Sena described the view before the screen was moved."
        :after #("clear-screen")
        :pattern "ask ?thing about the screen")

      (Beat "count-story" "count-story" sena.id
        "‘I wasn't making up the four,’ Sena says. She shows the short end to end steps with her fingers, without moving the paper. ‘I used the same folded length each time. My mistake was calling that length a whole lead.’ Osman says he had nearly accepted the number because she sounded so certain. Sena gives him a quick smile."
        "Sena described the four folded steps she counted."
        :after #("unfold")
        :pattern "ask ?thing about her steps")

      (Beat "pru-story" "pru-story" osman.id
        "Pru looks up when Osman says its name. ‘It usually comes with me on a walk,’ he says. ‘Today Sena's count stopped us for a little while.’ He gives the dog time to look around the lane. Sena says Pru watched her moving paper more closely than it watched the chalk. Osman laughs softly. ‘Perhaps it wanted to count too.’"
        "Osman spoke about Pru while it stayed nearby."
        :after #("hear-count")
        :pattern "ask ?thing about pru")

      (Beat "plans-story" "plans-story" sena.id
        "Sena traces a short line in the air with one finger. ‘A whole strip shows how the two halves fit together. Separate pieces can sit at two different places.’ She likes that the same fold can help with either idea. ‘I don't need the paper to tell me what to choose,’ she says. ‘I need to know what I want to show.’"
        "Sena explained what the two paper plans can show."
        :after #("plans")
        :pattern "ask ?thing about the paper plans")
    )
    :rooms [lane.id whitepath.id home.id]
    :closed [home.id]
    :cast {osman.id lane.id sena.id lane.id pru.id lane.id}
    :props {lead.id osman.id
            near lane.id far lane.id ledge lane.id
            screen near strip sena.id piece None}
    :local {
      near (Entity "feature" "the near patch" #("near patch")
             "A patch of pavement beside the near chalk mark.")
      far (Entity "feature" "the far patch" #("far patch")
            "A patch of pavement beside the far chalk mark.")
      ledge (Entity "feature" "the low ledge" #("ledge")
              "A low stone ledge beside the lane.")
      screen (Entity "feature" "the light screen" #("screen")
               "A light screen with a broad, flat side.")
      strip (Entity "feature" "the paper strip" #("strip" "paper")
              "A piece of paper Sena brought for making marks.")
      piece (Entity "feature" "the other paper piece" #("other piece" "piece")
              "A piece cut from Sena's paper.")}
    :fixtures [lead.id near far ledge screen strip piece]
    :open-holders {near "on" far "on" ledge "on"}
    :aliases {osman.id #("osman") sena.id #("sena") pru.id #("pru")
              lead.id #("lead")}
    :answers {"what is the count" count-answer
              "what did sena choose" choice-answer
              "how is the paper marked" paper-answer
              "what blocks the view" screen-answer
              "where is the lead" lead-answer
              "where is the strip" strip-answer
              "where is the other piece" piece-answer}
    :village v))

(setv q "where is the strip"
      common #("hear the count from sena"
               "where is the strip"
               "clear the screen with osman"
               "where is the strip"
               "set the first length with osman"
               "where is the strip"
               "check the second length with osman"
               "where is the strip"
               "repeat the count with sena"
               "where is the strip"
               "open the fold with sena"
               "where is the strip"
               "return the lead to osman"
               "where is the strip"
               "compare the paper plans with sena")
      walkthroughs
      {"long-end"
       (+ common #("choose the whole strip with sena"
                   "mark the whole strip with sena"
                   "where is the strip"
                   "lay the whole strip with sena"
                   "where is the strip"
                   "finish the long measure with osman"))
       "pair-end"
       (+ common #("choose the two pieces with sena"
                   "where is the strip"
                   "cut the fold with sena"
                   "where is the strip"
                   "place the near piece with sena"
                   "where is the strip"
                   "finish the two measures with osman"))}
      optional-walkthroughs
      {"long-end"
       (+ common #("ask osman about the lead"
                   "ask sena about the screen"
                   "ask sena about her steps"
                   "ask osman about pru"
                   "ask sena about the paper plans"
                   "choose the whole strip with sena"
                   "mark the whole strip with sena"
                   "lay the whole strip with sena"
                   "finish the long measure with osman"))})
