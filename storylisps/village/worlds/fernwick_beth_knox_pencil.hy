"Beth and Ewan find two ways to steady a page on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "beth-knox-pencil")
      beth (v.fact "beth-knox")
      ewan (v.fact "ewan-knox")
      home (v.fact "fernwick-27-bracken-hill")
      shed (v.fact "fernwick-bike-shed")
      road (v.fact "bracken-hill")
      table "knox-marks-table"
      ground "knox-marks-ground"
      sheet "knox-marks-sheet"
      card "knox-marks-card")

(assert (and (= (get beth.fields "pronouns") "she")
             (= (get ewan.fields "pronouns") "he")))
(assert (and (= (pencil.one "owner") beth.id)
             (pencil.allowed? "lend" beth.id)
             (pencil.allowed? "shift" beth.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (= (get shed.fields "access") "staff")
             (= (shed.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("beth-knox-pencil" "beth-knox" "ewan-knox"
                     "fernwick-27-bracken-hill" "fernwick-bike-shed"
                     "bracken-hill"))

(defn sheet-place [w] (at-item w sheet))
(defn pencil-place [w] (at-item w pencil.id))
(defn card-place [w] (at-item w card))

(defn first-slip [w]
  (if (in "slip" w.story)
    "Beth tried to hold the sheet with her elbow. It slipped, and the first line went across the page."
    "Beth hasn't tried the first line yet."))

(defn plan-state [w]
  (cond
    (in "choose-turns" w.story) "You chose to take turns holding the sheet and drawing."
    (in "choose-support" w.story) "You chose to make a card support for the sheet."
    (in "compare" w.story) "Beth and Ewan have two plans, but you haven't chosen one."
    True "No plan has been chosen."))

(defn marks-state [w]
  (cond
    (in "turn-second" w.story) "The sheet has two new short marks as well as the line that slipped."
    (in "support-second" w.story) "The sheet has two new short marks as well as the line that slipped."
    (or (in "turn-first" w.story) (in "support-first" w.story))
      "One new short mark is complete; the second has not been drawn."
    (in "slip" w.story) "The first line slipped across the sheet. Neither new short mark has been drawn."
    True "The sheet has no new marks yet."))

(setv story-type
  (connected-story
    "Beth's Two Marks Against the Wind"
    road.id
    "A sheet jumps up from a small table on Bracken Hill and taps Beth Knox on the chin. She catches it with her elbow, but the corner still flaps. Ewan stands at the other end, holding down his laugh. Beth has her own pencil ready. They want two short marks on the sheet, and neither wants the wind to choose where they go."
    "Help Beth and Ewan make two marks, either by taking turns or by making a support."
    {"turn-end" #("turns" "Beth holds the marked sheet; her pencil is back in her hand.")
     "support-end" #("support" "The marked sheet remains in the card support; Beth has her pencil back.")}
    #(
      (Beat "notice" "notice-flap" beth.id
        "Beth catches the jumping corner again. ‘It waited until I had the pencil in my hand,’ she says, with a quick smile. The table stands on the paved side of Bracken Hill; a small piece of card rests on a clear patch beside it. Ewan points to two places near the edge of the sheet. He wants a separate short mark at each place."
        "Beth and Ewan showed you where they want the marks."
        :pattern "notice the flap with ?thing")

      (Beat "slip" "watch-slip" ewan.id
        "Beth presses her elbow down and starts the first mark. The corner lifts, the sheet slides, and the pencil draws a long line across it instead. ‘I thought my elbow was enough,’ she says. Ewan peers at the line. ‘It nearly reaches both places at once.’ Beth laughs, then turns the pencil in her hand. The sheet is still on the table."
        "Beth's elbow failed to hold the sheet; a line slipped across it."
        :after #("notice")
        :pattern "watch the first line with ?thing")

      (Beat "align" "align-edge" beth.id
        "You help Beth turn the sheet so its long edge lies straight along the table. The line she doesn't want is still there. She points out the two places again, one near each end, and shows you the short direction each mark should take. ‘They're for a fold I want to try later,’ she says. ‘I can see the difference even with that extra line.’"
        "Beth aligned the sheet and showed you the two mark positions."
        :after #("slip")
        :pattern "align the edge with ?thing")

      (Beat "test" "test-corner" ewan.id
        "You press the loose corner while Ewan watches the opposite edge. For a moment the paper lies flat. When you lift your hand, the corner rises again with a dry rustle. ‘There,’ he says. ‘It isn't only the pencil.’ He tries the same thing with one finger, then lets go. Beth waits with the pencil; no new mark has been made."
        "The corner stayed flat under a hand and lifted when released."
        :after #("align")
        :pattern "test the corner with ?thing")

      (Beat "compare" "compare-plans" beth.id
        "Beth puts the pencil against her palm and considers the sheet. ‘We could take turns. One person holds while the other draws, then we change.’ Ewan picks up the edge of the card and lets it fall back. ‘Or fold this so the sheet can sit in it. Then the card can hold an edge.’ Beth looks to you. Neither plan has moved anything yet."
        "Beth and Ewan offered turns or a folded card support."
        :after #("test")
        :pattern "compare the plans with ?thing")

      (Beat "choose-turns" "choose-turns" ewan.id
        "‘Let's take turns,’ you say. Ewan nods toward the two places. Beth can draw the first mark while you hold the sheet, and then she can hold it while you draw the second. Beth says she is willing to lend you her pencil for that second mark. For now she keeps it, and the sheet remains on the table."
        "You chose turns; the sheet and pencil have not changed hands."
        :after #("compare") :group "mark-plan"
        :pattern "choose turns with ?thing")

      (Beat "turn-hold" "hold-sheet" ewan.id
        "You lift the sheet just enough to get a grip, then hold it flat against the table with both hands. Its edge pulls at your fingers, but it doesn't jump. Ewan leans down to see the first place Beth showed you. ‘A little to your left,’ he says. You shift your grip until her pencil has a clear path."
        "You took hold of the sheet and held it against the table."
        :after #("choose-turns")
        :reveal #(#(sheet "pack"))
        :pattern "hold the sheet with ?thing")

      (Beat "turn-first" "draw-turn-first" beth.id
        "Beth bends over the edge you are holding and draws one short mark. The pencil makes a faint, dry sound. Ewan watches the far end rather than the point. ‘That corner stayed,’ he says. Beth lifts the pencil before you loosen your grip. The first new mark is done; the second place is still clear beside the earlier long line."
        "Beth drew the first new mark while you held the sheet."
        :after #("turn-hold")
        :carry #(sheet)
        :pattern "draw the first turn with ?thing")

      (Beat "trade" "trade-places" beth.id
        "Beth puts her hands on the sheet before you let go. She takes it from you and holds it flat, then lends you her pencil. Her fingers are at the ends, away from the second place. ‘It's light,’ she says as the small wooden pencil reaches your hand. Ewan points to the mark you have left to make, without touching the paper."
        "Beth took the sheet and lent you her pencil."
        :after #("turn-first")
        :carry #(sheet)
        :reveal #(#(sheet beth.id) #(pencil.id "pack"))
        :pattern "trade places with ?thing")

      (Beat "turn-second" "draw-turn-second" beth.id
        "You set the pencil at the second place and draw a short mark in the direction Beth showed you. She holds the sheet steady until you lift the point. Ewan moves his head from side to side to see both marks. ‘Two separate ones,’ he says. The long slipped line is still between them, but neither new mark follows it."
        "You drew the second mark while Beth held the sheet."
        :after #("trade")
        :carry #(pencil.id)
        :pattern "draw the second turn with ?thing")

      (Beat "turn-return" "return-turn-pencil" beth.id
        "You offer the pencil back. Beth takes it by the middle without letting the sheet go. For a moment the paper makes a soft sound against her sleeve; then she has both it and the pencil in her own hands. Ewan offers to carry the card back from the clear patch, but Beth says it can wait until they leave."
        "You returned Beth's pencil; Beth still holds the sheet."
        :after #("turn-second")
        :carry #(pencil.id)
        :reveal #(#(pencil.id beth.id))
        :pattern "return the turn pencil to ?thing")

      (Beat "turn-end" "finish-turns" ewan.id
        "Beth holds the sheet up for Ewan to see the two short marks. She keeps her pencil in her other hand. The card is still beside the table, just as it was before the choice. Ewan looks at the long line as well, then says quietly, ‘The wind can draw its own page next time.’ Beth's quick laugh makes the sheet shake."
        "Beth keeps the marked sheet and her pencil after the turn plan."
        :after #("turn-return")
        :pattern "finish the turns with ?thing")

      (Beat "choose-support" "choose-support" ewan.id
        "‘Let's make a support,’ you say. Ewan points to the card on the clear patch. A fold along one edge could grip the sheet without covering either place for a mark. Beth likes the idea of having both hands free, though she wants to see the card hold before she starts. The card and sheet haven't moved yet."
        "You chose a card support; neither piece has moved."
        :after #("compare") :group "mark-plan"
        :pattern "choose the support with ?thing")

      (Beat "fetch-card" "fetch-card" ewan.id
        "You pick up the card from the clear patch and set it on the table beside the sheet. Its edge is a little bent already, but the middle is firm. Ewan presses the bent part flat with his palm. ‘This way up,’ he says, turning it so the long edge faces the paper. Beth keeps the sheet from lifting while you work."
        "You moved the card from the clear patch to the table."
        :after #("choose-support")
        :reveal #(#(card table))
        :pattern "fetch the card with ?thing")

      (Beat "fold-card" "fold-card" ewan.id
        "You fold a narrow strip along the long edge of the card. Ewan runs a thumb along the crease, then lifts the strip a little so a sheet can slide beneath it. The card makes a crisp crackle. ‘Not too tight,’ he says, trying the opening with a finger. Beth holds her pencil ready, but waits to see the paper in place."
        "You and Ewan folded the card to grip the sheet."
        :after #("fetch-card")
        :pattern "fold the card with ?thing")

      (Beat "seat-sheet" "seat-sheet" beth.id
        "Beth lifts the edge of the sheet while you guide it under the folded strip. You settle the sheet on the card, leaving both places for marks clear. Ewan lets go first, then Beth. The loose corner rises a little, but the held edge stays where it is. Beth smiles at the card. ‘You can take over from my elbow,’ she tells it."
        "You and Beth placed the sheet on the folded card."
        :after #("fold-card")
        :reveal #(#(sheet card))
        :pattern "seat the sheet with ?thing")

      (Beat "support-first" "draw-support-first" beth.id
        "Beth makes the first short mark with her own pencil. The sheet shifts only as far as the folded strip allows. She lifts the point and watches it for a moment. ‘That held better than I did,’ she says. Ewan wants to make the other mark himself. Beth turns the pencil toward him, but hasn't handed it over yet."
        "Beth drew the first new mark on the supported sheet."
        :after #("seat-sheet")
        :pattern "draw the first supported mark with ?thing")

      (Beat "support-second" "draw-support-second" ewan.id
        "Beth lends Ewan her pencil. He bends over the supported sheet and draws the second short mark, slowly, with his left hand. The folded strip keeps the edge from following the pencil. He lifts the point and looks at Beth. ‘It didn't run away.’ The two new marks are separate; the earlier long line still crosses the page."
        "Ewan borrowed Beth's pencil and drew the second mark."
        :after #("support-first")
        :reveal #(#(pencil.id ewan.id))
        :pattern "draw the second supported mark with ?thing")

      (Beat "support-return" "return-support-pencil" ewan.id
        "Ewan offers the pencil back to Beth, who takes it from him. He checks the folded edge with a fingertip without pulling the sheet out. The paper is still on the card, and the card is still on the table. ‘I want to see how the fold works later,’ he says. Beth leaves it where it is for now."
        "Ewan returned the pencil; the sheet remains on the card."
        :after #("support-second")
        :reveal #(#(pencil.id beth.id))
        :pattern "return the support pencil with ?thing")

      (Beat "support-end" "finish-support" ewan.id
        "Ewan bends to look along the little folded strip. Beth holds her pencil and studies the two marks from the other side of the table. The sheet stays on the card; no one has to hold it. A corner gives a small flap. Ewan says quietly, ‘The card has a better elbow than we do.’ Beth tries not to laugh and fails."
        "The sheet remains in the card support and Beth has her pencil."
        :after #("support-return")
        :pattern "finish the support with ?thing")

      (Beat "ask-fold" "ask-fold" beth.id
        "Beth describes the fold she wants to try later: the two short marks will show her where to begin at each end. She spreads her fingers to show the distance. ‘They don't have to hide the line I made by mistake,’ she says. ‘I only need to know which marks are mine to use.’ Ewan says the long line will be easy to tell apart."
        "Beth explained what the two short marks are for."
        :after #("align")
        :pattern "ask ?thing about the later fold")

      (Beat "ask-wind" "ask-wind" ewan.id
        "Ewan remembers the corner rising when you took your hand away. ‘I thought the table would hold it,’ he says. ‘The table held the middle. The corner had other plans.’ He makes a little lifting motion with his fingers, then rests them at his side. He is talking about the test you already made, not promising what the wind will do next."
        "Ewan described the earlier corner test."
        :after #("test")
        :pattern "ask ?thing about the corner test")
    )
    :rooms [road.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {beth.id road.id ewan.id road.id}
    :props {pencil.id beth.id table road.id ground road.id sheet table card ground}
    :local {
      table (Entity "feature" "the small table" #("table")
              "A small table with room for a sheet and a piece of card.")
      ground (Entity "feature" "the clear patch" #("patch")
               "A clear patch beside the table.")
      sheet (Entity "feature" "the long sheet" #("sheet" "paper")
              "A long sheet with room for two short marks.")
      card (Entity "feature" "the piece of card" #("card")
             "A firm piece of card, long enough for an edge of the sheet.")}
    :fixtures [pencil.id table ground sheet card]
    :open-holders {table "on" ground "on" card "on"}
    :aliases {beth.id #("beth") ewan.id #("ewan") pencil.id #("pencil")}
    :answers {
      "where is the sheet" sheet-place
      "where is beths pencil" pencil-place
      "where is the card" card-place
      "what happened to the first line" first-slip
      "which plan did we choose" plan-state
      "how many new marks are there" marks-state}
    :village v))

(setv common
  #("notice the flap with beth"
    "where is the sheet"
    "watch the first line with ewan"
    "align the edge with beth"
    "test the corner with ewan"
    "compare the plans with beth"))

(setv turns
  #("where is the sheet"
    "choose turns with ewan"
    "where is the sheet"
    "hold the sheet with ewan"
    "where is the sheet"
    "draw the first turn with beth"
    "where is the sheet"
    "where is beths pencil"
    "trade places with beth"
    "where is the sheet"
    "where is beths pencil"
    "draw the second turn with beth"
    "where is beths pencil"
    "return the turn pencil to beth"
    "where is beths pencil"
    "finish the turns with ewan"))

(setv support
  #("where is the card"
    "choose the support with ewan"
    "where is the card"
    "fetch the card with ewan"
    "where is the card"
    "fold the card with ewan"
    "where is the sheet"
    "seat the sheet with beth"
    "where is the sheet"
    "draw the first supported mark with beth"
    "where is beths pencil"
    "draw the second supported mark with ewan"
    "where is beths pencil"
    "return the support pencil with ewan"
    "where is beths pencil"
    "finish the support with ewan"))

(setv walkthroughs
  {"turn-end" (+ common turns)
   "support-end" (+ common support)})

(setv optional-walkthroughs
  {"turn-end" (+ common #("ask beth about the later fold"
                          "ask ewan about the corner test") turns)
   "support-end" (+ common #("ask beth about the later fold"
                             "ask ewan about the corner test") support)})
