"A wet edge changes Tari's plan for his satchel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "tari-day-satchel")
      tari (v.fact "tari-day")
      will (v.fact "will-day")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-27-rose-bend")
      kiosk (v.fact "rose-bend-milk-kiosk")
      street (v.fact "rose-bend")
      ledge "satchel-edge-wet-ledge"
      board "satchel-edge-dry-board"
      rack "satchel-edge-rack"
      card "satchel-edge-card"
      wet-strip "satchel-edge-wet-strip"
      dry-strip "satchel-edge-dry-strip"
      cloth "satchel-edge-cloth"
      clip "satchel-edge-clip")

(assert (= (satchel.one "owner") tari.id))
(assert (= (satchel.attribute "base") "cloth"))
(assert (satchel.allowed? "shift" tari.id))
(assert (= (get tari.fields "pronouns") "he"))
(assert (= (get will.fields "pronouns") "he"))
(assert (= (get dian.fields "pronouns") "she"))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (in "primrose-road" (street.targets "joins")))
(assert (in tari.id (dian.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("tari-day-satchel" "tari-day" "will-day" "dian-webb"
                     "primrose-27-rose-bend" "rose-bend-milk-kiosk" "rose-bend"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn card-place [w]
  (at-item w card))

(defn wet-cause [w]
  (cond
    (in "compare" w.story)
      "The wet strip picked up water from the edge; the strip pressed on the dry board did not. The edge can wet paper, though the test doesn't say where the water came from."
    (in "wet-test" w.story)
      "The strip pressed against the edge is wet. The dry-board strip hasn't been tested yet."
    True
      "Tari saw a wet mark on the card, but nobody has tested the edge yet."))

(defn card-condition [w]
  (cond
    (in "gust" w.story)
      "The card caught a gust and landed on the wet edge again. One line is smudged; the writing is still readable."
    (in "slide-card" w.story)
      "The card has a damp edge, but its writing is readable."
    True
      "The card has a wet mark along one edge. Tari can still read his baking list."))

(defn plan-state [w]
  (cond
    (in "air-end" w.story)
      "Tari chose to air the satchel. It rests on the rack, and the card is clipped to the board."
    (in "rescue" w.story)
      "Tari chose to air the satchel. The card is back on the board after the gust, but it isn't clipped yet."
    (in "gust" w.story)
      "Tari chose to air the satchel. A gust has carried the card back to the wet edge."
    (in "rest-satchel" w.story)
      "Tari chose to air the satchel and has set it on the rack. The card is still on the board."
    (in "choose-air" w.story)
      "Tari chose to air the satchel, but he hasn't set it on the rack yet."
    (in "pack-end" w.story)
      "Tari chose to carry the card in his satchel. He holds the satchel, with the card and cloth inside."
    (in "pack-card" w.story)
      "The card and cloth are inside the satchel on the board. Tari hasn't lifted it yet."
    (in "line-satchel" w.story)
      "The cloth is inside the satchel on the board. The card is still on the board."
    (in "lay-satchel" w.story)
      "The satchel is open on the board. The cloth and card are still beside it."
    (in "choose-pack" w.story)
      "Tari chose to carry the card in his satchel, but he hasn't set the satchel down yet."
    True
      "Tari hasn't chosen whether to air the satchel or carry the card in it."))

(defn strip-state [w]
  (cond
    (in "dry-test" w.story)
      "The strip from the wet edge has a dark mark. The strip pressed on the board stayed dry."
    (in "wet-test" w.story)
      "The wet-edge strip has a dark mark. The other strip is still on the board, untested."
    True
      "Both test strips are on the board. Neither has been pressed against a surface yet."))

(setv story-type
  (connected-story
    "Tari's Card and the Wet Edge"
    street.id
    "Tari lifts a cream satchel away from a low ledge on Rose Bend. A card stays behind, its edge dark with water. ‘I thought the wind had blown rain into my bag,’ he says. Will touches the ledge and frowns. Dian is already looking for somewhere to set the card. The three are outside, with a dry board and a small rack beside them."
    "Find out whether the ledge can have wet the card, then help Tari deal with his satchel and list."
    {"air-end" #("satchel-airing" "The satchel is airing on the rack. The clipped card can dry on the board, though one line is smudged.")
     "pack-end" #("satchel-carried" "Tari holds his satchel with the card and a dry cloth inside.")}
    #(
      (Beat "notice" "notice-mark" tari.id
        "Tari holds the satchel by its firm handle and peers at the card. ‘That's my baking list. I set it beside the bag for a moment, and now look at it.’ The cream cloth of the satchel looks dry. He points at the dark line on the paper. ‘Please move the card to the board before we try anything else.’"
        "Tari asked for his card to be moved to the board."
        :pattern "ask ?thing about the wet mark")

      (Beat "slide-card" "slide-card" card
        "You lift the card by its dry corner and slide it onto the board. The damp edge leaves a little dark line, but the words are still clear. Tari leans close without touching the paper. ‘Good. I need that list later.’ The low ledge is bare where the card lay, and its top shines in the soft light."
        "The card moved from the wet ledge to the board."
        :after #("notice")
        :reveal #(#(card board))
        :pattern "slide ?thing onto the board")

      (Beat "edge-idea" "hear-edge-idea" will.id
        "Will puts a finger near the ledge, then holds it up. ‘I think the water was already there. The card may have picked it up from below.’ Tari shakes his head. ‘Or the wind brought it across.’ Will points to two clean strips on the board. ‘Let's press one here and one there. Same hand, same time.’"
        "Will suggested comparing the wet edge with the board."
        :after #("slide-card")
        :pattern "ask ?thing how to test the edge")

      (Beat "wet-test" "test-wet-edge" wet-strip
        "You press one clean strip against the edge, which gleams, for a count of three. When you lift a corner, a dark mark has spread through the paper. Will asks you to leave it there so everyone can see which surface it touched. Tari watches his finger follow the wet line. ‘All right,’ he says. ‘Now the other one.’"
        "A strip pressed on the wet edge picked up water."
        :after #("edge-idea")
        :reveal #(#(wet-strip ledge))
        :pattern "press ?thing against the wet edge")

      (Beat "dry-test" "test-dry-board" dry-strip
        "You press the second strip against a clear part of the board for the same count. Its underside stays pale and dry. Dian bends to see both strips without moving either. The board has taken a small damp line from the card, so you keep the test strip clear of that line. Will nods. ‘That's a difference we can see.’"
        "The strip pressed on the clear board stayed dry."
        :after #("wet-test")
        :pattern "press ?thing against the dry board")

      (Beat "compare" "compare-strips" dian.id
        "Dian points from one strip to the other. ‘The wet edge can put water on paper. The clear board didn't.’ Tari looks back at the ledge. ‘I was so sure it came through the bag.’ Dian gives him a small smile. ‘It might have come from the edge. We haven't found where that water came from.’ Tari considers the open satchel in his hand."
        "The comparison showed a way the card could have become wet."
        :after #("dry-test")
        :pattern "compare the strips with ?thing")

      (Beat "choose-air" "choose-air" tari.id
        "Tari looks at the rack and then at his list. ‘I'd like to air the satchel before I carry anything in it. The card can stay on the board while I do that.’ Will offers the small clip nearby for the paper. Tari agrees it may be useful, but first he wants to set his bag on the rack."
        "Tari chose to air his satchel; nothing moved yet."
        :after #("compare")
        :group "satchel-plan"
        :pattern "suggest airing the satchel to ?thing")

      (Beat "rest-satchel" "rest-satchel" tari.id
        "Tari sets his satchel on the rack and lets its opening fall wide. The gray trim hangs over the side; the cream cloth has room for air on both sides. ‘There,’ he says. Will reaches for the clip, but a little wind lifts one corner of the card before he can pick it up."
        "Tari set the satchel on the rack."
        :after #("choose-air")
        :reveal #(#(satchel.id rack))
        :pattern "settle the satchel with ?thing")

      (Beat "gust" "watch-gust" dian.id
        "A gust catches the loose card and flips it back onto the wet ledge. Dian reaches out, but the paper lands before she can catch it. ‘Oh, no. The wind did get a turn after all.’ A line of writing has spread at one end. Tari squints at it. ‘I can still read that, but let's get it off there.’"
        "The gust moved the card to the wet ledge and smudged a line."
        :after #("rest-satchel")
        :reveal #(#(card ledge))
        :pattern "watch the gust with ?thing")

      (Beat "rescue" "rescue-card" card
        "You lift the card by its dry corner again and carry it back to the board. The smudged line is still readable, though the paper is wet, more so than before. Will holds the board steady while you set the card down. ‘I should have had the clip ready,’ he says. Tari answers, ‘We have it now.’"
        "The smudged card returned to the board."
        :after #("gust")
        :reveal #(#(card board))
        :pattern "rescue ?thing from the wet edge")

      (Beat "air-end" "clip-card" tari.id
        "At Tari's nod, you fasten the small clip over the card and the edge of the board. The card lifts a little in the next breath of air but stays where it is. Tari reads the smudged line aloud and gets every word. ‘I'll leave it here to dry while the satchel is airing,’ he says."
        "The card is clipped to the board and the satchel is on the rack."
        :after #("rescue")
        :reveal #(#(clip card))
        :pattern "finish with the clipped card with ?thing")

      (Beat "choose-pack" "choose-pack" tari.id
        "Tari looks from the rack to the card. ‘I'd rather carry the list with me. The bag looks dry, and I can line it with that cloth before the paper goes in.’ Dian holds a corner of the board against a little breath of wind. Tari keeps the satchel in his hand while he considers where to set it."
        "Tari chose to carry the card in his satchel; nothing moved yet."
        :after #("compare")
        :group "satchel-plan"
        :pattern "suggest carrying the list to ?thing")

      (Beat "lay-satchel" "lay-satchel" tari.id
        "Tari sets the satchel open on the clear side of the board. Its round edge settles beside the cloth, away from the little damp line left by the card. ‘I can hold it open while you help,’ he says. Dian keeps her hand near the card without covering the writing. Will turns the cloth so a dry side is on top."
        "Tari set the open satchel on the board."
        :after #("choose-pack")
        :reveal #(#(satchel.id board))
        :pattern "open the satchel with ?thing")

      (Beat "line-satchel" "line-satchel" cloth
        "You fold the dry cloth and ease it into the satchel while Tari holds the opening apart. The cloth makes a soft place for the paper. He checks the inside with a finger and finds no wet patch. ‘That will do for the walk,’ he says. The card is still on the board, with its damp edge clear of the cloth."
        "The dry cloth is inside the satchel."
        :after #("lay-satchel")
        :reveal #(#(cloth satchel.id))
        :pattern "fold ?thing into the satchel")

      (Beat "pack-card" "pack-card" card
        "You lift the card by its dry corner and ease it into the open satchel, on top of the cloth. Tari holds the sides apart until your hand is clear. The damp edge isn't pressed against the cream fabric. Dian reads the last word once more before it disappears below the rim. ‘That's the list I saw,’ she says."
        "The card is inside the satchel with the cloth."
        :after #("line-satchel")
        :reveal #(#(card satchel.id))
        :pattern "slip ?thing into the satchel")

      (Beat "pack-end" "carry-satchel" tari.id
        "Tari brings the sides of the satchel together and lifts it by the handle. The card and cloth go with it, out of sight inside. ‘I'll open it again when I stop,’ he says. Dian lets go of the board. Will looks at the wet ledge and moves his sleeve away from its top, which gleams."
        "Tari lifted and holds the packed satchel."
        :after #("pack-card")
        :reveal #(#(satchel.id tari.id))
        :pattern "finish with the packed satchel with ?thing")

      (Beat "about-bag" "hear-bag" tari.id
        "Tari pats the cream cloth with the back of his hand. ‘It's my satchel. I brought it out with me because I wanted my list close by.’ He smiles at the gray trim. ‘The handle fits my hand, and it doesn't weigh much. I can shift it myself when we've decided where it should go.’"
        "Tari described his own satchel."
        :pattern "ask ?thing about his satchel")

      (Beat "about-water" "hear-water" will.id
        "Will rubs his finger and thumb together. ‘When I first touched that ledge, my finger came away wet. I didn't see the water arrive.’ He glances at Tari. ‘A wet surface can leave a mark like the one we saw, but I wouldn't name the source just by looking at the mark.’"
        "Will distinguished what he touched from what he did not see."
        :pattern "ask ?thing what he felt")

      (Beat "about-list" "hear-list" tari.id
        "‘A little baking list,’ Tari says. ‘I wrote it for myself, so I know what I meant even if a word looks odd.’ He runs through the first few things from memory, then stops and laughs. ‘That's why I wrote them down. I'd rather read the rest than trust my head.’"
        "Tari explained why the list matters to him."
        :pattern "ask ?thing about the list")

      (Beat "about-wind" "hear-wind" dian.id
        "Dian holds one hand up, palm toward the street. ‘A little air can lift a loose corner. I've seen that happen to paper before, even when it didn't seem windy.’ She looks at the board. ‘A clip would hold a corner without making us cover all the writing with a hand.’"
        "Dian suggested a clip for loose paper."
        :pattern "ask ?thing about loose paper")

      (Beat "about-test" "hear-test" will.id
        "Will holds up two fingers. ‘For a fair try, use clean paper on each surface and press for the same count. If one surface is already wet, keep the other strip away from that wet patch.’ He lowers his hand. ‘It tells us what those surfaces did to those strips, not everything the weather did today.’"
        "Will explained what the comparison can and cannot show."
        :pattern "ask ?thing about a fair test")
    )
    :rooms [street.id home.id kiosk.id]
    :closed [home.id]
    :cast {tari.id street.id will.id street.id dian.id street.id}
    :props {satchel.id tari.id
            ledge street.id board street.id rack street.id
            card ledge wet-strip board dry-strip board
            cloth board clip board}
    :local {
      ledge (Entity "feature" "the wet ledge" #("ledge" "wet edge")
                    "A low ledge with a wet edge that gleams.")
      board (Entity "feature" "the dry board" #("board")
                    "A small board with room for a card and a satchel.")
      rack (Entity "feature" "the small rack" #("rack")
                   "An open rack beside the board.")
      card (Entity "feature" "the baking card" #("card" "list")
                   "Tari's small handwritten baking list.")
      wet-strip (Entity "feature" "the first strip" #("first strip")
                         "A narrow strip of plain paper.")
      dry-strip (Entity "feature" "the second strip" #("second strip")
                         "A second narrow strip of plain paper.")
      cloth (Entity "feature" "the dry cloth" #("cloth")
                    "A small, soft cloth.")
      clip (Entity "feature" "the small clip" #("clip")
                   "A small clip that can hold paper to the board.")}
    :fixtures [satchel.id ledge board rack card wet-strip dry-strip cloth clip]
    :open-holders {ledge "on" board "on" rack "on" satchel.id "in" card "on"}
    :aliases {tari.id #("tari") will.id #("will") dian.id #("dian")
              satchel.id #("satchel")}
    :answers {"where is taris satchel" satchel-place
              "where is the card" card-place
              "what made the card wet" wet-cause
              "what condition is the card in" card-condition
              "what is taris plan" plan-state
              "what happened to the strips" strip-state}
    :village v))

(setv common
  #("ask tari about the wet mark"
    "slide card onto the board"
    "ask will how to test the edge"
    "press first strip against the wet edge"
    "press second strip against the dry board"
    "compare the strips with dian"))

(setv walkthroughs
  {"air-end"
    (+ common #("suggest airing the satchel to tari"
                "settle the satchel with tari"
                "watch the gust with dian"
                "rescue card from the wet edge"
                "finish with the clipped card with tari"))
   "pack-end"
    (+ common #("suggest carrying the list to tari"
                "open the satchel with tari"
                "fold cloth into the satchel"
                "slip card into the satchel"
                "finish with the packed satchel with tari"))})

(setv optional-walkthroughs
  {"air-end"
    (+ #("ask tari about the wet mark"
         "ask tari about his satchel"
         "ask will what he felt"
         "slide card onto the board"
         "ask tari about the list"
         "ask will about a fair test"
         "ask will how to test the edge"
         "press first strip against the wet edge"
         "press second strip against the dry board"
         "compare the strips with dian"
         "ask dian about loose paper")
       #("suggest airing the satchel to tari"
         "settle the satchel with tari"
         "watch the gust with dian"
         "rescue card from the wet edge"
         "finish with the clipped card with tari"))
   "pack-end"
    (+ #("ask tari about the wet mark"
         "ask will what he felt"
         "slide card onto the board"
         "ask will how to test the edge"
         "press first strip against the wet edge"
         "press second strip against the dry board"
         "compare the strips with dian"
         "suggest carrying the list to tari"
         "open the satchel with tari"
         "fold cloth into the satchel"
         "slip card into the satchel"
         "ask tari about his satchel"
         "ask tari about the list"
         "ask dian about loose paper"
         "ask will about a fair test")
       #("finish with the packed satchel with tari"))})
