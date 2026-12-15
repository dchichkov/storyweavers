"Mel's notice and the dairy's borrowed holder."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "milk-row-dairy-kit-price-holder")
      dairy (v.fact "milk-row-dairy")
      street (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      board "notice-board"
      patch "notice-dry-patch"
      edge "notice-folded-edge"
      sheet "notice-walk-sheet")

(assert (= (holder.one "owner") dairy.id))
(assert (and (holder.allowed? "lend" lia.id)
             (holder.allowed? "shift" lia.id)
             (= (holder.attribute "base") "steel")))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (dairy.one "street") street.id)
             (= (get dairy.fields "access") "public")))
(assert (in mel.id (lia.targets "child")))

(setv entry-room street.id
      anchor-facts #("milk-row-dairy-kit-price-holder"
                     "milk-row-dairy" "milk-row" "lia-kent" "mel-kent"))

(defn holder-place [w] (at-item w holder.id))
(defn sheet-place [w] (at-item w sheet))

(defn loan-plan [w]
  (cond
    (in "renew-end" w.story)
      "Lia agreed to a little more time and has handed the holder back to Mel."
    (in "lia-lifts" w.story)
      "Lia agreed to a little more time. She has the holder until the drawing is ready."
    (in "choose-renew" w.story)
      "Mel wants to ask for a little more time; Lia has not agreed yet."
    (in "deliver-holder" w.story)
      "Mel chose to return the holder, and Lia has it."
    (in "choose-return" w.story)
      "Mel chose to return the holder; the handover is still to come."
    (in "compare-plans" w.story)
      "Mel can return the holder or ask Lia for a little more time."
    (in "due" w.story)
      "Lia lent the dairy holder to Mel for a short time and now needs it back."
    True
      "Mel has borrowed the dairy holder from Lia; you have not yet asked when it is due."))

(defn wind-story [w]
  (cond
    (in "rescue" w.story)
      "The corner slipped out from under the holder and the notice fell. You brought it back to the board."
    (in "slip" w.story)
      "The corner slipped out from under the holder, and the notice fell onto the dry patch."
    (in "weigh" w.story)
      "Mel has tried using the holder as a weight. The corner has not slipped yet."
    True
      "Mel is holding the corner while the air lifts it; the holder has not been tried as a weight."))

(defn drawing-state [w]
  (cond
    (in "return-end" w.story)
      "Mel finished the arrow while holding the notice."
    (in "finish-arrow" w.story)
      "Mel finished the arrow on the board."
    (in "tuck" w.story)
      "The notice is tucked at the edge, but Mel has not finished the arrow."
    (in "compare-plans" w.story)
      "The arrow still needs its point."
    True
      "Mel's arrow is not finished."))

(defn due-story [w]
  (if (in "due" w.story)
    "Lia said she needed the holder back for the dairy, after lending it to Mel for a short time."
    "You have not yet asked Lia about the borrowed holder."))

(setv story-type
  (connected-story
    "Mel's Runaway Arrow"
    street.id
    "A sheet snaps against a board on Milk Row. Mel catches one corner with a thumb, but the arrow on the sheet ends in a crooked line. In their other hand is the cream dairy price holder. Lia is coming toward them, her hand open. ‘I need that back,’ she says softly. Mel looks from the holder to the unfinished arrow. ‘Already?’"
    "Help Mel finish the notice while handling the dairy's borrowed holder."
    {"return-end" #("notice-in-hand"
                    "Mel holds the finished notice. Lia has the dairy holder.")
     "renew-end" #("holder-lent-again"
                   "The finished notice rests on the board. Mel has the holder for a little longer.")}
    #(
      (Beat "steady" "steady-notice" mel.id
        "You press the lifting corner against the board. The paper makes a dry little sound under your hand. ‘It's for the school walk,’ Mel says. ‘I want the arrow to show which way we start. It needs a point, or it looks like a line.’ Their thumb leaves a pale mark in the dust on the board. Lia waits beside you."
        "You held the notice while Mel explained the unfinished arrow."
        :pattern "steady the notice with ?thing")

      (Beat "due" "ask-due" lia.id
        "Lia touches the cream holder in Mel's hand but doesn't take it. ‘I lent it for a short job. The dairy needs it back to hold a price card.’ Her voice is soft, though she keeps her hand out. Mel says, ‘I thought I'd be done by now.’ Lia glances at the unfinished line and gives a small, quick smile."
        "Lia explained why the borrowed holder is due."
        :after #("steady") :pattern "ask ?thing when the holder is due")

      (Beat "weigh" "weigh-notice" mel.id
        "Mel turns the holder over. ‘It's steel. It can keep the paper down until I draw the point.’ They set it flat on the notice, and you lift your hand. For a moment the corner stays still. Mel picks up their pencil and gives you a pleased look. Lia watches the edge of the paper rather than the pencil."
        "Mel set the holder on the notice as a weight."
        :after #("due") :reveal #(#(holder.id board))
        :pattern "weigh the notice with ?thing")

      (Beat "slip" "watch-corner" mel.id
        "The paper slides, but the holder stays where Mel put it. The corner comes free and the notice sails off the board onto a dry patch by the curb. Mel reaches too late; their pencil makes a short mark in the air. ‘Oh. I thought it was heavy enough.’ Lia bends to see where the arrow has landed."
        "The notice slipped out and fell onto the dry patch."
        :after #("weigh") :reveal #(#(sheet patch))
        :pattern "watch the corner with ?thing")

      (Beat "rescue" "rescue-notice" mel.id
        "You lift the notice from the dry patch and bring it back to the board. Mel catches the corner before it can rise again. The arrow is still there, and the paper has picked up only a little dust. ‘I was wrong about the weight,’ they say. Lia nods toward the holder, which has not moved."
        "You returned the fallen notice to the board."
        :after #("slip") :reveal #(#(sheet board))
        :pattern "rescue the notice with ?thing")

      (Beat "compare-plans" "compare-plans" lia.id
        "Lia says she could take the holder back now. Mel could fold the paper under the board's edge and finish the arrow by hand. Mel has another idea: ‘Could I have it a little longer? You could keep it until the point is ready, then lend it to me again.’ Lia considers both. Neither plan has moved anything yet."
        "Lia and Mel considered returning the holder or asking for more time."
        :after #("rescue") :pattern "compare the plans with ?thing")

      (Beat "choose-return" "choose-return" mel.id
        "‘Let's give it back,’ Mel says. ‘I can finish without it, even if the fold makes the corner look funny.’ Lia puts her open hand beside the board, ready to receive the holder. Mel points to the edge where the paper could tuck underneath. For now the holder and the notice remain on the board, just where they were."
        "Mel chose to return the holder and try a fold."
        :after #("compare-plans") :group "holder-choice"
        :pattern "choose the fold with ?thing")

      (Beat "lift-holder" "lift-holder" mel.id
        "Mel picks up the holder from the board. It gives a small click against their pencil, and they move the pencil to their other hand. You keep the notice from lifting. ‘I nearly used it as a stone,’ Mel says, turning the round cream face toward Lia. The holder is in Mel's hand again, not yet in Lia's."
        "Mel lifted the holder from the board."
        :after #("choose-return") :reveal #(#(holder.id mel.id))
        :pattern "lift the holder with ?thing")

      (Beat "deliver-holder" "deliver-holder" lia.id
        "Mel places the holder in Lia's waiting hand. She closes her fingers around it and thanks them. ‘The dairy can have its price card back in place,’ she says. Mel watches the handover, then turns to the board. You are still holding the notice flat; there is enough paper at one end to try the fold Mel suggested."
        "Mel handed the dairy holder to Lia."
        :after #("lift-holder") :reveal #(#(holder.id lia.id))
        :pattern "hand the clip to ?thing")

      (Beat "tuck" "tuck-notice" mel.id
        "You fold a narrow corner of the notice and slide it under the board's edge. Mel takes their thumb away a little at a time. The corner stays tucked, though a crease now crosses the blank part of the page. ‘Funny, but it works,’ they say. They draw the last short line toward the place where the arrow point should go."
        "You tucked the notice under the board's edge."
        :after #("deliver-holder") :reveal #(#(sheet edge))
        :pattern "tuck the notice with ?thing")

      (Beat "return-end" "hand-notice" mel.id
        "You free the folded corner and hand the notice to Mel. They hold it against the board with one hand and add two quick strokes with the other. At last the line has a point. ‘There. We go this way.’ Lia holds the dairy holder, and Mel lifts the finished notice to show her the arrow, crease and all."
        "You handed Mel the notice, and they finished the arrow."
        :after #("tuck") :reveal #(#(sheet mel.id))
        :pattern "hand the notice to ?thing")

      (Beat "choose-renew" "choose-renew" mel.id
        "Mel looks at Lia. ‘Could we ask for a little more time? I still want to use the holder when the arrow is done.’ They suggest that Lia keep it while they draw, then hand it back for the short walk. Lia looks at the holder on the board. She hasn't agreed, and nobody has moved it."
        "Mel chose to ask for a little more time."
        :after #("compare-plans") :group "holder-choice"
        :pattern "request more time with ?thing")

      (Beat "lia-lifts" "renew-loan" lia.id
        "Lia picks up the holder and feels its rounded edge with her thumb. ‘All right. Finish the arrow first. Then you may have it for the short walk, and bring it back to the dairy afterward.’ Mel lets out a breath. Lia keeps the holder in her hand while you and Mel find a way to steady the paper."
        "Lia agreed to a longer loan and picked up the holder."
        :after #("choose-renew") :reveal #(#(holder.id lia.id))
        :pattern "settle the longer loan with ?thing")

      (Beat "try-fold" "try-fold" mel.id
        "Mel bends one corner toward the board's edge, then stops. ‘If I fold that part, the arrow won't sit flat when I show it.’ They smooth the corner again. You offer a finger instead, and Mel places the board so you can reach the paper. Lia stands close with the holder in her hand and watches the pencil."
        "Mel tested the fold and chose to leave the notice flat."
        :after #("lia-lifts") :pattern "test the corner with ?thing")

      (Beat "finish-arrow" "finish-arrow" mel.id
        "You hold the paper flat while Mel draws two short strokes. Their first stroke goes a little past the line; they turn it into a wider arrow point. ‘Better than a line,’ they say, and lift the pencil for you to see. The notice stays on the board. Lia brings her hand forward, ready to lend the holder again."
        "With your help, Mel finished the arrow on the board."
        :after #("try-fold") :pattern "finish the arrow with ?thing")

      (Beat "renew-end" "lend-again" lia.id
        "Lia places the holder in Mel's hand. ‘A little longer, then back to the dairy,’ she says. Mel feels its firm grip and smiles. ‘This time I'll use the clip, not just its weight.’ The finished notice remains flat on the board under your hand. Mel holds the holder ready, and Lia lets them show her the new arrow."
        "Lia handed the holder back to Mel for the short walk."
        :after #("finish-arrow") :reveal #(#(holder.id mel.id))
        :pattern "lend the holder again with ?thing")

      (Beat "arrow-detail" "ask-arrow" mel.id
        "‘The point matters,’ Mel says. ‘A line could be the way there or the way back. Two little strokes tell you which way I'm going.’ They hold the pencil up and draw the shape in the air. ‘I want the people on the walk to see it without having to ask me which end I meant.’"
        "Mel explained why the arrow needs a point."
        :after #("steady") :pattern "ask ?thing about the arrow")

      (Beat "holder-detail" "ask-holder" lia.id
        "Lia describes the dairy holder: a light cream clip with a plain face and a round edge. ‘It is meant to grip a card. Mel asked, and I lent it to them for the notice.’ She rubs her thumb and finger together to show the grip. ‘I should have been clearer about how soon I would need it again.’"
        "Lia described the holder and the short loan."
        :after #("due") :pattern "ask ?thing about the holder")

      (Beat "weight-detail" "discuss-weight" mel.id
        "‘I saw the holder stay still,’ Mel says. ‘I didn't see the paper going until it was already on the ground.’ They make a small sliding movement with two fingers. ‘I thought if the top thing stayed put, the bottom thing would too.’ Lia answers, ‘They didn't move together. That's the part I saw.’"
        "Mel and Lia described the earlier slip."
        :after #("rescue") :pattern "discuss the slip with ?thing")

      (Beat "board-detail" "feel-board" mel.id
        "You feel along the board's edge. One side has enough room to tuck a thin corner underneath, though the paper would have to bend. Mel traces the edge with a finger. ‘It would leave a crease. I could still draw on it, but I don't have to fold it if we find another way to hold it.’"
        "You and Mel found a possible place to tuck the paper."
        :after #("rescue") :pattern "feel the board edge with ?thing")

      (Beat "time-detail" "ask-time" lia.id
        "‘I want the dairy to have its holder,’ Lia says, ‘and I want Mel to have time to make the arrow clear. Those aren't quite the same thing today.’ Mel gives her a quick look. Lia adds, ‘Next time I'll say when I need it back instead of expecting you to guess.’ Mel nods and taps the pencil against their hand."
        "Lia explained what she and Mel each want."
        :after #("compare-plans") :pattern "ask ?thing about the time")
    )
    :rooms [street.id]
    :cast {lia.id street.id mel.id street.id}
    :props {holder.id mel.id board street.id patch street.id edge street.id sheet board}
    :local {board (Entity "feature" "drawing board" #("board")
                    "A small board with a flat top and an edge.")
            patch (Entity "feature" "dry patch" #("patch")
                    "A dry patch beside the curb.")
            edge (Entity "feature" "board edge" #("edge")
                    "There is room under the edge for a thin corner of paper.")
            sheet (Entity "feature" "walk notice" #("notice" "sheet")
                    "A paper notice with an arrow drawn on it.")}
    :details {street.id "Milk Row is paved, with a low curb and a clear view along the street."
              holder.id "A light cream steel clip with a plain face and a round edge."}
    :aliases {lia.id #("lia") mel.id #("mel")
              holder.id #("holder" "clip" "price holder")}
    :fixtures [holder.id board patch edge sheet]
    :open-holders {board "on" patch "on" edge "in"}
    :answers {"where is the holder" holder-place
              "where is the notice" sheet-place
              "what is the plan" loan-plan
              "what happened to the notice" wind-story
              "is the drawing finished" drawing-state
              "when is the holder due" due-story}
    :village v))

(setv questions #("where is the holder" "where is the notice")
      common (+ #("steady the notice with mel"
                  "ask lia when the holder is due")
                questions
                #("weigh the notice with mel")
                questions
                #("watch the corner with mel")
                questions
                #("rescue the notice with mel")
                questions
                #("compare the plans with lia")))

(setv walkthroughs
  {"return-end"
    (+ common
       #("choose the fold with mel")
       questions
       #("lift the holder with mel")
       questions
       #("hand the clip to lia")
       questions
       #("tuck the notice with mel")
       questions
       #("hand the notice to mel"))
   "renew-end"
    (+ common
       #("request more time with mel")
       questions
       #("settle the longer loan with lia")
       questions
       #("test the corner with mel"
         "finish the arrow with mel")
       questions
       #("lend the holder again with lia"))})

(setv optional-walkthroughs
  {"return-end"
    (+ common
       #("ask mel about the arrow"
         "ask lia about the holder"
         "discuss the slip with mel"
         "feel the board edge with mel"
         "ask lia about the time"
         "choose the fold with mel")
       questions
       #("lift the holder with mel")
       questions
       #("hand the clip to lia")
       questions
       #("tuck the notice with mel")
       questions
       #("hand the notice to mel"))
   "renew-end"
    (+ common
       #("ask mel about the arrow"
         "ask lia about the holder"
         "discuss the slip with mel"
         "feel the board edge with mel"
         "ask lia about the time"
         "request more time with mel")
       questions
       #("settle the longer loan with lia")
       questions
       #("test the corner with mel"
         "finish the arrow with mel")
       questions
       #("lend the holder again with lia"))})
