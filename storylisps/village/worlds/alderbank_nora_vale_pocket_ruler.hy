"Two Reds and One Blue"
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "nora-vale-pocket-ruler")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      mina (v.fact "mina-dari")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close")
      tray "reds-blue-tray"
      mat "reds-blue-mat"
      stone "reds-blue-stone"
      blue "reds-blue-strip"
      red-one "reds-blue-red-one"
      red-two "reds-blue-red-two"
      stop "reds-blue-stop")

(assert (and (= (ruler.one "owner") nora.id)
             (ruler.allowed? "shift" nora.id)
             (ruler.allowed? "lend" nora.id)))
(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "mark") "none")))
(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")
             (< (get mina.fields "age") (get kit.fields "age"))
             (< (get kit.fields "age") (get nora.fields "age"))))
(assert (and (in nora.id (kit.targets "parent"))
             (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in close.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("nora-vale-pocket-ruler" "nora-vale" "kit-vale"
                     "mina-dari" "four-wren-lane" "wren-lane" "alder-close"))

(defn strips-place [w]
  (+ (at-item w blue) " " (at-item w red-one) " " (at-item w red-two)))

(defn ruler-place [w] (at-item w ruler.id))
(defn stop-place [w] (at-item w stop))

(defn rule-state [w]
  (cond
    (in "choose-single" w.story)
      "The players chose the longest single strip. The choice itself moved nothing."
    (in "choose-joined" w.story)
      "The players chose the longest line made by joining strips of one color. The choice itself moved nothing."
    (in "offer-rules" w.story)
      "The players have two possible rules, but haven't chosen one."
    True
      "The rule for the final round hasn't been settled."))

(defn count-state [w]
  (cond
    (in "hear-mina" w.story)
      "Nora first counted two red pieces and one blue piece. Mina pointed out that a count of pieces isn't a measure of their lengths."
    True
      "Nora has counted two red pieces and one blue piece, and called red the winner."))

(defn result-state [w]
  (cond
    (in "blue-end" w.story)
      "Blue won the final round under the single-strip rule."
    (in "red-end" w.story)
      "Red won the final round under the joined-line rule."
    (in "blue-verdict" w.story)
      "The players have seen that blue is the longest single strip; the final round is not quite over."
    (in "return-blue" w.story)
      "The red line is longer than blue, but the players haven't finished the round."
    True
      "There is no final result yet."))

(setv story-type
  (connected-story
    "Two Reds and One Blue" lane.id
    "‘Red wins! Two to one!’ Nora calls, and Mina says, ‘But that isn't how long they are.’ On Wren Lane, a blue paper strip and two red ones rest on a tray. Kit has his mouth open to make an argument. Nora holds her pocket ruler, and Mina is already pointing at the strips. This is the last round of their little contest, but nobody has quite said what it should count."
    "Help the players test the strips, agree on a rule and play the final round."
    {"blue-end" #("blue-single" "The blue strip stays on the stone as the winner of the single-strip round.")
     "red-end" #("red-line" "The two red strips stay end to end on the stone as the winner of the joined-line round.")}
    #(
      (Beat "hear-mina" "hear-mina" mina.id
        "Mina puts a finger beside the tray, not on a strip. ‘Two pieces, yes. But Kit said we were looking for the longest. You counted how many.’ Her quiet voice gets louder on the last word. Kit grins, then stops when she adds, ‘I don't know which should win yet. I want to see the ends together.’ Nora looks down at her ruler."
        "Mina corrected Nora's count and asked to compare the ends."
        :pattern "listen to ?thing about the count")

      (Beat "nora-explains" "nora-explains" nora.id
        "‘I saw two red and one blue, and I was too quick,’ Nora says. ‘I meant to find something long, but I didn't say whether two pieces could make one line.’ She turns the plain wooden ruler in her hand. ‘We can use its edge to line things up. I brought it out with me; I'll set it down when we're ready.’"
        "Nora admitted her mistake and offered the edge of her ruler."
        :after #("hear-mina") :pattern "question ?thing about the rule")

      (Beat "line-up" "line-up" nora.id
        "You slide the blue strip and the first red strip from the tray onto the mat. Nora sets her ruler beside them and uses its straight edge to help bring one end of each strip level. The paper makes a soft scrape. ‘There,’ says Kit. Nora keeps a hand near her ruler, but the strips and the ruler are visible on the mat."
        "The visitor moved blue and the first red to the mat; Nora set her ruler there."
        :after #("nora-explains")
        :reveal #(#(blue mat) #(red-one mat) #(ruler.id mat))
        :pattern "line up the strips with ?thing")

      (Beat "check-first" "check-first" mina.id
        "Mina bends until her eyes are near the mat. ‘The blue end goes past the red end. Quite a bit past.’ Kit leans down too. He had been ready to make an argument based on Nora's count, but now he can see the single strips beside each other. Nora asks him to leave them where they are while they look at the other red piece."
        "Mina and Kit saw that blue is longer than the first red strip."
        :after #("line-up") :pattern "compare the first ends with ?thing")

      (Beat "check-second" "check-second" kit.id
        "At your suggestion, Kit slides the second red strip from the tray onto the mat and puts one end level with the first red. The two red strips end together; each is shorter than blue. ‘Same length,’ he says. Mina points out that the two reds together could still make a longer line. Nora nods. ‘That's a different thing to test.’"
        "Kit moved the second red to the mat and compared the two red lengths."
        :after #("check-first") :reveal #(#(red-two mat))
        :pattern "compare the other red with ?thing")

      (Beat "offer-rules" "offer-rules" kit.id
        "Kit holds his hands apart. ‘We could pick the longest piece. That's blue.’ Then he brings his hands together, end to end. ‘Or each color could make one line. Red might be longer that way.’ Mina wants to try the joined line; Kit likes the single piece. Nora asks you to help them choose one rule before the final round."
        "Kit offered a single-strip rule and a joined-line rule."
        :after #("check-second") :pattern "weigh the two rules with ?thing")

      (Beat "choose-single" "choose-single" kit.id
        "You suggest that each single strip should stand on its own. Kit says, ‘Yes! One piece at a time.’ Mina studies the two reds, then agrees: ‘All right, but don't count them as one long red this time.’ Nora accepts the rule and asks the others to leave the pieces where they are until they are ready to make the final display."
        "The players chose the single-strip rule without moving a strip."
        :after #("offer-rules") :group "round-rule"
        :pattern "choose single strips with ?thing")

      (Beat "clear-reds" "clear-reds" mina.id
        "You slide both red strips back onto the tray, keeping them separate. Mina watches their ends pass over the edge of the mat. ‘They each get a chance,’ she says, ‘even if they end at the same place.’ The blue strip and Nora's ruler remain on the mat. Kit points to the small flat stone beside it."
        "The visitor moved both red strips back to the tray."
        :after #("choose-single") :reveal #(#(red-one tray) #(red-two tray))
        :pattern "clear the red strips with ?thing")

      (Beat "place-blue" "place-blue" kit.id
        "Kit steadies the stone while you lift the blue strip by its ends and lay it flat on top. The blue paper makes a bright line against the gray surface. ‘That's the one I wanted,’ he says. Nora asks him which comparison lets him put it there, and he glances back at the red strips before answering."
        "The visitor placed the blue strip on the stone."
        :after #("clear-reds") :reveal #(#(blue stone))
        :pattern "set the blue winner with ?thing")

      (Beat "blue-verdict" "blue-verdict" kit.id
        "‘Blue went past the end of one red,’ Kit says, ‘and the other red was the same length as the first.’ Mina adds, ‘So neither red piece is as long as blue by itself.’ Nora smiles. ‘That tells me more than two to one did.’ Kit touches the stone beside the blue paper, careful not to cover its end."
        "Kit gave the comparison that makes blue the longest single strip."
        :after #("place-blue") :pattern "explain the blue result to ?thing")

      (Beat "blue-end" "blue-end" mina.id
        "Mina looks at the blue strip on the stone and gives Kit a little bow. ‘You win this round. I still want to try my red line another day.’ Kit gives her a much deeper bow in return and nearly knocks his head against the tray. Nora catches his shoulder. Her ruler rests on the mat, ready for her to pick up."
        "Blue won the final round under the single-strip rule."
        :after #("blue-verdict") :pattern "finish the single round with ?thing")

      (Beat "choose-joined" "choose-joined" mina.id
        "You suggest that each color should make one line, with pieces touching end to end. Mina says, ‘Then both reds can help.’ Kit looks at his blue strip and asks whether it must stay in one piece. ‘Yes,’ Nora says, ‘and the reds stay separate pieces too. We only put their ends together.’ All three agree. Nothing has moved yet."
        "The players chose the joined-line rule without moving a strip."
        :after #("offer-rules") :group "round-rule"
        :pattern "choose joined lines with ?thing")

      (Beat "join-reds" "join-reds" mina.id
        "You turn the second red strip and bring its end against the end of the first, making one red line on the mat. Mina watches the join. ‘No gap,’ she says, and helps you bring the other end level with blue. The joined reds reach beyond it. Kit's eyebrows rise. Nora runs a finger beside the join, not over the paper."
        "The visitor arranged the red strips end to end and compared the joined line with blue."
        :after #("choose-joined") :pattern "join the red ends with ?thing")

      (Beat "place-reds" "place-reds" mina.id
        "Mina holds one red strip while you lift the other. Together you lay them end to end on the flat stone, leaving their ends touching. Kit watches the join rather than the far end. ‘I thought two pieces meant two chances,’ he says. ‘Here they make one line.’ Nora leaves her ruler on the mat beside the blue strip."
        "Mina and the visitor moved the joined red strips to the stone."
        :after #("join-reds") :reveal #(#(red-one stone) #(red-two stone))
        :pattern "set the red line with ?thing")

      (Beat "return-blue" "return-blue" kit.id
        "You slide the blue strip back onto the tray. Kit holds the tray steady and watches the paper settle. ‘Blue is still the longest piece,’ he says. ‘But we picked the other rule.’ Mina points from one end of the red line on the stone to the other. Nora says the difference is clear now that they have actually made the line."
        "The visitor returned blue to the tray after the joined red line proved longer."
        :after #("place-reds") :reveal #(#(blue tray))
        :pattern "return the blue strip with ?thing")

      (Beat "red-end" "red-end" nora.id
        "Nora holds her hands at the ends of the red line without touching it. ‘Red wins this round,’ she says. Kit gives Mina a bow, and she answers with a quick one of her own. ‘Next time,’ he says, ‘we say what makes a line before we start.’ The two red pieces remain together on the stone."
        "Red won the final round under the joined-line rule."
        :after #("return-blue") :pattern "finish the joined round with ?thing")

      (Beat "kit-wish" "kit-wish" kit.id
        "‘I wanted blue to win,’ Kit says, ‘because I picked the blue paper.’ He looks at Mina. ‘But I don't want you to say it won just because I like it.’ Mina smiles at that. Kit says he would like another round sometime, perhaps with paper they cut themselves. For this round he wants to know which rule they are using."
        "Kit explained why he likes blue and wants a clear rule."
        :after #("hear-mina") :pattern "ask ?thing why he likes blue")

      (Beat "ruler-talk" "ruler-talk" nora.id
        "‘It's my pocket ruler,’ Nora says. ‘The wood feels nice in my hand, and the edge is useful for lining things up.’ She turns her palm upward to show how she holds it. ‘There aren't any marks to count on this one. We can compare the paper ends instead.’ She is happy to help with her ruler, but hasn't offered it to anyone to keep."
        "Nora explained how her plain wooden ruler can help compare ends."
        :after #("nora-explains") :pattern "ask ?thing about her ruler")

      (Beat "mina-memory" "mina-memory" mina.id
        "Mina holds two fingers level. ‘When the ends were together, blue went farther than that first red. I saw it from down low.’ She moves one finger ahead of the other. ‘If the starting ends aren't together, you can fool yourself.’ Kit tries looking from her height and laughs at how different the edge of the mat looks from there."
        "Mina described what she saw when the first ends were aligned."
        :after #("check-first") :pattern "ask ?thing about the ends")

      (Beat "kit-memory" "kit-memory" kit.id
        "Kit draws two short lines in the air with his finger. ‘The reds ended at the same place when I put their starts together. Blue went farther than either one.’ He pauses. ‘That doesn't tell us what happens when the reds are end to end. We have to make that line to see it.’ Nora gives him a quick smile."
        "Kit remembered the single-strip comparison without claiming it tested a joined line."
        :after #("check-second") :pattern "ask ?thing what he noticed")

      (Beat "fit-stop" "fit-stop" nora.id
        "You move the small wooden end stop from the tray to the mat. Nora sets it across the mat, where it can give the paper ends a straight place to meet. ‘I should have thought of that before I started counting,’ she says. Mina presses a fingertip against the stop. It stays where it is, and the paper remains untouched."
        "The visitor moved the end stop from the tray to the mat."
        :after #("line-up") :reveal #(#(stop mat))
        :pattern "set the end stop with ?thing")
    )
    :rooms [lane.id close.id home.id]
    :closed [home.id]
    :cast {nora.id lane.id kit.id lane.id mina.id lane.id}
    :props {ruler.id nora.id
            tray lane.id mat lane.id stone lane.id
            blue tray red-one tray red-two tray stop tray}
    :local {tray (Entity "feature" "the paper tray" #("tray")
                   "A shallow tray for the paper pieces.")
            mat (Entity "feature" "the comparison mat" #("mat")
                  "A flat mat with room to compare paper ends.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A small flat stone with room for a paper line.")
            blue (Entity "feature" "the blue strip" #("blue strip" "blue")
                   "A long blue paper strip.")
            red-one (Entity "feature" "the first red strip" #("first red" "first red strip")
                      "One of two equally long red paper strips.")
            red-two (Entity "feature" "the second red strip" #("second red" "second red strip")
                      "One of two equally long red paper strips.")
            stop (Entity "feature" "the end stop" #("stop" "end stop")
                   "A small straight piece of wood for lining up paper ends.")}
    :fixtures [ruler.id tray mat stone blue red-one red-two stop]
    :open-holders {tray "on" mat "on" stone "on"}
    :aliases {nora.id #("nora") kit.id #("kit") mina.id #("mina")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where are the strips" strips-place
              "where is noras ruler" ruler-place
              "where is the end stop" stop-place
              "what is the rule" rule-state
              "what did nora count" count-state
              "who won the round" result-state}
    :village v))

(setv common
  #("listen to mina about the count"
    "question nora about the rule"
    "where are the strips"
    "where is noras ruler"
    "line up the strips with nora"
    "where are the strips"
    "where is noras ruler"
    "compare the first ends with mina"
    "where are the strips"
    "compare the other red with kit"
    "where are the strips"
    "weigh the two rules with kit"))

(setv blue-route
  #("what is the rule"
    "choose single strips with kit"
    "what is the rule"
    "where are the strips"
    "clear the red strips with mina"
    "where are the strips"
    "set the blue winner with kit"
    "where are the strips"
    "explain the blue result to kit"
    "who won the round"
    "finish the single round with mina"))

(setv red-route
  #("what is the rule"
    "choose joined lines with mina"
    "what is the rule"
    "where are the strips"
    "join the red ends with mina"
    "where are the strips"
    "set the red line with mina"
    "where are the strips"
    "return the blue strip with kit"
    "where are the strips"
    "who won the round"
    "finish the joined round with nora"))

(setv walkthroughs
  {"blue-end" (+ common blue-route)
   "red-end" (+ common red-route)})

(setv optional-walkthroughs
  {"blue-end"
   (+ common
      #("ask kit why he likes blue"
        "ask nora about her ruler"
        "ask mina about the ends"
        "ask kit what he noticed"
        "where is the end stop"
        "set the end stop with nora"
        "where is the end stop")
      blue-route)})
