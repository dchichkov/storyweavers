"Rin and the Scoop in the Wind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "maplefold-spool-feed-scoop")
      lise (v.fact "lise-clay")
      rin (v.fact "rin-dan")
      moss (v.fact "moss-dan")
      spool (v.fact "maplefold-spool")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row")
      tray "rin-scoop-tray"
      sheet "rin-scoop-sheet"
      strip "rin-scoop-strip"
      bowl "rin-scoop-bowl"
      grain "rin-scoop-grain")

(assert (and (= (scoop.one "owner") lise.id)
             (= (scoop.one "used-with") spool.id)
             (= (scoop.attribute "base") "tin")))
(assert (and (scoop.allowed? "shift" lise.id)
             (scoop.allowed? "lend" lise.id)))
(assert (and (= (get rin.fields "pronouns") "they")
             (= (get moss.fields "pronouns") "they")
             (in moss.id (rin.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (= (get spool.fields "species") "hen")
             (= (get spool.fields "pronouns") "it")
             (= (spool.one "owner") lise.id)))

(setv entry-room road.id
      anchor-facts #("maplefold-spool-feed-scoop" "lise-clay" "rin-dan"
                     "moss-dan" "maplefold-spool" "maplefold-25-acorn-row"
                     "acorn-row"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn grain-place [w]
  (setv place (.get w.positions grain))
  (cond
    (= place tray) "The grain is on the clean tray."
    (= place sheet) "The grain is on the sheet of paper."
    (= place scoop.id) "The grain is in the scoop, which Rin is holding."
    (= place bowl) "The grain is in the bowl."
    (= place strip)
      (if (= (.get w.positions sheet) strip)
        "The grain is on the paper strip, under the sheet."
        "The grain is on the paper strip.")
    True (at-item w grain)))

(defn trial-state [w]
  (cond
    (in "notice-spill" w.story)
      "Rin saw that the scoop tipped and the grain fell onto the paper. They found they could lift it, but had turned it too far."
    (in "try-scoop" w.story)
      "Rin lifted the scoop and tipped grain onto the paper. They have not yet had a close look at the result."
    (in "lend-scoop" w.story)
      "Lise lent Rin the scoop. Rin has not tried lifting grain with it yet."
    True "Rin has not tried the scoop yet."))

(defn choice-state [w]
  (cond
    (in "choose-bowl" w.story)
      "Rin chose to practise a slow pour into the bowl. The choice itself did not move the grain."
    (in "choose-row" w.story)
      "Rin chose to sort the grain into a row on the paper strip. The choice itself did not move the grain."
    (in "compare-games" w.story)
      "Rin has two games in mind, but has not chosen one."
    True "Rin has not chosen a game yet."))

(defn paper-place [w]
  (if (= (.get w.positions sheet) strip)
    "The sheet covers the paper strip."
    (at-item w sheet)))

(defn game-state [w]
  (cond
    (in "bowl-end" w.story)
      "Rin made a slow pour. The grain is in the bowl, and Rin still holds the scoop."
    (in "row-end" w.story)
      "Rin sorted a row of grain on the strip. The sheet covers the row, and Rin still holds the scoop."
    (in "cover-row" w.story)
      "The row is under the sheet. Rin has not yet finished the game."
    (in "pour-bowl" w.story)
      "The grain is in the bowl. Rin has not yet finished the game."
    (in "sort-row" w.story)
      "The grain is in a row on the strip; the sheet does not cover it yet."
    (in "fill-scoop" w.story)
      "Rin has lifted the grain in the scoop but has not poured it into the bowl."
    (in "clear-tray" w.story)
      "The grain is back on the tray, ready for Rin's slow pour."
    (in "place-strip" w.story)
      "The strip is on the tray, ready for Rin's row."
    (in "try-scoop" w.story)
      "The first lift sent the grain onto the sheet."
    True "The grain is on the tray, and the game has not started."))

(setv story-type
 (connected-story
  "Rin and the Scoop in the Wind"
  road.id
  "A sheet of paper flies up and taps Lise's boot. Rin catches one corner before it can go any farther. On Acorn Row, a clean tray of dry grain waits beside a little bowl. Lise has come outside to meet Moss and Rin; Spool, her hen, is at home. Rin wants a game they can do for themselves, and has an idea about Spool's scoop."
  "Help Rin try the scoop, then make a game from what happens."
  {"bowl-end" #("grain-in-bowl" "The grain rests in the bowl after Rin's slow pour.")
   "row-end" #("grain-under-paper" "Rin's row of grain rests under the sheet.")}
  #(
    (Beat "answer-rin" "answer-rin" rin.id
      "Rin presses the paper flat with one palm. ‘I caught it! I want to do the next bit too.’ Their eyes go to the tray. Lise says the grain is for Spool, and the clean paper can stay under it for now. Moss starts to offer a hand, then lets Rin keep the corner. A little breeze lifts the other edge."
      "Rin wants to make a game they can do for themselves."
      :pattern "answer ?thing about the game")
    (Beat "bring-scoop" "bring-scoop" lise.id
      "‘I have just the thing,’ Lise says in her low voice. She goes to her house and returns with Spool's scoop. Its light tin has a tan, dull face and a round edge; the firm grip fits her hand. She holds it out where Rin can see. ‘It's for feed. Let's keep the grain on our clean things, not the pavement.’"
      "Lise brought Spool's scoop outside and holds it."
      :after #("answer-rin")
      :reveal #(#(scoop.id lise.id))
      :pattern "invite ?thing to bring the scoop")
    (Beat "lend-scoop" "lend-scoop" lise.id
      "Rin reaches toward the scoop, then stops and looks at Lise. ‘May I?’ Lise smiles. ‘Yes, I'm lending it to you for this game.’ She passes the grip into Rin's hand. Moss shifts back a step, giving Rin room by the tray. The scoop is empty; Rin turns it over once and listens to its small tin sound."
      "Lise lent the actual scoop to Rin."
      :after #("bring-scoop")
      :reveal #(#(scoop.id rin.id))
      :pattern "ask ?thing to lend the scoop")
    (Beat "try-scoop" "try-scoop" rin.id
      "Rin slides the scoop under the grain and lifts. For a moment the scoop is level. Then they turn their wrist to show you, and the grain runs over the round edge onto the sheet. ‘Oh!’ Rin holds the empty scoop very still. Lise's hand starts forward, but she stops. The grain is on the clean paper, not on the pavement."
      "Rin lifted the scoop and accidentally tipped the grain onto the sheet."
      :after #("lend-scoop")
      :reveal #(#(grain sheet))
      :pattern "watch ?thing try the scoop")
    (Beat "notice-spill" "notice-spill" rin.id
      "You crouch beside Rin. They point to the scoop's edge, then to the grain on the paper. ‘I could lift it. I turned it when I wanted you to see.’ They try the same wrist turn with the empty scoop and stop halfway. Moss watches their hand rather than reaching for it. Rin gives the scoop a little nod as they think."
      "Rin noticed both the successful lift and the turn that spilled the grain."
      :after #("try-scoop")
      :pattern "study the spill with ?thing")
    (Beat "compare-games" "compare-games" rin.id
      "Rin points at the bowl. ‘I could try a slow pour.’ Then they point at a clean paper strip. ‘Or I could make a long row, one bit at a time.’ Lise says either game can use the grain on the sheet. Moss asks which sounds more fun. Rin looks from the bowl to the strip; nothing has moved yet."
      "Rin considered a pouring game and a sorting game."
      :after #("notice-spill")
      :pattern "weigh the games with ?thing")

    (Beat "choose-bowl" "choose-bowl" rin.id
      "‘The bowl,’ Rin says. ‘I want to see if I can make the grain go slowly.’ They hold the empty scoop close to their chest and look at the grain on the sheet. Lise points to the tray as a place to gather it again. Rin likes that idea, but asks you to help with the paper first."
      "Rin chose the pouring game; the grain is still on the sheet."
      :after #("compare-games")
      :group "rin-game"
      :pattern "choose the bowl with ?thing")
    (Beat "clear-tray" "clear-tray" rin.id
      "At Rin's request, you lift the two sides of the sheet and tip the grain back onto the clean tray. The grains make a soft patter. You lower the empty sheet beside it. ‘That's my hill again,’ Rin says, watching the last bit slide down. They keep the scoop in their hand and wait until you have moved your fingers away."
      "The visitor returned the grain from the sheet to the tray."
      :after #("choose-bowl")
      :reveal #(#(grain tray))
      :pattern "gather the grain for ?thing")
    (Beat "fill-scoop" "fill-scoop" rin.id
      "Rin pushes the scoop under the little hill and raises it with both hands. This time they do not turn it to show anyone. ‘Look from there,’ they tell Moss, who bends to see. The grain stays in the scoop. Rin walks the short distance to the bowl very slowly, with the handle close to their middle."
      "Rin lifted the grain from the tray in the scoop."
      :after #("clear-tray")
      :reveal #(#(grain scoop.id))
      :pattern "watch ?thing lift the grain")
    (Beat "pour-bowl" "pour-bowl" rin.id
      "Rin holds the scoop over the bowl. ‘A little turn,’ they say, and make one. Grain taps against tin in a thin stream. They pause, turn a little more, and the last grains fall into the bowl. Moss lets out a quiet ‘Oh!’ Rin grins at the sound and shows Lise the empty scoop without tipping anything this time."
      "Rin poured the grain from the scoop into the bowl."
      :after #("fill-scoop")
      :reveal #(#(grain bowl))
      :pattern "watch ?thing pour slowly")
    (Beat "bowl-end" "bowl-end" rin.id
      "Rin taps the side of the bowl once. ‘It sounded like rain, only smaller.’ Lise asks whether they want to carry the bowl to her, and Rin says not yet. They are busy making the empty scoop tip a little and stop. Moss waits beside them with a smile, while the grain remains visible in the bowl."
      "Rin finished the pouring game with the grain in the bowl."
      :after #("pour-bowl")
      :pattern "finish the bowl game with ?thing")

    (Beat "choose-row" "choose-row" rin.id
      "‘A row,’ Rin says. ‘A really long one, like a road for a tiny hen.’ They hold the empty scoop in one hand and point to the paper strip with the other. Moss offers to hold the strip, but Rin shakes their head. ‘Can you put it on the tray for me?’ they ask you. The grain stays on the sheet."
      "Rin chose the sorting game; the grain is still on the sheet."
      :after #("compare-games")
      :group "rin-game"
      :pattern "choose the row with ?thing")
    (Beat "place-strip" "place-strip" rin.id
      "You lay the clean strip across the tray, smoothing the ends with your fingertips. Rin watches the breeze lift one end and presses it down. ‘There. My road has a bend.’ The grain is still on the sheet beside the tray. Lise holds the bowl out of the way while Rin decides where the row should start."
      "The visitor placed the strip on the tray."
      :after #("choose-row")
      :reveal #(#(strip tray))
      :pattern "set the strip for ?thing")
    (Beat "sort-row" "sort-row" rin.id
      "Rin keeps the empty scoop in one hand and uses the other to pick grain from the sheet. They set each bit on the strip, close to the last. One rolls away; Rin catches it with a fingertip and adds it to the end. At last the grain from the sheet makes a long, uneven row. ‘Spool's road,’ Rin says."
      "Rin sorted the grain from the sheet into a row on the strip."
      :after #("place-strip")
      :reveal #(#(grain strip))
      :pattern "watch ?thing make the row")
    (Beat "cover-row" "cover-row" rin.id
      "A breeze moves the end of the strip. Rin catches it and asks you for the empty sheet. Together you lay the sheet over the strip, with the row underneath. The paper settles on the tray. ‘Now it's a road in a tunnel,’ Rin says. They lift one corner just enough to see the row, then let it fall again."
      "The visitor and Rin covered the grain on the strip with the sheet."
      :after #("sort-row")
      :reveal #(#(sheet strip))
      :pattern "cover the row with ?thing")
    (Beat "row-end" "row-end" rin.id
      "Rin bends close to the paper. ‘Spool can come out of the tunnel here,’ they say, pointing to one end. Lise laughs and asks what the hen will find there. ‘Breakfast, of course.’ Moss makes a low cluck, and Rin answers with a much louder one. The sheet stays over the row; Rin still holds the empty scoop."
      "Rin finished the sorting game with the row covered by the sheet."
      :after #("cover-row")
      :pattern "finish the row game with ?thing")

    (Beat "rin-wish" "rin-wish" rin.id
      "‘I like it when I can make my own game,’ Rin says. ‘I can ask for a bit of help without giving the whole game away.’ They make a tiny road in the air with one finger, then bend it around an imaginary corner. ‘And I like it when people wait to see what I do before they tell me.’"
      "Rin explained what making their own game means to them."
      :after #("answer-rin")
      :pattern "hear ?thing explain the game")
    (Beat "lise-scoop" "lise-scoop" lise.id
      "Lise says she keeps the scoop for Spool's feed. ‘It's light, and that round edge makes it easy to lift grain. I brought it out because Rin asked about a game, and I can lend it.’ She rubs her thumb against her palm, as if feeling the grip again. ‘A small turn of the hand can make quite a difference.’"
      "Lise described her scoop and why she was willing to lend it."
      :after #("bring-scoop")
      :pattern "hear ?thing describe the scoop")
    (Beat "moss-wait" "moss-wait" moss.id
      "Moss gives a small laugh. ‘When the grain fell, I nearly reached in and did it all for Rin. Then I saw where it had landed.’ They point to the clean things set out for the game. ‘Rin was already looking at what happened. I wanted to hear what they thought before I offered a hand.’"
      "Moss recalled nearly taking over after the spill."
      :after #("try-scoop")
      :pattern "hear ?thing recall the spill")
    (Beat "rin-turn" "rin-turn" rin.id
      "Rin holds out a hand and turns it a little, then a little farther. ‘That was the bit I didn't mean to do,’ they say of their first lift. They turn the hand back and try a smaller movement. ‘This one could be a hen looking sideways.’ Moss makes a hen's low sound, and Rin laughs."
      "Rin showed the wrist movement they remembered from the first lift."
      :after #("notice-spill")
      :pattern "ask ?thing to show the turn")
    (Beat "moss-breeze" "moss-breeze" moss.id
      "Moss watches a leaf move along the edge of the paved street. ‘I thought the air was still until that paper came up,’ they say. ‘It doesn't take much to move a light edge.’ They put one finger against the leaf and let it go again. Rin watches it travel a short way and calls it a little boat."
      "Moss noticed how the breeze moves light things."
      :after #("answer-rin")
      :pattern "talk about the breeze with ?thing")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {lise.id road.id rin.id road.id moss.id road.id}
  :props {scoop.id home.id tray road.id sheet road.id strip road.id
          bowl road.id grain tray}
  :local {
    tray (Entity "feature" "the clean tray" #("tray")
                 "A clean tray with a low edge.")
    sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                  "A broad, clean sheet of paper.")
    strip (Entity "feature" "the paper strip" #("strip")
                  "A long, clean strip of paper.")
    bowl (Entity "feature" "the little bowl" #("bowl")
                 "A little tin bowl.")
    grain (Entity "feature" "the grain" #("grain")
                  "Dry grain for Spool.")
  }
  :fixtures [scoop.id tray sheet strip bowl grain]
  :open-holders {tray "on" sheet "on" strip "on" bowl "in" scoop.id "in"}
  :holder-covers {strip sheet}
  :aliases {lise.id #("lise") rin.id #("rin") moss.id #("moss")
            scoop.id #("scoop" "feed scoop")}
  :answers {
    "where is the scoop" scoop-place
    "where is the grain" grain-place
    "what did rin try" trial-state
    "what has rin chosen" choice-state
    "where is the sheet" paper-place
    "how is the game going" game-state
  }
  :village v))

(setv common
  #("answer rin about the game"
    "where is the scoop"
    "invite lise to bring the scoop"
    "where is the scoop"
    "ask lise to lend the scoop"
    "where is the scoop"
    "where is the grain"
    "watch rin try the scoop"
    "where is the grain"
    "study the spill with rin"
    "weigh the games with rin"
    "what has rin chosen"))

(setv bowl-route
  #("choose the bowl with rin"
    "what has rin chosen"
    "where is the grain"
    "gather the grain for rin"
    "where is the grain"
    "watch rin lift the grain"
    "where is the grain"
    "watch rin pour slowly"
    "where is the grain"
    "finish the bowl game with rin"))

(setv row-route
  #("choose the row with rin"
    "what has rin chosen"
    "where is the grain"
    "set the strip for rin"
    "where is the grain"
    "watch rin make the row"
    "where is the grain"
    "where is the sheet"
    "cover the row with rin"
    "where is the sheet"
    "where is the grain"
    "finish the row game with rin"))

(setv walkthroughs
  {"bowl-end" (+ common bowl-route)
   "row-end" (+ common row-route)})

(setv optional-walkthroughs
  {"row-end"
   (+ common
      #("hear rin explain the game"
        "hear lise describe the scoop"
        "hear moss recall the spill"
        "ask rin to show the turn"
        "talk about the breeze with moss"
        "what did rin try")
      row-route)})
