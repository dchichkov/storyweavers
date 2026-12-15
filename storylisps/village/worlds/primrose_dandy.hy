"Farah and Tariq find a better use for a very long thirty centimetres."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      dandy (v.fact "primrose-dandy")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      home (v.fact "primrose-23-low-meadow")
      road (v.fact "low-meadow")
      board "dandy-measure-board"
      tray "dandy-measure-tray"
      card "dandy-measure-card"
      ten "dandy-measure-ten-strip")

(assert (= (dandy.one "owner") farah.id))
(assert (and (= (dandy.attribute "species") "rabbit")
             (= (dandy.attribute "toy") "tunnel")))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("primrose-dandy" "farah-bakr" "tariq-bakr"
                     "primrose-23-low-meadow" "low-meadow"))

(defn card-place [w]
  (at-item w card))

(defn card-shape [w]
  (cond
    (in "fold-arch" w.story)
      "The card is curved into an arch, with its two long edges resting down."
    (in "mark-guide" w.story)
      "The card is folded flat as a guide, with a mark for the measured length."
    (in "fold-guide" w.story)
      "The card is folded flat as a guide; Tariq has not marked the length yet."
    True
      "The card is a flat rectangle. Nobody has folded it into either shape."))

(defn count-state [w]
  (cond
    (in "find-intervals" w.story)
      "Tariq counted six spaces as ten centimetres each. The ten strip covers two of those spaces, not one; the card is thirty centimetres long."
    (in "compare-strip" w.story)
      "The ten strip covers two spaces on the card. Tariq has not yet said what that does to his count."
    (in "repeat-count" w.story)
      "Tariq repeated his count of six spaces at ten centimetres each and got sixty again."
    (in "count-marks" w.story)
      "Tariq counted six spaces and called each one ten centimetres, giving sixty."
    True
      "Tariq has called the card sixty centimetres long, but has not yet shown you his count."))

(defn farah-plan [w]
  (cond
    (in "choose-arch" w.story)
      "Farah chose to make a small card arch as a model. It is not a toy for Dandy."
    (in "choose-guide" w.story)
      "Farah chose a flat length guide for planning a tunnel later. It is not a toy for Dandy."
    (in "rethink" w.story)
      "Farah has changed her mind about throwing the card away. At thirty centimetres, she can see a use for it."
    True
      "Farah wants to set the card aside; she thinks sixty centimetres is too long for the small model she had in mind."))

(defn choice-state [w]
  (cond
    (in "arch-end" w.story)
      "The card arch is on the board, open at both ends."
    (in "guide-end" w.story)
      "The folded, marked guide is on the tray."
    (in "return-guide" w.story)
      "The folded, marked guide is on the tray; Tariq has not finished with it yet."
    (in "fold-arch" w.story)
      "The card is an arch on the board; the model is not finished yet."
    (in "fold-guide" w.story)
      "The card is folded as a guide on the board."
    (in "choose-arch" w.story)
      "Farah has chosen an arch, but the card has not been folded."
    (in "choose-guide" w.story)
      "Farah has chosen a guide, but the card has not been folded."
    (in "plans" w.story)
      "An arch and a flat guide are both possible; Farah has not chosen."
    True
      "No shape has been chosen."))

(defn dandy-state [w]
  (cond
    (in "arch-end" w.story)
      "Dandy is inside at home. The card arch is a model outside, not something offered to the rabbit."
    (in "guide-end" w.story)
      "Dandy is inside at home. The guide is for planning, not something offered to the rabbit."
    (or (in "choose-arch" w.story) (in "choose-guide" w.story))
      "Dandy is inside at home. The choice is about a card model or guide, not about moving the rabbit."
    True
      "Dandy is inside at home. Farah says its toy is a tunnel."))

(setv story-type
  (connected-story
    "Dandy and the Sixty Centimetres"
    road.id
    "‘Sixty centimetres!’ Tariq says, holding his hands far apart. The card on the board is nowhere near that long. Farah gives it a doubtful look. They are outside on Low Meadow, with a tray, a short strip and a rectangle of card. Dandy is inside at home. Farah wanted to try an idea for a tunnel model, but now she thinks the card is the wrong size."
    "Find out how Tariq got his surprising length, then help Farah make something from the card."
    {"arch-end" #("card-arch" "The little card arch stands on the board in the soft light.")
     "guide-end" #("length-guide" "The marked guide lies flat on the tray, ready for another day.")}
    #(
      (Beat "count-marks" "count-marks" tariq.id
        "Tariq bends over the card and points along the row of small marks. ‘One, two, three, four, five, six. Ten centimetres each. Sixty!’ He spreads his hands again, then looks from them to the card. ‘That doesn't look right, does it?’ Farah presses a boot against the board to keep it steady. The short strip beside the card has ten centimetres marked on it."
        "Tariq showed how he counted six spaces as sixty centimetres."
        :pattern "count the marks with ?thing")

      (Beat "slide-card" "slide-card" card
        "You slide the card from the board onto the tray, keeping the row of marks facing up. The tray gives a small clack against the pavement. ‘Good,’ says Tariq. ‘Now the edge isn't under my hand.’ The ten strip stays on the board beside it. Farah leans in, her gray curls falling forward, and waits for Tariq to try the count again."
        "The visitor moved the card from the board to the tray."
        :after #("count-marks")
        :reveal #(#(card tray))
        :pattern "slide ?thing to the tray")

      (Beat "repeat-count" "repeat-count" tariq.id
        "Tariq starts at the first mark and taps every space with a fingertip. ‘Ten, twenty, thirty, forty, fifty, sixty.’ He stops at the far edge and gives you a quick grin. ‘Still sixty. I haven't made it any longer by counting twice.’ Farah holds her hands a little way apart. ‘Then why does it fit between these?’ she asks."
        "Tariq reproduced his count and got sixty again."
        :after #("slide-card")
        :pattern "repeat the count with ?thing")

      (Beat "compare-strip" "compare-strip" ten
        "You bring the end of the ten strip beside the first mark on the card. Without moving the strip from the board, you can line up the two edges across the small gap to the tray. The far end of the strip reaches the second space, not the first. Tariq puts a finger over each of the two spaces. ‘Oh. Wait,’ he says."
        "The ten centimetre strip showed that two spaces make ten centimetres."
        :after #("repeat-count")
        :pattern "compare ?thing with the card")

      (Beat "find-intervals" "find-intervals" tariq.id
        "You point to the two spaces under Tariq's fingers. He counts them again, more slowly. ‘Five and five. I called every little space ten.’ He follows the six spaces across the card: five, ten, fifteen, twenty, twenty five, thirty. ‘I made it twice as long on paper as it is on the tray.’ Farah laughs, and Tariq joins her."
        "Tariq found that each space is five centimetres, giving thirty."
        :after #("compare-strip")
        :pattern "point out the intervals to ?thing")

      (Beat "rethink" "rethink" farah.id
        "You offer Farah the corrected length. She holds her hands thirty centimetres apart this time. ‘I was ready to set the card aside. I thought a sixty centimetre model would take up too much room.’ She looks at the card again. ‘Thirty is worth trying. We can make a little model, or keep a guide for planning one.’ Tariq's grin returns."
        "Farah changed her mind because the card measures thirty centimetres."
        :after #("find-intervals")
        :pattern "offer the corrected length to ?thing")

      (Beat "plans" "weigh-plans" tariq.id
        "Tariq holds his hands in a curve. ‘An arch would show us the opening,’ he says. Then he puts one hand flat. ‘A folded guide would keep the length easy to read while we plan.’ Farah likes having both choices. The card is still flat on the tray; neither idea needs to be tried on Dandy. She asks you to help her choose."
        "Tariq described an arch model and a flat length guide."
        :after #("rethink")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-arch" "choose-arch" farah.id
        "‘Let's see the opening,’ Farah says. She chooses the arch and traces a curve in the air with one finger. Tariq is pleased; he wanted to see a shape rather than only a number. ‘Small enough for the board,’ Farah adds. The card stays flat on the tray while you decide where to make the first bend."
        "Farah chose an arch; the card is still flat."
        :after #("plans") :group "card-choice"
        :pattern "choose an arch with ?thing")

      (Beat "fold-arch" "fold-arch" card
        "You lift the card from the tray and bend it gently across its width. Its long edges meet the board, making a low arch with an opening at either end. The card gives a soft crackle but holds its curve. Tariq crouches to see through it. Farah steadies the board, not the card, and lets you make the shape."
        "The visitor curved the card into an arch on the board."
        :after #("choose-arch")
        :reveal #(#(card board))
        :pattern "fold ?thing into an arch")

      (Beat "test-arch" "test-arch" tariq.id
        "Tariq sets his hands on either side of the arch without touching it. ‘I can see the opening now. It's a model, though, not a tunnel for Dandy.’ He peers through from one end and sees Farah's boot at the other. ‘Very big boot,’ he says in his low voice. Farah moves her foot, and he can see the pavement instead."
        "Tariq looked through the card model and understood its purpose."
        :after #("fold-arch")
        :pattern "test the arch with ?thing")

      (Beat "sight-arch" "sight-arch" card
        "You lower your eye to the board and sight through the arch. A bright strip of pavement shows at the far end; both openings are clear. Farah crouches beside you, then shifts so Tariq can have another look. ‘It shows the shape I meant,’ she says. The curved card stays on the board when you take your hand away."
        "The visitor checked that both ends of the model are open."
        :after #("test-arch")
        :pattern "sight through ?thing")

      (Beat "arch-end" "finish-arch" farah.id
        "Farah looks through the model one last time and smiles at Tariq. ‘That's the opening I was trying to describe.’ He puts his hands apart again, this time only thirty centimetres, and they both laugh. The little arch remains on the board. Farah can use it to talk about a future tunnel without bringing Dandy outside or offering it the card."
        "Farah kept the open arch on the board as a model."
        :after #("sight-arch")
        :pattern "finish the arch with ?thing")

      (Beat "choose-guide" "choose-guide" farah.id
        "‘A guide first,’ Farah says. She chooses a flat fold, with a mark to show the length. ‘Then I can take my time over the opening.’ Tariq looks a little disappointed not to make an arch, but holds his hands flat to show where a crease might go. The card stays on the tray until you make that fold."
        "Farah chose a flat guide; the card is still flat on the tray."
        :after #("plans") :group "card-choice"
        :pattern "choose a guide with ?thing")

      (Beat "fold-guide" "fold-guide" card
        "You lift the card onto the board and fold it lengthwise. Your thumb runs along the crease; the card stays flat when you let go. Tariq presses the far end to keep the edges together, then removes his hand. ‘That will fit beside the ten strip,’ he says. Farah checks that the row of small marks is still visible."
        "The visitor folded the card into a flat guide on the board."
        :after #("choose-guide")
        :reveal #(#(card board))
        :pattern "crease ?thing into a guide")

      (Beat "mark-guide" "mark-guide" tariq.id
        "Tariq makes a clear mark at the thirty centimetre end of the folded card. He checks it against the six spaces before lifting his hand. ‘Five each, not ten,’ he says, and taps two spaces together. Farah smiles. ‘Now I can use the length without trying to remember which count was wrong.’ The marked guide remains on the board."
        "Tariq marked the measured length on the folded guide."
        :after #("fold-guide")
        :pattern "mark the length with ?thing")

      (Beat "return-guide" "return-guide" card
        "You move the folded guide from the board back onto the tray. Its marked edge faces up, and the crease keeps the two sides together. Tariq reads the length once more from the visible marks, then moves his hands out of your way. Farah likes being able to see the mark without opening the fold. The board is clear of the card."
        "The visitor moved the marked guide onto the tray."
        :after #("mark-guide")
        :reveal #(#(card tray))
        :pattern "return ?thing to the tray")

      (Beat "guide-end" "finish-guide" tariq.id
        "Tariq holds his hands thirty centimetres apart and checks them against the guide on the tray. ‘Much better than sixty,’ he says. Farah tells him she will use the guide when she plans the opening, rather than guess at the length again. He taps the tray beside the card, leaving the folded guide and its mark visible."
        "The marked guide remains flat on the tray for Farah's planning."
        :after #("return-guide")
        :pattern "finish the guide with ?thing")

      (Beat "about-dandy" "ask-dandy" farah.id
        "Farah's voice warms at Dandy's name. ‘It's a bold little rabbit. It has long ears and a black coat, and those tan feet are easy to spot when it hops.’ She glances toward home. Dandy is inside, not taking part in the work on the street. Farah is happy to talk about it without going in to fetch it."
        "Farah described Dandy, who remains inside at home."
        :pattern "ask ?thing about dandy")

      (Beat "about-toy" "ask-toy" farah.id
        "‘Dandy has a tunnel for play,’ Farah says. ‘I like watching it dash through.’ She makes a little arch with her hand, then lowers it. ‘Today I wanted to think about that shape. A bit of card can help me show Tariq what I mean, but it isn't something I'm offering Dandy.’ A breeze lifts one corner of the tray."
        "Farah explained why a tunnel shape interests her."
        :pattern "ask ?thing about the toy")

      (Beat "about-count" "ask-count" tariq.id
        "Tariq rubs a fingertip along his own palm. ‘When I counted before, I said ten at every small space. I was so pleased to get to the end that I didn't stop at my hands.’ He holds them far apart as he did earlier, then lets them fall. ‘Doing it again gave me the same answer, not a better one.’"
        "Tariq recalled repeating the same mistaken count."
        :after #("repeat-count")
        :pattern "ask ?thing about the count")

      (Beat "about-ideas" "ask-ideas" tariq.id
        "‘I wanted to see an arch,’ Tariq says. ‘Farah wanted a way to think about the size. A guide can help with that too.’ He curls one hand, then lays it flat against the other. ‘I like that we found out what the marks mean before making anything from them.’ He leaves the card where it is."
        "Tariq explained his interest in the arch and the guide."
        :after #("plans")
        :pattern "ask ?thing about the ideas")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {farah.id road.id tariq.id road.id dandy.id home.id}
    :props {board road.id tray road.id card board ten board}
    :local {board (Entity "feature" "the board" #("board")
                     "A small board rests beside the public path.")
            tray (Entity "feature" "the tray" #("tray")
                    "A shallow tray rests beside the board.")
            card (Entity "feature" "the card" #("card")
                    "A rectangle of light card has six small spaces marked along one edge.")
            ten (Entity "feature" "the ten strip" #("ten strip" "strip")
                   "A short strip is marked as ten centimetres long.")}
    :fixtures [board tray card ten]
    :open-holders {board "on" tray "on"}
    :aliases {farah.id #("farah") tariq.id #("tariq") dandy.id #("dandy")}
    :answers {"where is the card" card-place
              "what shape is the card" card-shape
              "how did tariq count" count-state
              "what does farah want" farah-plan
              "what has been chosen" choice-state
              "where is dandy" dandy-state}
    :village v))

(setv common
  #("count the marks with tariq"
    "where is the card"
    "slide card to the tray"
    "where is the card"
    "repeat the count with tariq"
    "compare ten strip with the card"
    "point out the intervals to tariq"
    "offer the corrected length to farah"
    "weigh the two ideas with tariq"))

(setv walkthroughs
  {"arch-end"
   (+ common
      #("where is the card"
        "choose an arch with farah"
        "where is the card"
        "fold card into an arch"
        "where is the card"
        "test the arch with tariq"
        "sight through card"
        "finish the arch with farah"))
   "guide-end"
   (+ common
      #("where is the card"
        "choose a guide with farah"
        "where is the card"
        "crease card into a guide"
        "where is the card"
        "mark the length with tariq"
        "where is the card"
        "return card to the tray"
        "where is the card"
        "finish the guide with tariq"))})

(setv optional-walkthroughs
  {"arch-end"
   (+ common
      #("ask farah about dandy"
        "ask farah about the toy"
        "ask tariq about the count"
        "ask tariq about the ideas"
        "where is the card"
        "choose an arch with farah"
        "where is the card"
        "fold card into an arch"
        "where is the card"
        "what shape is the card"
        "test the arch with tariq"
        "sight through card"
        "finish the arch with farah"))
   "guide-end"
   (+ common
      #("ask farah about dandy"
        "ask farah about the toy"
        "ask tariq about the count"
        "where is the card"
        "choose a guide with farah"
        "where is the card"
        "crease card into a guide"
        "where is the card"
        "ask tariq about the ideas"
        "mark the length with tariq"
        "what shape is the card"
        "where is the card"
        "return card to the tray"
        "where is the card"
        "finish the guide with tariq"))})
