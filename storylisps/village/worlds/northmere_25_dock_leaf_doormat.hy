"A final round under two different rules."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "northmere-25-dock-leaf-doormat")
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      bryn (v.fact "bryn-lake")
      tray "loops-low-tray"
      sheet "loops-chalk-sheet"
      green "loops-green-leaf"
      brown "loops-brown-leaf"
      yellow "loops-yellow-leaf"
      pebble "loops-small-pebble")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "owner") home.id))
(assert (not (mat.allowed? "shift" orla.id)))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (in asha.id (home.targets "residents"))
             (in bryn.id (orla.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("northmere-25-dock-leaf-doormat"
                     "northmere-25-dock-leaf" "dock-leaf"
                     "orla-finn" "asha-finn" "bryn-lake"))

(defn green-place [w] (at-item w green))
(defn brown-place [w] (at-item w brown))
(defn yellow-place [w] (at-item w yellow))
(defn pebble-place [w] (at-item w pebble))
(defn mat-place [w] (at-item w mat.id))

(defn old-count [w]
  (cond
    (in "cross-brown" w.story)
      "The pebble covers the two old chalk loops. They haven't been rubbed out, but you can't read them under it."
    (in "admit-one" w.story)
      "Asha counted two loops as two leaves. The test showed that one leaf made both loops; the loops are still visible."
    (in "test-loop" w.story)
      "The green leaf is on the sheet for a test. Two old chalk loops are visible, but they don't prove there were two leaves."
    True
      "Two chalk loops are visible from the earlier round. Asha counted them as two leaves; Bryn thinks both came from one."))

(defn final-rule [w]
  (cond
    (in "choose-leaves" w.story)
      "The final round counts different leaves left inside the oval. A leaf counts once."
    (in "choose-crossings" w.story)
      "The final round counts entries into the oval. A leaf must come out before it can enter again."
    (in "settle-round" w.story)
      "Both players have offered a rule. You can choose different leaves or entries into the oval."
    True
      "The players haven't settled the rule for the final round yet."))

(defn final-score [w]
  (cond
    (in "count-leaves" w.story)
      "Under the leaf rule, Asha has two and Bryn has one."
    (in "count-crossings" w.story)
      "Under the entry rule, Asha has two and Bryn has one."
    (or (in "choose-leaves" w.story) (in "choose-crossings" w.story))
      "The final round is under way; its score hasn't been counted yet."
    True
      "The final round hasn't been played."))

(setv story-type
 (connected-story
  "The Two Loops at Dock Leaf"
  street.id
  "‘Two!’ says Asha. ‘One,’ says Bryn. Two chalk loops lie on a sheet in a low tray, but only one green leaf is beside them. The neighbors have been playing a small counting contest on Dock Leaf. Orla comes out to hear the argument. Asha wants her point; Bryn wants to know what the point was for. They ask you to help settle a final round."
  "Find out what the old marks counted, then help the players choose and play a final round."
  {"leaves-end" #("leaves-in-the-oval"
                    "The three leaves stay on the sheet, and the old chalk loops remain uncovered.")
   "crossings-end" #("entries-in-the-oval"
                       "Two leaves stay on the sheet. The pebble holds the sheet down over the old loops.")}

  #(
    (Beat "notice-count" "notice-count" asha.id
      "Asha points at the two chalk loops without touching them. ‘I made two marks, so I said two leaves. That's how I've been counting.’ Her bright voice drops at the end. Bryn folds their arms, then unfolds them. ‘I saw one green leaf go round twice,’ they say. Orla sets the low tray flat on the paving so you can all see the sheet."
      "Asha and Bryn disagree about what the two marks count."
      :pattern "notice the count with ?thing")

    (Beat "compare-count" "compare-count" bryn.id
      "Bryn holds one finger over each chalk loop. ‘Those are two marks. I won't disagree with the chalk,’ they say. ‘But I thought we were counting leaves, not trips around a leaf.’ Asha says she wanted a fast game, not a long count. Bryn smiles. ‘Then let's make the count short enough to remember and clear enough to use.’"
      "Bryn distinguished marks from leaves."
      :after #("notice-count") :pattern "compare the marks with ?thing")

    (Beat "mat-story" "mat-story" orla.id
      "Orla says the game began with a question about the doormat at her home. ‘Asha asked how many leaves could fit on it. It's a plain oval, not a mat with a number or a picture to count.’ The coir mat stays on the floor at 25 Dock Leaf. Orla drew an oval on this sheet so they could play outside instead."
      "Orla explained how the plain coir mat gave them the oval."
      :after #("notice-count") :pattern "ask ?thing about the mat")

    (Beat "test-loop" "test-loop" bryn.id
      "You place the green leaf inside the chalk oval. Bryn points to the two little loops from the earlier round and traces their shapes in the air. ‘I watched Asha draw around this same leaf twice,’ they say. The leaf fills both loops in turn when Bryn points across it. Asha leans close. ‘Oh. Two lines, one leaf.’"
      "The green leaf was placed on the sheet to test the old count."
      :after #("compare-count") :reveal #(#(green sheet))
      :pattern "test the old loops with ?thing")

    (Beat "admit-one" "admit-one" asha.id
      "Asha bends until her black hair nearly brushes the sheet. ‘I was so pleased with my two that I didn't count the leaf again.’ She gives Bryn a quick smile. ‘You were right about that round.’ Bryn nods, but doesn't claim a new point. ‘We didn't say what a mark meant. Let's say it before the last round.’"
      "Asha accepted that the two old loops came from one leaf."
      :after #("test-loop") :pattern "hear the correction from ?thing")

    (Beat "reset-test" "reset-test" asha.id
      "At Asha's request, you lift the green leaf off the sheet and set it back on the tray beside the brown and yellow leaves. The old chalk loops stay where they are. ‘There,’ she says. ‘The test leaf is out, and we can see the oval again.’ Orla holds the tray steady while a light breeze moves the edge of the sheet."
      "The test leaf returned to the tray."
      :after #("admit-one") :reveal #(#(green tray))
      :pattern "clear the test with ?thing")

    (Beat "settle-round" "settle-round" orla.id
      "Orla asks the players what they want the last point to mean. Asha suggests counting different leaves left inside the oval: she can place two, and Bryn can place one. Bryn suggests counting entries instead: a leaf can enter again after it comes out. Both agree to play either way. Orla asks you to choose, with the leaves still on the tray."
      "The players offered two rules and left the choice to the visitor."
      :after #("mat-story" "reset-test") :pattern "settle the final round with ?thing")

    (Beat "choose-leaves" "choose-leaves" asha.id
      "You choose Asha's rule: count different leaves left inside the oval. Asha gives a small clap. ‘Each leaf is worth one, even if we move it about first.’ Bryn agrees that Asha will play green and brown, while they play yellow. Nobody moves a leaf yet. Orla points out a clear place inside the chalk line for the first one."
      "The players chose to count different leaves."
      :after #("settle-round") :group "final-rule"
      :pattern "choose the leaf rule with ?thing")

    (Beat "leaf-green" "leaf-green" asha.id
      "Asha points to the green leaf. You pick it up by its stem and lay it inside the oval, away from the old loops. ‘That's my first,’ she says. The leaf stays flat on the sheet. Bryn holds the edge of the tray while the breeze passes; their yellow leaf and Asha's brown leaf are still beside the sheet."
      "The green leaf was placed inside the oval for Asha."
      :after #("choose-leaves") :reveal #(#(green sheet))
      :pattern "place the green leaf for ?thing")

    (Beat "leaf-brown" "leaf-brown" asha.id
      "You place the brown leaf inside the oval for Asha, with its tip clear of the green one. She starts to count aloud, then stops herself. ‘I'll wait until Bryn has played.’ Orla's quick smile shows behind her hand. The brown leaf has a curled edge; it rocks once on the paper and comes to rest beside the green."
      "The brown leaf was placed inside the oval for Asha."
      :after #("leaf-green") :reveal #(#(brown sheet))
      :pattern "place the brown leaf for ?thing")

    (Beat "leaf-yellow" "leaf-yellow" bryn.id
      "Bryn chooses a space near the other side of the oval. You set their yellow leaf there. ‘One for me,’ they say, ‘and no extra point for the nice colour.’ Asha laughs. The three leaves fit on the sheet without covering the two old loops. Bryn takes their hand away from the tray and waits to hear the count."
      "The yellow leaf was placed inside the oval for Bryn."
      :after #("leaf-brown") :reveal #(#(yellow sheet))
      :pattern "place the yellow leaf for ?thing")

    (Beat "count-leaves" "count-leaves" asha.id
      "You point to the green and brown leaves, then to the yellow. ‘Two for Asha, one for Bryn.’ Asha counts them again with her finger above the sheet, not touching the leaves. ‘Two different leaves,’ she says, giving each word its own little beat. Bryn gives her a warm nod. ‘That's a point I can see as well.’"
      "The leaf rule gave Asha two and Bryn one."
      :after #("leaf-yellow") :pattern "count the final leaves with ?thing")

    (Beat "leaves-end" "leaves-end" bryn.id
      "Bryn offers Asha a hand and she shakes it across the tray. ‘Next time I want the green leaf,’ they say. ‘It lies flat.’ Asha says they can have it next time, but it stays where it is for now. Orla watches the three leaves on the sheet; the little loops from the earlier round are still clear beside them."
      "The leaf round ended with all three leaves on the sheet."
      :after #("count-leaves") :pattern "finish the leaf round with ?thing")

    (Beat "choose-crossings" "choose-crossings" bryn.id
      "You choose Bryn's rule: count each entry into the oval. A leaf must come right out before another entry can count. ‘That gives one leaf more than one turn,’ Bryn says. Asha likes the sound of a return trip and agrees to play green twice. Bryn will play brown once. The leaves have not moved yet; Orla waits for the first entry."
      "The players chose to count entries into the oval."
      :after #("settle-round") :group "final-rule"
      :pattern "choose the entry rule with ?thing")

    (Beat "cross-first" "cross-first" asha.id
      "You slide the green leaf from the tray across the chalk line and into the oval for Asha. ‘One entry,’ Bryn says. Asha raises a finger, then checks that the whole leaf is inside. Orla keeps a hand near the tray but doesn't touch the sheet. The brown and yellow leaves remain on the tray beside the small pebble."
      "The green leaf made Asha's first entry."
      :after #("choose-crossings") :reveal #(#(green sheet))
      :pattern "start the green crossing with ?thing")

    (Beat "cross-return" "cross-return" asha.id
      "You draw the green leaf all the way out of the oval and return it to the tray. Asha lowers her finger onto her knee. ‘It doesn't get a point for coming out, does it?’ ‘No,’ says Bryn. ‘Only for going in.’ Asha watches the leaf on the tray for a moment, then gives you a quick nod."
      "The green leaf came out, ready for another entry."
      :after #("cross-first") :reveal #(#(green tray))
      :pattern "return the green leaf with ?thing")

    (Beat "cross-second" "cross-second" asha.id
      "You slide the green leaf across the line again. Asha counts softly, ‘Two entries.’ This time the sheet lifts at one corner as the breeze comes back, and the chalk oval moves under the leaf. Orla catches the tray before it tips. Bryn looks at the pebble beside the yellow leaf. ‘We might need that for my turn,’ they say."
      "The green leaf made Asha's second entry."
      :after #("cross-return") :reveal #(#(green sheet))
      :pattern "repeat the green crossing with ?thing")

    (Beat "cross-brown" "cross-brown" bryn.id
      "You slide Bryn's brown leaf into the oval. The sheet lifts again, so you set the pebble on the loose corner. It holds, but its round base covers both old chalk loops. ‘Oh,’ says Asha. ‘Now I can't see my mistake.’ Bryn peers at the pebble. ‘The marks are still under it. We'll have to lift it to read them.’"
      "Bryn's leaf entered; the pebble covered the old loops."
      :after #("cross-second") :reveal #(#(brown sheet) #(pebble sheet))
      :pattern "make the brown crossing with ?thing")

    (Beat "count-crossings" "count-crossings" bryn.id
      "Bryn counts on their fingers. ‘Green went in, came out, and went in again: two for Asha. Brown went in once: one for me.’ Asha points at the green leaf. ‘Only one leaf, but two entries. I can keep those apart now.’ Orla lets go of the tray. The pebble keeps the paper down, with the old loops hidden under it."
      "The entry rule gave Asha two and Bryn one."
      :after #("cross-brown") :pattern "count the final entries with ?thing")

    (Beat "crossings-end" "crossings-end" asha.id
      "Asha gives a little bow to Bryn. ‘Two trips for green,’ she says. ‘And one good one for brown.’ Bryn gives a bow back, then points to the pebble. ‘We can lift it when we want the old marks, but the sheet may move again.’ Asha leaves it in place. The green and brown leaves stay inside the oval, and yellow stays on the tray."
      "The entry round ended with two leaves and the pebble on the sheet."
      :after #("count-crossings") :pattern "finish the entry round with ?thing")

    (Beat "bryn-wish" "bryn-wish" bryn.id
      "Bryn says they like a game in which a quick count can still be checked. ‘I didn't want to take Asha's turn away. I wanted to know what we were giving points for.’ They glance at her and smile. ‘She's quicker than I am with chalk. If we count drawings next time, I may need a very long turn.’"
      "Bryn explained why a clear count mattered to them."
      :after #("admit-one") :pattern "ask ?thing about a quick game")

    (Beat "orla-wish" "orla-wish" orla.id
      "Orla tells you why she liked the first question about the mat. ‘Asha was looking for something ordinary to make into a game. I liked that.’ She speaks softly, with a quick smile. ‘The mat is for wiping boots, though, so we made the oval on paper instead. Asha wanted to draw it herself, but she let me have a turn with the chalk.’"
      "Orla explained why the paper oval was useful."
      :after #("mat-story") :pattern "ask ?thing about the paper")
    )

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {orla.id street.id asha.id street.id bryn.id street.id}
  :props {mat.id home.id
          tray street.id sheet tray
          green tray brown tray yellow tray pebble tray}
  :local {tray (Entity "feature" "low tray" #("tray")
                  "A low tray with room for a sheet and a few small things.")
          sheet (Entity "feature" "chalk sheet" #("sheet" "paper")
                   "A sheet with a large chalk oval. Two small chalk loops were drawn near one corner.")
          green (Entity "feature" "green leaf" #("green")
                   "A flat green leaf with a short stem.")
          brown (Entity "feature" "brown leaf" #("brown")
                   "A brown leaf with a curled edge.")
          yellow (Entity "feature" "yellow leaf" #("yellow")
                    "A yellow leaf with a narrow tip.")
          pebble (Entity "feature" "small pebble" #("pebble")
                    "A small, round pebble.")}
  :fixtures [mat.id tray sheet green brown yellow pebble]
  :open-holders {tray "on" sheet "on"}
  :aliases {mat.id #("doormat" "mat")
            orla.id #("orla") asha.id #("asha") bryn.id #("bryn")}
  :answers {"where is the green leaf" green-place
            "where is the brown leaf" brown-place
            "where is the yellow leaf" yellow-place
            "where is the pebble" pebble-place
            "where is the doormat" mat-place
            "what happened to the old count" old-count
            "what is the final rule" final-rule
            "what is the final score" final-score}
  :village v))

(setv common
  #("notice the count with asha"
    "what happened to the old count"
    "compare the marks with bryn"
    "ask orla about the mat"
    "where is the green leaf"
    "test the old loops with bryn"
    "where is the green leaf"
    "what happened to the old count"
    "hear the correction from asha"
    "where is the green leaf"
    "clear the test with asha"
    "where is the green leaf"
    "what is the final rule"
    "settle the final round with orla"
    "what is the final rule"))

(setv leaf-route
  #("choose the leaf rule with asha"
    "what is the final rule"
    "where is the green leaf"
    "place the green leaf for asha"
    "where is the green leaf"
    "where is the brown leaf"
    "place the brown leaf for asha"
    "where is the brown leaf"
    "where is the yellow leaf"
    "place the yellow leaf for bryn"
    "where is the yellow leaf"
    "what is the final score"
    "count the final leaves with asha"
    "what is the final score"
    "what happened to the old count"
    "finish the leaf round with bryn"))

(setv crossing-route
  #("choose the entry rule with bryn"
    "what is the final rule"
    "where is the green leaf"
    "start the green crossing with asha"
    "where is the green leaf"
    "return the green leaf with asha"
    "where is the green leaf"
    "repeat the green crossing with asha"
    "where is the green leaf"
    "where is the brown leaf"
    "where is the pebble"
    "what happened to the old count"
    "make the brown crossing with bryn"
    "where is the brown leaf"
    "where is the pebble"
    "what happened to the old count"
    "what is the final score"
    "count the final entries with bryn"
    "what is the final score"
    "finish the entry round with asha"))

(setv walkthroughs
  {"leaves-end" (+ common leaf-route)
   "crossings-end" (+ common crossing-route)})

(setv optional-walkthroughs
  {"leaves-end"
     (+ common
        #("ask bryn about a quick game"
          "ask orla about the paper"
          "where is the doormat")
        leaf-route)
   "crossings-end"
     (+ common
        #("ask orla about the paper"
          "ask bryn about a quick game"
          "where is the doormat")
        crossing-route)})
